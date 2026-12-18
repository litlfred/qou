import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Convention D is the ribbon twist of the Hecke crossing

Over a commutative ring `R`, let `q` be a unit (`q * qi = 1`) and `δ = q + qi`. Let `A` (two
strands) and `B` (one strand) be `R`-algebras, `e ∈ A` a cup–cap with `e * e = δ • e`, and
`P : A →+ B` a right partial trace that is `R`-homogeneous, closes the identity to a loop
(`P 1 = δ • 1`) and straightens the cup–cap by the zigzag identity (`P e = 1`).

* `hecke_of_tl` — the crossing `σ = q • 1 − e` satisfies the Hecke relation
  `σ * σ = (q − qi) • σ + 1`.
* `curl_hecke` — its curl is `P σ = q ^ 2 • 1`: the Hecke-normalised twist of `V` is `q²`,
  with no square root.
* `convention_d_of_markov` — for a trace `t₁` on `B` with `t₁ 1 = 1`, the Markov value
  `z = t₁ (P σ) / δ` (stated without division as `z * δ = t₁ (P σ)`) satisfies `z * δ = q²`:
  convention D.
* `curl_rescaled` — if `u * u = q` with `u * ui = 1` (the unit of `conj:vacuum-ring-sqrt-q`), the
  rescaled crossing `ui • σ` has curl `u ^ 3 • 1`: the `U_q(sl₂)` normalisation of the twist needs
  `u`, the Hecke normalisation does not.

-- Ref: [turaev1994] the curl of the braiding is the twist (ribbon categories).
-- Ref: [jones1985], [goodman-delaharpe-jones1989] Hecke generators `q − e` in Temperley–Lieb.
-- Ref: QOU.PreTranscription.T0KinkLemma.ptrRight_braiding_eq_twist (ptr β = θ, categorical).
-/

namespace QOU.ConventionDRibbon

variable {R A B : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]

/-- The Temperley–Lieb crossing `q − e` is a Hecke generator. -/
theorem hecke_of_tl {q qi δ : R} (hq : q * qi = 1) (hδ : δ = q + qi) {e : A}
    (he : e * e = δ • e) :
    (q • (1 : A) - e) * (q • 1 - e) = (q - qi) • (q • (1 : A) - e) + 1 := by
  have h1 : (q • (1 : A) - e) * (q • 1 - e) = (q * q) • (1 : A) - (2 * q) • e + e * e := by
    simp only [sub_mul, mul_sub, one_mul, mul_one, smul_mul_assoc,
      mul_smul_comm]
    module
  rw [h1, he, hδ]
  linear_combination (norm := module) hq • (1 : A)

/-- **The curl of the Hecke crossing is `q²`.** -/
theorem curl_hecke {q qi δ : R} (hq : q * qi = 1) (hδ : δ = q + qi) {e : A} (P : A →+ B)
    (hsmul : ∀ (r : R) (x : A), P (r • x) = r • P x) (hP1 : P 1 = δ • 1) (hPe : P e = 1) :
    P (q • (1 : A) - e) = q ^ 2 • (1 : B) := by
  rw [map_sub, hsmul, hP1, hPe, smul_smul, hδ]
  linear_combination (norm := module) hq • (1 : B)

/-- **Convention D from the Markov closure.** -/
theorem convention_d_of_markov {q qi δ z : R} (hq : q * qi = 1) (hδ : δ = q + qi) {e : A}
    (P : A →+ B) (hsmul : ∀ (r : R) (x : A), P (r • x) = r • P x) (hP1 : P 1 = δ • 1)
    (hPe : P e = 1) (t : B →+ R) (htsmul : ∀ (r : R) (x : B), t (r • x) = r * t x)
    (ht1 : t 1 = 1) (hz : z * δ = t (P (q • (1 : A) - e))) :
    z * δ = q ^ 2 := by
  rw [hz, curl_hecke hq hδ P hsmul hP1 hPe, htsmul, ht1, mul_one]

/-- **With a square root of `q`, the `U_q` normalisation has twist `u³`.** -/
theorem curl_rescaled {q qi δ u ui : R} (hq : q * qi = 1) (hδ : δ = q + qi) (hu : u * u = q)
    (hui : u * ui = 1) {e : A} (P : A →+ B) (hsmul : ∀ (r : R) (x : A), P (r • x) = r • P x)
    (hP1 : P 1 = δ • 1) (hPe : P e = 1) :
    P (ui • (q • (1 : A) - e)) = u ^ 3 • (1 : B) := by
  rw [hsmul, curl_hecke hq hδ P hsmul hP1 hPe, smul_smul, ← hu]
  congr 1
  linear_combination (u ^ 3) * hui

end QOU.ConventionDRibbon
