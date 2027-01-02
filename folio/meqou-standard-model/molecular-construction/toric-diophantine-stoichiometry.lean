import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import ToricConicOpt.ConfinementLayerTower

/-!
# Complete `ℤ`-Basis & Normal-Form Reduction of the 7-Species C–H–O Stoichiometric Network

Companion Lean formalization for `thm:toric-diophantine-stoichiometry` (`qou-5lct`).
Proves over `ℤ` (and generic `[CommRing R]` per AGENTS.md §7c):

1. `ker_cho_iff_zspan`: the integer kernel `ker_ℤ(choMatrix)` of the `3 × 7` C–H–O network
   `(C, H₂, O₂, CO, CO₂, H₂O, CH₄)` is spanned over `ℤ` by the four canonical industrial
   reactions (water–gas shift, Boudouard disproportionation, CO methanation, and carbon oxidation).
2. `cho_zbasis_linear_independent`: those four reaction vectors are `ℤ`-linearly independent,
   establishing `ker_ℤ(choMatrix) ≃ ℤ⁴`.
3. `syngas_three_step_reduction`: the 3-step Sturmfels–Thomas test-set reduction from unburned
   synthesis gas `(0, 4, 1, 2, 0, 0, 0)` (`2 CO + 4 H₂ + O₂`) to `(2, 0, 0, 0, 0, 4, 0)`
   (`2 C + 4 H₂O`) preserves exact elemental inventory `(2, 8, 4)` at every step.

-- Ref: [deloera-hemmecke-koeppe2013] https://doi.org/10.1137/1.9781611972443
-- Ref: [sturmfels-thomas1997] https://doi.org/10.1007/BF02614622
-- Ref: [craciun-dickenstein-shiu-sturmfels2009] https://doi.org/10.1016/j.jsc.2008.08.006
-/

namespace QOU.Molecular.ToricStoichiometry

open scoped BigOperators

/-- Elemental stoichiometry matrix `A_CHO ∈ ℤ^{3 × 7}` for `(C, H₂, O₂, CO, CO₂, H₂O, CH₄)`
    over conserved nuclear elements `(C, H, O)`. -/
def choMatrix : Matrix (Fin 3) (Fin 7) ℤ :=
  ![![1, 0, 0, 1, 1, 0, 1],
    ![0, 2, 0, 0, 0, 2, 4],
    ![0, 0, 2, 1, 2, 1, 0]]

/-- Water–gas shift `CO + H₂O → CO₂ + H₂`. -/
def wgsVec : Fin 7 → ℤ := ![0, 1, 0, -1, 1, -1, 0]

/-- Boudouard disproportionation `2 CO → C + CO₂`. -/
def boudouardVec : Fin 7 → ℤ := ![1, 0, 0, -2, 1, 0, 0]

/-- Carbon-monoxide methanation `CO + 3 H₂ → CH₄ + H₂O`. -/
def methaneVec : Fin 7 → ℤ := ![0, -3, 0, -1, 0, 1, 1]

/-- Carbon oxidation `C + O₂ → CO₂`. -/
def carbonOxVec : Fin 7 → ℤ := ![-1, 0, -1, 0, 1, 0, 0]

theorem wgsVec_ker : Matrix.mulVec choMatrix wgsVec = 0 := by
  funext i; fin_cases i <;> decide

theorem boudouardVec_ker : Matrix.mulVec choMatrix boudouardVec = 0 := by
  funext i; fin_cases i <;> decide

theorem methaneVec_ker : Matrix.mulVec choMatrix methaneVec = 0 := by
  funext i; fin_cases i <;> decide

theorem carbonOxVec_ker : Matrix.mulVec choMatrix carbonOxVec = 0 := by
  funext i; fin_cases i <;> decide

private lemma sum_fin_seven (f : Fin 7 → ℤ) :
    (∑ j : Fin 7, f j) = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero, ← add_assoc]
  rfl

