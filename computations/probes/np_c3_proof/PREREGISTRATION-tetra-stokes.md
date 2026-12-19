# Preregistration: does a Stokes reading of a 2p2n tetrahedron supply premise N? (2026-12-14)

Follows `PREREGISTRATION.md` in this folder (C3 reduces to N and E, PR #14315). Owner card tap 17:33Z,
*"Preregister and test it"*; owner 17:33Z: the test is on premise N.
Committed and pushed before any number is computed. Nothing wired; no scored row moves. No measured value enters.

## Literature and corpus first

* Non-abelian Stokes: Yekutieli, *Nonabelian Multiplicative Integration on Surfaces* (2015), Ch. 5–6 (the corpus maps
  `def:mass-identity`'s holonomy `hol(w) = g₁*…*g_k` to it, `tab:yekutieli-mapping`). For a closed surface built
  from faces, the boundary holonomy is an ordered product of base-point-conjugated face holonomies.
* Simplicial gluing over shared faces: Turaev–Viro (1992), used by `alg` tetrahedral simplicial binding.
* Corpus: every FCC tetrahedron is 2p2n (PR #13076, "2p2n quartet lemma"); `def:sector-labelled-mass` (per state);
  the reduction of C3 to N and E (`docs/audits/2026-12-14-np-c3-proof-attempt.md`).

## Setup (one reading premise, named)

Tetrahedron with ordered vertices `v₀…v₃`, labels a permutation of `(p, p, n, n)`. Face `fᵢ` omits `vᵢ`.
**Premise S (reading, not derived):** a face's three nucleon labels sit on the three strands of `V^{⊗3}` as weights,
`p ↦ u` (`K = q⁻¹`), `n ↦ d` (`K = q`). So a face omitting a `p` is in sector `udd`, one omitting an `n` in `uud`.
Face value: the per-state sector mass `𝔪̂_s(V³)` (`F_colour = 1`). Write `a = 𝔪̂_uud`, `b = 𝔪̂_udd`, `ε = b − a`.

## Readings (fixed list) and predictions

| id | reading | prediction |
|---|---|---|
| S1 | additive simplicial Stokes (coboundary): `Σᵢ (−1)ⁱ 𝔪̂(fᵢ)`, all 6 orderings | values in `{0, ±2ε}` and depend on the ordering: not invariant, so not a class quantity; where nonzero it is `2ε` for the whole cell, not `T·ε` per nucleon |
| S2 | unsigned face sum (Turaev–Viro-type total) `Σᵢ 𝔪̂(fᵢ)` | `2(a + b)` for every ordering; symmetric under `p ↔ n`: no split |
| S3 | non-abelian Stokes with sector-projected face holonomies `P_{sᵢ}V³`, ordered product over the four faces, every order | the zero operator: holonomies preserve sectors and `P_uud P_udd = 0`, so a mixed 2p2n boundary has no non-abelian product |
| S4 | non-abelian Stokes without projection: ordered product of the four face holonomies `V³` (conjugation by any braid commuting with `K^{⊗3}`), traced with `K^{⊗3}` on the whole space | independent of the labels: no split (labels do not enter) |
| S5 | control: (faces omitting a `p`) minus (faces omitting an `n`), halved | exactly `ε`, but it uses the labels as sector selectors, which is premise N restated (circular); recorded to show where N enters |

## Expected invariant (scope b if it holds)

Every braid holonomy commutes with `K^{⊗3}`, so it preserves the weight sectors. A functional that traces over the
whole space (S2, S4) cannot see a label; a functional that sees a label does so only through a boundary condition
that selects a sector (S1, S3, S5). So a Stokes reading moves N to "boundary labels select the sector" and does not
derive it. **Expected outcome: negative.**

## What would count as a positive result

A reading invariant under reordering (up to the orientation sign), using the labels only through the holonomy, that
gives `ε` or `T·ε` per nucleon. None is expected.
