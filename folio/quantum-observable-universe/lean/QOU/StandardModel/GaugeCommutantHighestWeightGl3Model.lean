import QOU.StandardModel.GaugeCommutantHighestWeightGl3
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module

/-!
# A model of the two-strand `gl₃` highest-weight axioms

The axioms of `GaugeCommutantHighestWeight.TwoStrand3` hold on `W ⊗ W` written as functions
`Fin 3 × Fin 3 → R` (a vector `f` stands for `∑ f(i, j) eᵢ ⊗ eⱼ`), with the Jimbo weight
operators, the coproducts of `E₁`, `E₂`, and the crossing. So the axioms are consistent, and
every consequence in that file applies to `W ⊗ W`. Over a commutative domain we need
`q ≠ 0, ±1`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.GaugeCommutantHighestWeight

variable {R : Type*} [CommRing R]

/-- Index pairs `(i, j)` for `eᵢ ⊗ eⱼ`. -/
abbrev WW := Fin 3 × Fin 3

/-- The basis tensor `eᵢ ⊗ eⱼ`. -/
def ew (i j : Fin 3) : WW → R := fun x => if x = (i, j) then 1 else 0

/-- `L_c`: multiply `eᵢ ⊗ eⱼ` by `q` to the number of entries equal to `c`. -/
def mL (q : R) (c : Fin 3) : Module.End R (WW → R) where
  toFun f x := (if x.1 = c then q else 1) * (if x.2 = c then q else 1) * f x
  map_add' f g := by funext x; simp [mul_add]
  map_smul' r f := by funext x; simp; ring

/-- Coproduct of `E₁` (`E₁ e₁ = e₀`, `K₁ = diag(q, qi, 1)`). -/
def mE₁ (q qi : R) : Module.End R (WW → R) where
  toFun f x :=
    if x = (0, 0) then f (0, 1) + q * f (1, 0)
    else if x = (0, 1) then qi * f (1, 1)
    else if x = (1, 0) then f (1, 1)
    else if x = (0, 2) then f (1, 2)
    else if x = (2, 0) then f (2, 1) else 0
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
                      split_ifs <;> ring

/-- Coproduct of `E₂` (`E₂ e₂ = e₁`, `K₂ = diag(1, q, qi)`). -/
def mE₂ (q qi : R) : Module.End R (WW → R) where
  toFun f x :=
    if x = (0, 1) then f (0, 2)
    else if x = (1, 0) then f (2, 0)
    else if x = (1, 1) then f (1, 2) + q * f (2, 1)
    else if x = (1, 2) then qi * f (2, 2)
    else if x = (2, 1) then f (2, 2) else 0
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
                      split_ifs <;> ring

/-- The crossing on `W ⊗ W`. -/
def mH (q qi : R) : Module.End R (WW → R) where
  toFun f x :=
    if x.1 = x.2 then qi * f x
    else if x.1 < x.2 then -(q - qi) * f x + f (x.2, x.1)
    else f (x.2, x.1)
  map_add' f g := by funext x; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
                      split_ifs <;> ring

omit [CommRing R] in
/-- Two vectors agreeing at the nine basis indices are equal. -/
theorem ww_ext {f g : WW → R}
    (h00 : f (0, 0) = g (0, 0)) (h01 : f (0, 1) = g (0, 1)) (h02 : f (0, 2) = g (0, 2))
    (h10 : f (1, 0) = g (1, 0)) (h11 : f (1, 1) = g (1, 1)) (h12 : f (1, 2) = g (1, 2))
    (h20 : f (2, 0) = g (2, 0)) (h21 : f (2, 1) = g (2, 1)) (h22 : f (2, 2) = g (2, 2)) :
    f = g := by
  funext x
  obtain ⟨i, j⟩ := x
  fin_cases i <;> fin_cases j <;> assumption

/-- A coordinate of a weight vector vanishes where the weights differ. -/
theorem wz [IsDomain R] {a b y : R} (h : a * y = b * y) (hab : a - b ≠ 0) : y = 0 :=
  (mul_eq_zero.mp (by linear_combination h : (a - b) * y = 0)).resolve_left hab

@[simp] theorem mL_apply (q : R) (c : Fin 3) (f : WW → R) (x : WW) :
    mL q c f x = (if x.1 = c then q else 1) * (if x.2 = c then q else 1) * f x := rfl

