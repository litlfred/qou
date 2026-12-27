import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Nested commutators of tensor-position flips at `q = 1`

Let `V = R²` and `V^{⊗ι} = (S ι → R)`, with `S ι = ι → Fin 2` the words. The trace of an
endomorphism `f` of `S ι → R` is `ptr f = Σ_s f (δ_s) s`; it is cyclic. The flip `P i j`, which
exchanges tensor factors `i` and `j`, is `x ↦ x ∘ swapAt i j`.

Over `ℤ`, for a chain of distinct positions `c 0, c 1, …`, the nested ring commutator
`Z = [ … [[P₀, P₁], P₂] …, P_{n+1}]`, `Pₖ = P (c k) (c (k+1))`, is self-adjoint up to the sign
`(-1)^(n+1)` for the standard pairing, and sends the word with letter `1` at `c 0` to
`±(δ_{c (n+2)} - δ_{c (n+1)})`. So `ptr (Z Z) = (-1)^(n+1) · Σ_s ⟨Z δ_s, Z δ_s⟩` is a nonzero
integer of sign `(-1)^(n+1)`.
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Words: the basis of `(R²)^{⊗ι}`. -/
abbrev S (ι : Type*) := ι → Fin 2

/-- Exchange the letters at positions `i` and `j`. -/
def swapAt (i j : ι) (s : S ι) : S ι := s ∘ Equiv.swap i j

omit [Fintype ι] in
theorem swapAt_swapAt (i j : ι) (s : S ι) : swapAt i j (swapAt i j s) = s := by
  funext k; simp [swapAt]

/-- `swapAt i j` as a permutation of the words. -/
def swapPerm (i j : ι) : Equiv.Perm (S ι) :=
  ⟨swapAt i j, swapAt i j, swapAt_swapAt i j, swapAt_swapAt i j⟩

section Trace

variable {R : Type*} [CommRing R]

/-- The basis vector of a word. -/
abbrev δ (s : S ι) : S ι → R := Pi.single s 1

theorem eq_sum_single (x : S ι → R) : x = ∑ r, x r • δ r := by
  funext s; simp [Finset.sum_apply, Pi.single_apply]

theorem apply_eq_sum (f : Module.End R (S ι → R)) (x : S ι → R) (s : S ι) :
    f x s = ∑ r, x r * f (δ r) s := by
  conv_lhs => rw [eq_sum_single x]
  simp [map_sum, Finset.sum_apply]

/-- The trace `ptr f = Σ_s f (δ_s) s` of an endomorphism of `(R²)^{⊗ι}`. -/
def ptr : Module.End R (S ι → R) →ₗ[R] R where
  toFun f := ∑ s, f (δ s) s
  map_add' f g := by simp [Finset.sum_add_distrib]
  map_smul' r f := by simp [Finset.mul_sum]

theorem ptr_apply (f : Module.End R (S ι → R)) : ptr f = ∑ s, f (δ s) s := rfl

theorem ptr_mul_comm (f g : Module.End R (S ι → R)) : ptr (f * g) = ptr (g * f) := by
  show ∑ s, f (g (δ s)) s = ∑ s, g (f (δ s)) s
  simp_rw [apply_eq_sum f (g _), apply_eq_sum g (f _)]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _

end Trace

/-! ### Flips over `ℤ` -/

/-- The flip of tensor factors `i` and `j`: `x ↦ x ∘ swapAt i j`. -/
def P (i j : ι) : Module.End ℤ (S ι → ℤ) where
  toFun x := x ∘ swapAt i j
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem P_apply (i j : ι) (x : S ι → ℤ) (s : S ι) : P i j x s = x (swapAt i j s) := rfl

theorem P_mul_P (i j : ι) : P i j * P i j = 1 := by
  refine LinearMap.ext fun x => funext fun s => ?_
  rw [Module.End.mul_apply, P_apply, P_apply, swapAt_swapAt]; rfl

/-- The standard pairing `⟨x, y⟩ = Σ_s x s y s`. -/
def dot (x y : S ι → ℤ) : ℤ := ∑ s, x s * y s

theorem dot_sub_left (x x' y : S ι → ℤ) : dot (x - x') y = dot x y - dot x' y := by
  simp [dot, sub_mul, Finset.sum_sub_distrib]

