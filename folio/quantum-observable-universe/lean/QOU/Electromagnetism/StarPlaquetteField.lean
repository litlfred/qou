import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Electromagnetism.FieldEnergyForm

/-!
# The photon field on the star lattice, and its static part

A lattice is an additive commutative group `Λ` with five steps `p a` (for Bring's lattice their sum is
zero). A potential gives a value `A a x` to the link from `x` to `x + p a`. The smallest closed loops
are the parallelograms of two steps, with field strength `F p A a b x`.

* `F_gauge`: `F` does not see a gradient.
* `action_add`: on a finite lattice the first variation of `∑ F²` is `4 ∑ E · a`, with `E` the
  divergence of `F` (`div`).
* `div_div`: the current of a solution is conserved.
* `static_equation`: for a potential on the links of `p 0` alone that does not change along `p 0`,
  the whole field equation is one equation: the nearest-neighbour Laplacian with equal weights. The
  equations of the other four links hold by themselves.
* `loop_gauge`, `loop_const`: the closed loop of the five steps is gauge invariant and sees the sum
  of a constant potential.
* `fifth_component`: at wave vector `k` the parallelograms give the part `B` of sum zero the energy of
  the photon, and the remaining part `s` the energy `10 s² |k|²` of a scalar without mass.

Everything is over a commutative ring. Not claimed: that the model contains this field or action.
-/

namespace QOU.Electromagnetism.StarPlaquetteField

open Finset

variable {R Λ : Type*} [CommRing R] [AddCommGroup Λ]

