---
name: adelic-mass-tower
description: 2026-12-05 mass tower / trace formula on adeles: answer no; PR 12083, issue 12082
---
- Answer: mass tower only at real place q0; no Selberg/Arthur/Connes trace formula in corpus (measured absence on named surfaces; ~30 'Selberg' files unopened).
- Corpus "adelic" = abstract omega-orders over places of Q (adelic-reeb-restricted-product) and q-adic ideals (ArchimedeanStep), neither is mass.
- Derived reading: natural adeles are of function field Q(q), cyclotomic places incl. q^2+1; q0 is an embedding, joins only if q0 algebraic (corpus silent; owner call).
- Lean: QOU/Core/AdelicMassPlaces.lean (core only, bookkeeping, conditional on global point + product formula). Doc: docs/audits/2026-12-05-mass-tower-and-trace-formula-on-the-adeles.md.
- Setup trick: elan blocked; scripts/setup-lean-toolchain.sh works (~4 min), core-only lean then runs with -DautoImplicit=false; Type* needs Mathlib.
- Next if wanted: Mathlib version (principal divisors degree 0 on Q(q)); check library for affine Hecke at q=p.