theorem dot_sub_right (x y y' : S ι → ℤ) : dot x (y - y') = dot x y - dot x y' := by
  simp [dot, mul_sub, Finset.sum_sub_distrib]

/-- The flip is self-adjoint. -/
theorem P_adj (i j : ι) (x y : S ι → ℤ) : dot (P i j x) y = dot x (P i j y) := by
  simp only [dot, P_apply]
  rw [← Equiv.sum_comp (swapPerm i j) (fun s => x s * y (swapAt i j s))]
  simp [swapPerm, swapAt_swapAt]

/-- The word with a single letter `1`, at position `j`. -/
def oh (j : ι) : S ι := fun i => if i = j then 1 else 0

omit [Fintype ι] in
theorem swapAt_oh (a b j : ι) : swapAt a b (oh j) = oh (Equiv.swap a b j) := by
  funext i
  simp only [swapAt, oh, Function.comp]
  congr 1
  exact propext ⟨fun h => by rw [← h, Equiv.swap_apply_self], fun h => by
    rw [h, Equiv.swap_apply_self]⟩

omit [Fintype ι] in
theorem oh_injective : Function.Injective (oh : ι → S ι) := by
  intro a b h
  have := congrFun h a
  by_contra hne
  simp [oh, hne] at this

/-- The basis vector of the word `oh j`. -/
abbrev E (j : ι) : S ι → ℤ := δ (oh j)

theorem P_E (a b j : ι) : P a b (E j) = E (Equiv.swap a b j) := by
  funext s
  rw [P_apply]
  show δ (oh j) (swapAt a b s) = δ (oh (Equiv.swap a b j)) s
  rw [← swapAt_oh]
  simp only [δ, Pi.single_apply]
  congr 1
  exact propext ⟨fun h => by rw [← h, swapAt_swapAt], fun h => by rw [h, swapAt_swapAt]⟩

variable (c : ℕ → ι)

/-- `P_k`, the flip of the consecutive chain positions `c k` and `c (k + 1)`. -/
def Pc (k : ℕ) : Module.End ℤ (S ι → ℤ) := P (c k) (c (k + 1))

/-- The nested ring commutator `Y n = [ … [[P₀, P₁], P₂] …, Pₙ]`. -/
def Y : ℕ → Module.End ℤ (S ι → ℤ)
  | 0 => Pc c 0
  | n + 1 => Y n * Pc c (n + 1) - Pc c (n + 1) * Y n

/-- `Y n` is self-adjoint up to the sign `(-1)^n`. -/
theorem Y_adj (n : ℕ) (x y : S ι → ℤ) : dot (Y c n x) y = (-1) ^ n * dot x (Y c n y) := by
  induction n generalizing x y with
  | zero => simp [Y, Pc, P_adj]
  | succ n ih =>
    simp only [Y, LinearMap.sub_apply, Module.End.mul_apply, dot_sub_left, dot_sub_right, Pc]
    rw [ih, P_adj, P_adj, ih, pow_succ]
    ring

