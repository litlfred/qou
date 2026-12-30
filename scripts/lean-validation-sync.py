#!/usr/bin/env python3
"""lean-validation-sync — set a block's `lean.validation` from a real Lean check.

WHY. A block's `lean: { ref, validation }` field is written by hand when the
block is made, and almost always as `"not_checked"`. No tool ever wrote it
back: the only code that computes a status from the Lean
(`folio-assistant-sci/pipeline/lean-status-overlay.ts`) does so in memory at
PDF build time, by grepping the `.lean` for `sorry`, and never saves it. So the
field stays `not_checked` for good (1,102 of 1,306 blocks with a validation
value on 2026-12-07, bean qou-fjpw (a); 1,158 across the 5 split MEQOU papers
on 2026-12-30, bean qou-c69j). This script is the missing write-back, and it
checks with Lean, not with a grep.

WHAT IT CHECKS. For each block whose validation is `not_checked` across the
five split MEQOU papers (`folio/meqou-*`, #21664) — or `--paper P` /
`--all-papers`:

  1. Map its `lean.ref` to the module that declares it
     (`scripts/lean-decl-modules.py --include-contrib`, including declarations
     upstreamed to `MathlibContrib` in `litlfred/mathlib4` behind one-line
     import shims under epic `qou-tcvs`). A ref may name a declaration or a
     module.
  2. For a local library module (`LOCAL_LIBS`), use a built `.olean` only when
     it was built from THIS checkout's source: the module's `.olean.srcsha`
     must equal the sha256 of the `.lean` here, and the same must hold for
     every module in its import closure inside the paper's Lake package. For a
     rev-pinned `MathlibContrib.*` module, check that its `.olean` is present
     in `.lake/packages/*/.lake/build/lib/lean` (Mathlib and MathlibContrib are
     commit-pinned by `lake-manifest.json` / `lakefile.toml`). Anything else is
     reported `stale` (or `stale-contrib`) and left alone.
  3. Load those fresh library / `MathlibContrib` modules in one `lean` process
     and ask Lean for the axioms each declaration depends on
     (`Lean.collectAxioms`); for a module ref, the union over the module's own
     constants.
       - only propext / Classical.choice / Quot.sound  -> `leanok`
       - other axioms, no `sorryAx`                    -> `axioms_only`
       - `sorryAx`                                     -> left `not_checked`
       - name not in the environment, empty module     -> left `not_checked`
  4. Content-block siblings (`QOUBlocks`, from `gen-lean-blocks-shadow.py --list`)
     are classified into `block-sibling-ready` (all imports fresh on `LEAN_PATH`
     or zero-declaration `MathlibContrib` import shims) vs
     `block-sibling-stale-deps`. Pass `--check-siblings [--limit N]` to elaborate
     ready block siblings individually via `Lean.collectAxioms` (inlining any
     zero-declaration `MathlibContrib` import shims in memory so nothing is
     written to `.lake`).

    python3 scripts/lean-validation-sync.py
    python3 scripts/lean-validation-sync.py --check-siblings --limit 25
    python3 scripts/lean-validation-sync.py ... --write          # update the .ts files
    python3 scripts/lean-validation-sync.py ... --json out.json  # per-block verdicts

Defaults: --cache and --lake-root are this checkout; papers default to the 5
`meqou-*` volumes.
"""
from __future__ import annotations

import argparse
import glob
import hashlib
import importlib.util
import json
import os
import re
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MEQOU_PAPERS = (
    "meqou-foundations",
    "meqou-geometry-and-mass",
    "meqou-standard-model",
    "meqou-empirics",
    "meqou-annexes",
)
EXTRA_PAPERS = (
    "unital-groebner-bases",
    "leitner2005-formal-groups",
)
LEAN_ROOT = ROOT / "folio" / "quantum-observable-universe" / "lean"
sys.path.insert(0, str(ROOT / "scripts" / "lib"))
from qou_lean_libs import LOCAL_LIBS  # noqa: E402  (read from the lakefile)

_ldm_spec = importlib.util.spec_from_file_location("lean_decl_modules", ROOT / "scripts" / "lean-decl-modules.py")
assert _ldm_spec is not None and _ldm_spec.loader is not None
_ldm = importlib.util.module_from_spec(_ldm_spec)
_ldm_spec.loader.exec_module(_ldm)

STD_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
LEAN_BLOCK = re.compile(r"lean:\s*\{(.*?)\}", re.S)
IMPORT_RE = re.compile(r"^\s*import\s+(\S+)", re.M)
AX_OUT_RE = re.compile(r"(AX[QM])\|([^|]+)\|(?:(\d+)\|)?(MISSING|\[[^\]]*\])")

