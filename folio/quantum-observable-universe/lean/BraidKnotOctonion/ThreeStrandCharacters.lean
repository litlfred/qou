import BraidKnotOctonion.SeminormalRestriction
import HeckeTemperleyLieb.Fig8ClassCount

/-!
# Characters of three-strand braids in every irreducible representation of `H_n(q)`

Let `b ∈ H_3(q)` and let `ρ_λ` be the seminormal representation of `H_{n+1}(q)`, `|λ| = n + 1 ≥ 3`.
Then (`three_strand_character`)

`tr ρ_λ(b) = f^{λ/(3)} χ_{(3)}(b) + f^{λ/(2,1)} χ_{(2,1)}(b) + f^{λ/(1,1,1)} χ_{(1,1,1)}(b)`.

The three characters of `H_3` are evaluated on the powers of `M = σ₁σ₂⁻¹`. A trace function `τ` on
`H_3` (a linear form with `τ(xy) = τ(yx)`) is determined by `τ(1)`, `τ(σ₁)`, `τ(σ₁σ₂)`: the
quadratic and braid relations and cyclicity reduce every word to these three.
`trace_figureEight` and `trace_borromean` carry this out for `M²` and `M³`, so the base table only
needs the three numbers for each shape: `(1, q, q²)`, `(2, h, -1)`, `(1, -q⁻¹, q⁻²)`, with
`h = q - q⁻¹`.

Everything is over a commutative ring in which `q` is a unit and generic.

-- Ref: [hoefsmit1974] §2.3; [wenzl1988] §2, Cor. 2.3
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ThreeStrandCharacters

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.HeckeDirectedSystem QOU.BraidKnot.YoungTableauStandard
open QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal
open QOU.SchurWeyl.Fig8SeminormalTrace QOU.SchurWeyl.Fig8ClassCount

variable {R : Type*} [CommRing R]

/-! ## Trace functions on an algebra with two Hecke generators -/

section TraceFunction

variable {A : Type*} [Ring A] [Algebra R A] (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x))
  {h : R} {x y : A} (hx : x * x = h • x + 1) (hy : y * y = h • y + 1)
  (hb : x * y * x = y * x * y)

include hτ hx hy hb

/-- The two generators have the same trace. -/
theorem trace_gen_eq : τ x = τ y := by
  have e1 : τ (x * y * x) = h * τ (x * y) + τ y := by
    rw [hτ, ← mul_assoc, hx, add_mul, smul_mul_assoc, one_mul, map_add, map_smul, smul_eq_mul]
  have e2 : τ (y * x * y) = h * τ (x * y) + τ x := by
    rw [hτ, ← mul_assoc, hy, add_mul, smul_mul_assoc, one_mul, map_add, map_smul, smul_eq_mul,
      hτ y x]
  rw [hb, e2] at e1
  linear_combination e1

omit hτ hy hb in
/-- `x² z = h x z + z`. -/
theorem sq_mul (z : A) : x * (x * z) = h • (x * z) + z := by
  rw [← mul_assoc, hx, add_mul, smul_mul_assoc, one_mul]

omit hτ hy hb in
theorem trace_sq_mul (z : A) : τ (x * (x * z)) = h * τ (x * z) + τ z := by
  rw [sq_mul hx, map_add, map_smul, smul_eq_mul]

/-- **The figure-eight word.** `τ((x y⁻¹)²)` in terms of `τ(1)`, `τ(x)`, `τ(xy)`;
`y⁻¹ = y - h`. -/
theorem trace_figureEight :
    τ ((x * (y - h • 1)) ^ 2) =
      (1 - h ^ 2) * τ (x * y) + (h ^ 3 - h) * τ x + h ^ 2 * τ 1 := by
  have e0 := trace_gen_eq τ hτ hx hy hb
  have w1 : τ (x * x) = h * τ x + τ 1 := by rw [hx, map_add, map_smul, smul_eq_mul]
  have w2 : τ (x * (x * y)) = h * τ (x * y) + τ y := trace_sq_mul τ hx y
  have w3 : τ (x * (y * x)) = τ (x * (x * y)) := by rw [← mul_assoc, hτ]
  have w4 : τ (x * (y * (x * y))) = τ (x * (x * (x * y))) := by
    rw [← mul_assoc y, ← hb, mul_assoc x y x, hτ x (x * (x * y)), mul_assoc, mul_assoc]
  rw [trace_sq_mul τ hx, w2] at w4
  rw [pow_two]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul,
    smul_eq_mul, mul_assoc]
  rw [w4, w3, w2, w1, ← e0]
  ring

