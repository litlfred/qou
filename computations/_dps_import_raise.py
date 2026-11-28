# polynomial_q_not_applicable: source-hygiene helper, no q-dependence.
"""Which module-scope import statements raise `mp.dps` as a side effect.

Shared by the three position/producer precision audits
(`mpf_import_time_dps_audit.py`, `module_const_precision_audit.py`,
`never_raises_dps_audit.py`). `mp.dps` is global state: a producer that runs
`import binding_ceiling_q0_probe as bc`, where that module does
`mp.mp.dps = max(mp.mp.dps, 40)` at module scope, computes at 40 from that
line on. Measured 2026-11-28 by execution (15 before the import, 40 after) for
`probes/strand_end_merge_ceiling/strand_end_merge_ceiling_probe.py` and
`probes/bond_rules_length_bound/*.py`, which the three audits had flagged as
computing at mpmath's default 15.

Static and conservative. It resolves:

  * `import X` / `from X import ...` (absolute) against the importing file's
    directory, `computations/`, `computations/substrate/`, and every directory
    the file adds with a module-scope `sys.path.insert(_, <path>)` /
    `sys.path.append(<path>)` whose argument is a `Path(__file__)`-rooted
    expression (`HERE / "x"`, `HERE.parent / "x"`, `ROOT / "computations"`,
    optionally wrapped in `str(...)`);
  * `importlib.util.spec_from_file_location(name, <path>)` at module scope,
    with the same kind of path expression.

An imported module counts when its OWN module-scope code raises the global
precision (a `set_compute_dps()` call, or an `X.dps = ...` / `X.prec = ...`
assignment; a `with workdps(...)` block restores dps on exit and does not
count), or when it imports, by the same rules, a module that does
(depth-limited). Anything it cannot resolve is treated as not raising, so it
under-reports rather than over-reports.
"""

from __future__ import annotations

import ast
from pathlib import Path

HERE = Path(__file__).resolve().parent
_MAX_DEPTH = 3


def _module_stmts(body: list) -> list:
    """Statements that run unconditionally at import, in source order.

    Descends into `try:` bodies / `finally:` and `with` blocks, which run on
    import. Does NOT descend into `if` (a branch may not run: substrate
    `q_parameter` raises dps only on its muon-anchor branch, measured dps 15
    after import on the default anchor), `except` / `else`, loops, or
    def/class bodies. Conservative: it can only miss a raise.
    """
    out: list = []
    for n in body:
        out.append(n)
        if isinstance(n, ast.Try):
            out.extend(_module_stmts(n.body))
            out.extend(_module_stmts(n.finalbody))
        elif isinstance(n, ast.With):
            out.extend(_module_stmts(n.body))
    return out


def stmt_raises_locally(stmt: ast.stmt) -> bool:
    """Does this single statement raise the GLOBAL working precision?

    Only a `set_compute_dps()` call or an `X.dps = ...` / `X.prec = ...`
    assignment. A `with mp.workdps(...)` block restores dps when it exits, so
    it raises nothing for the importer and does not count here.
    """
    if isinstance(stmt, ast.Expr) and isinstance(stmt.value, ast.Call):
        f = stmt.value.func
        nm = f.attr if isinstance(f, ast.Attribute) else getattr(f, "id", "")
        if nm == "set_compute_dps":
            return True
    if isinstance(stmt, ast.Assign):
        for t in stmt.targets:
            if isinstance(t, ast.Attribute) and t.attr in {"dps", "prec"}:
                return True
    return False