CHECK_HEADER = '''import Lean
open Lean Elab Command
elab "#axq " n:ident : command => do
  let env ← getEnv
  let name := n.getId
  match env.find? name with
  | none => logInfo m!"AXQ|{name}|MISSING"
  | some _ =>
    let axs ← liftCoreM (collectAxioms name)
    logInfo m!"AXQ|{name}|{axs.toList}"
elab "#axmod " n:ident : command => do
  let env ← getEnv
  let mname := n.getId
  match env.getModuleIdx? mname with
  | none => logInfo m!"AXM|{mname}|MISSING"
  | some idx =>
    let names := env.header.moduleData[idx.toNat]!.constNames
    let mut all : Std.HashSet Name := {}
    for c in names do
      if c.isInternal then continue
      let axs ← liftCoreM (collectAxioms c)
      for a in axs do all := all.insert a
    logInfo m!"AXM|{mname}|{names.size}|{all.toList}"
'''


def blocks(papers: tuple[str, ...]):
    for paper in papers:
        for ts in sorted(glob.glob(str(ROOT / "folio" / paper / "*" / "*.ts"))):
            src = Path(ts).read_text(encoding="utf-8")
            m = LEAN_BLOCK.search(src)
            if not m:
                continue
            v = re.search(r'validation:\s*"([a-z_]+)"', m.group(1))
            r = re.search(r'ref:\s*"([^"]+)"', m.group(1))
            yield paper, ts, (v.group(1) if v else None), (r.group(1) if r else None)