/-- **The Borromean word.** `τ((x y⁻¹)³)` in terms of `τ(1)`, `τ(x)`, `τ(xy)`. -/
theorem trace_borromean :
    τ ((x * (y - h • 1)) ^ 3) =
      h ^ 4 * τ (x * y) - h ^ 5 * τ x + (1 - h ^ 4) * τ 1 := by
  have e0 := trace_gen_eq τ hτ hx hy hb
  have v1 : τ (x * x) = h * τ x + τ 1 := by rw [hx, map_add, map_smul, smul_eq_mul]
  have v2 : τ (x * (x * x)) = h * τ (x * x) + τ x := trace_sq_mul τ hx x
  have p2 : τ (x * (x * y)) = h * τ (x * y) + τ y := trace_sq_mul τ hx y
  have p3 : τ (x * (x * (x * y))) = h * τ (x * (x * y)) + τ (x * y) := trace_sq_mul τ hx _
  have p4 : τ (x * (x * (x * (x * y)))) = h * τ (x * (x * (x * y))) + τ (x * (x * y)) :=
    trace_sq_mul τ hx _
  have b' : x * (y * x) = y * (x * y) := by rw [← mul_assoc, hb, mul_assoc]
  have a1 : τ (x * (y * x)) = τ (x * (x * y)) := by rw [← mul_assoc, hτ]
  have a2 : τ (x * (x * (y * x))) = τ (x * (x * (x * y))) := by
    rw [hτ x (x * (x * y))]; simp only [mul_assoc]
  have a3 : τ (x * (y * (x * x))) = τ (x * (x * (x * y))) := by
    rw [← a2, hτ x (x * (y * x))]; simp only [mul_assoc]
  have a4 : x * (y * (x * y)) = x * (x * (y * x)) := by rw [← b']
  have a5 : τ (x * (y * (x * (y * x)))) = τ (x * (x * (x * (x * y)))) := by
    have : x * (y * (x * (y * x))) = (x * (x * y)) * (x * x) := by
      rw [show x * (y * (x * (y * x))) = x * (y * (x * y)) * x by simp only [mul_assoc], a4]
      simp only [mul_assoc]
    rw [this, hτ]; simp only [mul_assoc]
  have a6 : τ (x * (y * (x * (x * y)))) = τ (x * (y * (x * (y * x)))) := by
    rw [show x * (y * (x * (x * y))) = (x * (y * x)) * (x * y) by simp only [mul_assoc], hτ]
    simp only [mul_assoc]
  have a7 : τ (x * (x * (y * (x * y)))) = τ (x * (y * (x * (y * x)))) := by
    rw [hτ]; simp only [mul_assoc]
  have a8 : τ (x * (y * (x * (y * (x * y))))) =
      h * τ (x * (y * (x * (y * x)))) + h * τ (x * (y * x)) + τ (x * x) := by
    have : x * (y * (x * (y * (x * y)))) =
        h • (x * (y * (x * (y * x)))) + h • (x * (y * x)) + x * x := by
      rw [← b', sq_mul hx, mul_add, mul_smul_comm, mul_add, mul_smul_comm, add_assoc]
      congr 1
      rw [← mul_assoc y y x, hy, add_mul, smul_mul_assoc, one_mul, mul_add, mul_smul_comm]
    rw [this]; simp only [map_add, map_smul, smul_eq_mul]
  rw [pow_succ, pow_two]
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul,
    smul_eq_mul, mul_assoc]
  rw [a8, a7, a6, a5, a3, a2, a1, p4, p3, p2, v2, v1, ← e0]
  ring

end TraceFunction

/-! ## The three irreducible characters of `H_3(q)` -/

section Shapes

variable (q qi : R) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)

/-- The irreducible character of `H_3(q)` attached to a three-cell diagram. -/
noncomputable def chi {μ : YoungDiagram} (hμ : μ.cells.card = 3) : Hecke R q qi 2 →ₗ[R] R where
  toFun x := (seminormalRepOf q qi hqi hq2 2 hμ x).trace
  map_add' x y := by simp
  map_smul' c x := by simp

