---
$schema: folio-memory/v1
id: ugb-is-in-the-qou-cache-as-of-the-2026-09-06-reseed-corrected-2026-09
label: stable
summary: "UGB *IS* in the qou cache as of the 2026-09-06 reseed (corrected 2026-09-11)"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
**The heading below is SUPERSEDED; the recipe under it is still the fallback.**
`lake-cache/qou-v4-24-0` head **`a792c46d01b`** (the 2026-09-06 gap-filled,
20-part, 1.70 GiB seed) extracts **6492 oleans** and carries all three paper
packages: root packages **3758**, QOU **2703**, **UGB 29**, **Leitner2005 2** —
plus the seven `mathlib-gap` modules (`RingTheory/HopfAlgebra/Basic`,
`Topology/FiberBundle/Basic`, `Analysis/Complex/UpperHalfPlane/Basic`, … all
verified PRESENT). So on a fresh container **one restore is the whole job**:
no `lake-cache/ugb-v4-24-0`, no `…-root-import-closure`, no
`scripts/lean-restore-gap-oleans.sh`. Verify by counting before fetching an
addon. Trace coverage measured **100.0 % in all three trees** (3758/3758,
2703/2703, 29/29) — so `.lake/RESTORED-NO-TRACES` is correctly ABSENT, and
the old blanket "a restored tree has no traces" is false for this seed.

### superseded (2026-09-05): UGB is NOT in the qou cache; build it lean-direct in ~4 min

`lake-cache/qou-v4-24-0` carries Mathlib + QOU oleans and **no UGB**, so `lean`
on anything doing `import QOU` dies at `unknown module prefix 'UGB'` —
`QOU/PhotonThreading.lean` imports `UGB.GrobnerShirshov.HeckeGS`. Verified as a
two-sided control 2026-09-05: UGB dir on `LEAN_PATH` → exit 0; off it → exit 1
with that exact error.

**Do not `lake build` the ugb package to fix this.** It has no `.lake/` at all,
so Lake would clone and build Mathlib from source (~3.3 GB) — infeasible at the
674 MB free this container had. All three manifests (root / qou / ugb) pin the
same mathlib rev `f897ebcf72cd`, so the restored oleans serve UGB directly.

Recipe: topologically order the 29 modules (`UGB.lean` + 28 under `UGB/`) by
their `import UGB.` lines, then from `folio/unital-groebner-bases/lean`
`lean -o .lake/build/lib/lean/<M>.olean -i …ilean <M>.lean` with `LEAN_PATH` =
that output dir + every `.lake/packages/*/.lake/build/lib/lean` under BOTH the
repo root and `folio/quantum-observable-universe/lean`. **29/29 exit 0, ~4 min
total, 31 MB** — 1-5 s each except `GrobnerShirshov.HeckeCompletion` at 170 s.
Preserved (plain `tar`, untraced, restore-only-for-lean-direct) on
**`lake-cache/ugb-v4-24-0`**, single 11 MB blob `addon-oleans.tgz`, no chunking:

    git fetch --depth=1 origin lake-cache/ugb-v4-24-0
    git show FETCH_HEAD:addon-oleans.tgz > "$T" && tar xzf "$T" -C "$ROOT"

`HeckeGS` and `HeckeCompletion` are **not reachable from `UGB.lean`** — the
lakefile widens `globs` for exactly that reason; a root-only build misses the
whole Hecke GS development including the `hecke_is_gs_basis` refutation.

**`import QOU` costs 7m27s COLD, 11.5 s warm — `user` was 3.7 s both times.**
Textbook cold-page-cache (§TRAP above): do not read the 7 minutes as a rebuild.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