theorem mL_ew (q : R) (c i j : Fin 3) :
    mL q c (ew i j) = ((if i = c then q else 1) * (if j = c then q else 1)) • ew i j := by
  funext x
  by_cases h : x = (i, j)
  · subst h; simp [ew]
  · simp [ew, h]

/-- The six nonvanishing weight differences. -/
theorem dfacts [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) :
    q - 1 ≠ 0 ∧ 1 - q ≠ 0 ∧ q * q - q ≠ 0 ∧ q - q * q ≠ 0 ∧ q * q - 1 ≠ 0 ∧ 1 - q * q ≠ 0 := by
  have hq0 : q ≠ 0 := by rintro rfl; simp at hq
  have d21 : q * q - q ≠ 0 := by
    have : q * q - q = q * (q - 1) := by ring
    rw [this]; exact mul_ne_zero hq0 h1
  have d20 : q * q - 1 ≠ 0 := by
    have : q * q - 1 = (q - 1) * (q + 1) := by ring
    rw [this]; exact mul_ne_zero h1 h2
  exact ⟨h1, fun h => h1 (by linear_combination -h), d21,
    fun h => d21 (by linear_combination -h), d20, fun h => d20 (by linear_combination -h)⟩

set_option maxHeartbeats 1000000 in
theorem m3_L₀E₁ (q qi : R) (x : WW → R) :
    mL q 0 (mE₁ q qi x) = q • mE₁ q qi (mL q 0 x) := by
  apply ww_ext <;> simp [mE₁] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_L₁E₁ {q qi : R} (hq : q * qi = 1) (x : WW → R) :
    mL q 1 (mE₁ q qi x) = qi • mE₁ q qi (mL q 1 x) := by
  apply ww_ext <;> simp [mE₁] <;> (first | ring1 | grind)

set_option maxHeartbeats 1000000 in
theorem m3_L₀E₂ (q qi : R) (x : WW → R) :
    mL q 0 (mE₂ q qi x) = mE₂ q qi (mL q 0 x) := by
  apply ww_ext <;> simp [mE₂] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_L₁E₂ {q qi : R} (hq : q * qi = 1) (x : WW → R) :
    mL q 1 (mE₂ q qi x) = q • mE₂ q qi (mL q 1 x) := by
  apply ww_ext <;> simp [mE₂] <;> (first | ring1 | grind)

theorem m3_w_s0 (q : R) :
    IsWt (mL q 0) (mL q 1) (q * q) 1 (ew 0 0 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

theorem m3_w_s1 (q : R) :
    IsWt (mL q 0) (mL q 1) 1 (q * q) (ew 1 1 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

theorem m3_w_s2 (q : R) :
    IsWt (mL q 0) (mL q 1) 1 1 (ew 2 2 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

theorem m3_w_p01 (q : R) :
    IsWt (mL q 0) (mL q 1) q q (ew 0 1 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

theorem m3_w_p02 (q : R) :
    IsWt (mL q 0) (mL q 1) q 1 (ew 0 2 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

theorem m3_w_p12 (q : R) :
    IsWt (mL q 0) (mL q 1) 1 q (ew 1 2 : WW → R) := by
  constructor <;> rw [mL_ew] <;> simp (config := { decide := true })

set_option maxHeartbeats 1000000 in
theorem m3_decomp (q : R) (x : WW → R) :
    ∃ y₀ y₁ y₂ y₀₁ y₀₂ y₁₂ : WW → R, x = y₀ + y₁ + y₂ + y₀₁ + y₀₂ + y₁₂ ∧
      IsWt (mL q 0) (mL q 1) (q * q) 1 y₀ ∧ IsWt (mL q 0) (mL q 1) 1 (q * q) y₁ ∧
      IsWt (mL q 0) (mL q 1) 1 1 y₂ ∧ IsWt (mL q 0) (mL q 1) q q y₀₁ ∧
      IsWt (mL q 0) (mL q 1) q 1 y₀₂ ∧ IsWt (mL q 0) (mL q 1) 1 q y₁₂ := by
  refine ⟨x (0, 0) • ew 0 0, x (1, 1) • ew 1 1, x (2, 2) • ew 2 2,
    x (0, 1) • ew 0 1 + x (1, 0) • ew 1 0, x (0, 2) • ew 0 2 + x (2, 0) • ew 2 0,
    x (1, 2) • ew 1 2 + x (2, 1) • ew 2 1, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply ww_ext <;> simp [ew]
  all_goals (constructor <;> simp (config := { decide := true }) only [map_add, map_smul, mL_ew,
    if_true, if_false, one_mul, mul_one] <;> module)

set_option maxHeartbeats 1000000 in
theorem m3_sp_s0 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) (q * q) 1 y → ∃ r : R, y = r • (ew 0 0 : WW → R) := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 1) : q * y (0, 1) = q * q * y (0, 1)) d12
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 2) : q * y (0, 2) = q * q * y (0, 2)) d12
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 0) : q * y (1, 0) = q * q * y (1, 0)) d12
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 1) : 1 * y (1, 1) = q * q * y (1, 1)) d02
  have z12 : y (1, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 2) : 1 * y (1, 2) = q * q * y (1, 2)) d02
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 0) : q * y (2, 0) = q * q * y (2, 0)) d12
  have z21 : y (2, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 1) : 1 * y (2, 1) = q * q * y (2, 1)) d02
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 2) : 1 * y (2, 2) = q * q * y (2, 2)) d02
  refine ⟨y (0, 0), ?_⟩
  apply ww_ext <;> simp [ew, z01, z02, z10, z11, z12, z20, z21, z22]

