"""Source of the MathlibContrib package pinned by the paper lakefile (epic qou-tcvs).

Modules that moved from qou to MathlibContrib in litlfred/mathlib4 leave a one-line import
shim behind, so a scan of `folio/**/*.lean` no longer sees their declarations. Static audits
that resolve a content block's `lean.ref` (result-completeness, proved-result-axiom) read
this package's source as well, at the revision qou pins.

`modules(root)` -> {module name: path}. It looks, in order, at
  $MATHLIB_CONTRIB_SRC                                (a directory holding MathlibContrib.lean)
  .lake/packages/mathlibContrib/MathlibContrib         (Lake's checkout, when its rev is the pin)
  .lake/packages/mathlib-contrib-direct/src/MathlibContrib (scripts/lean-mathlib-contrib-direct.sh)
  .lake/packages/mathlib-contrib-src/MathlibContrib    (fetched here: sparse, depth 1, the pin)
and returns {} with a warning on stderr when none is available, so a crossing it causes is
visible rather than silent.
"""
from __future__ import annotations

import os
import subprocess
import sys
import tomllib
from pathlib import Path

LAKEFILE = "folio/quantum-observable-universe/lean/lakefile.toml"


def pin(root: Path) -> tuple[str, str] | None:
    """(git url, rev) of the mathlibContrib requirement, or None."""
    try:
        reqs = tomllib.loads((root / LAKEFILE).read_text()).get("require", [])
    except (OSError, tomllib.TOMLDecodeError):
        return None
    for r in reqs:
        if r.get("name") == "mathlibContrib":
            return r.get("git"), r.get("rev")
    return None


def _git_rev(d: Path) -> str | None:
    r = subprocess.run(["git", "-C", str(d), "rev-parse", "HEAD"], capture_output=True, text=True)
    return r.stdout.strip() if r.returncode == 0 else None


def source_dir(root: Path) -> Path | None:
    env = os.environ.get("MATHLIB_CONTRIB_SRC")
    if env and (Path(env) / "MathlibContrib.lean").exists():
        return Path(env)
    p = pin(root)
    if not p:
        return None
    url, rev = p
    pk = root / ".lake/packages"
    lake = pk / "mathlibContrib"
    if (lake / "MathlibContrib/MathlibContrib.lean").exists() and _git_rev(lake) == rev:
        return lake / "MathlibContrib"
    direct = pk / "mathlib-contrib-direct"
    if (direct / "built-rev").exists() and (direct / "built-rev").read_text().strip() == rev:
        return direct / "src/MathlibContrib"
    src = pk / "mathlib-contrib-src"
    if (src / "MathlibContrib/MathlibContrib.lean").exists() and _git_rev(src) == rev:
        return src / "MathlibContrib"
    try:
        src.mkdir(parents=True, exist_ok=True)
        run = lambda *a: subprocess.run(["git", "-C", str(src), *a], check=True,
                                        capture_output=True, text=True, timeout=600)
        if not (src / ".git").exists():
            run("init", "-q")
            run("remote", "add", "origin", url)
            run("sparse-checkout", "set", "MathlibContrib")
        run("fetch", "-q", "--depth=1", "--filter=blob:none", "origin", rev)
        run("checkout", "-q", "FETCH_HEAD")
    except (subprocess.SubprocessError, OSError) as e:
        print(f"mathlib_contrib_src: cannot fetch MathlibContrib {rev[:12]}: {e}", file=sys.stderr)
        return None
    return src / "MathlibContrib"


def modules(root: Path) -> dict[str, Path]:
    d = source_dir(root)
    if d is None:
        print("mathlib_contrib_src: MathlibContrib source unavailable; declarations that moved "
              "there will read as unresolved", file=sys.stderr)
        return {}
    files = [d / "MathlibContrib.lean", *sorted((d / "MathlibContrib").rglob("*.lean"))]
    return {".".join(f.relative_to(d).with_suffix("").parts): f for f in files if f.exists()}