def _eval_path(node: ast.AST, env: dict[str, Path], file: Path) -> Path | None:
    """Evaluate a small, Path(__file__)-rooted expression; None if unknown."""
    if isinstance(node, ast.Call):
        f = node.func
        if isinstance(f, ast.Name) and f.id == "str" and len(node.args) == 1:
            return _eval_path(node.args[0], env, file)
        if isinstance(f, ast.Name) and f.id == "Path" and len(node.args) == 1:
            a = node.args[0]
            if isinstance(a, ast.Name) and a.id == "__file__":
                return file
            return _eval_path(a, env, file)
        if isinstance(f, ast.Attribute) and f.attr in {"resolve", "absolute"} and not node.args:
            return _eval_path(f.value, env, file)
        return None
    if isinstance(node, ast.Name):
        return env.get(node.id)
    if isinstance(node, ast.Attribute) and node.attr == "parent":
        base = _eval_path(node.value, env, file)
        return base.parent if base is not None else None
    if (isinstance(node, ast.Subscript) and isinstance(node.value, ast.Attribute)
            and node.value.attr == "parents"):
        base = _eval_path(node.value.value, env, file)
        idx = node.slice
        if base is not None and isinstance(idx, ast.Constant) and isinstance(idx.value, int):
            try:
                return base.parents[idx.value]
            except IndexError:
                return None
        return None
    if isinstance(node, ast.BinOp) and isinstance(node.op, ast.Div):
        base = _eval_path(node.left, env, file)
        r = node.right
        if base is not None and isinstance(r, ast.Constant) and isinstance(r.value, str):
            return base / r.value
        return None
    return None


def _is_call_to(node: ast.AST, dotted: str) -> bool:
    if not isinstance(node, ast.Call):
        return False
    parts = dotted.split(".")
    f = node.func
    for p in reversed(parts):
        if isinstance(f, ast.Attribute) and f.attr == p:
            f = f.value
        elif isinstance(f, ast.Name) and f.id == p and p == parts[0]:
            return True
        else:
            return False
    return False


class _Resolver:
    """Walk one file's module scope in order, tracking search roots."""

    def __init__(self, path: Path, tree: ast.Module):
        self.path = path.resolve()
        self.env: dict[str, Path] = {}
        self.roots: list[Path] = [self.path.parent, HERE, HERE / "substrate"]
        self.tree = tree
        self.pending_specs: list[Path] = []

    def observe(self, stmt: ast.stmt) -> None:
        """Update path bindings / sys.path roots from one module statement."""
        if isinstance(stmt, ast.Assign) and len(stmt.targets) == 1 \
                and isinstance(stmt.targets[0], ast.Name):
            p = _eval_path(stmt.value, self.env, self.path)
            if p is not None:
                self.env[stmt.targets[0].id] = p
        if isinstance(stmt, ast.Expr) and isinstance(stmt.value, ast.Call):
            c = stmt.value
            arg = None
            if _is_call_to(c, "sys.path.insert") and len(c.args) == 2:
                arg = c.args[1]
            elif _is_call_to(c, "sys.path.append") and len(c.args) == 1:
                arg = c.args[0]
            if arg is not None:
                p = _eval_path(arg, self.env, self.path)
                if p is not None:
                    self.roots.insert(0, p)

    def imported_files(self, stmt: ast.stmt) -> list[tuple[str, Path]]:
        names: list[str] = []
        if isinstance(stmt, ast.Import):
            names = [a.name for a in stmt.names]
        elif isinstance(stmt, ast.ImportFrom) and stmt.module and stmt.level == 0:
            names = [stmt.module]
        out: list[tuple[str, Path]] = []
        for name in names:
            rel = Path(name.replace(".", "/") + ".py")
            for r in self.roots:
                cand = r / rel
                if cand.is_file():
                    out.append((name, cand))
                    break
        # importlib: `spec = importlib.util.spec_from_file_location(name, <path>)`
        # records the file; the module's code runs at `<...>.exec_module(...)`,
        # so that is the line credited.
        if isinstance(stmt, ast.Assign):
            for node in ast.walk(stmt.value):
                if isinstance(node, ast.Call) and isinstance(node.func, ast.Attribute) \
                        and node.func.attr == "spec_from_file_location" and len(node.args) >= 2:
                    p = _eval_path(node.args[1], self.env, self.path)
                    if p is not None and p.is_file():
                        self.pending_specs.append(p)
        if isinstance(stmt, ast.Expr) and isinstance(stmt.value, ast.Call) \
                and isinstance(stmt.value.func, ast.Attribute) \
                and stmt.value.func.attr == "exec_module":
            out.extend((p.stem, p) for p in self.pending_specs)
            self.pending_specs = []
        return out


