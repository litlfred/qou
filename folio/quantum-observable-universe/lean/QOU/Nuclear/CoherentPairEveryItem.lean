import QOU.Nuclear.AlphaSeniorityPreformation

/-! # The overlap of coherent pair states: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaSeniorityPreformation

/-- **Overlaps of coherent pair states, every item.** Let `u_k` be the sum of the basis vectors `e_J`
with `|J| = k` in the free module on the subsets of `Ω` orbitals, and `A†` the sum of the single
orbital creations. (a) `⟨u_k, u_k⟩ = C(Ω, k)`, and for `1 ≤ k ≤ Ω` the square of
`⟨u_k, A† u_{k-1}⟩` is `k (Ω - k + 1) ⟨u_k, u_k⟩ ⟨u_{k-1}, u_{k-1}⟩`. (b) For `k ≥ 1` and every
orbital `α`, `Ω ⟨u_k, b_α† u_{k-1}⟩ = ⟨u_k, A† u_{k-1}⟩`. -/
theorem coherent_pair_every_item {R : Type*} [CommRing R] (Ω : ℕ) :
    ((∀ k, fockInner (symPairVec Ω k (R := R)) (symPairVec Ω k) = (Ω.choose k : R)) ∧
      ∀ k, 1 ≤ k → k ≤ Ω →
        fockInner (symPairVec Ω k (R := R)) (pairCreate Ω (symPairVec Ω (k - 1))) ^ 2
          = (k : R) * ((Ω : R) - k + 1) * fockInner (symPairVec Ω k (R := R)) (symPairVec Ω k)
            * fockInner (symPairVec Ω (k - 1) (R := R)) (symPairVec Ω (k - 1))) ∧
    ∀ k, 1 ≤ k → ∀ α : Fin Ω,
      (Ω : R) * fockInner (symPairVec Ω k (R := R)) (orbitalCreate α (symPairVec Ω (k - 1)))
        = fockInner (symPairVec Ω k (R := R)) (pairCreate Ω (symPairVec Ω (k - 1))) := by
  refine ⟨⟨fockInner_symPairVec_self, fun k h1 h2 => ?_⟩, fun k h1 α =>
    omega_mul_orbitalCreate_eq_pairCreate h1 α⟩
  have h := coherent_pair_overlap_sq_commRing (R := R) h1 h2
  simp only at h
  rw [h, Nat.cast_sub (by omega)]
  push_cast
  ring

end QOU.Nuclear.AlphaSeniorityPreformation