set_option maxHeartbeats 1000000 in
theorem m3_sp_s1 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) 1 (q * q) y → ∃ r : R, y = r • (ew 1 1 : WW → R) := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = 1 * y (0, 0)) d20
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 1) : q * y (0, 1) = 1 * y (0, 1)) d10
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 2) : q * y (0, 2) = 1 * y (0, 2)) d10
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 0) : q * y (1, 0) = 1 * y (1, 0)) d10
  have z12 : y (1, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 2) : q * y (1, 2) = q * q * y (1, 2)) d12
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 0) : q * y (2, 0) = 1 * y (2, 0)) d10
  have z21 : y (2, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 1) : q * y (2, 1) = q * q * y (2, 1)) d12
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 2) : 1 * y (2, 2) = q * q * y (2, 2)) d02
  refine ⟨y (1, 1), ?_⟩
  apply ww_ext <;> simp [ew, z00, z01, z02, z10, z12, z20, z21, z22]

set_option maxHeartbeats 1000000 in
theorem m3_sp_s2 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) 1 1 y → ∃ r : R, y = r • (ew 2 2 : WW → R) := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = 1 * y (0, 0)) d20
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 1) : q * y (0, 1) = 1 * y (0, 1)) d10
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 2) : q * y (0, 2) = 1 * y (0, 2)) d10
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 0) : q * y (1, 0) = 1 * y (1, 0)) d10
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 1) : q * q * y (1, 1) = 1 * y (1, 1)) d20
  have z12 : y (1, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 2) : q * y (1, 2) = 1 * y (1, 2)) d10
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 0) : q * y (2, 0) = 1 * y (2, 0)) d10
  have z21 : y (2, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 1) : q * y (2, 1) = 1 * y (2, 1)) d10
  refine ⟨y (2, 2), ?_⟩
  apply ww_ext <;> simp [ew, z00, z01, z02, z10, z11, z12, z20, z21]

