# Spin multiplicity three does not derive W or conductor 7 (Dec 26 2026)

Thread "Derive why flavour picks conductor 7". Lean:
`QOU/EightfoldWay/SpinMultiplicityThreeBraidNoGo.lean`. Certificate:
`computations/flavour-level-selection/spin_mult_three_b4.py`. Preregistration (written
before any computation): `/mnt/project-files/flavour-conductor-seven-2026-12-18/spin-mult-three-prereg.md`.

## Lead tested
`SpinMultiplicityThreeUnique.spinMult_eq_three_iff`: the only 3-dimensional multiplicity
space of any V^{⊗n} (dim V = 2) is M = M_(3,1) ⊂ V^{⊗4}. Owner card 2026-12-04 kept this as a
lead with W postulated. Question: does M derive the flavour object W or the conductor 7?

## Preregistered routes and outcomes
| Route | Pass criterion | Outcome | Where |
|---|---|---|---|
| T1: feed the selection theorem through B₃ ⊂ B₄ | B₃ acts irreducibly on M for some unit A | **Fails.** B₃ = ⟨σ₁, σ₂⟩ preserves the plane spanned by (12), (23) for every A; the action is 2 + 1, and on the quotient σ₁, σ₂ act by A | `b3_preserves_cup_plane`, `cup_plane_proper`, `b3_quotient_scalar` (proved) |
| T2: all of B₄ at r = 7 | finite image, projective image PSL(2,7) | **Fails.** On the plane σ₁σ₂⁻¹ has trace 3 − δ² and det 1 (proved). At the Galois conjugate δ' = 2cos(3π/7), δ'² < 1, so the trace exceeds 2 and the eigenvalue is real ≠ ±1: not a root of unity, so σ₁σ₂⁻¹ has infinite order at δ = 2cos(π/7) too | `plane_trace_sigma1_sigma2inv`, `plane_det_sigma1_sigma2inv` (proved); Galois step by the exact script; consistent with Jones (1987), Freedman–Larsen–Wang (2002) |
| T3: the object paired with M as W | it can satisfy Hom(𝟙, X⊗X) = 0 | **Fails.** Every simple L_j of the level-k category has L₀ ⊂ L_j ⊗ L_j; the spin-one L₂ paired with M is self-dual, against the core axiom on W | `every_simple_self_dual`, `spin_one_self_dual` (proved, truncated Clebsch–Gordan) |

The module itself is checked: the TL relations (`tl_*`), braid relations of B₄ (`braid_12`,
`braid_23`, `braid_13`) and invertibility (`sigma_inv_*`) hold over any commutative ring with
A·A⁻¹ = 1.

Exact certificate output: the characteristic polynomial of σ₁σ₂⁻¹ over ℚ(ζ₇) has norm
(x − 1)⁶ (x⁶ − 4x⁵ + 6x⁴ − 7x³ + 6x² − 4x + 1)², and the sextic has a root of modulus
2.382149…, so it is not cyclotomic.

## Verdict
No-go. All three preregistered routes fail, so the spin-multiplicity-three block does not
derive W or the conductor 7. W stays an axiom datum, as the 2026-12-04 card already rules.
The conductor-7 chain still runs only through hypothesis (E) / primitivity
(`FlavourLevelSelection`, `FlavourEvenPartLevel`).

What the block *is*: the reduced (3,1) Hecke/TL representation of B₄, whose B₃ restriction
is the 2-dim (2,1) plus a 1-dim character (Hecke branching). The 2-dim piece is the source of
the infinite image.

## Standards
No measured value enters. No alternative was chosen by its miss; the pass/fail criteria were
fixed before the computation. Cited, not formalised: that M is the spin-one multiplicity space
of V^{⊗4}; Kirillov–Ostrik fusion; the Galois step and Jones / FLW density.

## References
- V. F. R. Jones, Hecke algebra representations of braid groups and link polynomials, Ann. of
  Math. 126 (1987) 335–388.
- M. H. Freedman, M. J. Larsen, Z. Wang, The two-eigenvalue problem and density of Jones
  representation of braid groups, Comm. Math. Phys. 228 (2002) 177–199.
