/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonConeBlochMass
import MathlibExt.PivotalDuality

/-!
# The lepton mass rule written with the loop of the vacuum ring

The vacuum ring `E₀ = End(𝟙)` contains the loop `d = ∩ ∘ ∪` (cap after cup), and the braiding
parameter `q` is a root of `t² - d t + 1` (`QOU.PreTranscription.T2ChiralLoopRoot`, loop value
`d = q + q⁻¹`, owner ruling 2026-12-18). This file shows that the factor `ħ_q² = (1 - q⁻¹)²` of the lepton mass
rule is the loop itself, up to the chirality unit `q`:

* `q_mul_hbarQ_sq_of_loop`: `q · ħ_q² = d - 2`. The classical loop value is `d = 2`
  (`q = 1`), so `d - 2` is the loop's departure from its classical value.
* `isUnit_hbarQ_iff_loop`: `ħ_q` is a unit exactly when `d - 2` is.
* `muonBlochRelation_iff_loop`: the restated muon premise `ħ_q² μ = m_e ι(2[ζ])` is equivalent to
  `(d - 2) μ = q m_e ι(2[ζ])`, the same statement with no `ħ` in it.
* `coneSeries_loop`: the cone sum `Σ_{γ ∈ ℕ²} p^{|γ|₁}` (`p = q⁻¹`) satisfies
  `(d - 2) · cone = q`.
* `loop_rule_vacuum`: the same identity stated in `End (𝟙_ C)` of a preadditive monoidal category
  for any cup `𝟙 ⟶ X ⊗ Y` and cap `X ⊗ Y ⟶ 𝟙`.

So the uniform rule `(∩∘∪ - 2) · m_x = q · m_e · ι(β_x)` uses only the loop, the chirality `q`
and a Bloch class. The regulator that turns `ι(β_x)` into a real number is the only archimedean
step, and it is not used here.

Ring-first, `Ring.inverse` for inverses, no `sorry`, no axioms beyond the core three.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MuonRelation

open QOU.Archimedean.PreArchimedeanBloch

section Ring

variable {K : Type*} [CommRing K]

/-- **`q ħ_q² = d - 2`** whenever `q` is a unit root of `t² - d t + 1`. -/
theorem q_mul_hbarQ_sq_of_loop {q d : K} (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) :
    q * hbarQ q ^ 2 = d - 2 := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  unfold hbarQ
  linear_combination Ring.inverse q * hloop + (d + Ring.inverse q - q - 2) * e

/-- `ħ_q² = q⁻¹ (d - 2)`. -/
theorem hbarQ_sq_of_loop {q d : K} (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) :
    hbarQ q ^ 2 = Ring.inverse q * (d - 2) := by
  have e : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel _ hq
  have h := q_mul_hbarQ_sq_of_loop hq hloop
  linear_combination Ring.inverse q * h - hbarQ q ^ 2 * e

/-- `ħ_q` is a unit exactly when `d - 2` is (for `q` a unit root of the loop quadratic). -/
theorem isUnit_hbarQ_iff_loop {q d : K} (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) :
    IsUnit (hbarQ q) ↔ IsUnit (d - 2) := by
  have h := q_mul_hbarQ_sq_of_loop hq hloop
  constructor
  · intro hh
    exact h ▸ hq.mul (hh.pow 2)
  · intro hd
    have h1 : IsUnit (q * hbarQ q ^ 2) := h ▸ hd
    have h2 : IsUnit (hbarQ q ^ 2) := (IsUnit.mul_iff.mp h1).2
    exact (isUnit_pow_iff (by norm_num : (2 : ℕ) ≠ 0)).mp h2

end Ring

section Bloch

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
variable {K : Type*} [CommRing K] {E : Type*} [CommRing E] [Algebra K E]

