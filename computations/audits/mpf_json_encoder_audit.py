#!/usr/bin/env python3
"""Producers that cannot serialize an mpf, and hold one (bean qou-lz8f).

`json.dump` raises `TypeError: Object of type mpf is not JSON serializable`.
The failure is worse than a crash, because the corpus's legacy witness-writing
idiom is

    with open(out_path, "w") as fp:
        json.dump(out, fp, indent=2)

and `open(..., "w")` **truncates the file before json.dump ever runs**. So a
producer in this state does not merely fail to update its witness — every run
destroys it. Measured on `binding_ladder_catalog.py`: 7352 bytes -> 491, dying
at `"B_AME_MeV"` on the first isotope.

The canonical non-destructive writer is `qou_substrate.witness.atomic_write_json`
(and `WitnessBuilder.save()`, which delegates to it): it serializes in memory
first with full `OUTPUT_DPS` formatting (`_precision.fmt`) and atomically
replaces the target via a sibling `.tmp` file.

## Two-tier enforcement (`--strict`)

1. **`PROVEN_RAW_MPF_DUMP` (hard-blocked at ZERO)**: A bare `json.dump` /
   `json.dumps` (no `default=` / `cls=` / `_ser` sanitizer, not inside an
   explicit `except TypeError:` test) whose payload expression is statically
   proven in the same scope to contain a raw `mpmath.mpf` / `mpc` value (from
   `mpf(...)`, `vol_at(...)`, or imported `mpf` constants such as `Q_MP` or
   `AME_B_*`). Fixed on `main` (`binding_ladder_catalog.py`); any new instance
   fails `--strict` immediately.

2. **`CANDIDATE` draining ratchet (`mpf-json-encoder-baseline.json`)**: Static
   candidates that call bare `json.dump*` while importing an `mpf`-serving
   module (`mpmath`, `codata_constants`, `knot_volumes`, `_precision`,
   `q_parameter`, `hecke_core`). Existing historical candidates are recorded in
   `computations/audits/mpf-json-encoder-baseline.json` (`{relpath: count}`);
   any **NEW** candidate file or **GROWN** bare-dump count fails `--strict`.
   The baseline drains monotonically and `--rebaseline` refuses to grow it.
"""
from __future__ import annotations

import argparse
import ast
import json
import pathlib
import sys
import warnings

warnings.filterwarnings("ignore", category=SyntaxWarning)

HERE = pathlib.Path(__file__).resolve().parent
COMP = HERE.parent
REPO_ROOT = COMP.parent
DEFAULT_BASELINE = HERE / "mpf-json-encoder-baseline.json"

#: Modules that serve mpmath.mpf values into a producer's namespace.
MPF_SOURCES = {
    "mpmath",
    "codata_constants",
    "knot_volumes",
    "_precision",
    "q_parameter",
    "hecke_core",
}

#: Known module-level exports that are `mpmath.mpf` at import time.
KNOWN_MPF_CONSTANTS = {
    "Q_MP", "Q_INV_MP", "HA_MP", "HBAR_Q_MP", "HBAR_Q_SQ_MP",
    "E_CROSS_MP", "S_SKEIN_MP", "TWO_Q_MP", "TANH_LN_Q_MP", "LN_Q_MP",
    "VOL_4_1_MP", "VOL_4_1_MPF",
    "M_E_MEV_MP",
    "AME_B_DEUTERON_MEV_VALIDATION",
    "AME_B_TRITIUM_MEV_VALIDATION",
    "AME_B_HE3_MEV_VALIDATION",
    "AME_B_HE4_MEV_VALIDATION",
    "AME_B_LI6_MEV_VALIDATION",
    "AME_B_LI7_MEV_VALIDATION",
}

#: Functions whose return value is an `mpmath.mpf` / `mpc`.
MPF_CTOR_FUNCS = {"mpf", "mpc", "vol_at", "vol_4_1_at", "q_at", "q_muon_at"}

SKIP_DIRS = {
    "_deprecated", "fsh-guts", ".git", ".claude", ".lake",
    "__pycache__", "node_modules",
}

#: Known recursive mpf-to-string sanitizer helpers defined in producers.
SANITIZER_FUNCS = {
    "_ser", "_serialize", "_serialise", "_to_jsonable", "_clean", "_json_safe",
}