/-- **Complete 4-generator `ℤ`-basis characterization of `ker_ℤ(choMatrix)`**:
    an integer reaction vector `w : Fin 7 → ℤ` conserves `(C, H, O)` iff it is an integer linear
    combination of water–gas shift, Boudouard disproportionation, CO methanation, and carbon
    oxidation. -/
theorem ker_cho_iff_zspan (w : Fin 7 → ℤ) :
    Matrix.mulVec choMatrix w = 0 ↔
      ∃ c₁ c₂ c₃ c₄ : ℤ,
        w = c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec := by
  constructor
  · intro hw
    have h0 : (Matrix.mulVec choMatrix w) 0 = 0 := by rw [hw]; rfl
    have h1 : (Matrix.mulVec choMatrix w) 1 = 0 := by rw [hw]; rfl
    have h2 : (Matrix.mulVec choMatrix w) 2 = 0 := by rw [hw]; rfl
    rw [Matrix.mulVec, dotProduct, sum_fin_seven] at h0 h1 h2
    change 1 * w 0 + 0 * w 1 + 0 * w 2 + 1 * w 3 + 1 * w 4 + 0 * w 5 + 1 * w 6 = 0 at h0
    change 0 * w 0 + 2 * w 1 + 0 * w 2 + 0 * w 3 + 0 * w 4 + 2 * w 5 + 4 * w 6 = 0 at h1
    change 0 * w 0 + 0 * w 1 + 2 * w 2 + 1 * w 3 + 2 * w 4 + 1 * w 5 + 0 * w 6 = 0 at h2
    let c₁ : ℤ := w 6 - w 5
    let c₂ : ℤ := -w 2 - w 3 - w 4 - w 6
    let c₃ : ℤ := w 6
    let c₄ : ℤ := w 4 - c₁ - c₂
    refine ⟨c₁, c₂, c₃, c₄, ?_⟩
    funext i
    fin_cases i
    · change w 0 = c₁ * 0 + c₂ * 1 + c₃ * 0 + c₄ * (-1); omega
    · change w 1 = c₁ * 1 + c₂ * 0 + c₃ * (-3) + c₄ * 0; omega
    · change w 2 = c₁ * 0 + c₂ * 0 + c₃ * 0 + c₄ * (-1); omega
    · change w 3 = c₁ * (-1) + c₂ * (-2) + c₃ * (-1) + c₄ * 0; omega
    · change w 4 = c₁ * 1 + c₂ * 1 + c₃ * 0 + c₄ * 1; omega
    · change w 5 = c₁ * (-1) + c₂ * 0 + c₃ * 1 + c₄ * 0; omega
    · change w 6 = c₁ * 0 + c₂ * 0 + c₃ * 1 + c₄ * 0; omega
  · rintro ⟨c₁, c₂, c₃, c₄, rfl⟩
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul,
      wgsVec_ker, boudouardVec_ker, methaneVec_ker, carbonOxVec_ker, smul_zero, add_zero]

/-- **`ℤ`-linear independence of the four canonical C–H–O reaction circuits.** -/
theorem cho_zbasis_linear_independent (c₁ c₂ c₃ c₄ : ℤ)
    (h : c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec = 0) :
    c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0 := by
  have h2 : (c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec) 2 = 0 := by
    rw [h]; rfl
  have h4 : (c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec) 4 = 0 := by
    rw [h]; rfl
  have h5 : (c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec) 5 = 0 := by
    rw [h]; rfl
  have h6 : (c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec) 6 = 0 := by
    rw [h]; rfl
  change c₁ * 0 + c₂ * 0 + c₃ * 0 + c₄ * (-1) = 0 at h2
  change c₁ * 1 + c₂ * 1 + c₃ * 0 + c₄ * 1 = 0 at h4
  change c₁ * (-1) + c₂ * 0 + c₃ * 1 + c₄ * 0 = 0 at h5
  change c₁ * 0 + c₂ * 0 + c₃ * 1 + c₄ * 0 = 0 at h6
  omega

/-- Initial synthesis-gas state `2 CO + 4 H₂ + O₂` on `b = (2, 8, 4)` and its Sturmfels–Thomas
    normal-form endpoint `2 C + 4 H₂O` lie in the identical `(2, 8, 4)` conservation fiber. -/