/-- **The restated muon premise in loop form.** For `q` a unit root of `t² - d t + 1`, the relation
`ħ_q² μ = m_e ι(2[ζ])` holds exactly when `(d - 2) μ = q m_e ι(2[ζ])`. -/
theorem relation_iff_loop {q d mE : K} (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0)
    (ι : PreBloch F →+ E) (ζ : F) (μ : E) :
    algebraMap K E (hbarQ q ^ 2) * μ = algebraMap K E mE * ι (fig8Class ζ) ↔
      algebraMap K E (d - 2) * μ = algebraMap K E (q * mE) * ι (fig8Class ζ) := by
  have h := q_mul_hbarQ_sq_of_loop hq hloop
  have hs := hbarQ_sq_of_loop hq hloop
  have e : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel _ hq
  constructor
  · intro hr
    rw [← h, map_mul, map_mul, mul_assoc, hr, mul_assoc]
  · intro hr
    have e' : algebraMap K E (Ring.inverse q) * algebraMap K E q = 1 := by
      rw [← map_mul, e, map_one]
    rw [hs, map_mul, mul_assoc, hr, map_mul, ← mul_assoc, ← mul_assoc, e', one_mul]

/-- `MuonBlochRelation` in loop form. -/
theorem MuonBlochRelation.loop_form {q d mE : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E}
    (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) (h : MuonBlochRelation q mE ζ ι μ) :
    algebraMap K E (d - 2) * μ = algebraMap K E (q * mE) * ι (fig8Class ζ) :=
  (relation_iff_loop hq hloop ι ζ μ).mp h.relation

/-- Conversely, the loop form with `d - 2` a unit gives `MuonBlochRelation`. -/
theorem MuonBlochRelation.of_loop_form {q d mE : K} {ζ : F} {ι : PreBloch F →+ E} {μ : E}
    (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) (hd : IsUnit (d - 2))
    (hζ : ζ ^ 2 - ζ + 1 = 0)
    (h : algebraMap K E (d - 2) * μ = algebraMap K E (q * mE) * ι (fig8Class ζ)) :
    MuonBlochRelation q mE ζ ι μ :=
  ⟨(isUnit_hbarQ_iff_loop hq hloop).mpr hd, hζ, (relation_iff_loop hq hloop ι ζ μ).mpr h⟩

end Bloch

section Cone

open PowerSeries

variable {K : Type*} [CommRing K] {R : Type*} [CommRing R]

/-- **The cone sum in loop form:** `(d - 2) · Σ_{γ ∈ ℕ²} p^{|γ|₁} = q`, for `p ↦ q⁻¹`. -/
theorem coneSeries_loop (φ : R⟦X⟧ →+* K) {q d : K} (hp : φ X = Ring.inverse q)
    (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0) :
    (d - 2) * φ (coneSeries R) = q := by
  have h := q_mul_hbarQ_sq_of_loop hq hloop
  have hc : φ ((1 - X) ^ 2 * coneSeries R) = 1 := by rw [one_sub_X_sq_mul_coneSeries, map_one]
  rw [map_mul, map_pow, map_sub, map_one, hp] at hc
  change hbarQ q ^ 2 * φ (coneSeries R) = 1 at hc
  rw [← h]
  linear_combination q * hc

/-- **Bundled `prop:lepton-mass-rule-loop-form`:** packages all four numbered items of the
proposition over arbitrary commutative rings:
(1) `q ħ_q² = d - 2` (`q_mul_hbarQ_sq_of_loop`);
(2) `IsUnit ħ_q ↔ IsUnit (d - 2)` (`isUnit_hbarQ_iff_loop`);
(3) `ħ_q² μ = m_e ι(2[ζ]) ↔ (d - 2) μ = q m_e ι(2[ζ])` (`relation_iff_loop`);
(4) `(d - 2) φ(coneSeries) = q` for every ring homomorphism `φ : R⟦X⟧ →+* K` with `φ X = q⁻¹`
(`coneSeries_loop`). -/
theorem lepton_mass_rule_loop_form
    {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    {E : Type*} [CommRing E] [Algebra K E]
    {q d mE : K} (hq : IsUnit q) (hloop : q ^ 2 - d * q + 1 = 0)
    (ι : PreBloch F →+ E) (ζ : F) (μ : E) :
    q * hbarQ q ^ 2 = d - 2 ∧
      (IsUnit (hbarQ q) ↔ IsUnit (d - 2)) ∧
      (algebraMap K E (hbarQ q ^ 2) * μ = algebraMap K E mE * ι (fig8Class ζ) ↔
        algebraMap K E (d - 2) * μ = algebraMap K E (q * mE) * ι (fig8Class ζ)) ∧
      (∀ (φ : R⟦X⟧ →+* K), φ X = Ring.inverse q →
        (d - 2) * φ (coneSeries R) = q) :=
  ⟨q_mul_hbarQ_sq_of_loop hq hloop,
   isUnit_hbarQ_iff_loop hq hloop,
   relation_iff_loop hq hloop ι ζ μ,
   fun φ hp => coneSeries_loop φ hp hq hloop⟩

end Cone

section Vacuum

open CategoryTheory MonoidalCategory MathlibExt

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]

/-- The loop `∪ ≫ ∩` of a cup `𝟙 ⟶ X ⊗ Y` and a cap `X ⊗ Y ⟶ 𝟙`, as a scalar of the vacuum ring. -/
def loopScalar {X Y : C} (cup : 𝟙_ C ⟶ X ⊗ Y) (cap : X ⊗ Y ⟶ 𝟙_ C) : End (𝟙_ C) := End.of (cup ≫ cap)

/-- **The rule's factor in the vacuum ring of a category.** For any cup `∪ : 𝟙 ⟶ X ⊗ Y` and cap
`∩ : X ⊗ Y ⟶ 𝟙`, if the scalar `q ∈ End (𝟙_ C)` is a unit root of `t² - (∪ ≫ ∩) t + 1`, then
`q ħ_q² = (∪ ≫ ∩) - 2` in `End (𝟙_ C)`. -/
theorem loop_rule_vacuum {X Y : C} (cup : 𝟙_ C ⟶ X ⊗ Y) (cap : X ⊗ Y ⟶ 𝟙_ C)
    (q : End (𝟙_ C)) (hq : IsUnit q) (hloop : q ^ 2 - loopScalar cup cap * q + 1 = 0) :
    q * hbarQ q ^ 2 = loopScalar cup cap - 2 :=
  q_mul_hbarQ_sq_of_loop hq hloop

end Vacuum

end QOU.MassTheory.MuonRelation
