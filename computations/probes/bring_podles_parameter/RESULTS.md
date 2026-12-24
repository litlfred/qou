# Which Podleś sphere does Bring's systole torus give? (bean `qou-pzsi`)

Owner card tap 2026-12-07 17:11Z: *"Find which Podleś sphere first"*. Exploratory (run the same
session as the question, not preregistered). Exact arithmetic only; no measured value.
Follows `computations/probes/bring_q_geodesics/RESULTS.md` (findings 4–5: the Farey quantum traces of
the systole torus satisfy the cyclic U′_q(so₃) relations; the Casimir is [2]_q − (M̂ + M̂⁻¹)).

## Literature

- Koornwinder, *The relationship between Zhedanov's algebra AW(3) and the double affine Hecke
  algebra in the rank one case*, SIGMA 3 (2007) 063 ([math/0612730](https://arxiv.org/abs/math/0612730)):
  two-generator AW(3) relations (2.1)–(2.2), structure constants (2.4) in terms of the Askey–Wilson
  parameters a, b, c, d (B = (1 − Q⁻¹)²(e₃ + Qe₁), C₀ = (Q − Q⁻¹)², C₁ = Q⁻¹(Q − Q⁻¹)²e₄,
  D₀ = −Q⁻³(1 − Q)²(1 + Q)(e₄ + Qe₂ + Q²), D₁ = −Q⁻³(1 − Q)²(1 + Q)(e₁e₄ + Qe₃)).
- Koelink, *Askey–Wilson polynomials and the quantum SU(2) group: survey and applications*
  ([math/9407214](https://arxiv.org/abs/math/9407214)), after Koornwinder (SIAM J. Math. Anal. 24, 1993):
  X_σ = i q^{1/2}B − i q^{−1/2}C − ((q^σ − q^{−σ})/(q − q⁻¹))(A − D) ∈ U_q(su(2)); (σ, τ)-spherical
  elements X_σ.ξ = 0 = ξ.X_τ; Thm 5.1, AW parameters (−q^{σ+τ+1}, −q^{−σ−τ+1}, q^{σ−τ+1}, q^{τ−σ+1})
  in base q² (the first exponent was garbled in the copy read and is reconstructed from the
  other three and from ab = cd = q²; the result below uses only ab = cd = q² and the σ, τ
  dependence). The σ-invariant subalgebra is a Podleś sphere (Noumi–Mimachi; Dijkhuizen–Koornwinder),
  with σ → ∞ the standard sphere and σ = 0 the equatorial one.

## Findings (exact)

1. **The torus algebra is AW(3) with B = D₀ = D₁ = 0** (`aw3_check.py`). With K₀ = q^{1/2}T_bc,
   K₁ = T_ab (AW base Q = q; or K₀ = q^{−1/2}T_bc for Q = q⁻¹), Koornwinder's (2.1)–(2.2) hold
   in the quantum torus with C₀ = (Q − Q⁻¹)², C₁ = Q(Q − Q⁻¹)² and no linear or constant terms.
2. **In the spherical family this forces σ = τ = 0** (`match.py`). For the (σ, τ) parameters,
   e₄ = Q² and, with s = q^σ, t = q^τ,
   B ∝ (s² − 1)(t² − 1)/(st), D₁ ∝ (s² − 1)(t² − 1)/(st),
   D₀ ∝ s⁴t² + s²t⁴ − 4s²t² + s² + t².
   B = D₀ = 0 only at s, t ∈ {±1}, i.e. q^σ − q^{−σ} = 0 = q^τ − q^{−τ}: **σ = τ = 0**, where
   X₀ = i q^{1/2}B − i q^{−1/2}C has no Cartan term. The AW parameters are
   (a, b, c, d) = (−Q^{1/2}, −Q^{1/2}, Q^{1/2}, Q^{1/2}).

## Answer

Within Koornwinder's spherical family, Bring's systole torus matches exactly one Podleś sphere on
each side: σ = τ = 0, the **equatorial Podleś sphere** (Podleś parameter c = ∞). This is the
quantum sphere fixed by the twisted primitive element with no Cartan part.

Status of each step:
- Torus algebra = AW(3) with these constants: **Derived** (exact computation, finding 1).
- σ = τ = 0 is the only match within the spherical family: **Derived** (finding 2).
- σ = 0 is the equatorial Podleś sphere: **cited** (Noumi–Mimachi, Dijkhuizen–Koornwinder), not checked.
- Outside the spherical family other (a, b, c, d) may satisfy B = D₀ = D₁ = 0; they are not
  Podleś-spherical and are not considered.
- Bring enters only through the Casimir value: the structure constants do not see Bring, but the
  central element [2]_q − (M̂ + M̂⁻¹) takes Bring's boundary value (M̂ ↦ m, m² − (648 + 1050φ)m + 1 = 0)
  and so selects a representation, not a different sphere. That representation is not the
  polynomial one of the Askey–Wilson operator, and it is not constructed here.
- No identification of q with q₀ or with the Hecke q of the corpus.