def _iter_producers(root: pathlib.Path):
    for p in sorted(root.rglob("*.py")):
        if any(part in SKIP_DIRS for part in p.parts):
            continue
        if p.resolve() == pathlib.Path(__file__).resolve():
            continue
        yield p


def _parents_map(tree: ast.AST) -> dict[ast.AST, ast.AST]:
    parents: dict[ast.AST, ast.AST] = {}
    for parent in ast.walk(tree):
        for child in ast.iter_child_nodes(parent):
            parents[child] = parent
    return parents


def _inside_typeerror_try(node: ast.AST, parents: dict[ast.AST, ast.AST]) -> bool:
    """True when `node` sits inside the body of a `try: ... except TypeError:`
    (intentional test that bare `json.dumps(mpf)` raises TypeError).
    """
    cur: ast.AST | None = node
    while cur is not None:
        parent = parents.get(cur)
        if isinstance(parent, ast.Try) and cur in parent.body:
            for h in parent.handlers:
                if h.type is None:
                    continue
                names = [
                    n.id for n in ast.walk(h.type) if isinstance(n, ast.Name)
                ]
                if "TypeError" in names or "Exception" in names:
                    # Only exempt explicit TypeError guards (not broad main wrappers)
                    if "TypeError" in names:
                        return True
        cur = parent
    return False


def _mpmath_aliases(tree: ast.AST) -> set[str]:
    """Local names bound to the `mpmath` module or `mpmath.mp` context."""
    aliases = {"mp", "mpmath"}
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            for a in node.names:
                if a.name == "mpmath":
                    aliases.add(a.asname or a.name)
        elif isinstance(node, ast.ImportFrom) and node.module == "mpmath":
            for a in node.names:
                if a.name == "mp":
                    aliases.add(a.asname or a.name)
    return aliases


def _comp_vars(generators: list[ast.comprehension], mpf_vars: set[str], mp_aliases: set[str]) -> set[str]:
    """Update `mpf_vars` across comprehension clauses: loop targets shadow outer
    `mpf_vars` unless a single `Name` target iterates directly over an `mpf`
    sequence.
    """
    cur = set(mpf_vars)
    for gen in generators:
        iter_is_mpf = _expr_holds_raw_mpf(gen.iter, cur, mp_aliases)
        targets = {
            t.id for t in ast.walk(gen.target) if isinstance(t, ast.Name)
        }
        if iter_is_mpf and isinstance(gen.target, ast.Name):
            cur |= targets
        else:
            cur -= targets
    return cur


def _expr_holds_raw_mpf(node: ast.AST, mpf_vars: set[str], mp_aliases: set[str]) -> bool:
    """Conservative intra-scope check: True when `node` is or directly embeds
    an unconverted `mpf` value.
    """
    if isinstance(node, ast.Name):
        return node.id in mpf_vars
    if isinstance(node, ast.Call):
        f = node.func
        if isinstance(f, ast.Name):
            if f.id in SANITIZER_FUNCS or f.id in ("str", "float", "int", "bool", "fmt", "repr"):
                return False
            if f.id in MPF_CTOR_FUNCS:
                return True
        elif isinstance(f, ast.Attribute):
            if f.attr in ("nstr",):
                return False
            if (
                f.attr in ("mpf", "mpc", "sqrt", "exp", "log")
                and isinstance(f.value, ast.Name)
                and f.value.id in mp_aliases
            ):
                return True
        return False
    if isinstance(node, ast.BinOp):
        # String formatting `"%.6f" % x` produces str, not mpf.
        if isinstance(node.op, ast.Mod) and isinstance(node.left, ast.Constant) and isinstance(node.left.value, str):
            return False
        return _expr_holds_raw_mpf(node.left, mpf_vars, mp_aliases) or _expr_holds_raw_mpf(node.right, mpf_vars, mp_aliases)
    if isinstance(node, ast.UnaryOp):
        if isinstance(node.op, ast.Not):
            return False
        return _expr_holds_raw_mpf(node.operand, mpf_vars, mp_aliases)
    if isinstance(node, ast.Dict):
        return any(v is not None and _expr_holds_raw_mpf(v, mpf_vars, mp_aliases) for v in node.values)
    if isinstance(node, (ast.List, ast.Tuple)):
        return any(_expr_holds_raw_mpf(elt, mpf_vars, mp_aliases) for elt in node.elts)
    if isinstance(node, (ast.ListComp, ast.SetComp, ast.GeneratorExp)):
        inner = _comp_vars(node.generators, mpf_vars, mp_aliases)
        return _expr_holds_raw_mpf(node.elt, inner, mp_aliases)
    if isinstance(node, ast.DictComp):
        inner = _comp_vars(node.generators, mpf_vars, mp_aliases)
        return _expr_holds_raw_mpf(node.value, inner, mp_aliases)
    return False


