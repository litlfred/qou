#!/usr/bin/env python3
"""Imports inside a truncating ``with open(path, "w")`` (bean qou-oyde).

``open(path, "w")`` truncates the file **when it opens**, before the body of
the ``with`` runs. The corpus's legacy provenance-stamp template put an import
inside that window::

    with open(out_path, "w") as f:                       # truncates here
        from qou_substrate.witness import WitnessBuilder  # can raise
        WitnessBuilder.stamp_staleness_metadata(...)      # can raise
        json.dump(witness, f, indent=2)                  # first byte here

``qou_substrate`` is not on PyPI, so a bare container is the default and that
import is the likely raiser. When it raises, the committed witness is left at
0 bytes and nothing is written back. This fired on main once already:
``computations/qbeta/qbeta-chain-closed-form.witness.json`` went 6018 -> 0
bytes under a producer re-run sweep (commit 36501d7b01, fixed in #7166).

The fix is to build and stamp the payload first and write it with
``qou_substrate.witness.atomic_write_json`` (or ``WitnessBuilder.save()``),
which serializes in memory and replaces the target atomically.

## Ratchet (``--strict``)

Existing sites are recorded in ``truncating-open-import-baseline.json``
(``{relpath: count}``). Any **NEW** file or **GROWN** count fails ``--strict``.
The baseline drains: ``--rebaseline`` shrinks it to the live counts and
refuses to grow it.
"""
from __future__ import annotations

import argparse
import ast
import json
import pathlib
import sys
import tempfile
import warnings

warnings.filterwarnings("ignore", category=SyntaxWarning)

HERE = pathlib.Path(__file__).resolve().parent
COMP = HERE.parent
REPO_ROOT = COMP.parent
DEFAULT_BASELINE = HERE / "truncating-open-import-baseline.json"
SKIP_PARTS = {"__pycache__", "node_modules", ".git"}


def _mode_of(call: ast.Call) -> object:
    """The constant mode string of an ``open`` call, or None if not constant."""
    func = call.func
    # builtin open(path, mode) / io.open(path, mode); Path(...).open(mode)
    method_open = isinstance(func, ast.Attribute) and not (
        isinstance(func.value, ast.Name) and func.value.id in ("io", "builtins", "codecs")
    )
    pos = 0 if method_open else 1
    mode = None
    if len(call.args) > pos and isinstance(call.args[pos], ast.Constant):
        mode = call.args[pos].value
    for kw in call.keywords:
        if kw.arg == "mode" and isinstance(kw.value, ast.Constant):
            mode = kw.value.value
    return mode


def is_truncating_open(node: ast.AST) -> bool:
    if not isinstance(node, ast.Call):
        return False
    func = node.func
    name = func.id if isinstance(func, ast.Name) else (
        func.attr if isinstance(func, ast.Attribute) else None
    )
    if name != "open":
        return False
    mode = _mode_of(node)
    return isinstance(mode, str) and "w" in mode


def find_sites(src: str) -> list[int]:
    """Line numbers of each truncating ``with open`` whose body imports."""
    tree = ast.parse(src)
    sites = []
    for node in ast.walk(tree):
        if not isinstance(node, (ast.With, ast.AsyncWith)):
            continue
        if not any(is_truncating_open(it.context_expr) for it in node.items):
            continue
        if any(
            isinstance(sub, (ast.Import, ast.ImportFrom))
            for stmt in node.body
            for sub in ast.walk(stmt)
        ):
            sites.append(node.lineno)
    return sorted(sites)


def scan(root: pathlib.Path) -> dict[str, list[int]]:
    out: dict[str, list[int]] = {}
    for p in sorted(root.rglob("*.py")):
        if SKIP_PARTS & set(p.parts):
            continue
        try:
            sites = find_sites(p.read_text(encoding="utf-8"))
        except (SyntaxError, UnicodeDecodeError, ValueError):
            continue
        if sites:
            try:
                rel = p.resolve().relative_to(REPO_ROOT).as_posix()
            except ValueError:
                rel = p.as_posix()
            out[rel] = sites
    return out


def check_ratchet(live: dict[str, int], base: dict[str, int]):
    new = [(k, v) for k, v in sorted(live.items()) if k not in base]
    grown = [(k, base[k], v) for k, v in sorted(live.items()) if k in base and v > base[k]]
    drained = [k for k in sorted(base) if live.get(k, 0) < base[k]]
    return new, grown, drained


