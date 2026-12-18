#!/usr/bin/env python3
"""lean-build-coverage — is every tracked `.lean` file in a Lake library, and what builds them all?

Two questions, answered from the lakefiles and `git ls-files`, with no Lean
toolchain:

1. **Coverage.** Every tracked `.lean` file under `folio/` and `docs/audits/`
   must belong to some `[[lean_lib]]` of the workspace: a module of a paper
   package (`folio/<paper>/lean/`, matched against that package's `globs`), or
   a content-block sibling compiled through a generated shadow library
   (`scripts/gen-lean-blocks-shadow.py --list`). A file in no library is
   compiled by no `lake build`, whatever targets are named, so a break in it is
   invisible. Exit 1 when any is found.

   Files elsewhere (`computations/`, `crates/`, `scripts/`, `fsh-guts/`) are
   probes, generated witnesses, templates or the recycle bin. They are counted
   and listed with `--list-outside`, never required.

2. **Targets.** `--targets` prints every library of the workspace, in the
   order the lakefiles declare them, for

       lake build $(python3 scripts/lean-build-coverage.py --targets)

   which is the only command that builds every library. Naming only the four
   paper roots (`lake build QOU UGB Leitner2005 FothLeitner2003`) skips the
   seven community libraries of the `qou` package wherever `QOU` does not
   import them (635 modules, measured 2026-12-14) and every content-block
   library, because Lake builds a glob library only when it is named.

Glob semantics are Lake's: `X` is the module itself, `X.*` its submodules
only, `X.+` the module and its submodules. So a library declared with
`globs = ["X.*"]` does not build its own root `X.lean` (found 2026-12-14 for
`Leitner2005` and `FothLeitner2003`).

    python3 scripts/lean-build-coverage.py            # summary; exit 1 if any file is uncovered
    python3 scripts/lean-build-coverage.py --list     # + every uncovered file
    python3 scripts/lean-build-coverage.py --targets  # library names, one line, space-separated
"""
from __future__ import annotations

import argparse
import collections
import importlib.util
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REQUIRED_PREFIXES = ("folio/", "docs/audits/")


def load_shadow():
    spec = importlib.util.spec_from_file_location("gen_lean_blocks_shadow", ROOT / "scripts" / "gen-lean-blocks-shadow.py")
    mod = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = mod  # dataclasses look their module up here
    spec.loader.exec_module(mod)
    return mod


def packages() -> list[tuple[str, dict]]:
    """(package dir relative to ROOT, parsed lakefile): the root, then each local `[[require]]`, transitively."""
    out: list[tuple[str, dict]] = []
    seen: set[Path] = set()
    todo = [ROOT]
    while todo:
        d = todo.pop(0).resolve()
        if d in seen or not (d / "lakefile.toml").is_file():
            continue
        seen.add(d)
        t = tomllib.loads((d / "lakefile.toml").read_text())
        out.append((str(d.relative_to(ROOT)) if d != ROOT else ".", t))
        todo += [d / r["path"] for r in t.get("require", []) if "path" in r]
    return out


def glob_match(mod: str, globs: list[str]) -> bool:
    for g in globs:
        if g.endswith(".+"):
            if mod == g[:-2] or mod.startswith(g[:-2] + "."):
                return True
        elif g.endswith(".*"):
            if mod.startswith(g[:-2] + "."):
                return True
        elif mod == g:
            return True
    return False


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--list", action="store_true", help="list every uncovered file")
    ap.add_argument("--list-outside", action="store_true", help="list the files outside the required trees")
    ap.add_argument("--targets", action="store_true", help="print every workspace library, for `lake build`")
    a = ap.parse_args()

    pkgs = packages()
    if a.targets:
        print(" ".join(lib["name"] for _, t in pkgs for lib in t.get("lean_lib", [])))
        return 0

    shadow = load_shadow()
    sibling_lib = {str(src.relative_to(ROOT)): lib.name for lib in shadow.build_libs() for src in lib.sources.values()}
    # Package libraries compiled from the package's own tree (srcDir inside it, not a shadow).
    own = [(d, lib) for d, t in pkgs for lib in t.get("lean_lib", []) if "shadow" not in lib.get("srcDir", ".")]

    files = subprocess.run(["git", "ls-files", "-z", "*.lean"], cwd=ROOT, capture_output=True, check=True).stdout.decode().split("\0")
    by_lib: collections.Counter[str] = collections.Counter()
    uncovered: list[str] = []
    outside: list[str] = []
    for f in filter(None, files):
        if f in sibling_lib:
            by_lib[sibling_lib[f]] += 1
            continue
        hit = None
        for d, lib in own:
            base = "" if d == "." else d + "/"
            src = base + (lib.get("srcDir", ".").strip("./") + "/" if lib.get("srcDir", ".") not in (".", "./") else "")
            if f.startswith(src):
                mod = f[len(src):-len(".lean")].replace("/", ".")
                if glob_match(mod, lib.get("globs", [lib["name"]])):
                    hit = lib["name"]
                    break
        if hit:
            by_lib[hit] += 1
        elif f.startswith(REQUIRED_PREFIXES):
            uncovered.append(f)
        else:
            outside.append(f)

    total = sum(by_lib.values())
    print(f"lean-build-coverage: {total} files in {len(by_lib)} libraries; {len(uncovered)} uncovered; {len(outside)} outside {', '.join(REQUIRED_PREFIXES)} (not required)")
    for name, n in by_lib.most_common():
        print(f"  {n:6d}  {name}")
    if uncovered:
        print(f"✗ {len(uncovered)} tracked .lean file(s) belong to no Lake library, so no `lake build` compiles them:")
        for f in uncovered if a.list else uncovered[:20]:
            print(f"    {f}")
        if not a.list and len(uncovered) > 20:
            print(f"    … {len(uncovered) - 20} more (--list)")
    if a.list_outside:
        for f in outside:
            print(f"  outside: {f}")
    return 1 if uncovered else 0


if __name__ == "__main__":
    sys.exit(main())