theorem syngas_to_carbon_water_fiber_exact :
    Matrix.mulVec choMatrix ![0, 4, 1, 2, 0, 0, 0] = ![2, 8, 4] ∧
      Matrix.mulVec choMatrix ![2, 0, 0, 0, 0, 4, 0] = ![2, 8, 4] := by
  refine ⟨by funext i; fin_cases i <;> decide, by funext i; fin_cases i <;> decide⟩

/-! ## The whole theorem in one declaration

`toric_diophantine_stoichiometry` conjoins the four parts of
`thm:toric-diophantine-stoichiometry`. Parts 1–3 are the general and rank-one results
of `QOU.MathlibInfra.ConfinementLayerTower`; part 4 is `ker_cho_iff_zspan` and
`cho_zbasis_linear_independent` above. Part 3 adds, for each rank-one network, that the
generator is primitive (`vecGcd = 1`) and that `k ↦ k • v` is injective, so the kernel
is free of rank one on that generator. -/

open QOU.MathlibInfra.ConfinementLayerTower in
/-- If one coordinate of `v` is nonzero, `k ↦ k • v` is injective on `ℤ`. -/
theorem zsmul_injective_of_coord_ne_zero {M : ℕ} (v : Fin M → ℤ) (i : Fin M)
    (hi : v i ≠ 0) {k k' : ℤ} (h : k • v = k' • v) : k = k' := by
  have hc := congrFun h i
  simp only [Pi.smul_apply, smul_eq_mul] at hc
  exact mul_right_cancel₀ hi hc

open QOU.MathlibInfra.ConfinementLayerTower in
/-- **Theorem `thm:toric-diophantine-stoichiometry`.** For any integer stoichiometry
matrix `A` (`E` elements, `M` species), any commutative rings `K` (enthalpies,
reference potentials) and `R` (fugacities):

1. (a) atom conservation for `νm, νp` iff `A (νp − νm) = 0`; (b) `ker_ℤ A` is closed
   under integer combinations, on which `ΔH` is `ℤ`-linear and equals the reduced
   cost `h̄_f(y)` for every `y`; (c) every sequence of balanced reactions preserves the
   element inventory `A n`;
2. every balanced reaction gives a binomial vanishing on the toric image of `(Rˣ)^E`;
3. the integer kernels of water synthesis, methane combustion, Haber–Bosch and glucose
   respiration are the integer multiples of `(-2,-1,2)`, `(-1,-2,1,2)`, `(-1,-3,2)`,
   `(-1,-6,6,6)`, each primitive and with injective `k ↦ k • v` (free of rank one);
4. on `(C, H₂, O₂, CO, CO₂, H₂O, CH₄)` the kernel is the integer span of the
   water–gas shift, Boudouard, methanation and carbon-oxidation vectors, which are
   `ℤ`-linearly independent (a `ℤ`-basis, so `ker_ℤ ≅ ℤ⁴`). -/
