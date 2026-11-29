"""Verify the 10.x upgrade in a Flutter app using the SDKs on PATH."""

import re
import shutil
import subprocess
import tempfile
from collections import Counter
from difflib import unified_diff
from pathlib import Path

PACKAGE = Path(__file__).resolve().parents[1]
FIXTURES = PACKAGE / "test_fixes"
PUBLIC = "package:flutter_helper_utils/flutter_helper_utils.dart"
OPT_IN = "package:flutter_helper_utils/migrate_from_10.dart"


def run(cwd, *args, allowed=(0,)):
    result = subprocess.run(
        args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True
    )
    if result.returncode not in allowed:
        raise SystemExit(f"{' '.join(args)} failed ({result.returncode})\n{result.stdout}")
    return result.stdout


def diagnostics(app):
    output = run(app, "dart", "analyze", "--format=machine", "lib", allowed=(0, 1, 2, 3))
    findings = []
    for line in output.splitlines():
        fields = line.split("|", 7)
        if len(fields) != 8 or fields[0] not in {"INFO", "WARNING", "ERROR"}:
            raise SystemExit(f"Unexpected analyzer output: {line}")
        severity, _, code, path, row, _, _, message = fields
        findings.append((Path(path).name, severity, code.lower(), f"{path}:{row}: {message}"))
    return findings


def fixture_sources():
    sources = {p.name: p.read_text() for p in FIXTURES.glob("*.dart")}
    expected = {
        p.name.removesuffix(".expect"): p.read_text() for p in FIXTURES.glob("*.dart.expect")
    }
    if not sources or sources.keys() != expected.keys():
        raise SystemExit("Every Dart fixture needs a corresponding .dart.expect golden.")
    if not any(OPT_IN in src and expected[name] != src for name, src in sources.items()):
        raise SystemExit("Missing an opt-in migration that changes source.")
    if not any(
        f"import '{PUBLIC}'" in src and f"import '{OPT_IN}'" not in src
        for src in sources.values()
    ):
        raise SystemExit("Missing an ordinary Flutter import control.")
    for name, src in sources.items():
        if OPT_IN not in src and src != expected[name]:
            raise SystemExit(f"{name}: an ordinary import must keep its original source.")
    return sources, expected


def resolve(app, dependency):
    (app / "pubspec.yaml").write_text(
        "name: migration_consumer\npublish_to: none\nenvironment:\n  sdk: ^3.13.5\n"
        "dependencies:\n  flutter:\n    sdk: flutter\n"
        f"  flutter_helper_utils: {dependency}\n"
        "dev_dependencies:\n  flutter_test:\n    sdk: flutter\n"
    )
    run(app, "flutter", "pub", "get")


def check_sources(app, expected):
    for name, golden in expected.items():
        actual = (app / "lib" / name).read_text()
        if actual != golden:
            diff = unified_diff(
                golden.splitlines(True), actual.splitlines(True),
                fromfile=f"{name}.expect", tofile=name,
            )
            raise SystemExit("".join(diff))


def check_hidden_extensions(app, *, candidate):
    # A newly visible extension can change dispatch without a diagnostic.
    source = (app / "lib" / "hidden_competitors.dart").read_text()
    if candidate:
        source = source.replace(
            "hide DHUCollectionsExtensions,",
            "hide FlutterHelperUtilsLegacyFind, DHUNullSafeStringExtensions, "
            "DHUCollectionsExtensionsNS, DHUCollectionsExtensions,",
        )
    corrected = app / "lib" / "corrected_hides.dart"
    corrected.write_text(source)
    tests = app / "test"
    tests.mkdir(exist_ok=True)
    test = tests / "hidden_extensions_test.dart"
    original = "(2, false, 2)" if candidate else "(99, true, 17)"
    test.write_text(
        "import 'package:flutter_test/flutter_test.dart';\n"
        "import 'package:migration_consumer/corrected_hides.dart' as corrected;\n"
        "import 'package:migration_consumer/hidden_competitors.dart' as original;\n"
        "void main() {\n"
        "  test('extension dispatch through a filtered import', () {\n"
        f"    expect(original.lookup([2], 'text', (n) => n.isEven), {original});\n"
        "    expect(corrected.lookup([2], 'text', (n) => n.isEven), (99, true, 17));\n"
        "    expect(original.explicitLookup([2], 'text', (n) => n.isEven), (99, true, 17));\n"
        "  });\n"
        "}\n"
    )
    run(app, "flutter", "test", "--no-pub", "--reporter", "expanded", str(test))
    corrected.unlink()
    test.unlink()
    print(f"Runtime extension results: original hide list {original}, "
          "compatibility hide list (99, true, 17).")


def verify(app, sources, expected):
    lib = app / "lib"
    lib.mkdir()
    shutil.copyfile(FIXTURES / "analysis_options.yaml", app / "analysis_options.yaml")
    # 10.0.0 has the public barrel only. Keep each legacy expression intact.
    for name, source in sources.items():
        (lib / name).write_text(source.replace(f"'{OPT_IN}'", f"'{PUBLIC}'"))
    resolve(app, "10.0.0")
    before = diagnostics(app)
    for _, severity, _, detail in before:
        if severity == "ERROR":
            raise SystemExit(f"Hosted 10.0.0 baseline: {detail}")
    print(f"Hosted 10.0.0: {len(sources)} original-import fixtures analyzed without errors.")
    check_hidden_extensions(app, candidate=False)

    for name, source in sources.items():
        (lib / name).write_text(source)
    # A YAML single-quoted path can contain apostrophes when doubled.
    path = str(PACKAGE).replace("'", "''")
    resolve(app, f"\n    path: '{path}'")
    output = run(app, "dart", "fix", "--apply")
    check_sources(app, expected)
    print(next((line for line in output.splitlines() if " fixes made " in line), output.strip()))

    baseline_counts = Counter((name, severity, code) for name, severity, code, _ in before)
    manual = {}
    for name, source in sources.items():
        marker = re.match(r"// manual-migration: ([a-z_, ]+) -- ", source)
        manual[name] = set(marker.group(1).split(", ")) if marker else set()
    remaining = 0
    for name, severity, code, detail in diagnostics(app):
        key = (name, severity, code)
        if baseline_counts[key]:
            baseline_counts[key] -= 1
        elif code in manual[name]:
            remaining += 1
        else:
            raise SystemExit(f"Unexpected {code} after migration: {detail}")
    run(app, "dart", "fix", "--apply")
    check_sources(app, expected)
    print(f"Candidate: {len(expected)} exact goldens, {remaining} documented diagnostics, "
          "no source edits on a second pass.")
    check_hidden_extensions(app, candidate=True)


def main():
    sources, expected = fixture_sources()
    print(run(PACKAGE, "dart", "--version").strip(), flush=True)
    run(PACKAGE, "dart", "analyze", "lib/fix_data.yaml")
    output = run(PACKAGE, "dart", "fix", "test_fixes", "--compare-to-golden")
    if f"Passed: {len(expected)}, Failed: 0" not in output:
        raise SystemExit(output)
    print(f"Package goldens: {len(expected)} passed.", flush=True)
    with tempfile.TemporaryDirectory(prefix="flutter_helper_utils_migration_") as scratch:
        verify(Path(scratch), sources, expected)


if __name__ == "__main__":
    main()
