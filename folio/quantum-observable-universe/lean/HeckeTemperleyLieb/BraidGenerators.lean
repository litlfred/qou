import HeckeTemperleyLieb.BraidGroup
import Mathlib.GroupTheory.Perm.Closure

/-!
# Statements that need only be checked on the generators

* **`commute_of_generators`**: if `a` commutes with the action of each generator `σ_j` of the braid group, then it commutes with the action of every braid.
* **`adjacent_induction`**: what holds for `1`, for products, and for the exchanges of neighbours holds for every permutation of `{0, …, n}`.

*Proof.* The `σ_j` generate the braid group, and the exchanges of neighbours generate the symmetric group. ∎

Base ring: none.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.Braid

theorem commute_of_generators {m : ℕ} {E : Type*} [Monoid E] (τ : BraidGroup m →* Eˣ) {a : E} (h : ∀ j, Commute a (τ (σ j))) (g : BraidGroup m) : Commute a (τ g) := by
  have hg : g ∈ Subgroup.closure (Set.range fun i : Fin m => (σ i : BraidGroup m)) :=
    (PresentedGroup.closure_range_of _ : Subgroup.closure (Set.range fun i : Fin m => (σ i : BraidGroup m)) = ⊤) ▸ Subgroup.mem_top g
  induction hg using Subgroup.closure_induction with
  | mem x hx => obtain ⟨j, rfl⟩ := hx; exact h j
  | one => rw [map_one]; exact Commute.one_right a
  | mul x y _ _ hx hy => rw [map_mul, Units.val_mul]; exact hx.mul_right hy
  | inv x _ hx => rw [map_inv]; exact hx.units_inv_right

theorem adjacent_induction {n : ℕ} {p : Equiv.Perm (Fin (n + 1)) → Prop} (h1 : p 1) (hm : ∀ π τ, p π → p τ → p (π * τ))
    (h : ∀ j : Fin n, p (Equiv.swap j.castSucc j.succ)) (π : Equiv.Perm (Fin (n + 1))) : p π :=
  Submonoid.closure_induction (s := Set.range fun j : Fin n => Equiv.swap j.castSucc j.succ) (motive := fun π _ => p π)
    (fun _ hx => by obtain ⟨j, rfl⟩ := hx; exact h j) h1 (fun π τ _ _ => hm π τ)
    (Equiv.Perm.mclosure_swap_castSucc_succ n ▸ Submonoid.mem_top π)

end QOU.MathlibExt.Braid