def _file_raises(path: Path, depth: int, seen: set[Path]) -> bool:
    path = path.resolve()
    if path in seen or depth > _MAX_DEPTH:
        return False
    seen.add(path)
    try:
        tree = ast.parse(path.read_text(encoding="utf-8"))
    except (SyntaxError, OSError, ValueError):
        return False
    res = _Resolver(path, tree)
    for st in _module_stmts(tree.body):
        if stmt_raises_locally(st):
            return True
        res.observe(st)
        for _, f in res.imported_files(st):
            if _file_raises(f, depth + 1, seen):
                return True
    return False


def import_raise_lines(path: Path, tree: ast.Module) -> dict[int, str]:
    """{lineno: imported module} for each module-scope statement of `path`
    that imports (one or more hops) a module raising dps at its module scope."""
    res = _Resolver(path, tree)
    out: dict[int, str] = {}
    for st in _module_stmts(tree.body):
        res.observe(st)
        for name, f in res.imported_files(st):
            if f.resolve() == res.path:
                continue
            if _file_raises(f, 1, {res.path}):
                out.setdefault(st.lineno, name)
    return out


def self_test(tmp: Path) -> list[tuple[str, bool]]:
    """Build a small tree under `tmp` and check the resolver against it."""
    (tmp / "lib").mkdir(parents=True, exist_ok=True)
    (tmp / "lib" / "raiser.py").write_text("import mpmath as mp\nmp.mp.dps = max(mp.mp.dps, 40)\n")
    (tmp / "lib" / "quiet.py").write_text("import mpmath as mp\nX = 1\n")
    (tmp / "lib" / "relay.py").write_text(
        "import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
        "sys.path.insert(0, str(HERE))\nimport raiser\n")
    (tmp / "p").mkdir(exist_ok=True)
    (tmp / "lib" / "mainonly.py").write_text(
        "import mpmath as mp\nif __name__ == '__main__':\n    mp.mp.dps = 50\n")
    (tmp / "lib" / "branchy.py").write_text(
        "import mpmath as mp\nimport os\nif os.environ.get('NOPE_X'):\n    mp.mp.dps = 50\n")
    (tmp / "lib" / "scoped.py").write_text(
        "import mpmath as mp\nwith mp.workdps(60):\n    X = mp.mpf(1)\n")
    cases = {
        "a module that only uses `with workdps` raises nothing globally":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport scoped\n", False),
        "a raise inside the imported module's __main__ block does not count":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport mainonly\n", False),
        "sys.path.insert(HERE.parent / dir) then import a raiser":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport raiser as bc\n", True),
        "import a module that raises nothing":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport quiet\n", False),
        "unresolvable import (no sys.path entry)":
            ("import raiser\n", False),
        "two hops through a relay":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport relay\n", True),
        "importlib spec_from_file_location of a raiser":
            ("import importlib.util\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "spec = importlib.util.spec_from_file_location('r', HERE.parent / 'lib' / 'raiser.py')\n"
             "m = importlib.util.module_from_spec(spec)\nspec.loader.exec_module(m)\n", True),
        "importlib spec created but never executed":
            ("import importlib.util\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "spec = importlib.util.spec_from_file_location('r', HERE.parent / 'lib' / 'raiser.py')\n", False),
        "a raise only inside an `if` branch of the imported module does not count":
            ("import sys\nfrom pathlib import Path\nHERE = Path(__file__).resolve().parent\n"
             "sys.path.insert(0, str(HERE.parent / 'lib'))\nimport branchy\n", False),
    }
    out = []
    for i, (label, (src, want)) in enumerate(cases.items()):
        f = tmp / "p" / f"case{i}.py"
        f.write_text(src)
        got = bool(import_raise_lines(f, ast.parse(src)))
        out.append((f"{label}  (want {want}, got {got})", got == want))
    return out