/-- Along a chain of distinct positions, `Y (n + 1)` carries the word with letter `1` at `c 0`
to `±(δ_{oh c (n+2)} - δ_{oh c (n+1)})`. -/
theorem Y_E (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    Y c (n + 1) (E (c 0)) = (-1 : ℤ) ^ (n + 1) • (E (c (n + 2)) - E (c (n + 1))) := by
  have ne : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → i ≠ j → c i ≠ c j := fun i j hi hj hij h =>
    hij (hc i j hi hj h)
  induction n with
  | zero =>
    have h01 := ne 0 1 (by omega) (by omega) (by omega)
    have h02 := ne 0 2 (by omega) (by omega) (by omega)
    have h12 := ne 1 2 (by omega) (by omega) (by omega)
    simp only [Y, LinearMap.sub_apply, Module.End.mul_apply, Pc, P_E, Equiv.swap_apply_left,
      Equiv.swap_apply_of_ne_of_ne h01 h02, zero_add, pow_one, neg_smul, one_smul, neg_sub]
  | succ m ih =>
    have ih' := ih (fun i j hi hj => hc i j (by omega) (by omega))
      (fun i j hi hj => ne i j (by omega) (by omega))
    have h0a := ne 0 (m + 2) (by omega) (by omega) (by omega)
    have h0b := ne 0 (m + 3) (by omega) (by omega) (by omega)
    have h1a := ne (m + 1) (m + 2) (by omega) (by omega) (by omega)
    have h1b := ne (m + 1) (m + 3) (by omega) (by omega) (by omega)
    rw [Y, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, Pc, P_E,
      Equiv.swap_apply_of_ne_of_ne h0a h0b, ih', map_smul, map_sub, P_E,
      P_E, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h1a h1b]
    rw [show m + 1 + 2 = m + 3 by omega, show m + 1 + 1 = m + 2 by omega, pow_succ]
    module

/-- An entry `±1` of `Y (n + 1)`. -/
theorem Y_entry (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    Y c (n + 1) (E (c 0)) (oh (c (n + 2))) = (-1 : ℤ) ^ (n + 1) := by
  have hne : oh (c (n + 2)) ≠ oh (c (n + 1)) := fun e =>
    absurd (hc _ _ le_rfl (by omega) (oh_injective e)) (by omega)
  rw [Y_E c n hc]
  simp [E, δ, Pi.single_apply, hne]

/-- `ptr (Y (n+1) Y (n+1)) = (-1)^(n+1) · Σ_s ⟨Y δ_s, Y δ_s⟩`, with the sum at least `1`. -/
theorem trace_Y_sq (n : ℕ) (hc : ∀ i j, i ≤ n + 2 → j ≤ n + 2 → c i = c j → i = j) :
    ∃ N : ℤ, 1 ≤ N ∧ ptr (Y c (n + 1) * Y c (n + 1)) = (-1 : ℤ) ^ (n + 1) * N := by
  set Z := Y c (n + 1)
  refine ⟨∑ s, dot (Z (δ s)) (Z (δ s)), ?_, ?_⟩
  · have h1 : Z (E (c 0)) (oh (c (n + 2))) * Z (E (c 0)) (oh (c (n + 2))) = 1 := by
      rw [Y_entry c n hc, ← pow_add, ← two_mul, pow_mul]; norm_num
    calc (1 : ℤ) = Z (E (c 0)) (oh (c (n + 2))) * Z (E (c 0)) (oh (c (n + 2))) := h1.symm
      _ ≤ dot (Z (E (c 0))) (Z (E (c 0))) :=
          Finset.single_le_sum (f := fun t => Z (E (c 0)) t * Z (E (c 0)) t)
            (fun t _ => mul_self_nonneg _) (Finset.mem_univ _)
      _ ≤ ∑ s, dot (Z (δ s)) (Z (δ s)) :=
          Finset.single_le_sum (f := fun s => dot (Z (δ s)) (Z (δ s)))
            (fun s _ => Finset.sum_nonneg fun t _ => mul_self_nonneg _) (Finset.mem_univ _)
  · rw [ptr_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ => ?_
    have e : Z (Z (δ s)) s = dot (Z (Z (δ s))) (δ s) := by
      simp [dot, δ, Pi.single_apply]
    rw [Module.End.mul_apply, e, Y_adj]

/-- The leading coefficient at `q = 1`: `2 (ptr (Y P Y P) - ptr (Y Y P P)) = ptr (Y' Y')`. -/
theorem two_lead (n : ℕ) :
    2 * (ptr (Y c n * Pc c (n + 1) * Y c n * Pc c (n + 1)) -
      ptr (Y c n * Y c n * Pc c (n + 1) * Pc c (n + 1))) =
      ptr (Y c (n + 1) * Y c (n + 1)) := by
  set A := Y c n
  set Q := Pc c (n + 1)
  have e1 : ptr (Q * A * Q * A) = ptr (A * Q * A * Q) := by
    rw [show Q * A * Q * A = Q * (A * Q * A) by simp only [mul_assoc], ptr_mul_comm]
  have e2 : ptr (A * Q * Q * A) = ptr (A * A * Q * Q) := by
    rw [ptr_mul_comm (A * Q * Q) A]; simp only [mul_assoc]
  have e3 : ptr (Q * A * A * Q) = ptr (A * A * Q * Q) := by
    rw [show Q * A * A * Q = Q * (A * A * Q) by simp only [mul_assoc], ptr_mul_comm]
  simp only [Y, sub_mul, mul_sub, map_sub, ← mul_assoc]
  rw [e1, e2, e3]; ring

end MathlibExt.FlipCommutator
