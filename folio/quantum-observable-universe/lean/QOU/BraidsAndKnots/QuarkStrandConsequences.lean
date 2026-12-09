import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# QOU.SchurWeyl.QuarkStrandConsequences — what "quark = strand" forces

Bean `qou-qs1d` / `qou-qs4c` (epic `qou-qs0e`). Restated over generic integral domains and
strictly linearly ordered integral domains `[CommRing K]` (`§7c`, Stage `T2`), with unit
parameter `q : Kˣ`.

LaTeX label: `prop:quark-strand-consequences`
-/

namespace QOU.SchurWeyl.QuarkStrandConsequences

section Generic

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The product eigenvalue `q²` is a Hecke eigenvalue at `q` (i.e. `q` or `-q⁻¹`) only if
`q = 1` or `q³ = -1`. -/
theorem tensor_eigenvalue_not_hecke (q : Kˣ)
    (h : (q : K) ^ 2 = (q : K) ∨ (q : K) ^ 2 = -((q⁻¹ : Kˣ) : K)) :
    (q : K) = 1 ∨ (q : K) ^ 3 = -1 := by
  rcases h with h | h
  · left
    have h' : (q : K) * ((q : K) - 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp h' with h0 | h1
    · exact absurd h0 (Units.ne_zero q)
    · exact sub_eq_zero.mp h1
  · right
    calc
      (q : K) ^ 3 = (q : K) * (q : K) ^ 2 := by ring
      _ = (q : K) * (-((q⁻¹ : Kˣ) : K)) := by rw [h]
      _ = -((q : K) * ((q⁻¹ : Kˣ) : K)) := by ring
      _ = -1 := by rw [q.mul_inv]

/-- Three pairwise distinct elements cannot all satisfy one monic quadratic `x² = a x + b`. -/
theorem three_eigenvalues_no_quadratic (e₁ e₂ e₃ a b : K)
    (h₁₂ : e₁ ≠ e₂) (h₁₃ : e₁ ≠ e₃) (h₂₃ : e₂ ≠ e₃)
    (r₁ : e₁ ^ 2 = a * e₁ + b) (r₂ : e₂ ^ 2 = a * e₂ + b) (r₃ : e₃ ^ 2 = a * e₃ + b) :
    False := by
  have k₁₂ : (e₁ - e₂) * (e₁ + e₂ - a) = 0 := by linear_combination r₁ - r₂
  have k₁₃ : (e₁ - e₃) * (e₁ + e₃ - a) = 0 := by linear_combination r₁ - r₃
  have a₁ : e₁ + e₂ - a = 0 :=
    (mul_eq_zero.mp k₁₂).resolve_left (sub_ne_zero.mpr h₁₂)
  have a₂ : e₁ + e₃ - a = 0 :=
    (mul_eq_zero.mp k₁₃).resolve_left (sub_ne_zero.mpr h₁₃)
  exact h₂₃ (by linear_combination a₁ - a₂)

end Generic

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [IsDomain K]

/-- For `1 < q`, the three eigenvalues `q², -1, q⁻²` of `R_A ⊗ R_B` are pairwise distinct. -/
theorem tensor_hecke_eigenvalues_distinct (q : Kˣ) (hq : (1 : K) < (q : K)) :
    (q : K) ^ 2 ≠ -1 ∧ (q : K) ^ 2 ≠ ((q⁻¹ : Kˣ) : K) ^ 2 ∧
      (-1 : K) ≠ ((q⁻¹ : Kˣ) : K) ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · have hpos : (0 : K) < (q : K) ^ 2 := sq_pos_of_ne_zero (Units.ne_zero q)
    intro h; linarith
  · intro h
    have hq2_gt1 : (1 : K) < (q : K) ^ 2 := by nlinarith
    have hq4_gt1 : (1 : K) < (q : K) ^ 4 := by nlinarith
    have hq4_eq1 : (q : K) ^ 4 = 1 := by
      calc
        (q : K) ^ 4 = (q : K) ^ 2 * (q : K) ^ 2 := by ring
        _ = (q : K) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 2 := by rw [h]
        _ = ((q : K) * ((q⁻¹ : Kˣ) : K)) ^ 2 := by ring
        _ = 1 := by rw [q.mul_inv]; ring
    linarith
  · have hpos : (0 : K) < ((q⁻¹ : Kˣ) : K) ^ 2 := sq_pos_of_ne_zero (Units.ne_zero q⁻¹)
    intro h; linarith

/-- **The factor-wise crossing on a two-factor strand space obeys no Hecke relation for
`1 < q`**: no `a, b` make all three eigenvalues `q², -1, q⁻²` roots of `x² = a x + b`. -/
theorem tensor_crossing_not_hecke (q : Kˣ) (hq : (1 : K) < (q : K)) (a b : K)
    (r₁ : ((q : K) ^ 2) ^ 2 = a * (q : K) ^ 2 + b)
    (r₂ : (-1 : K) ^ 2 = a * (-1) + b)
    (r₃ : (((q⁻¹ : Kˣ) : K) ^ 2) ^ 2 = a * ((q⁻¹ : Kˣ) : K) ^ 2 + b) : False := by
  obtain ⟨h₁₂, h₁₃, h₂₃⟩ := tensor_hecke_eigenvalues_distinct q hq
  exact three_eigenvalues_no_quadratic _ _ _ a b h₁₂ h₁₃ h₂₃ r₁ r₂ r₃

end Ordered

/-! ### Result 2: integer charge and triality -/

/-- Strand labels: two flavours of quark and their antiquarks. -/
inductive Strand
  | u | d | ubar | dbar
  deriving DecidableEq, Repr

open Strand

/-- Three times the electric charge (imported SM values). -/
def charge3 : Strand → ℤ
  | u => 2 | d => -1 | ubar => -2 | dbar => 1

/-- `+1` for a quark strand, `-1` for an antiquark strand. -/
def quarkNumber : Strand → ℤ
  | u => 1 | d => 1 | ubar => -1 | dbar => -1

theorem charge3_mod_three (s : Strand) :
    ((charge3 s : ℤ) : ZMod 3) = -((quarkNumber s : ℤ) : ZMod 3) := by
  cases s <;> decide

/-- Total `3Q ≡ −(n_q − n_q̄) (mod 3)` for any list of strands. -/
theorem charge3_sum_mod_three (l : List Strand) :
    (((l.map charge3).sum : ℤ) : ZMod 3) = -(((l.map quarkNumber).sum : ℤ) : ZMod 3) := by
  induction l with
  | nil => simp
  | cons s l ih =>
    simp only [List.map_cons, List.sum_cons, Int.cast_add, ih, charge3_mod_three]
    ring

/-- **Integer total charge ⟺ zero triality**: `3 ∣ 3Q` iff `3 ∣ n_q − n_q̄`. -/
theorem integer_charge_iff_triality (l : List Strand) :
    (3 : ℤ) ∣ (l.map charge3).sum ↔ (3 : ℤ) ∣ (l.map quarkNumber).sum := by
  rw [show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, ← ZMod.intCast_zmod_eq_zero_iff_dvd,
    ← ZMod.intCast_zmod_eq_zero_iff_dvd, charge3_sum_mod_three, neg_eq_zero]

example : ([u, u, d].map charge3).sum = 3 ∧ ([u, u, u].map charge3).sum = 6 ∧
    ([d, d, d].map charge3).sum = -3 ∧ ¬ (3 : ℤ) ∣ ([u].map charge3).sum := by decide

end QOU.SchurWeyl.QuarkStrandConsequences
