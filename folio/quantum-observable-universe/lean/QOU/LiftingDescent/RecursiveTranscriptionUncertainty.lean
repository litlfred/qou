import QOU.LiftingDescent.CrossedModuleSurfaceHolonomy
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs

/-!
# A recursive uncertainty for transcription, built from the central leftover

* `leftover_mem_ker`, `leftover_central`: if a cell and the ordered product of its pieces have the
  same observable image, what is left over lies in the kernel of the feedback and is central.
* `leftover_refine`: when a cell is refined twice, the two leftovers multiply.
* `bound`: `E 0 = ε`, `E (n+1) = L n * E n + δ n`. The input error `ε` is a variable.
* `error_le_bound`, `bound_eq`: the recursion is an upper bound, with its closed form.
* `bound_hbar`: for `L = 1` and `δ n = D * ħ ^ n` with `q * (1 - ħ) = 1` the bound is
  `ε + D * q * (1 - ħ ^ n)`, hence at most `ε + D * q` at every level.
* `bracket_nested`: the brackets `x n ± w n` are nested when `w n = d n + w (n+1)`.
* `order_safe`, `flip_needs_overlap`: a choice between two costs can flip only if the two
  uncertainties together reach the difference of the costs.

-- Ref: [yekutieli2010] arXiv:1007.1250v4, Theorems 0.4.2 and 0.5
-/

set_option autoImplicit false

namespace QOU.LiftingDescent.RecursiveUncertainty

open Finset QOU.LiftingDescent.CrossedModuleSurfaceHolonomy

section Leftover

variable {G H : Type*} [Group G] [Group H] (C : CrossedModule G H)

/-- What is left over when a cell `h` is replaced by the ordered product of its pieces. -/
def leftover (h : H) (pieces : List H) : H := pieces.prod * h⁻¹

theorem leftover_mem_ker (h : H) (pieces : List H)
    (hobs : (pieces.map C.Φ).prod = C.Φ h) : leftover h pieces ∈ C.Φ.ker := by
  rw [MonoidHom.mem_ker, leftover, map_mul, map_inv, map_list_prod, hobs, mul_inv_cancel]

theorem leftover_central (h : H) (pieces : List H)
    (hobs : (pieces.map C.Φ).prod = C.Φ h) : leftover h pieces ∈ Subgroup.center H :=
  ker_le_center C (leftover_mem_ker C h pieces hobs)

/-- Replace each piece by its own pieces: the leftovers of the pieces, being central, collect into
one product, times the leftover of the cell. -/
theorem leftover_refine (h : H) (cells : List (H × List H))
    (hobs : ∀ c ∈ cells, (c.2.map C.Φ).prod = C.Φ c.1) :
    leftover h (cells.map fun c => c.2.prod) =
      (cells.map fun c => leftover c.1 c.2).prod * leftover h (cells.map Prod.fst) := by
  have key : (cells.map fun c => c.2.prod).prod =
      (cells.map fun c => leftover c.1 c.2).prod * (cells.map Prod.fst).prod := by
    induction cells with
    | nil => simp
    | cons c cs ih =>
      have hc : c.2.prod = leftover c.1 c.2 * c.1 := by simp [leftover]
      have hz : ∀ d ∈ cs, leftover d.1 d.2 ∈ Subgroup.center H := fun d hd =>
        leftover_central C d.1 d.2 (hobs d (List.mem_cons_of_mem _ hd))
      have hZ : (cs.map fun d => leftover d.1 d.2).prod ∈ Subgroup.center H := by
        refine list_prod_mem fun x hx => ?_
        obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
        exact hz d hd
      have hcomm := Subgroup.mem_center_iff.mp hZ c.1
      rw [List.map_cons, List.prod_cons, ih fun d hd => hobs d (List.mem_cons_of_mem _ hd), hc,
        List.map_cons, List.prod_cons, List.map_cons, List.prod_cons]
      calc leftover c.1 c.2 * c.1 * ((cs.map fun d => leftover d.1 d.2).prod * _)
          = leftover c.1 c.2 * (c.1 * (cs.map fun d => leftover d.1 d.2).prod) *
              (cs.map Prod.fst).prod := by simp only [mul_assoc]
        _ = _ := by rw [hcomm]; simp only [mul_assoc]
  unfold leftover at key ⊢
  rw [key, mul_assoc]

end Leftover

section Recursion

variable {R : Type*} [CommRing R]

/-- The recursive uncertainty: input error `ε`, transport factor `L n`, leftover size `δ n`. -/
def bound (ε : R) (L δ : ℕ → R) : ℕ → R
  | 0 => ε
  | n + 1 => L n * bound ε L δ n + δ n