/-- The braid word `σ₁σ₂⁻¹` in `H_3(q)`; `σ₂⁻¹ = σ₂ - (q - q⁻¹)`. -/
noncomputable def altWord : Hecke R q qi 2 :=
  Hecke.σ R q qi 2 0 * (Hecke.σ R q qi 2 1 - (q - qi) • 1)

theorem chi_mul_comm {μ : YoungDiagram} (hμ : μ.cells.card = 3) (x y : Hecke R q qi 2) :
    chi q qi hqi hq2 hμ (x * y) = chi q qi hqi hq2 hμ (y * x) := by
  simp only [chi, LinearMap.coe_mk, AddHom.coe_mk, map_mul]
  set X := seminormalRepOf q qi hqi hq2 2 hμ x
  set Y := seminormalRepOf q qi hqi hq2 2 hμ y
  change ∑ T, ∑ S, X T S * Y S T = ∑ T, ∑ S, Y T S * X S T
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

variable {μ : YoungDiagram} (hμ : μ.cells.card = 3)

theorem chi_one : chi q qi hqi hq2 hμ 1 = ∑ _T : StandardYoungTableau μ, (1 : R) := by
  simp only [chi, LinearMap.coe_mk, AddHom.coe_mk, map_one]
  exact Finset.sum_congr rfl fun T _ => if_pos rfl

theorem chi_σ : chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0) =
    ∑ T : StandardYoungTableau μ, seminormalParam q (axialDist T 1) := by
  simp only [chi, LinearMap.coe_mk, AddHom.coe_mk, seminormalRepOf_σ]
  exact Finset.sum_congr rfl fun T _ => genMat_diag q _ _ _ T

theorem chi_σσ : chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) =
    ∑ T : StandardYoungTableau μ,
      seminormalParam q (axialDist T 1) * seminormalParam q (axialDist T 2) := by
  simp only [chi, LinearMap.coe_mk, AddHom.coe_mk, map_mul, seminormalRepOf_σ]
  change ∑ T, ∑ S, seminormalGen q 2 hμ 0 T S * seminormalGen q 2 hμ 1 S T = _
  refine Finset.sum_congr rfl fun T _ => ?_
  rw [Finset.sum_eq_single T]
  · simp [seminormalGen]
  · intro S _ hS
    have : seminormalGen q 2 hμ 0 T S = 0 := by
      simp [seminormalGen, genMat, hS.symm, not_admissible_one S (by omega)]
    rw [this, zero_mul]
  · exact fun h => absurd (Finset.mem_univ _) h

theorem isUnit_four {q : R} (hq2 : GenericParameter.GenericUnits q) : IsUnit (1 - q ^ 4) := by
  have := hq2 4 (by norm_num)
  rwa [show (4 : ℤ) = ((4 : ℕ) : ℤ) by norm_num, GenericParameter.rzpow_natCast] at this

include hμ in
theorem cells_cases (T : StandardYoungTableau μ) :
    cellOf T 2 ∈ μ ∧ cellOf T 3 ∈ μ :=
  ⟨cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩,
    cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩⟩

/-- The row shape has one tableau. -/
theorem row_univ : ∃ T : StandardYoungTableau nuRow, Finset.univ = {T} ∧
    cellOf T 2 = (0, 1) ∧ cellOf T 3 = (0, 2) := by
  have key : ∀ T : StandardYoungTableau nuRow, cellOf T 2 = (0, 1) ∧ cellOf T 3 = (0, 2) := by
    intro T
    obtain ⟨m2, m3⟩ := cells_cases card_nuRow T
    rw [mem_nuRow] at m2 m3
    rcases cellOf_three T card_nuRow.ge with h | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
    · exact h
    all_goals (rw [h2] at m2; rw [h3] at m3; simp at m2 m3)
  obtain ⟨T⟩ := (inferInstance : Nonempty (StandardYoungTableau nuRow))
  exact ⟨T, (Finset.eq_singleton_iff_unique_mem.mpr ⟨Finset.mem_univ _, fun U _ =>
    eq_of_pattern card_nuRow ((key U).1.trans (key T).1.symm)
      ((key U).2.trans (key T).2.symm)⟩), key T⟩

