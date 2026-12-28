import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Tactic.Abel

/-!
# Potentials for a pair of involutions

Let `r₂` and `r₃` be involutions, and `f` a function with `f (r₂ x) = -f x` whose sums over the cycles of `r₃ r₂` vanish. Then `f` is the change under `r₂` of a
function that `r₃` preserves. If a third involution commutes with both and changes the sign of `f`, it also changes the sign of that function. The values are in
an abelian group in which every element has exactly one half.
-/

set_option autoImplicit false

namespace MathlibExt.DihedralPotential

open Finset Function

variable {X M : Type*} [AddCommGroup M]

/-- A function whose sums over the cycles of a map vanish is a difference. -/
theorem exists_sub {ρ : X → X} (hp : ∀ x, 0 < minimalPeriod ρ x) {f : X → M} (hf : ∀ x, ∑ j ∈ range (minimalPeriod ρ x), f (ρ^[j] x) = 0) :
    ∃ u : X → M, ∀ x, u (ρ x) = u x + f x := by
  -- the partial sums from a point depend on the end point only
  have h1 : ∀ x k, ∑ j ∈ range k, f (ρ^[j] x) = ∑ j ∈ range (k % minimalPeriod ρ x), f (ρ^[j] x) := fun x k => by
    have h : ∀ m t, ∑ j ∈ range (minimalPeriod ρ x * m + t), f (ρ^[j] x) = ∑ j ∈ range t, f (ρ^[j] x) := fun m t => by
      induction m with
      | zero => rw [mul_zero, zero_add]
      | succ m ih =>
        rw [mul_add, mul_one, add_comm (minimalPeriod ρ x * m), add_assoc, sum_range_add, hf, zero_add, ← ih]
        refine sum_congr rfl fun j _ => ?_
        rw [add_comm, iterate_add_apply, iterate_minimalPeriod]
    rw [← h (k / minimalPeriod ρ x) (k % minimalPeriod ρ x), Nat.div_add_mod]
  have h2 : ∀ x a b, ρ^[a] x = ρ^[b] x → ∑ j ∈ range a, f (ρ^[j] x) = ∑ j ∈ range b, f (ρ^[j] x) := fun x a b e => by
    rw [← iterate_mod_minimalPeriod_eq (n := a), ← iterate_mod_minimalPeriod_eq (n := b)] at e
    rw [h1 x a, h1 x b, iterate_injOn_Iio_minimalPeriod (Nat.mod_lt a (hp x)) (Nat.mod_lt b (hp x)) e]
  -- a point in every cycle
  let s : Setoid X :=
    { r := fun x y => ∃ k, ρ^[k] x = y
      iseqv :=
        { refl := fun _ => ⟨0, rfl⟩
          symm := fun {x y} ⟨k, e⟩ => ⟨k * minimalPeriod ρ x - k, by
            rw [← e, ← iterate_add_apply, Nat.sub_add_cancel (Nat.le_mul_of_pos_right k (hp x))]
            exact (isPeriodicPt_minimalPeriod ρ x).const_mul k⟩
          trans := fun {x y z} ⟨k, e⟩ ⟨l, e'⟩ => ⟨l + k, by rw [iterate_add_apply, e, e']⟩ } }
  have h3 : ∀ x, ∃ k, ρ^[k] (Quotient.mk s x).out = x := fun x => Quotient.mk_out (s := s) x
  choose k hk using h3
  have h4 : ∀ x, Quotient.mk s (ρ x) = Quotient.mk s x := fun x => (Quotient.sound (s := s) ⟨1, rfl⟩).symm
  refine ⟨fun x => ∑ j ∈ range (k x), f (ρ^[j] (Quotient.mk s x).out), fun x => ?_⟩
  have h5 := hk (ρ x)
  dsimp only
  rw [h4] at h5 ⊢
  rw [h2 _ (k (ρ x)) (k x + 1) (by rw [h5, iterate_succ_apply', hk]), sum_range_succ, hk]

/-- **A potential for two involutions**, and a third one that commutes with them. -/
theorem exists_potential (half : Bijective fun m : M => m + m) {r₀ r₂ r₃ : X → X} (i0 : Involutive r₀) (i2 : Involutive r₂) (i3 : Involutive r₃)
    (c2 : ∀ x, r₀ (r₂ x) = r₂ (r₀ x)) (c3 : ∀ x, r₀ (r₃ x) = r₃ (r₀ x)) {f : X → M} (f2 : ∀ x, f (r₂ x) = -f x) (f0 : ∀ x, f (r₀ x) = -f x)
    (hp : ∀ x, 0 < minimalPeriod (r₃ ∘ r₂) x) (hf : ∀ x, ∑ j ∈ range (minimalPeriod (r₃ ∘ r₂) x), f ((r₃ ∘ r₂)^[j] x) = 0) :
    ∃ u : X → M, (∀ x, u (r₃ x) = u x) ∧ (∀ x, u (r₂ x) = u x + f x) ∧ ∀ x, u (r₀ x) = -u x := by
  obtain ⟨u, hu⟩ := exists_sub hp hf
  simp only [comp_apply] at hu
  have h2 : ∀ x, u (r₂ x) = u (r₃ x) + f x := fun x => by
    have := hu (r₂ (r₃ x))
    rw [i2, i3, f2] at this
    have h3 := hu (r₂ x)
    rw [i2, f2] at h3
    rw [h3]
    abel
  let w : X → M := fun x => u x + u (r₃ x)
  have w3 : ∀ x, w (r₃ x) = w x := fun x => by simp only [w, i3 x]; exact add_comm _ _
  have w2 : ∀ x, w (r₂ x) = w x + (f x + f x) := fun x => by
    simp only [w]
    rw [hu, h2]
    abel
  choose q hq using fun x => (half.comp half).2 (w x - w (r₀ x))
  simp only [comp_apply] at hq
  have inj : ∀ {a b : M}, a + a + (a + a) = b + b + (b + b) → a = b := fun h => half.1 (half.1 h)
  refine ⟨q, fun x => inj ?_, fun x => inj ?_, fun x => inj ?_⟩
  · rw [hq, hq, c3, w3, w3]
  · rw [hq, c2, w2, w2, f0]
    calc _ = w x - w (r₀ x) + (f x + f x + (f x + f x)) := by abel
      _ = _ := by rw [← hq]; abel
  · rw [hq, i0]
    calc _ = -(w x - w (r₀ x)) := by abel
      _ = _ := by rw [← hq]; abel

end MathlibExt.DihedralPotential