/-- The field strength of the parallelogram of `p a` and `p b` at `x`. -/
def F (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (a b : Fin 5) (x : Λ) : R :=
  A a x + A b (x + p a) - A a (x + p b) - A b x

/-- The gradient of a function on the sites. -/
def grad (p : Fin 5 → Λ) (g : Λ → R) (a : Fin 5) (x : Λ) : R := g (x + p a) - g x

/-- The divergence of the field strength on the link `a` at `x`. -/
def div (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (a : Fin 5) (x : Λ) : R :=
  ∑ b, (F p A a b x - F p A a b (x - p b))

theorem F_antisymm (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (a b : Fin 5) (x : Λ) :
    F p A b a x = -F p A a b x := by simp only [F]; ring

/-- **Gauge invariance.** -/
theorem F_gauge (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (g : Λ → R) (a b : Fin 5) (x : Λ) :
    F p (fun a x => A a x + grad p g a x) a b x = F p A a b x := by
  simp only [F, grad, add_right_comm x (p b) (p a)]; ring

/-- **The current is conserved.** -/
theorem div_div (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (x : Λ) :
    ∑ a, (div p A a x - div p A a (x - p a)) = 0 := by
  let f (a b : Fin 5) : R := F p A a b x - F p A a b (x - p b)
    - (F p A a b (x - p a) - F p A a b (x - p a - p b))
  have hf : ∀ a b, f b a = -f a b := fun a b => by
    simp only [f, F_antisymm p A a b, sub_right_comm x (p b) (p a)]; ring
  have hd : ∀ a, f a a = 0 := fun a => by simp only [f, F]; ring
  have e : ∑ a, (div p A a x - div p A a (x - p a)) = ∑ a, ∑ b, f a b :=
    sum_congr rfl fun a _ => by rw [div, div, ← sum_sub_distrib]
  rw [e]
  simp only [Fin.sum_univ_five, hd]
  linear_combination hf 0 1 + hf 0 2 + hf 0 3 + hf 0 4 + hf 1 2 + hf 1 3 + hf 1 4 + hf 2 3
    + hf 2 4 + hf 3 4

/-! ## The field equation from the action -/

section Action

variable [Fintype Λ]

/-- The sum of the squares of the field strength. -/
def action (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) : R := ∑ x, ∑ a, ∑ b, F p A a b x ^ 2

/-- Summation by parts. -/
theorem sum_F_mul (p : Fin 5 → Λ) (A δ : Fin 5 → Λ → R) :
    ∑ x, ∑ a, ∑ b, F p A a b x * F p δ a b x = 2 * ∑ x, ∑ a, div p A a x * δ a x := by
  have half : ∑ x, ∑ a, ∑ b, F p A a b x * (δ a x - δ a (x + p b))
      = ∑ x, ∑ a, div p A a x * δ a x := by
    simp only [sum_comm (s := (univ : Finset Λ)), div, sum_mul]
    refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
    simp only [mul_sub, sub_mul, sum_sub_distrib]
    congr 1
    refine Fintype.sum_equiv (Equiv.addRight (p b)) _ _ fun x => ?_
    simp
  have swap : ∑ x, ∑ a, ∑ b, F p A a b x * (δ b x - δ b (x + p a))
      = -∑ x, ∑ a, ∑ b, F p A a b x * (δ a x - δ a (x + p b)) := by
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun x _ => ?_
    rw [sum_comm, ← sum_neg_distrib]
    refine sum_congr rfl fun a _ => ?_
    rw [← sum_neg_distrib]
    refine sum_congr rfl fun b _ => ?_
    rw [F_antisymm]; ring
  have e : ∀ x a b, F p A a b x * F p δ a b x =
      F p A a b x * (δ a x - δ a (x + p b)) - F p A a b x * (δ b x - δ b (x + p a)) :=
    fun x a b => by rw [F, F]; ring
  simp only [e, sum_sub_distrib]
  rw [swap, half]; ring

/-- **The first variation.** So `div p A = J` is the field equation. -/
theorem action_add (p : Fin 5 → Λ) (A δ : Fin 5 → Λ → R) :
    action p (fun a x => A a x + δ a x)
      = action p A + 4 * (∑ x, ∑ a, div p A a x * δ a x) + action p δ := by
  have e : ∀ x a b, F p (fun a x => A a x + δ a x) a b x ^ 2 =
      F p A a b x ^ 2 + 2 * (F p A a b x * F p δ a b x) + F p δ a b x ^ 2 := fun x a b => by
    simp only [F]; ring
  simp only [action, e, sum_add_distrib, ← mul_sum]
  rw [sum_F_mul]; ring

end Action

/-! ## A charge at rest -/

/-- The potential of a charge at rest: only the links of `p 0`. -/
def static (φ : Λ → R) (a : Fin 5) (x : Λ) : R := if a = 0 then φ x else 0

/-- **The static field equation.** On the links of `p 0` it is the nearest-neighbour Laplacian with
equal weights, on the other links it holds by itself. -/
theorem static_equation (p : Fin 5 → Λ) (φ : Λ → R) (hφ : ∀ x, φ (x + p 0) = φ x) (a : Fin 5)
    (x : Λ) :
    div p (static φ) a x =
      if a = 0 then ∑ b, ((φ x - φ (x + p b)) + (φ x - φ (x + -p b))) else 0 := by
  by_cases ha : a = 0
  · subst ha
    rw [if_pos rfl, div]
    refine sum_congr rfl fun b _ => ?_
    by_cases hb : b = 0
    · subst hb
      have : φ (x - p 0) = φ x := by rw [← hφ (x - p 0), sub_add_cancel]
      simp [F, static, hφ, ← sub_eq_add_neg, this]
    · simp [F, static, hb, ← sub_eq_add_neg]; ring
  · rw [if_neg ha, div]
    refine sum_eq_zero fun b _ => ?_
    by_cases hb : b = 0
    · subst hb
      have h1 : φ (x - p 0 + p a) = φ (x + p a) := by
        rw [← hφ (x - p 0 + p a), add_right_comm, sub_add_cancel]
      have h2 : φ (x - p 0) = φ x := by rw [← hφ (x - p 0), sub_add_cancel]
      simp [F, static, ha, h1, h2]
    · simp [F, static, ha, hb]

/-! ## The loop of the five steps -/

/-- The potential summed along the closed loop of the five steps from `x`. -/
def loop (p : Fin 5 → Λ) (A : Fin 5 → Λ → R) (x : Λ) : R :=
  A 0 x + A 1 (x + p 0) + A 2 (x + p 0 + p 1) + A 3 (x + p 0 + p 1 + p 2)
    + A 4 (x + p 0 + p 1 + p 2 + p 3)

theorem loop_gauge (p : Fin 5 → Λ) (hp : p 0 + p 1 + p 2 + p 3 + p 4 = 0) (g : Λ → R) (x : Λ) :
    loop p (grad p g) x = 0 := by
  have : x + p 0 + p 1 + p 2 + p 3 + p 4 = x := by
    rw [show x + p 0 + p 1 + p 2 + p 3 + p 4 = x + (p 0 + p 1 + p 2 + p 3 + p 4) by abel, hp,
      add_zero]
  simp only [loop, grad, this]; ring

/-- The loop sees the sum of a constant potential; the parallelograms do not see it at all. -/
theorem loop_const (p : Fin 5 → Λ) (c : Fin 5 → R) (x : Λ) :
    loop p (fun a _ => c a) x = ∑ a, c a ∧ ∀ a b, F p (fun a _ => c a) a b x = 0 :=
  ⟨by simp [loop, Fin.sum_univ_five], fun a b => by simp only [F]; ring⟩

open FieldEnergyForm in
/-- **The fifth component is a scalar without mass**, as far as the parallelograms go. -/
theorem fifth_component (k B : Fin 5 → R) (s : R) (hk : ∑ i, k i = 0) (hB : ∑ i, B i = 0) :
    ∑ i, ∑ j, curl k (fun i => B i + s) i j ^ 2
      = ∑ i, ∑ j, curl k B i j ^ 2 + 10 * s ^ 2 * dot k k := by
  rw [curl_sq, curl_sq]
  simp only [dot, Fin.sum_univ_five] at *
  linear_combination
    (4 * s * (k 0 ^ 2 + k 1 ^ 2 + k 2 ^ 2 + k 3 ^ 2 + k 4 ^ 2)) * hB
      - (4 * s * (k 0 * B 0 + k 1 * B 1 + k 2 * B 2 + k 3 * B 3 + k 4 * B 4)
        + 2 * s ^ 2 * (k 0 + k 1 + k 2 + k 3 + k 4)) * hk

end QOU.Electromagnetism.StarPlaquetteField