/-- The column shape has one tableau. -/
theorem col_univ : ∃ T : StandardYoungTableau nuCol, Finset.univ = {T} ∧
    cellOf T 2 = (1, 0) ∧ cellOf T 3 = (2, 0) := by
  have key : ∀ T : StandardYoungTableau nuCol, cellOf T 2 = (1, 0) ∧ cellOf T 3 = (2, 0) := by
    intro T
    obtain ⟨m2, m3⟩ := cells_cases card_nuCol T
    rw [mem_nuCol] at m2 m3
    rcases cellOf_three T card_nuCol.ge with ⟨h2, h3⟩ | h | ⟨h2, h3⟩ | ⟨h2, h3⟩
    · rw [h2] at m2; rw [h3] at m3; simp at m2 m3
    · exact h
    all_goals (rw [h2] at m2; rw [h3] at m3; simp at m2 m3)
  obtain ⟨T⟩ := (inferInstance : Nonempty (StandardYoungTableau nuCol))
  exact ⟨T, (Finset.eq_singleton_iff_unique_mem.mpr ⟨Finset.mem_univ _, fun U _ =>
    eq_of_pattern card_nuCol ((key U).1.trans (key T).1.symm)
      ((key U).2.trans (key T).2.symm)⟩), key T⟩

/-- A sum over the two tableaux of the hook shape. -/
theorem hook_sum (f : ℤ → ℤ → R) :
    ∑ T : StandardYoungTableau nuHook, f (axialDist T 1) (axialDist T 2) = f 1 (-2) + f (-1) 2 := by
  obtain ⟨X, x2, x3⟩ := hex_hook nuHook card_nuHook fun _ h => h
  have hadm := admissible_of_X x2 x3
  obtain ⟨y2, y3⟩ := swap_cells card_nuHook.ge X hadm
  set Y := swapTableau X 2 (by norm_num) card_nuHook.ge hadm
  rw [x3] at y2
  rw [x2] at y3
  have hXY : X ≠ Y := by
    intro h; rw [← h, x2] at y2; simp at y2
  have huniv : ∀ T : StandardYoungTableau nuHook, T = X ∨ T = Y := by
    intro T
    obtain ⟨m2, m3⟩ := cells_cases card_nuHook T
    rw [mem_nuHook] at m2 m3
    rcases cellOf_three T card_nuHook.ge with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
    · rw [h3] at m3; simp at m3
    · rw [h3] at m3; simp at m3
    · exact Or.inl (eq_of_pattern card_nuHook (h2.trans x2.symm) (h3.trans x3.symm))
    · exact Or.inr (eq_of_pattern card_nuHook (h2.trans y2.symm) (h3.trans y3.symm))
  rw [Fintype.sum_eq_add X Y hXY fun T hT => absurd (huniv T) (not_or.mpr hT)]
  rw [axialDist_one_of X card_nuHook.ge x2, axialDist_two_of X x2 x3,
    axialDist_one_of Y card_nuHook.ge y2, axialDist_two_of Y y2 y3]
  simp [cellContent]