def _collect_scope_state(
    stmts: list[ast.stmt],
    inherited_mpf: set[str],
    inherited_sanitized: set[str],
    mp_aliases: set[str],
) -> tuple[set[str], set[str]]:
    """Walk statements in order within one lexical scope to track variables
    bound to raw `mpf` containers vs `_ser(...)`-sanitized containers.
    """
    mpf_vars = set(inherited_mpf)
    sanitized_vars = set(inherited_sanitized)

    def _visit_stmt_list(body: list[ast.stmt]) -> None:
        for stmt in body:
            if isinstance(stmt, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
                # A local `def s(x): ...` shadows any earlier variable `s`.
                mpf_vars.discard(stmt.name)
                sanitized_vars.discard(stmt.name)
                continue
            if isinstance(stmt, ast.ImportFrom):
                for a in stmt.names:
                    local = a.asname or a.name
                    if a.name in KNOWN_MPF_CONSTANTS:
                        mpf_vars.add(local)
                        sanitized_vars.discard(local)
                    else:
                        mpf_vars.discard(local)
                continue
            if isinstance(stmt, ast.Assign) and len(stmt.targets) == 1 and isinstance(stmt.targets[0], ast.Name):
                tgt = stmt.targets[0].id
                val = stmt.value
                if (
                    isinstance(val, ast.Call)
                    and isinstance(val.func, ast.Name)
                    and val.func.id in SANITIZER_FUNCS
                ):
                    sanitized_vars.add(tgt)
                    mpf_vars.discard(tgt)
                elif _expr_holds_raw_mpf(val, mpf_vars, mp_aliases):
                    mpf_vars.add(tgt)
                    sanitized_vars.discard(tgt)
                else:
                    mpf_vars.discard(tgt)
                    sanitized_vars.discard(tgt)
                continue
            # Descend into control-flow blocks in the same lexical scope
            # (`if`, `for`, `while`, `with`, `try`), NOT nested `def`s.
            for attr in ("body", "orelse", "finalbody"):
                sub = getattr(stmt, attr, None)
                if isinstance(sub, list):
                    _visit_stmt_list(sub)
            if isinstance(stmt, ast.Try):
                for h in stmt.handlers:
                    _visit_stmt_list(h.body)

    _visit_stmt_list(stmts)
    return mpf_vars, sanitized_vars


def _iter_direct_calls_in_scope(stmts: list[ast.stmt]):
    """Yield `ast.Call` nodes belonging to `stmts` without crossing into nested
    `def` / `class` scopes.
    """
    for stmt in stmts:
        if isinstance(stmt, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            continue
        for node in ast.walk(stmt):
            if node is stmt:
                continue
            # Do not walk into nested defs inside control blocks; handled separately.
        # Explicit recursive walk that stops at nested FunctionDef/ClassDef:
        stack: list[ast.AST] = [stmt]
        while stack:
            cur = stack.pop()
            if cur is not stmt and isinstance(cur, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
                continue
            if isinstance(cur, ast.Call):
                yield cur
            stack.extend(ast.iter_child_nodes(cur))


def _analyse_source(src: str):
    """Return `(bare_dump_lines, mpf_import_names, proven_raw_mpf_lines)` or
    `None` if `src` is unparseable.
    """
    try:
        tree = ast.parse(src)
    except SyntaxError:
        return None

    mpf_names: set[str] = set()
    for node in ast.walk(tree):
        if isinstance(node, ast.ImportFrom) and node.module:
            head = node.module.split(".")[0]
            if head in MPF_SOURCES:
                mpf_names.add(node.module)
        elif isinstance(node, ast.Import):
            for a in node.names:
                if a.name.split(".")[0] in MPF_SOURCES:
                    mpf_names.add(a.name)

    parents = _parents_map(tree)
    mp_aliases = _mpmath_aliases(tree)
    bare_set: set[int] = set()
    proven_set: set[int] = set()

    def _scan_scope(stmts: list[ast.stmt], inh_mpf: set[str], inh_san: set[str]) -> None:
        mpf_vars, sanitized_vars = _collect_scope_state(stmts, inh_mpf, inh_san, mp_aliases)
        for node in _iter_direct_calls_in_scope(stmts):
            f = node.func
            if not isinstance(f, ast.Attribute) or f.attr not in ("dump", "dumps"):
                continue
            if not (isinstance(f.value, ast.Name) and f.value.id.endswith("json")):
                continue
            if any(kw.arg in ("default", "cls") for kw in node.keywords):
                continue
            if _inside_typeerror_try(node, parents):
                continue
            if node.args:
                arg0 = node.args[0]
                # Direct sanitizer call: `json.dump(_ser(out), fp)`
                if (
                    isinstance(arg0, ast.Call)
                    and isinstance(arg0.func, ast.Name)
                    and arg0.func.id in SANITIZER_FUNCS
                ):
                    continue
                # Pre-sanitized variable: `witness = _serialise(witness); json.dump(witness, fp)`
                if isinstance(arg0, ast.Name) and arg0.id in sanitized_vars:
                    continue
                if _expr_holds_raw_mpf(arg0, mpf_vars, mp_aliases):
                    proven_set.add(node.lineno)
            bare_set.add(node.lineno)

        # Recurse into nested function scopes, inheriting module-level mpf imports.
        stack: list[ast.AST] = list(stmts)
        while stack:
            cur = stack.pop()
            if isinstance(cur, (ast.FunctionDef, ast.AsyncFunctionDef)):
                arg_names = {a.arg for a in cur.args.args + cur.args.kwonlyargs}
                _scan_scope(cur.body, mpf_vars - arg_names, set())
                continue
            if isinstance(cur, ast.ClassDef):
                _scan_scope(cur.body, mpf_vars, set())
                continue
            stack.extend(ast.iter_child_nodes(cur))

    _scan_scope(tree.body, set(), set())
    return sorted(bare_set), mpf_names, sorted(proven_set)


def _analyse(path: pathlib.Path):
    return _analyse_source(path.read_text(encoding="utf-8", errors="replace"))


def _check_ratchet(
    live_counts: dict[str, int],
    baseline_counts: dict[str, int],
) -> tuple[list[tuple[str, int]], list[tuple[str, int, int]], int]:
    """Compare `live_counts` against `baseline_counts`.

    Returns `(new_files, grown_files, drained_files_count)`.
    """
    new_files: list[tuple[str, int]] = []
    grown_files: list[tuple[str, int, int]] = []
    for rel, cnt in sorted(live_counts.items()):
        if rel not in baseline_counts:
            new_files.append((rel, cnt))
        elif cnt > baseline_counts[rel]:
            grown_files.append((rel, baseline_counts[rel], cnt))
    drained = sum(
        1 for rel, base_cnt in baseline_counts.items()
        if live_counts.get(rel, 0) < base_cnt
    )
    return new_files, grown_files, drained


def _selftest() -> int:
    """Fast self-test (bean qou-lz8f)."""
    # 1. Bare dump with mpmath import -> candidate.
    b1, m1, p1 = _analyse_source("import json, mpmath\njson.dump(obj, fp)\n")
    assert b1 == [2] and "mpmath" in m1 and p1 == [], (b1, m1, p1)

    # 2. `default=` or `cls=` -> exempted.
    b2, m2, p2 = _analyse_source(
        "import json, mpmath\n"
        "json.dumps(obj, default=str)\n"
        "json.dump(obj, fp, cls=MyEnc)\n"
    )
    assert b2 == [] and p2 == [], (b2, m2, p2)

    # 3. Direct `_ser(obj)` AND pre-sanitized variable `w = _serialise(w)` -> exempted.
    b3, _, p3 = _analyse_source(
        "import json, mpmath\n"
        "def _ser(x):\n    return str(x)\n"
        "json.dumps(_ser(obj), indent=2)\n"
        "w = _serialise(raw)\n"
        "json.dump(w, fp)\n"
    )
    assert b3 == [] and p3 == [], (b3, p3)

    # 4. Non-sanitizer local function `build_witness()` MUST NOT be exempted
    #    (regression test for the former `defined_funcs` loophole).
    b4, m4, _ = _analyse_source(
        "import json, mpmath\n"
        "def build_witness():\n    return {'x': 1}\n"
        "json.dump(build_witness(), fp)\n"
    )
    assert b4 == [4] and "mpmath" in m4, (b4, m4)

    # 5. Intentional `try: json.dumps(...) except TypeError:` test -> exempted.
    b5, _, p5 = _analyse_source(
        "import json\nfrom mpmath import mpf\n"
        "x = mpf('0.5')\n"
        "try:\n    json.dumps({'v': x})\nexcept TypeError:\n    pass\n"
    )
    assert b5 == [] and p5 == [], (b5, p5)

    # 6. `PROVEN_RAW_MPF_DUMP` catches raw `Q_MP` / `mp.mpf(...)` reaching bare dump.
    b6, m6, p6 = _analyse_source(
        "import json\nimport mpmath as mp\nfrom q_parameter import Q_MP\n"
        "out = {'q': Q_MP, 'y': mp.mpf('1.5')}\n"
        "json.dump(out, fp)\n"
    )
    assert b6 == [5] and p6 == [5] and "q_parameter" in m6, (b6, m6, p6)

    # 7. Shadowed variable (`def s` after `s = mp.mpf(0)` inside another def) does NOT false-fire.
    b7, _, p7 = _analyse_source(
        "import json\nimport mpmath as mp\n"
        "def helper():\n    s = mp.mpf(0)\n    return s\n"
        "def s(x):\n    return mp.nstr(x, 10)\n"
        "out = {'k': 1}\n"
        "json.dumps(out)\n"
    )
    assert b7 == [9] and p7 == [], (b7, p7)

    # 8. Ratchet check: pass at/below baseline, fail on new file or grown site count.
    base = {"computations/a.py": 2, "computations/b.py": 1}
    assert _check_ratchet({"computations/a.py": 1}, base) == ([], [], 2)
    nf, gf, _ = _check_ratchet({"computations/a.py": 3, "computations/c.py": 1}, base)
    assert nf == [("computations/c.py", 1)] and gf == [("computations/a.py", 2, 3)]

    # 9. Comprehension loop targets shadow outer mpf_vars (do not false-fire on `d` / `r`).
    b9, _, p9 = _analyse_source(
        "import json\nimport mpmath as mp\n"
        "d = mp.mpf('1.25')\n"
        "out = {'checks': [{'detail': d} for d in ['ok']]}\n"
        "json.dump(out, fp)\n"
    )
    assert b9 == [5] and p9 == [], (b9, p9)

    # 10. `math.exp` / `math.log` return Python floats, NOT mpmath.mpf.
    b10, _, p10 = _analyse_source(
        "import json, math\nimport mpmath as mp\n"
        "f = math.exp(1.0)\n"
        "out = {'factor': f}\n"
        "json.dumps(out)\n"
    )
    assert b10 == [5] and p10 == [], (b10, p10)

    print("self-test: ok (10/10 checks passed)")
    return 0


def _rel_key(path: pathlib.Path, root: pathlib.Path) -> str:
    try:
        return path.resolve().relative_to(REPO_ROOT).as_posix()
    except ValueError:
        try:
            return path.relative_to(root.parent).as_posix()
        except ValueError:
            return path.as_posix()


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    ap.add_argument(
        "--strict",
        "--check",
        action="store_true",
        dest="strict",
        help="block on PROVEN_RAW_MPF_DUMP > 0 or any new/grown candidate vs baseline",
    )
    ap.add_argument(
        "--baseline",
        default=str(DEFAULT_BASELINE),
        help="path to draining candidate baseline JSON",
    )
    ap.add_argument(
        "--rebaseline",
        action="store_true",
        help="shrink baseline to live candidate counts (refuses to grow)",
    )
    ap.add_argument(
        "--verbose",
        action="store_true",
        help="list every baselined candidate file",
    )
    ap.add_argument(
        "--self-test",
        "--selftest",
        action="store_true",
        dest="selftest",
        help="run fast unit self-test and exit",
    )
    ap.add_argument("--root", default=str(COMP))
    args = ap.parse_args(argv)
    if args.selftest:
        return _selftest()

    root = pathlib.Path(args.root)
    hits: list[tuple[str, list[int], list[str]]] = []
    proven_hits: list[tuple[str, list[int]]] = []
    scanned = 0
    for p in _iter_producers(root):
        res = _analyse(p)
        if res is None:
            continue
        scanned += 1
        bare, mpf_names, proven = res
        rel = _rel_key(p, root)
        if proven and mpf_names:
            proven_hits.append((rel, proven))
        if bare and mpf_names:
            hits.append((rel, bare, sorted(mpf_names)))

    live_counts = {rel: len(bare) for rel, bare, _ in hits}
    baseline_path = pathlib.Path(args.baseline)
    baseline_counts: dict[str, int] | None = None
    if baseline_path.exists():
        raw_base = json.loads(baseline_path.read_text(encoding="utf-8"))
        baseline_counts = dict(raw_base.get("files", raw_base))

    if args.rebaseline:
        if baseline_counts is not None:
            new_f, grown_f, _ = _check_ratchet(live_counts, baseline_counts)
            if new_f or grown_f:
                print(
                    "REFUSING --rebaseline: baselines drain, never grow.",
                    file=sys.stderr,
                )
                for rel, cnt in new_f:
                    print(f"  NEW:   {rel} ({cnt} site(s))", file=sys.stderr)
                for rel, old_c, new_c in grown_f:
                    print(f"  GROWN: {rel} ({old_c} -> {new_c})", file=sys.stderr)
                return 1
        payload = {
            "_comment": (
                "Draining baseline for computations/audits/mpf_json_encoder_audit.py "
                "(bean qou-lz8f). Maps repo-relative path -> max bare json.dump/dumps "
                "site count. Counts may only shrink; fix new producers with "
                "qou_substrate.witness.atomic_write_json or WitnessBuilder.save()."
            ),
            "total_files": len(live_counts),
            "total_sites": sum(live_counts.values()),
            "files": dict(sorted(live_counts.items())),
        }
        baseline_path.write_text(
            json.dumps(payload, indent=2, sort_keys=False) + "\n",
            encoding="utf-8",
        )
        print(
            f"Wrote {baseline_path} ({len(live_counts)} files, "
            f"{sum(live_counts.values())} sites)."
        )
        return 0

    print("mpf-vs-json-encoder audit")
    print(f"  scanned {scanned} python files under {root}")
    print(
        f"  PROVEN_RAW_MPF_DUMP (blocking at 0): {len(proven_hits)} file(s)"
    )
    for rel, plines in proven_hits:
        print(f"    DEFECT  {rel}:{','.join(str(x) for x in plines)}")

    print(
        f"  static candidates: {len(hits)} file(s), {sum(live_counts.values())} site(s)"
        " (bare json.dump* AND an mpf-serving import)"
    )

    if args.verbose:
        for rel, bare, mods in hits:
            lines = ",".join(str(x) for x in bare)
            print(f"    {rel}:{lines}  (via {', '.join(mods)})")

    if baseline_counts is None:
        if args.strict:
            print(
                f"  MISSING BASELINE: {baseline_path} (required for --strict).",
                file=sys.stderr,
            )
            return 1
        return 0

    new_files, grown_files, drained = _check_ratchet(live_counts, baseline_counts)
    print(
        f"  ratchet vs {baseline_path.name}: "
        f"{len(new_files)} NEW, {len(grown_files)} GROWN, {drained} drained "
        f"(baseline {len(baseline_counts)} files / {sum(baseline_counts.values())} sites)"
    )
    for rel, cnt in new_files:
        print(f"    NEW CANDIDATE:   {rel} ({cnt} bare json.dump* site(s))")
    for rel, old_c, new_c in grown_files:
        print(f"    GROWN CANDIDATE: {rel} ({old_c} -> {new_c} bare json.dump* site(s))")

    if args.strict and (proven_hits or new_files or grown_files):
        print(
            "\n  Fix at the producer: write witnesses via "
            "`qou_substrate.witness.atomic_write_json(out_path, payload)` or "
            "`WitnessBuilder.save()` (never `open(out_path, 'w')` + bare `json.dump`)."
        )
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
