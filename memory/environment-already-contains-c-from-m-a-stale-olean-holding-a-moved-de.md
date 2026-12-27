---
$schema: folio-memory/v1
id: environment-already-contains-c-from-m-a-stale-olean-holding-a-moved-de
label: trap
summary: "`environment already contains 'C' from M` = a stale olean holding a MOVED declaration"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
A *second*, distinct stale-cache symptom, and the one that actually blocked
`lean QOU.lean` after every missing module was built. Not "file absent" —
**two oleans both define `C`**, because the declaration moved between modules
after the cache was seeded and only the destination's olean was rebuilt.
Measured: `S1_eq_seminormalParam` present in both `SchurWeyl.SeminormalParam`
(olean Aug 24) and `SchurWeyl.SeminormalParamAnchorReal` (olean Sep 5), while
current source declares it in the second only.

Sibling symptom, same root cause: `` `squares_sum` is not a field of structure
`StandardYoungCount` `` / `Fields missing: squares_sum_factorial,
squares_sum_holds`. **That is NOT a defect on `main`** — `HeckeAlgebra.lean`
(source Sep 3) declares exactly `squares_sum`; its olean was Aug 30 and carried
the superseded shape. Rebuilding the one parent made the consumer compile in
**2 s**. I nearly reported it as a real finding; the discriminator is *read the
current source of the module that defines the symbol*, then check the olean's
date against it.

**Fix both by rebuilding the implicated module's whole QOU import cone from
current source**, topologically, not the single file — a single-file rebuild
just moves the mismatch one level up. Driver that converges automatically:
loop `lean QOU.lean`, regex the first error for the module name, rebuild its
cone, repeat. Converged in **2 iterations / 53 modules / ~13 min** here.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