/-- `H_3(q)` on the row shape: `σ₁ ↦ q`, `σ₁σ₂ ↦ q²`. -/
theorem row_values : chi q qi hqi hq2 card_nuRow 1 = 1 ∧
    chi q qi hqi hq2 card_nuRow (Hecke.σ R q qi 2 0) = q ∧
    chi q qi hqi hq2 card_nuRow (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = q * q := by
  obtain ⟨T, hT, h2, h3⟩ := row_univ
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  have e1 : axialDist T 1 = 1 := by rw [axialDist_one_of T card_nuRow.ge h2]; simp [cellContent]
  have e2 : axialDist T 2 = 1 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  rw [chi_one, chi_σ, chi_σσ, hT]
  simp [e1, e2, param_one hq (isUnit_four hq2)]

/-- `H_3(q)` on the column shape: `σ₁ ↦ -q⁻¹`, `σ₁σ₂ ↦ q⁻²`. -/
theorem col_values : chi q qi hqi hq2 card_nuCol 1 = 1 ∧
    chi q qi hqi hq2 card_nuCol (Hecke.σ R q qi 2 0) = -qi ∧
    chi q qi hqi hq2 card_nuCol (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = qi * qi := by
  obtain ⟨T, hT, h2, h3⟩ := col_univ
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  have e1 : axialDist T 1 = -1 := by rw [axialDist_one_of T card_nuCol.ge h2]; simp [cellContent]
  have e2 : axialDist T 2 = -1 := by rw [axialDist_two_of T h2 h3]; simp [cellContent]
  rw [chi_one, chi_σ, chi_σσ, hT]
  simp [e1, e2, param_neg_one hq (isUnit_four hq2), GenericParameter.inverse_eq_of_mul_eq_one hqi]

/-- `H_3(q)` on the hook shape: dimension `2`, `tr σ₁ = q - q⁻¹`, `tr σ₁σ₂ = -1`. -/
theorem hook_values : chi q qi hqi hq2 card_nuHook 1 = 2 ∧
    chi q qi hqi hq2 card_nuHook (Hecke.σ R q qi 2 0) = q - qi ∧
    chi q qi hqi hq2 card_nuHook (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1) = -1 := by
  have hq := IsUnit.of_mul_eq_one (a := q) qi hqi
  have h4 := isUnit_four hq2
  have hQ := GenericParameter.inverse_eq_of_mul_eq_one hqi
  rw [chi_one, chi_σ, chi_σσ, hook_sum fun _ _ => 1, hook_sum fun a _ => seminormalParam q a,
    hook_sum fun a b => seminormalParam q a * seminormalParam q b, param_one hq h4,
    param_neg_one hq h4, hQ]
  refine ⟨by norm_num, by ring, ?_⟩
  have a2 := param_two hq h4
  have b2 := param_neg_two hq h4
  have hu := isUnit_q_add_inv hq h4
  rw [hQ] at a2 b2 hu
  refine hu.mul_right_cancel ?_
  linear_combination q * b2 - qi * a2 - (q + qi) * hqi

end Shapes

/-! ## The base table and the branching formula -/

section Table

variable (q qi : R) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)

theorem chi_altWord_sq {μ : YoungDiagram} (hμ : μ.cells.card = 3) :
    chi q qi hqi hq2 hμ (altWord q qi ^ 2) =
      (1 - (q - qi) ^ 2) * chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1)
        + ((q - qi) ^ 3 - (q - qi)) * chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0)
        + (q - qi) ^ 2 * chi q qi hqi hq2 hμ 1 :=
  trace_figureEight _ (chi_mul_comm q qi hqi hq2 hμ) (Hecke.σ_quadratic_qou R q qi 2 hqi 0)
    (Hecke.σ_quadratic_qou R q qi 2 hqi 1) (Hecke.σ_braid R q qi 2 0 (by norm_num))

theorem chi_altWord_cube {μ : YoungDiagram} (hμ : μ.cells.card = 3) :
    chi q qi hqi hq2 hμ (altWord q qi ^ 3) =
      (q - qi) ^ 4 * chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0 * Hecke.σ R q qi 2 1)
        - (q - qi) ^ 5 * chi q qi hqi hq2 hμ (Hecke.σ R q qi 2 0)
        + (1 - (q - qi) ^ 4) * chi q qi hqi hq2 hμ 1 :=
  trace_borromean _ (chi_mul_comm q qi hqi hq2 hμ) (Hecke.σ_quadratic_qou R q qi 2 hqi 0)
    (Hecke.σ_quadratic_qou R q qi 2 hqi 1) (Hecke.σ_braid R q qi 2 0 (by norm_num))

/-- `[3]_q = q² + 1 + q⁻²`. -/
def three : R := q ^ 2 + 1 + qi ^ 2

