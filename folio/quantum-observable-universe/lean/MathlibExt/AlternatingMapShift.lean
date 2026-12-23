import Mathlib.LinearAlgebra.Alternating.Basic

/-!
# Alternating maps that vanish on a vector

Let `f` be an alternating map that is zero when the first argument is `e`.  Then `f` is zero when
any argument is `e`, and `f` does not change if multiples of `e` are added to the arguments.

* `AlternatingMap.map_eq_zero_of_mem`: the first statement.
* `AlternatingMap.map_add_smul_of_eq_zero`: the second statement.
-/

namespace AlternatingMap

/-- An alternating map that is zero if the first vector is `e` is zero if any vector is `e`. -/
theorem map_eq_zero_of_mem {R M P : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] [AddCommGroup P] [Module R P] {k : ℕ} (f : M [⋀^Fin (k + 1)]→ₗ[R] P) {e : M}
    (h : ∀ w, f (Fin.cons e w) = 0) {v : Fin (k + 1) → M} {i : Fin (k + 1)} (hv : v i = e) :
    f v = 0 := by
  have h₁ := f.map_perm v (Equiv.swap 0 i)
  have h₂ : f (v ∘ Equiv.swap 0 i) = 0 := by
    rw [← Fin.cons_self_tail (v ∘ Equiv.swap 0 i)]
    have h₃ : (v ∘ Equiv.swap 0 i) 0 = e := by
      rw [Function.comp_apply, Equiv.swap_apply_left, hv]
    rw [h₃]
    exact h _
  rw [h₂] at h₁
  exact (smul_eq_zero_iff_eq _).1 h₁.symm

/-- An alternating map that is zero if one of the vectors is `e` does not change if multiples of `e`
are added to the vectors. -/
theorem map_add_smul_of_eq_zero {R M P : Type*} [CommRing R] [AddCommGroup M]
    [Module R M] [AddCommGroup P] [Module R P] {k : ℕ} (f : M [⋀^Fin (k + 1)]→ₗ[R] P) {e : M}
    (h : ∀ w, f (Fin.cons e w) = 0) (v : Fin (k + 1) → M) (c : Fin (k + 1) → R) :
    f (fun i => v i + c i • e) = f v := by
  have h₀ := fun v i => f.map_eq_zero_of_mem h (v := v) (i := i)
  have h₁ (s : Finset (Fin (k + 1))) :
      f (fun i => v i + (if i ∈ s then c i else 0) • e) = f v := by
    induction s using Finset.induction_on with
    | empty => simp
    | insert j s hj ih =>
      have h₂ : (fun i => v i + (if i ∈ insert j s then c i else 0) • e) =
          Function.update (fun i => v i + (if i ∈ s then c i else 0) • e) j
            ((v j + (if j ∈ s then c j else 0) • e) + c j • e) := by
        funext i
        rcases eq_or_ne i j with rfl | hi
        · simp [hj]
        · simp [Finset.mem_insert, hi]
      rw [h₂, f.map_update_add, f.map_update_smul, h₀ _ j (Function.update_self _ _ _), smul_zero,
        add_zero, Function.update_eq_self, ih]
  simpa using h₁ Finset.univ

end AlternatingMap
