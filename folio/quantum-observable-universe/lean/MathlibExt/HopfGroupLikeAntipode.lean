import Mathlib.RingTheory.HopfAlgebra.Basic

/-!
# The antipode of a group-like element is its inverse

In a Hopf algebra, an element `g` with `Δ g = g ⊗ g` and `ε g = 1` satisfies
`S g * g = 1 = g * S g`.  Used by qou for the Cartan element `K` (`S(K) = K⁻¹`).
-/

namespace HopfAlgebra

theorem antipode_groupLike {R H : Type*} [CommSemiring R] [Semiring H] [HopfAlgebra R H] (g : H)
    (hΔ : Coalgebra.comul (R := R) g = g ⊗ₜ[R] g) (hε : Coalgebra.counit (R := R) g = 1) :
    antipode R g * g = 1 ∧ g * antipode R g = 1 := by
  have h1 := mul_antipode_rTensor_comul_apply (R := R) g
  have h2 := mul_antipode_lTensor_comul_apply (R := R) g
  rw [hΔ, hε, map_one] at h1 h2
  simp only [LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, LinearMap.mul'_apply] at h1 h2
  exact ⟨h1, h2⟩

end HopfAlgebra