set_option maxHeartbeats 1000000 in
theorem m3_sp_p01 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) q q y → ∃ r t : R, y = r • mE₁ q qi (ew 1 1) + t • ew 0 1 := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = q * y (0, 0)) d21
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (0, 2) : 1 * y (0, 2) = q * y (0, 2)) d01
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 1) : 1 * y (1, 1) = q * y (1, 1)) d01
  have z12 : y (1, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 2) : 1 * y (1, 2) = q * y (1, 2)) d01
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 0) : 1 * y (2, 0) = q * y (2, 0)) d01
  have z21 : y (2, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 1) : 1 * y (2, 1) = q * y (2, 1)) d01
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 2) : 1 * y (2, 2) = q * y (2, 2)) d01
  refine ⟨y (1, 0), y (0, 1) - qi * y (1, 0), ?_⟩
  apply ww_ext <;> simp [ew, mE₁, z00, z02, z11, z12, z20, z21, z22] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_sp_p02 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) q 1 y → ∃ r t : R, y = r • mE₁ q qi (mE₂ q qi (ew 2 2)) + t • ew 0 2 := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = q * y (0, 0)) d21
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (0, 1) : q * y (0, 1) = 1 * y (0, 1)) d10
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 0) : q * y (1, 0) = 1 * y (1, 0)) d10
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 1) : 1 * y (1, 1) = q * y (1, 1)) d01
  have z12 : y (1, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 2) : 1 * y (1, 2) = q * y (1, 2)) d01
  have z21 : y (2, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 1) : 1 * y (2, 1) = q * y (2, 1)) d01
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 2) : 1 * y (2, 2) = q * y (2, 2)) d01
  refine ⟨y (2, 0), y (0, 2) - qi * y (2, 0), ?_⟩
  apply ww_ext <;> simp [ew, mE₁, mE₂, z00, z01, z10, z11, z12, z21, z22] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_sp_p12 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) 1 q y → ∃ r t : R, y = r • mE₂ q qi (ew 2 2) + t • ew 1 2 := by
  intro hy
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = 1 * y (0, 0)) d20
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 1) : q * y (0, 1) = 1 * y (0, 1)) d10
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 2) : q * y (0, 2) = 1 * y (0, 2)) d10
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 0) : q * y (1, 0) = 1 * y (1, 0)) d10
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 1) : q * q * y (1, 1) = q * y (1, 1)) d21
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 0) : q * y (2, 0) = 1 * y (2, 0)) d10
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 2) : 1 * y (2, 2) = q * y (2, 2)) d01
  refine ⟨y (2, 1), y (1, 2) - qi * y (2, 1), ?_⟩
  apply ww_ext <;> simp [ew, mE₂, z00, z01, z02, z10, z11, z20, z22] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_prim [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0) (h2 : q + 1 ≠ 0) (y : WW → R) :
    IsWt (mL q 0) (mL q 1) 1 q y → mE₂ q qi y = 0 →
      ∃ r : R, y = r • (mH q qi (ew 1 2) - qi • (ew 1 2 : WW → R)) := by
  intro hy hE
  obtain ⟨d10, d01, d21, d12, d20, d02⟩ := dfacts hq h1 h2
  have z00 : y (0, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 0) : q * q * y (0, 0) = 1 * y (0, 0)) d20
  have z01 : y (0, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 1) : q * y (0, 1) = 1 * y (0, 1)) d10
  have z02 : y (0, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (0, 2) : q * y (0, 2) = 1 * y (0, 2)) d10
  have z10 : y (1, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (1, 0) : q * y (1, 0) = 1 * y (1, 0)) d10
  have z11 : y (1, 1) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (1, 1) : q * q * y (1, 1) = q * y (1, 1)) d21
  have z20 : y (2, 0) = 0 := wz (by simpa [mL_apply] using congrFun hy.1 (2, 0) : q * y (2, 0) = 1 * y (2, 0)) d10
  have z22 : y (2, 2) = 0 := wz (by simpa [mL_apply] using congrFun hy.2 (2, 2) : 1 * y (2, 2) = q * y (2, 2)) d01
  have k := congrFun hE (1, 1)
  simp [mE₂] at k
  refine ⟨y (2, 1), ?_⟩
  apply ww_ext <;> simp [mH, ew, z00, z01, z02, z10, z11, z20, z22] <;> (first | ring1 | grind)

set_option maxHeartbeats 1000000 in
theorem m3_hecke {q qi : R} (hq : q * qi = 1) (x : WW → R) :
    mH q qi (mH q qi x) = (qi - q) • mH q qi x + x := by
  apply ww_ext <;> simp [mH] <;> (first | ring1 | grind)

set_option maxHeartbeats 1000000 in
theorem m3_gL₀ (q qi : R) (x : WW → R) :
    mH q qi (mL q 0 x) = mL q 0 (mH q qi x) := by
  apply ww_ext <;> simp [mH] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_gL₁ (q qi : R) (x : WW → R) :
    mH q qi (mL q 1 x) = mL q 1 (mH q qi x) := by
  apply ww_ext <;> simp [mH] <;> ring

set_option maxHeartbeats 1000000 in
theorem m3_gE₁ {q qi : R} (hq : q * qi = 1) (x : WW → R) :
    mH q qi (mE₁ q qi x) = mE₁ q qi (mH q qi x) := by
  apply ww_ext <;> simp [mH, mE₁] <;> (first | ring1 | grind)