/-- **The figure-eight row of the table**, `(σ₁σ₂⁻¹)²`. -/
theorem figureEight_row :
    chi q qi hqi hq2 card_nuRow (altWord q qi ^ 2) = 1 ∧
    chi q qi hqi hq2 card_nuHook (altWord q qi ^ 2) = (2 - three q qi) ^ 2 - 2 ∧
    chi q qi hqi hq2 card_nuCol (altWord q qi ^ 2) = 1 := by
  obtain ⟨a, b, c⟩ := row_values q qi hqi hq2
  obtain ⟨a', b', c'⟩ := hook_values q qi hqi hq2
  obtain ⟨a'', b'', c''⟩ := col_values q qi hqi hq2
  have h3 : three q qi = (q - qi) ^ 2 + 3 := by
    unfold three; linear_combination 2 * hqi
  simp only [chi_altWord_sq, a, b, c, a', b', c', a'', b'', c'', h3]
  have hb : (q - qi) * q = q * q - 1 := by linear_combination -hqi
  have hc : (q - qi) * qi = 1 - qi * qi := by linear_combination hqi
  refine ⟨?_, by ring, ?_⟩
  · linear_combination ((q - qi) ^ 2 - 1) * hb
  · linear_combination -((q - qi) ^ 2 - 1) * hc

/-- **The Borromean row of the table**, `(σ₁σ₂⁻¹)³`. -/
theorem borromean_row :
    chi q qi hqi hq2 card_nuRow (altWord q qi ^ 3) = 1 ∧
    chi q qi hqi hq2 card_nuHook (altWord q qi ^ 3) =
      (2 - three q qi) * (three q qi ^ 2 - 4 * three q qi + 1) ∧
    chi q qi hqi hq2 card_nuCol (altWord q qi ^ 3) = 1 := by
  obtain ⟨a, b, c⟩ := row_values q qi hqi hq2
  obtain ⟨a', b', c'⟩ := hook_values q qi hqi hq2
  obtain ⟨a'', b'', c''⟩ := col_values q qi hqi hq2
  have h3 : three q qi = (q - qi) ^ 2 + 3 := by
    unfold three; linear_combination 2 * hqi
  simp only [chi_altWord_cube, a, b, c, a', b', c', a'', b'', c'', h3]
  have hb : (q - qi) * q = q * q - 1 := by linear_combination -hqi
  have hc : (q - qi) * qi = 1 - qi * qi := by linear_combination hqi
  refine ⟨?_, by ring, ?_⟩
  · linear_combination -(q - qi) ^ 4 * hb
  · linear_combination (q - qi) ^ 4 * hc

/-- The three-cell diagrams. -/
theorem three_cell_cases {μ : YoungDiagram} (hμ : μ.cells.card = 3) :
    μ = nuRow ∨ μ = nuHook ∨ μ = nuCol := by
  obtain ⟨T⟩ := (inferInstance : Nonempty (StandardYoungTableau μ))
  obtain ⟨m2, m3⟩ := cells_cases hμ T
  have m1 : (0, 0) ∈ μ := by
    rw [← cellOf_one T (by omega)]
    exact cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩
  have aux : ∀ ν : YoungDiagram, ν.cells.card = 3 → (∀ x, x ∈ ν → x ∈ μ) → μ = ν := by
    intro ν hν hsub
    refine (YoungDiagram.ext (Finset.eq_of_subset_of_card_le (fun x hx => ?_) (by omega))).symm
    exact (YoungDiagram.mem_cells _).mpr (hsub x ((YoungDiagram.mem_cells _).mp hx))
  rcases cellOf_three T hμ.ge with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ <;>
    rw [h2] at m2 <;> rw [h3] at m3
  · refine Or.inl (aux _ card_nuRow fun x hx => ?_)
    rcases (mem_nuRow x).mp hx with rfl | rfl | rfl <;> assumption
  · refine Or.inr (Or.inr (aux _ card_nuCol fun x hx => ?_))
    rcases (mem_nuCol x).mp hx with rfl | rfl | rfl <;> assumption
  · refine Or.inr (Or.inl (aux _ card_nuHook fun x hx => ?_))
    rcases (mem_nuHook x).mp hx with rfl | rfl | rfl <;> assumption
  · refine Or.inr (Or.inl (aux _ card_nuHook fun x hx => ?_))
    rcases (mem_nuHook x).mp hx with rfl | rfl | rfl <;> assumption

/-- **Three-strand characters.** For `b ∈ H_3(q)` and `|λ| = n + 1 ≥ 3`, the character of `b` in
`ρ_λ` is the sum of the three characters of `H_3(q)` with the skew tableau counts of `λ`. -/
theorem three_strand_character (n : ℕ) (hn : 2 ≤ n) {lam : YoungDiagram}
    (hN : lam.cells.card = n + 1) (b : Hecke R q qi 2) :
    (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn b)).trace =
      (fDimSkew lam nuRow : R) * chi q qi hqi hq2 card_nuRow b
        + (fDimSkew lam nuHook : R) * chi q qi hqi hq2 card_nuHook b
        + (fDimSkew lam nuCol : R) * chi q qi hqi hq2 card_nuCol b := by
  rw [SeminormalRestriction.trace_restrict q qi hqi hq2 2 n hn b hN]
  have hrh : nuRow ≠ nuHook := fun h => by
    have := (mem_nuHook (0, 2)).mp (h ▸ (mem_nuRow (0, 2)).mpr (by simp)); simp at this
  have hrc : nuRow ≠ nuCol := fun h => by
    have := (mem_nuCol (0, 2)).mp (h ▸ (mem_nuRow (0, 2)).mpr (by simp)); simp at this
  have hhc : nuHook ≠ nuCol := fun h => by
    have := (mem_nuCol (0, 1)).mp (h ▸ (mem_nuHook (0, 1)).mpr (by simp)); simp at this
  have hs : (Finset.univ : Finset {μ : YoungDiagram // μ.cells.card = 2 + 1}) =
      Finset.cons ⟨nuRow, card_nuRow⟩ (Finset.cons ⟨nuHook, card_nuHook⟩
        {⟨nuCol, card_nuCol⟩} (by simpa using hhc)) (by simp [hrh, hrc]) := by
    symm
    rw [Finset.eq_univ_iff_forall]
    rintro ⟨μ, hμ⟩
    rcases three_cell_cases hμ with rfl | rfl | rfl <;> simp
  rw [hs, Finset.sum_cons, Finset.sum_cons, Finset.sum_singleton, ← add_assoc]
  rfl

/-- **The universal braid character formula.** For every `λ` with `|λ| = n + 1 ≥ 3` and every
`b ∈ H_3(q)`, in particular every braid on three strands, the character of `b` in `ρ_λ` is the sum
of the three characters of `H_3(q)` with the skew tableau counts of `λ`. So the characters in `ρ_λ` of `(σ₁σ₂⁻¹)²` (closure the figure-eight knot), of `(σ₁σ₂⁻¹)³` (closure the
Borromean rings) and of the identity are the skew tableau counts of `λ` applied to the rows
`(1, (2-[3])² - 2, 1)`, `(1, (2-[3])([3]² - 4[3] + 1), 1)` and `(1, 2, 1)`. -/
theorem universal_braid_character (n : ℕ) (hn : 2 ≤ n) {lam : YoungDiagram}
    (hN : lam.cells.card = n + 1) :
    (∀ b : Hecke R q qi 2,
      (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn b)).trace =
        (fDimSkew lam nuRow : R) * chi q qi hqi hq2 card_nuRow b
          + (fDimSkew lam nuHook : R) * chi q qi hqi hq2 card_nuHook b
          + (fDimSkew lam nuCol : R) * chi q qi hqi hq2 card_nuCol b) ∧
    (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn (altWord q qi ^ 2))).trace =
      (fDimSkew lam nuRow : R) + (fDimSkew lam nuHook : R) * ((2 - three q qi) ^ 2 - 2)
        + (fDimSkew lam nuCol : R) ∧
    (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn (altWord q qi ^ 3))).trace =
      (fDimSkew lam nuRow : R)
        + (fDimSkew lam nuHook : R)
          * ((2 - three q qi) * (three q qi ^ 2 - 4 * three q qi + 1))
        + (fDimSkew lam nuCol : R) ∧
    (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi 2 n hn 1)).trace =
      (fDimSkew lam nuRow : R) + (fDimSkew lam nuHook : R) * 2 + (fDimSkew lam nuCol : R) := by
  obtain ⟨a, b, c⟩ := figureEight_row q qi hqi hq2
  obtain ⟨a', b', c'⟩ := borromean_row q qi hqi hq2
  refine ⟨three_strand_character q qi hqi hq2 n hn hN, ?_, ?_, ?_⟩
  · rw [three_strand_character q qi hqi hq2 n hn hN, a, b, c, mul_one, mul_one]
  · rw [three_strand_character q qi hqi hq2 n hn hN, a', b', c', mul_one, mul_one]
  · rw [three_strand_character q qi hqi hq2 n hn hN, (row_values q qi hqi hq2).1,
      (hook_values q qi hqi hq2).1, (col_values q qi hqi hq2).1, mul_one, mul_one]

end Table

end QOU.SchurWeyl.ThreeStrandCharacters
