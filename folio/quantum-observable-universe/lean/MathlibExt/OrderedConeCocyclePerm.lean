/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.OrderedConeCocycle

/-!
# The degree of a simplex changes by the sign of a permutation of its vertices

For the degree of `MathlibExt.OrderedConeCocycle`: a permutation of the vertices does not change the cone on
them, and changes the volume form by its sign (`deg_perm`).
-/

set_option autoImplicit false

namespace MathlibExt.OrderedConeCocycle

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {V : Type*} [AddCommGroup V]
  [Module K V] {n : ℕ}

omit [IsStrictOrderedRing K] in
theorem cone_perm {ι : Type*} [Fintype ι] (X : ι → V) (π : Equiv.Perm ι) :
    cone (K := K) (X ∘ π) = cone (K := K) X := by
  ext y
  constructor
  · rintro ⟨r, hr, c, hc, h⟩
    refine ⟨r, hr, c ∘ π.symm, fun i => hc _, h.trans ?_⟩
    rw [← Equiv.sum_comp π (fun i => (c ∘ π.symm) i • X i)]
    simp
  · rintro ⟨r, hr, c, hc, h⟩
    exact ⟨r, hr, c ∘ π, fun i => hc _, h.trans (Equiv.sum_comp π (fun i => c i • X i)).symm⟩

/-- **The degree is alternating.** -/
theorem deg_perm (ω : V [⋀^Fin (n + 1)]→ₗ[K] K) (X : Fin (n + 1) → V)
    (π : Equiv.Perm (Fin (n + 1))) (y : V) :
    deg ω (X ∘ π) y = (Equiv.Perm.sign π : ℤ) * deg ω X y := by
  by_cases h : y ∈ cone (K := K) X
  · rw [deg_of_mem h, deg_of_mem (K := K) (X := X ∘ π) (by rw [cone_perm]; exact h), ω.map_perm X π]
    rcases Int.units_eq_one_or (Equiv.Perm.sign π) with hs | hs <;> rw [hs]
    · simp
    · rw [Units.neg_smul, one_smul, Left.sign_neg]; simp
  · rw [deg_of_notMem h, deg_of_notMem (K := K) (X := X ∘ π) (by rw [cone_perm]; exact h), mul_zero]

end MathlibExt.OrderedConeCocycle