def parse_ax_verdicts(out: str, verdict: dict[str, dict]) -> None:
    for m in AX_OUT_RE.finditer(out):
        k, n, cnt, rest = m.groups()
        axs = set() if rest == "MISSING" else {x.strip() for x in rest[1:-1].split(",") if x.strip()}
        if rest == "MISSING" or (k == "AXM" and cnt == "0"):
            v = None
        elif "sorryAx" in axs:
            v = None
        elif axs <= STD_AXIOMS:
            v = "leanok"
        else:
            v = "axioms_only"
        verdict[n] = {
            "validation": v,
            "axioms": sorted(axs),
            "why": (
                "missing-or-empty"
                if rest == "MISSING" or cnt == "0"
                else ("sorry" if "sorryAx" in axs else "checked")
            ),
        }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--cache", default=str(LEAN_ROOT / ".lake/build/lib/lean"))
    ap.add_argument("--lake-root", default=str(ROOT))
    ap.add_argument("--paper", action="append", dest="papers", help="Paper directory under folio/ (repeatable)")
    ap.add_argument("--all-papers", action="store_true", help="Scan the 5 meqou-* papers plus ugb and leitner2005")
    ap.add_argument("--check-siblings", action="store_true", help="Also elaborate ready QOUBlocks sibling .lean files")
    ap.add_argument("--limit", type=int, default=0, help="Max ready sibling modules to elaborate when --check-siblings is set (0 = all)")
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--json")
    ap.add_argument("--timeout", type=int, default=3600)
    a = ap.parse_args()
    cache = Path(a.cache)

    if a.papers:
        papers = tuple(a.papers)
    elif a.all_papers:
        papers = MEQOU_PAPERS + EXTRA_PAPERS
    else:
        papers = MEQOU_PAPERS

    pkg_lib_dirs: list[Path] = []
    for d in sorted(glob.glob(f"{a.lake_root}/.lake/packages/*/.lake/build/lib")):
        pkg_lib_dirs.append(Path(d) / "lean" if os.path.isdir(d + "/lean") else Path(d))
    lp = [str(p) for p in pkg_lib_dirs] + [
        str(cache),
        f"{a.lake_root}/folio/unital-groebner-bases/lean/.lake/build/lib/lean",
        f"{a.lake_root}/folio/leitner2005-formal-groups/lean/.lake/build/lib/lean",
    ]

    dm = json.loads(
        subprocess.run(
            [sys.executable, str(ROOT / "scripts/lean-decl-modules.py"), "--include-contrib"],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
    )
    decls, mods = dm["decls"], set(dm["modules"])

    shadow_listing = subprocess.run(
        [sys.executable, str(ROOT / "scripts/gen-lean-blocks-shadow.py"), "--list"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    sibling_sources: dict[str, Path] = {}
    for line in shadow_listing.splitlines():
        parts = line.split("\t")
        if len(parts) == 3:
            sibling_sources[parts[1]] = ROOT / parts[2]

    memo: dict[str, bool | None] = {}

    def contrib_olean_exists(m: str) -> bool:
        rel = m.replace(".", "/") + ".olean"
        return any((d / rel).exists() for d in pkg_lib_dirs)

    def fresh(m: str) -> bool:
        if m in memo:
            return memo[m] is not False
        if m.startswith("MathlibContrib."):
            ok = contrib_olean_exists(m)
            memo[m] = ok
            return ok
        if not m.startswith(LOCAL_LIBS):
            memo[m] = True
            return True
        src = LEAN_ROOT / (m.replace(".", "/") + ".lean")
        sha = cache / (m.replace(".", "/") + ".olean.srcsha")
        if (
            not src.exists()
            or not sha.exists()
            or hashlib.sha256(src.read_bytes()).hexdigest() != sha.read_text().strip()
        ):
            memo[m] = False
            return False
        memo[m] = None  # in progress (import cycles cannot occur in Lean)
        stripped = _ldm.strip(src.read_text(encoding="utf-8", errors="replace"))
        ok = all(fresh(i) for i in IMPORT_RE.findall(stripped))
        memo[m] = ok
        return ok

    shim_memo: dict[str, list[str] | None] = {}

    def pure_shim_imports(m: str) -> list[str] | None:
        """If `m` is a 0-declaration LOCAL_LIBS shim whose imports are all `fresh` (or themselves pure shims),
        return its flattened fresh `import` targets; otherwise None."""
        if m in shim_memo:
            return shim_memo[m]
        shim_memo[m] = None
        if not m.startswith(LOCAL_LIBS):
            return None
        src = LEAN_ROOT / (m.replace(".", "/") + ".lean")
        if not src.exists() or len(_ldm.decls(src)) > 0:
            return None
        stripped = _ldm.strip(src.read_text(encoding="utf-8", errors="replace"))
        imps = IMPORT_RE.findall(stripped)
        if not imps:
            return None
        flat: list[str] = []
        for imp in imps:
            if fresh(imp):
                flat.append(imp)
            else:
                sub = pure_shim_imports(imp)
                if sub is None:
                    return None
                flat.extend(sub)
        shim_memo[m] = flat
        return flat

    def sibling_ready_imports(mod: str) -> list[str] | None:
        """If all imports of block-sibling `mod` are fresh (after inlining 0-decl shims), return rewritten import list."""
        src_path = sibling_sources.get(mod)
        if src_path is None or not src_path.exists():
            return None
        stripped = _ldm.strip(src_path.read_text(encoding="utf-8", errors="replace"))
        imps = IMPORT_RE.findall(stripped)
        rewritten: list[str] = []
        for imp in imps:
            if fresh(imp):
                rewritten.append(imp)
            else:
                sub = pure_shim_imports(imp)
                if sub is None:
                    return None
                rewritten.extend(sub)
        return list(dict.fromkeys(rewritten))

    rows, state, by_paper = [], Counter(), Counter()
    for paper, ts, val, ref in blocks(papers):
        if val != "not_checked":
            continue
        by_paper[paper] += 1
        row = {"paper": paper, "ts": os.path.relpath(ts, ROOT), "ref": ref}
        rows.append(row)
        if not ref:
            row["state"] = "no-ref"
        else:
            name = ref.split(":", 1)[-1]
            row["name"] = name
            if name in decls:
                row["kind"], row["module"] = "decl", decls[name]
            elif name in mods:
                row["kind"], row["module"] = "module", name
            if "module" not in row:
                row["state"] = "unindexed"
            elif row["module"] in sibling_sources:
                row["state"] = (
                    "block-sibling-ready"
                    if sibling_ready_imports(row["module"]) is not None
                    else "block-sibling-stale-deps"
                )
            elif row["module"].startswith("MathlibContrib."):
                row["state"] = "fresh" if fresh(row["module"]) else "stale-contrib"
            elif not row["module"].startswith(LOCAL_LIBS):
                row["state"] = "other-pkg-not-cached"
            else:
                row["state"] = "fresh" if fresh(row["module"]) else "stale"
        state[row["state"]] += 1

    env = dict(os.environ)
    env["LEAN_PATH"] = ":".join(lp)

    todo = [r for r in rows if r["state"] == "fresh"]
    verdict: dict[str, dict] = {}
    if todo:
        lines = [f"import {m}" for m in sorted({r["module"] for r in todo})] + [CHECK_HEADER]
        lines += [
            ("#axq " if r["kind"] == "decl" else "#axmod ") + r["name"]
            for r in {r["name"]: r for r in todo}.values()
        ]
        with tempfile.TemporaryDirectory() as td:
            f = Path(td) / "ValidationSync.lean"
            f.write_text("\n".join(lines) + "\n", encoding="utf-8")
            p = subprocess.run(
                ["lean", "-DautoImplicit=false", "-s", "65536", str(f)],
                capture_output=True,
                text=True,
                env=env,
                timeout=a.timeout,
            )
        out = (p.stdout + p.stderr).replace("\n", " ")
        if p.returncode != 0:
            print(out[-4000:], file=sys.stderr)
            print("lean failed; nothing written", file=sys.stderr)
            return 2
        parse_ax_verdicts(out, verdict)

    sib_todo: list[dict] = []
    sib_verdict: dict[tuple[str, str], dict] = {}
    if a.check_siblings:
        ready_sibs = [r for r in rows if r["state"] == "block-sibling-ready" and r.get("kind") == "decl"]
        by_mod: dict[str, list[dict]] = {}
        for r in ready_sibs:
            by_mod.setdefault(r["module"], []).append(r)
        selected_mods = sorted(by_mod.keys())
        if a.limit > 0:
            selected_mods = selected_mods[: a.limit]
        with tempfile.TemporaryDirectory() as td:
            td_path = Path(td)
            for idx, mod in enumerate(selected_mods):
                mod_rows = by_mod[mod]
                sib_todo.extend(mod_rows)
                src_path = sibling_sources[mod]
                rewritten_imps = sibling_ready_imports(mod) or []
                raw = src_path.read_text(encoding="utf-8", errors="replace")
                # Strip top-level `import ...` lines (outside block comments) and prepend rewritten imports + Lean
                body_lines = [
                    ln for ln in raw.splitlines() if not re.match(r"^\s*import\s+\S+\s*$", ln)
                ]
                header_imps = [f"import {i}" for i in dict.fromkeys(["Lean", *rewritten_imps])]
                ax_cmds = [f"#axq {n}" for n in sorted({r["name"] for r in mod_rows})]
                check_src = (
                    "\n".join(header_imps)
                    + "\n"
                    + "\n".join(body_lines)
                    + "\n\n"
                    + "\n".join(CHECK_HEADER.splitlines()[1:])
                    + "\n"
                    + "\n".join(ax_cmds)
                    + "\n"
                )
                f = td_path / f"SibCheck_{idx}.lean"
                f.write_text(check_src, encoding="utf-8")
                p = subprocess.run(
                    ["lean", "-DautoImplicit=false", "-s", "65536", str(f)],
                    capture_output=True,
                    text=True,
                    env=env,
                    timeout=a.timeout,
                )
                out = (p.stdout + p.stderr).replace("\n", " ")
                if p.returncode != 0:
                    for r in mod_rows:
                        sib_verdict[(mod, r["name"])] = {
                            "validation": None,
                            "axioms": [],
                            "why": "sibling-compile-failed",
                        }
                    continue
                local_v: dict[str, dict] = {}
                parse_ax_verdicts(out, local_v)
                for r in mod_rows:
                    if r["name"] in local_v:
                        sib_verdict[(mod, r["name"])] = local_v[r["name"]]

    changed = Counter()
    for r in todo + sib_todo:
        vd = (
            sib_verdict.get((r["module"], r["name"]))
            if r["state"] == "block-sibling-ready"
            else verdict.get(r["name"])
        )
        r["check"] = vd
        if not vd or not vd["validation"]:
            changed["left not_checked (" + (vd["why"] if vd else "no-output") + ")"] += 1
            continue
        changed[vd["validation"]] += 1
        if a.write:
            path = ROOT / r["ts"]
            src = path.read_text(encoding="utf-8")
            m = LEAN_BLOCK.search(src)
            if m:
                body = m.group(0).replace('validation: "not_checked"', f'validation: "{vd["validation"]}"', 1)
                path.write_text(src[: m.start()] + body + src[m.end() :], encoding="utf-8")

    print(f"not_checked blocks across {len(papers)} paper(s): {len(rows)}")
    for p_name in papers:
        print(f"  paper {p_name:24s} {by_paper[p_name]}")
    print("resolution / cache state:")
    for k, n in state.most_common():
        print(f"  {k:28s} {n}")
    print("checked with Lean (fresh oleans" + (" + siblings" if a.check_siblings else "") + "):")
    for k, n in changed.most_common():
        print(f"  {k:28s} {n}")
    print("written" if a.write else "dry run (use --write to update the .ts files)")
    if a.json:
        Path(a.json).write_text(json.dumps(rows, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
