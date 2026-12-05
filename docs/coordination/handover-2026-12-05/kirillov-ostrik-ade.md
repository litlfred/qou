---
thread: Pursue Kirillov–Ostrik ADE algebras for QOU
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMMLVGjM9VxxqU7ysZJCCg1B
state: review_ready
updated: 2026-12-05T09:10Z
---
# Pursue Kirillov–Ostrik ADE algebras for QOU

## Goal and state
Formalise the exact content of Kirillov–Ostrik (Adv. Math. 171, 2002): commutative algebras in SU(2)_k are A, D_{2n}, E₆ (k=10), E₈ (k=28). Merged (qou #11647, 1c1db3e24f, includes #11676): D series (dim f_k = 1, S-row (−1)^j, θ_k = 1 ⟺ 4|k); twist test; E₈ local block twist 2/5 = Fibonacci, c = 14/5; Coxeter spectra q^d P_E(q+q⁻¹) = Φ_{2h}(q); McKay for 2T/2O/2I; two-label S-positivity classification to k ≤ 120; E₈ passes S-positivity at k = 28; Bring-chapter block prop:kirillov-ostrik-ade-bring. Open PR #11737: full twist + S-positivity classification for every k ≤ 120 (exactly D, E₆, E₈) via 51 sign certificates.

## Open PRs and branches
- qou#11737 Kirillov–Ostrik: twist + S-positivity gives exactly D, E₆, E₈ to level 120 — clean, sent to merge queue; ratchet + KG clean
  reset; cd ~/space_cats/qou && git fetch && git switch claude/kirillov-ostrik-higher-levels-2026-12-05 && git pull

## Next derivation step
Extend past k = 120: sign certificates exist to k = 399 numerically (/tmp script logic: group sines into singletons + sum-to-product pairs, find n with all group signs ≤ 0 and one < 0). An all-k proof needs a uniform choice of grouping and n. Also open: algebra structures on the E₆/E₈ objects (cited only).

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMYAqQoSznfsU8izJ1pSEtKn "Put the Kirillov–Ostrik results into the paper as a content block?" — tapped "Add a block in the Bring chapter" (Dec 5 00:18Z); done, ruling row added.
- Nothing open.

## Beans
- None created (work tracked by PRs and audit doc).

## Notes for the next session
Audit: docs/audits/2026-12-04-kirillov-ostrik-ade.md (rows K1–K11). Memory: kirillov-ostrik-ade.md. Gotchas: no field_simp in Core files (base-ring ratchet); one archimedean theorem per QOU/Transcendental module (per-theorem ratchet); run scripts/strangler-ratchet-diff.py --base origin/main before handover. No empirical values anywhere.
