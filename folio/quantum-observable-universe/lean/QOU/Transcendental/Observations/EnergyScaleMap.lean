import QOU.Nuclear.E0WeightAllWords
import QOU.Transcendental.Nuclear.E0WeightAllWordsReal
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic
import QOU.Core.EnergyScaleMap

/-!
# EnergyScaleMap: the archimedean step

The algebraic part of this module lives in `QOU.Core.EnergyScaleMap` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `value_rescale` (kept with it, because their statements or proofs are analytic or use it: `Chart`, `CalData`, `value`, `rescale`, `Matches`, `matches_rescale`, `calibration_does_not_fix_unit`, `energy_chart_value`, `unit_eq_of_matches`, `value_eq_electron_ratio`, `ratio_unit_free`, `calMap`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 value_rescale
-/
namespace QOU.Observations.EnergyScale

open Filter Topology Polynomial

/-- A scale chart at the substrate point: a unit `Λ` and a categorical weight per object. -/
structure Chart (ι : Type*) where
  /-- MeV per categorical unit. -/
  unit : ℝ
  /-- Categorical weight of each object, evaluated at the substrate point. -/
  weight : ι → ℝ

/-- The three calibration data: the electron value (CAL-1) and the two ratios
    `m_μ/m_e` (CAL-2 proxy) and `m_π/m_e` (CAL-3). -/
structure CalData where
  me : ℝ
  muOverE : ℝ
  piOverE : ℝ

namespace Chart

variable {ι : Type*}

/-- Physical value of an object in a chart. -/
def value (c : Chart ι) (X : ι) : ℝ := c.unit * c.weight X

/-- The rescaled chart `(t·Λ, w/t)`. -/
noncomputable def rescale (c : Chart ι) (t : ℝ) : Chart ι :=
  ⟨t * c.unit, fun X => c.weight X / t⟩

/-- A chart reproduces the calibration data on the electron, the muon and the pion. -/
def Matches (c : Chart ι) (e mu pi : ι) (d : CalData) : Prop :=
  c.value e = d.me ∧ c.value mu = d.muOverE * d.me ∧ c.value pi = d.piOverE * d.me

theorem value_rescale (c : Chart ι) {t : ℝ} (ht : t ≠ 0) (X : ι) :
    (c.rescale t).value X = c.value X := by
  unfold value rescale
  field_simp

end Chart

/-- The CAL-1 map: a categorical value `x`, normalised by the electron's categorical value
    `x_e` in the same pipeline, sent to MeV. -/
noncomputable def calMap (me xe x : ℝ) : ℝ := me * (x / xe)

/-- The map sends the electron to `m_e`. -/
theorem calMap_electron (me xe : ℝ) (hxe : xe ≠ 0) : calMap me xe xe = me := by
  unfold calMap
  field_simp

/-- **`c_q²` cancels.** With `𝔈 = 𝔪 · κ` for a common `κ ≠ 0`, the energy map and the mass map
    agree: `m_e · 𝔈_X/𝔈_e = m_e · 𝔪_X/𝔪_e`. -/
theorem energy_map_eq_mass_map (me me_cat mX κ : ℝ) (hκ : κ ≠ 0) :
    calMap me (me_cat * κ) (mX * κ) = calMap me me_cat mX := by
  unfold calMap
  by_cases h : me_cat = 0
  · simp [h]
  · field_simp

/-- **Mixing multiplies by `κ`.** Sending an energy `𝔪_X · κ` through a map normalised by the
    electron's mass `𝔪_e` gives `κ` times the consistent answer. With `κ = c_q²(q₀) ≈ 82.7` read
    the other way round, this is the "−99 %" reading of bean `qou-91w7`. -/
theorem mixed_map (me me_cat mX κ : ℝ) :
    calMap me me_cat (mX * κ) = κ * calMap me me_cat mX := by
  unfold calMap
  ring

/-- `(V/ℏ_q²) · (q − 1)² = V q²`. -/
theorem carrier_mul_sq (V q : ℝ) (hq : 1 < q) :
    V / hbarQ q ^ 2 * (q - 1) ^ 2 = V * q ^ 2 := by
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
  unfold hbarQ QOU.QBeta.E0WeightAllWords.hbarQ QStep.stepBwd
  have : (1 : ℝ) - q⁻¹ = (q - 1) / q := by field_simp
  rw [this]
  field_simp

section Traces

open QOU.QBeta.E0WeightAllWords

variable {α β : Type*} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

end Traces

/-- **Coefficient field.** If `p(q) = V · r(q)` for every `q > 1`, with `p, r` polynomials over a
    subfield `K ⊆ ℝ` and `r ≠ 0`, then `V ∈ K`. -/
theorem const_mem_of_poly_identity (K : Subfield ℝ) (p r : K[X]) (hr : r ≠ 0) (V : ℝ)
    (h : ∀ q : ℝ, 1 < q → (p.map K.subtype).eval q = V * (r.map K.subtype).eval q) :
    V ∈ K := by
  set P : ℝ[X] := p.map K.subtype - C V * r.map K.subtype with hP
  have hP0 : P = 0 := by
    apply Polynomial.eq_zero_of_infinite_isRoot
    apply Set.Infinite.mono (s := Set.Ioi (1 : ℝ))
    · intro q hq
      simp only [Set.mem_setOf_eq, IsRoot, hP, eval_sub, eval_mul, eval_C]
      rw [h q hq]
      ring
    · exact Set.Ioi_infinite 1
  obtain ⟨n, hn⟩ : ∃ n, r.coeff n ≠ 0 := by
    by_contra hall
    push_neg at hall
    exact hr (Polynomial.ext fun n => by simpa using hall n)
  have hc := congrArg (fun Q : ℝ[X] => Q.coeff n) hP0
  simp only [hP, coeff_sub, coeff_C_mul, coeff_map, coeff_zero] at hc
  have hrn : (K.subtype (r.coeff n)) ≠ 0 := by
    simpa using hn
  have hV : V = K.subtype (p.coeff n / r.coeff n) := by
    rw [map_div₀]
    field_simp
    linarith
  rw [hV]
  exact (p.coeff n / r.coeff n).2

/-- **The carrier from rational weights forces `V ∈ K`.** If the muon weight is `a/b` and the
    electron weight is `c/d`, with `a, b, c, d` polynomials over `K`, `b` and `d` non-vanishing on
    `q > 1`, `c ≠ 0`, and `a/b = (V/ℏ_q²) · c/d` on `q > 1`, then `V ∈ K`. -/
theorem carrier_const_mem_of_rational (K : Subfield ℝ) (a b c d : K[X]) (hc : c ≠ 0)
    (hb : ∀ q : ℝ, 1 < q → (b.map K.subtype).eval q ≠ 0)
    (hd : ∀ q : ℝ, 1 < q → (d.map K.subtype).eval q ≠ 0) (V : ℝ)
    (h : ∀ q : ℝ, 1 < q → (a.map K.subtype).eval q / (b.map K.subtype).eval q
        = V / hbarQ q ^ 2 * ((c.map K.subtype).eval q / (d.map K.subtype).eval q)) :
    V ∈ K := by
  have hb0 : b ≠ 0 := by
    rintro rfl
    exact hb 2 (by norm_num) (by simp)
  refine const_mem_of_poly_identity K (a * d * (X - 1) ^ 2) (X ^ 2 * c * b) ?_ V ?_
  · exact mul_ne_zero (mul_ne_zero (pow_ne_zero 2 X_ne_zero) hc) hb0
  · intro q hq
    have e := h q hq
    have hbq := hb q hq
    have hdq := hd q hq
    have hq0 : q ≠ 0 := by positivity
    have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
    simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_sub, Polynomial.map_X,
      Polynomial.map_one, eval_mul, eval_pow, eval_sub, eval_X, eval_one]
    unfold hbarQ QOU.QBeta.E0WeightAllWords.hbarQ QStep.stepBwd at e
    have : (1 : ℝ) - q⁻¹ = (q - 1) / q := by field_simp
    rw [this] at e
    field_simp at e
    linear_combination e

/-- **The carrier holds in the mass-formula chart by definition.** -/
theorem massFormula_carrier (V q : ℝ) (hq : 1 < q) :
    V = V / hbarQ q ^ 2 * massFormulaElectron q := by
  have hh : hbarQ q ≠ 0 := hbar_ne_zero hq
  unfold massFormulaElectron
  field_simp

/-- **At the CAL-2 point the mass-formula unit `m_e/ℏ_q²` is `m_μ/Vol`.** -/
theorem massFormula_unit (me mmu V q : ℝ) (hV : V ≠ 0)
    (hpin : mmu / me = V / hbarQ q ^ 2) (hme : me ≠ 0) :
    me / hbarQ q ^ 2 = mmu / V := by
  have hmmu : mmu = me * (V / hbarQ q ^ 2) := by
    field_simp at hpin ⊢
    linear_combination hpin
  rw [hmmu]
  field_simp

end QOU.Observations.EnergyScale
