import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# QOU.PreTranscription.T2SingletUnitObject — the singlet idempotent factors through the unit object

Stage `T2`: a commutative ring `R` and an `R`-algebra `B` (the endomorphisms of `A ⊗ A`); no
field, no fraction, no module token.

`thm:em-coupling-projection` takes `tr_τ(e₋) = 1` from the pending identification
`V₋ ≅ 𝟙` (`rem:em-spectral-singlet-unit-object`).  This file proves it from three inputs:

* the singlet idempotent `e₋`, `e₋² = e₋`, with `δ e₋ = s − T` and `δ = s + s̄` (as in
  `QOU.Observations.CoulombReebReturn`; the half-power Hecke relation `T² = (s − s̄) T + 1` is what
  makes it idempotent, and enters only through `e₋² = e₋`);
* the cup–cap `P = coev ∘ ev` of the volume pairing `Λ²A ≅ 𝟙` (`prop:transcription-fibre-rank-two`):
  `P² = δ P` (one loop), and the braiding acts on the cup and the cap by the antisymmetric
  eigenvalue, `T P = P T = −s̄ P` (the volume form is in the antisymmetric channel);
* `End(V₋) = R` (item 1 of `thm:em-spectral-completeness`): `e₋ P e₋ = ρ e₋` for some `ρ ∈ R`.

Results:

1. `singlet_absorbs_cup`: `e₋ P = P = P e₋`.
2. `singlet_eq_cup`: `P = δ e₋` (when `P ≠ 0` and `R` acts without zero divisors): the singlet
   idempotent is the cup–cap divided by the loop, so its image is the image of `coev : 𝟙 → A ⊗ A`,
   and `V₋ ≅ 𝟙`.
3. `trace_singlet_eq_one`: for any `R`-valued trace that is `R`-homogeneous and gives the loop
   `tr P = δ` (cyclicity: `tr(coev ∘ ev) = ev ∘ coev`), `tr e₋ = 1`.
4. `cup_symmetric_alternative`: had the cup been in the symmetric channel (`T P = s P`), `e₋ P = 0`;
   so the channel of the volume form is the one input that decides between `tr e₋ = 1` and
   `tr e₊ = 1`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2SingletUnitObject

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

local notation "ι" => algebraMap R B

/-- The singlet idempotent absorbs the cup–cap on both sides. -/
theorem singlet_absorbs_cup (s sb δ : R) (T e P : B) (hδ : δ = s + sb)
    (hreg : ∀ x : B, δ • x = 0 → x = 0)
    (he : δ • e = ι s - T) (hTP : T * P = -(ι sb) * P) (hPT : P * T = -(ι sb) * P) :
    e * P = P ∧ P * e = P := by
  have hcomm : ∀ (r : R) (x : B), ι r * x = x * ι r := fun r x => Algebra.commutes r x
  constructor
  · apply sub_eq_zero.mp; apply hreg
    rw [smul_sub, ← smul_mul_assoc, he, sub_mul, hTP, hδ, add_smul, Algebra.smul_def,
      Algebra.smul_def]
    noncomm_ring
  · apply sub_eq_zero.mp; apply hreg
    rw [smul_sub, ← mul_smul_comm, he, mul_sub, hPT, hδ, add_smul, Algebra.smul_def,
      Algebra.smul_def, ← hcomm s P]
    noncomm_ring

/-- **The singlet idempotent is the cup–cap over the loop.**  If the singlet corner is `R e₋`
and the cup–cap is non-zero, then `P = δ e₋`. -/
theorem singlet_eq_cup [NoZeroSMulDivisors R B] [IsDomain R] (s sb δ ρ : R) (T e P : B)
    (hδ : δ = s + sb) (hδ0 : δ ≠ 0)
    (he : δ • e = ι s - T) (hee : e * e = e)
    (hTP : T * P = -(ι sb) * P) (hPT : P * T = -(ι sb) * P)
    (hPP : P * P = δ • P) (hcorner : e * P * e = ρ • e) (hP0 : P ≠ 0) :
    P = δ • e := by
  have hreg : ∀ x : B, δ • x = 0 → x = 0 := fun x hx =>
    (smul_eq_zero.mp hx).resolve_left hδ0
  obtain ⟨h1, h2⟩ := singlet_absorbs_cup s sb δ T e P hδ hreg he hTP hPT
  have hPe : P = ρ • e := by rw [← hcorner, h1, h2]
  have hρ : (ρ * ρ - δ * ρ) • e = 0 := by
    have : P * P = (ρ * ρ) • e := by rw [hPe, smul_mul_smul_comm, hee]
    rw [sub_smul, ← this, hPP, hPe, smul_smul, sub_self]
  have he0 : e ≠ 0 := by rintro rfl; exact hP0 (by rw [hPe, smul_zero])
  have hρ' : ρ * (ρ - δ) = 0 := by
    have := (smul_eq_zero.mp hρ).resolve_right he0; linear_combination this
  rcases mul_eq_zero.mp hρ' with h | h
  · exact absurd (by rw [hPe, h, zero_smul]) hP0
  · rw [hPe, sub_eq_zero.mp h]

/-- **`tr e₋ = 1`.**  For a trace with `tr (r • x) = r * tr x` and loop value `tr P = δ`. -/
theorem trace_singlet_eq_one [NoZeroSMulDivisors R B] [IsDomain R] (s sb δ ρ : R) (T e P : B)
    (tr : B → R) (htr : ∀ (r : R) (x : B), tr (r • x) = r * tr x) (hloop : tr P = δ)
    (hδ : δ = s + sb) (hδ0 : δ ≠ 0)
    (he : δ • e = ι s - T) (hee : e * e = e)
    (hTP : T * P = -(ι sb) * P) (hPT : P * T = -(ι sb) * P)
    (hPP : P * P = δ • P) (hcorner : e * P * e = ρ • e) (hP0 : P ≠ 0) :
    tr e = 1 := by
  have hPe := singlet_eq_cup s sb δ ρ T e P hδ hδ0 he hee hTP hPT hPP hcorner hP0
  have : δ * tr e = δ * 1 := by rw [← htr, ← hPe, hloop, mul_one]
  exact mul_left_cancel₀ hδ0 this

/-- Had the cup been in the symmetric channel, `T P = s P`, the singlet would annihilate it. -/
theorem cup_symmetric_alternative (s δ : R) (T e P : B)
    (hreg : ∀ x : B, δ • x = 0 → x = 0)
    (he : δ • e = ι s - T) (hTP : T * P = ι s * P) : e * P = 0 := by
  apply hreg
  rw [← smul_mul_assoc, he, sub_mul, hTP, sub_self]

end QOU.PreTranscription.T2SingletUnitObject
#print axioms QOU.PreTranscription.T2SingletUnitObject.singlet_absorbs_cup
#print axioms QOU.PreTranscription.T2SingletUnitObject.singlet_eq_cup
#print axioms QOU.PreTranscription.T2SingletUnitObject.trace_singlet_eq_one
#print axioms QOU.PreTranscription.T2SingletUnitObject.cup_symmetric_alternative