theorem bound_eq (ε : R) (L δ : ℕ → R) (n : ℕ) :
    bound ε L δ n =
      (∏ i ∈ range n, L i) * ε + ∑ k ∈ range n, (∏ j ∈ Ico (k + 1) n, L j) * δ k := by
  induction n with
  | zero => simp [bound]
  | succ n ih =>
    have hs : ∑ k ∈ range n, (∏ j ∈ Ico (k + 1) (n + 1), L j) * δ k =
        L n * ∑ k ∈ range n, (∏ j ∈ Ico (k + 1) n, L j) * δ k := by
      rw [mul_sum]
      refine sum_congr rfl fun k hk => ?_
      rw [prod_Ico_succ_top (Nat.succ_le_of_lt (mem_range.mp hk))]
      ring
    rw [bound, ih, prod_range_succ, sum_range_succ, hs]
    simp only [Ico_self, prod_empty]
    ring

/-- With the filtration unit `ħ ^ n` as the leftover size, and `q * (1 - ħ) = 1`. -/
theorem bound_hbar (ε D q ħ : R) (hq : q * (1 - ħ) = 1) (n : ℕ) :
    bound ε (fun _ => 1) (fun k => D * ħ ^ k) n = ε + D * q * (1 - ħ ^ n) := by
  induction n with
  | zero => simp [bound]
  | succ n ih =>
    rw [bound, ih, pow_succ]
    linear_combination (-(D * ħ ^ n)) * hq

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem error_le_bound (e : ℕ → R) (ε : R) (L δ : ℕ → R) (hL : ∀ n, 0 ≤ L n) (h0 : e 0 ≤ ε)
    (hs : ∀ n, e (n + 1) ≤ L n * e n + δ n) (n : ℕ) : e n ≤ bound ε L δ n := by
  induction n with
  | zero => exact h0
  | succ n ih => exact (hs n).trans (by
      have := mul_le_mul_of_nonneg_left ih (hL n)
      simp only [bound]; linarith)

/-- The bound with the filtration unit never exceeds `ε + D * q`, at any level. -/
theorem bound_hbar_le (ε D q ħ : R) (hq : q * (1 - ħ) = 1) (hD : 0 ≤ D) (hq0 : 0 ≤ q)
    (hh : 0 ≤ ħ) (n : ℕ) :
    bound ε (fun _ => 1) (fun k => D * ħ ^ k) n ≤ ε + D * q := by
  rw [bound_hbar ε D q ħ hq]
  have := mul_nonneg (mul_nonneg hD hq0) (pow_nonneg hh n)
  linarith

/-- The input error is a floor: refining never brings the bound below it. -/
theorem input_le_bound (ε : R) (δ : ℕ → R) (hδ : ∀ n, 0 ≤ δ n) (n : ℕ) :
    ε ≤ bound ε (fun _ => 1) δ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => simp only [bound, one_mul]; linarith [hδ n]

/-- Brackets built from the leftovers still to come are nested. -/
theorem bracket_nested (x d w : ℕ → R) (hx : ∀ n, |x (n + 1) - x n| ≤ d n)
    (hw : ∀ n, w n = d n + w (n + 1)) (n : ℕ) :
    x n - w n ≤ x (n + 1) - w (n + 1) ∧ x (n + 1) + w (n + 1) ≤ x n + w n := by
  have h := abs_le.mp (hx n)
  constructor <;> linarith [hw n, h.1, h.2]

/-- The choice is safe when the costs differ by more than both uncertainties together. -/
theorem order_safe (a b a' b' u v : R) (ha : |a' - a| ≤ u) (hb : |b' - b| ≤ v)
    (h : u + v < b - a) : a' < b' := by
  linarith [(abs_le.mp ha).2, (abs_le.mp hb).1]

theorem flip_needs_overlap (a b a' b' u v : R) (ha : |a' - a| ≤ u) (hb : |b' - b| ≤ v)
    (hflip : b' ≤ a') : b - a ≤ u + v :=
  not_lt.mp fun h => absurd (order_safe a b a' b' u v ha hb h) (not_lt.mpr hflip)

/-- When the two uncertainties do reach the difference, some admissible values do flip. -/
theorem flip_possible (a b u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (h : b - a ≤ u + v) :
    ∃ a' b', |a' - a| ≤ u ∧ |b' - b| ≤ v ∧ b' ≤ a' :=
  ⟨a + u, b - v, by simp [abs_of_nonneg hu], by simp [abs_of_nonneg hv], by linarith⟩

end Recursion

section Unseen

/-- **What no photon sees.** Let `e` be an element on which every `x` acts by a scalar `χ x`, and
let `T` be a trace functional with `T e = 0`. Then adding any multiple of `e` to the particle `p`
changes no reading `T (x * p)`. -/
theorem reading_unchanged {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (T : A →ₗ[R] R)
    (e : A) (χ : A → R) (he : ∀ x, x * e = χ x • e) (hT : T e = 0) (x p : A) (c : R) :
    T (x * (p + c • e)) = T (x * p) := by
  rw [mul_add, mul_smul_comm, he, map_add, map_smul, map_smul, hT]
  simp

end Unseen

end QOU.LiftingDescent.RecursiveUncertainty