def _selftest() -> int:
    cases = {
        # (source, expected site count)
        "bad_import": ('with open(p, "w") as f:\n    import json\n    json.dump(x, f)\n', 1),
        "bad_from": ('with open(p, mode="w") as f:\n    from a import b\n    f.write(b)\n', 1),
        "bad_nested": ('with open(p, "w") as f:\n    if x:\n        import y\n', 1),
        "bad_path_open": ('with P(p).open("w") as f:\n    import y\n', 1),
        "bad_wb": ('with open(p, "wb") as f:\n    import y\n', 1),
        "ok_read": ('with open(p) as f:\n    import json\n', 0),
        "ok_append": ('with open(p, "a") as f:\n    import json\n', 0),
        "ok_no_import": ('with open(p, "w") as f:\n    json.dump(x, f)\n', 0),
        "ok_import_before": ('import json\nwith open(p, "w") as f:\n    json.dump(x, f)\n', 0),
    }
    failed = 0
    for name, (src, want) in cases.items():
        got = len(find_sites(src))
        if got != want:
            print(f"  FAIL {name}: got {got}, want {want}")
            failed += 1
    # ratchet arithmetic
    new, grown, drained = check_ratchet({"a": 2, "b": 1, "c": 1}, {"a": 1, "b": 1, "d": 1})
    if [k for k, _ in new] != ["c"] or [k for k, _, _ in grown] != ["a"] or drained != ["d"]:
        print("  FAIL ratchet arithmetic")
        failed += 1
    # end-to-end on a temp tree
    with tempfile.TemporaryDirectory() as td:
        t = pathlib.Path(td)
        (t / "x.py").write_text(cases["bad_import"][0])
        (t / "y.py").write_text(cases["ok_read"][0])
        if len(scan(t)) != 1:
            print("  FAIL scan")
            failed += 1
    total = len(cases) + 2
    print(f"self-test: {total - failed}/{total} passed")
    return 1 if failed else 0


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    ap.add_argument("--strict", "--check", action="store_true", dest="strict",
                    help="fail on any new or grown site vs the baseline")
    ap.add_argument("--baseline", default=str(DEFAULT_BASELINE))
    ap.add_argument("--rebaseline", action="store_true",
                    help="shrink the baseline to the live counts (refuses to grow it)")
    ap.add_argument("--verbose", action="store_true", help="list every site")
    ap.add_argument("--self-test", "--selftest", action="store_true", dest="selftest")
    ap.add_argument("--root", default=str(COMP))
    args = ap.parse_args(argv)
    if args.selftest:
        return _selftest()

    sites = scan(pathlib.Path(args.root))
    live = {k: len(v) for k, v in sites.items()}
    bpath = pathlib.Path(args.baseline)
    base = None
    if bpath.exists():
        raw = json.loads(bpath.read_text(encoding="utf-8"))
        base = dict(raw.get("files", raw))

    if args.rebaseline:
        if base is not None:
            new, grown, _ = check_ratchet(live, base)
            if new or grown:
                print("REFUSING --rebaseline: baselines drain, never grow.", file=sys.stderr)
                for k, v in new:
                    print(f"  NEW:   {k} ({v})", file=sys.stderr)
                for k, a, b in grown:
                    print(f"  GROWN: {k} ({a} -> {b})", file=sys.stderr)
                return 1
        payload = {
            "_comment": (
                "Draining baseline for computations/audits/truncating_open_import_audit.py "
                "(bean qou-oyde). Maps repo-relative path -> count of truncating "
                "with-open(w) blocks that import inside. Counts may only shrink; fix with "
                "qou_substrate.witness.atomic_write_json or WitnessBuilder.save()."
            ),
            "total_files": len(live),
            "total_sites": sum(live.values()),
            "files": dict(sorted(live.items())),
        }
        bpath.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
        print(f"Wrote {bpath} ({len(live)} files, {sum(live.values())} sites).")
        return 0

    print("truncating-open import audit (bean qou-oyde)")
    print(f"  live: {len(live)} file(s), {sum(live.values())} site(s) "
          "(an import inside a with-open(..., 'w') that truncates before the body runs)")
    if args.verbose:
        for k, v in sites.items():
            print(f"    {k}:{','.join(map(str, v))}")
    if base is None:
        print(f"  no baseline at {bpath}")
        return 1 if args.strict else 0
    new, grown, drained = check_ratchet(live, base)
    print(f"  baseline: {len(base)} file(s), {sum(base.values())} site(s); "
          f"drained {len(drained)} file(s)")
    for k, v in new:
        print(f"  NEW     {k}:{','.join(map(str, sites[k]))}")
    for k, a, b in grown:
        print(f"  GROWN   {k} ({a} -> {b})")
    if new or grown:
        print("  Fix at the producer: stamp the payload first, then write it with "
              "qou_substrate.witness.atomic_write_json. Do not widen the baseline.")
        return 1 if args.strict else 0
    if drained:
        print("  (baseline can shrink: run with --rebaseline)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