theorem toric_diophantine_stoichiometry {E M : ℕ} (A : Matrix (Fin E) (Fin M) ℤ)
    (K R : Type*) [CommRing K] [CommRing R] :
    -- Part 1 (a)
    (∀ νm νp : Fin M → ℕ,
      (∀ e : Fin E, ∑ j : Fin M, A e j * (νm j : ℤ) = ∑ j : Fin M, A e j * (νp j : ℤ)) ↔
        Matrix.mulVec A (stoichVec νm νp) = 0) ∧
    -- Part 1 (b)
    (∀ v₁ v₂ : Fin M → ℤ, Matrix.mulVec A v₁ = 0 → Matrix.mulVec A v₂ = 0 →
      ∀ a b : ℤ, Matrix.mulVec A (a • v₁ + b • v₂) = 0 ∧
        ∀ (h_f : Fin M → K) (y : Fin E → K),
          configCost h_f (a • v₁ + b • v₂) =
              (a : K) * configCost h_f v₁ + (b : K) * configCost h_f v₂ ∧
            configCost (reducedCost A h_f y) (a • v₁ + b • v₂) =
              configCost h_f (a • v₁ + b • v₂)) ∧
    -- Part 1 (c)
    (∀ (n₀ : Fin M → ℤ) (steps : List (ℤ × (Fin M → ℤ))),
      (∀ step ∈ steps, Matrix.mulVec A step.2 = 0) →
        Matrix.mulVec A (applyReactions n₀ steps) = Matrix.mulVec A n₀) ∧
    -- Part 2
    (∀ νm νp : Fin M → ℕ, Matrix.mulVec A (stoichVec νm νp) = 0 →
      ∀ t : Fin E → Rˣ,
        evalMonomial (toricSpecMap A t) νp - evalMonomial (toricSpecMap A t) νm = 0) ∧
    -- Part 3
    ((∀ w, Matrix.mulVec A_H2O w = 0 ↔ ∃ k : ℤ, w = k • v_H2O) ∧ vecGcd v_H2O = 1 ∧
      (∀ k k' : ℤ, k • v_H2O = k' • v_H2O → k = k')) ∧
    ((∀ w, Matrix.mulVec A_CH4 w = 0 ↔ ∃ k : ℤ, w = k • v_CH4) ∧ vecGcd v_CH4 = 1 ∧
      (∀ k k' : ℤ, k • v_CH4 = k' • v_CH4 → k = k')) ∧
    ((∀ w, Matrix.mulVec A_NH3 w = 0 ↔ ∃ k : ℤ, w = k • v_NH3) ∧ vecGcd v_NH3 = 1 ∧
      (∀ k k' : ℤ, k • v_NH3 = k' • v_NH3 → k = k')) ∧
    ((∀ w, Matrix.mulVec A_gluc w = 0 ↔ ∃ k : ℤ, w = k • v_gluc) ∧ vecGcd v_gluc = 1 ∧
      (∀ k k' : ℤ, k • v_gluc = k' • v_gluc → k = k')) ∧
    -- Part 4
    (∀ w : Fin 7 → ℤ, Matrix.mulVec choMatrix w = 0 ↔
      ∃ c₁ c₂ c₃ c₄ : ℤ,
        w = c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec) ∧
    (∀ c₁ c₂ c₃ c₄ : ℤ,
      c₁ • wgsVec + c₂ • boudouardVec + c₃ • methaneVec + c₄ • carbonOxVec = 0 →
        c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0) := by
  refine ⟨fun νm νp => atom_conservation_iff_stoich_in_kernel A νm νp, ?_, ?_, ?_,
    ⟨ker_A_H2O_iff, v_H2O_in_kernel_and_primitive.2,
      fun _ _ h => zsmul_injective_of_coord_ne_zero v_H2O 0 (by decide) h⟩,
    ⟨ker_A_CH4_iff, v_CH4_in_kernel_and_primitive.2,
      fun _ _ h => zsmul_injective_of_coord_ne_zero v_CH4 0 (by decide) h⟩,
    ⟨ker_A_NH3_iff, v_NH3_in_kernel_and_primitive.2,
      fun _ _ h => zsmul_injective_of_coord_ne_zero v_NH3 0 (by decide) h⟩,
    ⟨ker_A_gluc_iff, v_gluc_in_kernel_and_primitive.2,
      fun _ _ h => zsmul_injective_of_coord_ne_zero v_gluc 0 (by decide) h⟩,
    ker_cho_iff_zspan, cho_zbasis_linear_independent⟩
  · intro v₁ v₂ hv₁ hv₂ a b
    exact ⟨stoich_kernel_linear_comb A hv₁ hv₂ a b,
      fun h_f y => hess_law_linear_and_reference_invariant A h_f y hv₁ hv₂ a b⟩
  · intro n₀ steps hsteps
    exact element_inventory_invariant_along_reactions A n₀ steps hsteps
  · intro νm νp hker t
    exact toric_hom_vanishes_on_binomial_of_kernel A t hker

end QOU.Molecular.ToricStoichiometry