set_option maxHeartbeats 1000000 in
theorem m3_gE₂ {q qi : R} (hq : q * qi = 1) (x : WW → R) :
    mH q qi (mE₂ q qi x) = mE₂ q qi (mH q qi x) := by
  apply ww_ext <;> simp [mH, mE₂] <;> (first | ring1 | grind)

/-- The model of the `gl₃` axioms over a commutative domain, `q * qi = 1`, `q ≠ 1`, `q ≠ -1`. -/
noncomputable def model3 [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) : TwoStrand3 R (WW → R) where
  q := q
  qi := qi
  L₀ := mL q 0
  L₁ := mL q 1
  E₁ := mE₁ q qi
  E₂ := mE₂ q qi
  g := mH q qi
  s₀ := ew 0 0
  s₁ := ew 1 1
  s₂ := ew 2 2
  n₀₁ := ew 0 1
  n₀₂ := ew 0 2
  n₁₂ := ew 1 2
  hq := hq
  L₀E₁ := m3_L₀E₁ q qi
  L₁E₁ := m3_L₁E₁ hq
  L₀E₂ := m3_L₀E₂ q qi
  L₁E₂ := m3_L₁E₂ hq
  w₀ := m3_w_s0 q
  w₁ := m3_w_s1 q
  w₂ := m3_w_s2 q
  w₀₁ := m3_w_p01 q
  w₀₂ := m3_w_p02 q
  w₁₂ := m3_w_p12 q
  decomp := m3_decomp q
  sp₀ := m3_sp_s0 hq h1 h2
  sp₁ := m3_sp_s1 hq h1 h2
  sp₂ := m3_sp_s2 hq h1 h2
  sp₀₁ := m3_sp_p01 hq h1 h2
  sp₀₂ := m3_sp_p02 hq h1 h2
  sp₁₂ := m3_sp_p12 hq h1 h2
  E₁E₁s₁ := by apply ww_ext <;> simp [mE₁, ew] <;> ring
  E₂E₂s₂ := by apply ww_ext <;> simp [mE₂, ew] <;> ring
  E₂n₁₂ := by apply ww_ext <;> simp [mE₂, ew]
  E₁n₁₂ := by apply ww_ext <;> simp [mE₁, ew]
  E₂n₀₂ := by apply ww_ext <;> simp [mE₂, ew]
  prim := m3_prim hq h1 h2
  s₀_free r hr := by simpa [ew] using congrFun hr (0, 0)
  s₁_free r hr := by simpa [ew] using congrFun hr (1, 1)
  hecke := m3_hecke hq
  gL₀ := m3_gL₀ q qi
  gL₁ := m3_gL₁ q qi
  gE₁ := m3_gE₁ hq
  gE₂ := m3_gE₂ hq
  gs₀ := by apply ww_ext <;> simp [mH, ew]
  gs₁ := by apply ww_ext <;> simp [mH, ew]
  gs₂ := by apply ww_ext <;> simp [mH, ew]

/-- **Two-strand Jimbo commutant on `W ⊗ W`.** Over a commutative domain with `q * qi = 1` and
`q ≠ 0, ±1`, `q² ≠ -1`, every endomorphism of `W ⊗ W` commuting with `L₀, L₁, ΔE₁, ΔE₂` is
`u + v g`. -/
theorem gl3_commutant [IsDomain R] {q qi : R} (hq : q * qi = 1) (h1 : q - 1 ≠ 0)
    (h2 : q + 1 ≠ 0) (h3 : q ^ 2 + 1 ≠ 0) (T : Module.End R (WW → R))
    (hL₀ : ∀ x, T (mL q 0 x) = mL q 0 (T x)) (hL₁ : ∀ x, T (mL q 1 x) = mL q 1 (T x))
    (hE₁ : ∀ x, T (mE₁ q qi x) = mE₁ q qi (T x)) (hE₂ : ∀ x, T (mE₂ q qi x) = mE₂ q qi (T x)) :
    ∃ u v : R, T = u • (1 : Module.End R (WW → R)) + v • mH q qi := by
  have hqi : q + qi ≠ 0 := by
    intro h; apply h3; linear_combination q * h - hq
  exact (model3 hq h1 h2).commutant_eq_span T hqi hL₀ hL₁ hE₁ hE₂

end QOU.StandardModel.GaugeCommutantHighestWeight
