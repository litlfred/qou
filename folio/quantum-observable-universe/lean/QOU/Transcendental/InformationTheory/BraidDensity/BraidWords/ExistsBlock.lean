import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.BraidRepWord

/-!
# exists block

A unitary operator of determinant one on one block, extended by the identity on the others.

One step of `BraidWords.lean`.

Archimedean step: T3 `exists_block`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section General

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- A unitary operator of determinant one on one block, extended by the identity on the others. -/
theorem exists_block {n : ℕ} (c : V) {g : EuclideanSpace ℂ (P B.toData n c) →L[ℂ]
      EuclideanSpace ℂ (P B.toData n c)}
    (hg : g ∈ unitary (EuclideanSpace ℂ (P B.toData n c) →L[ℂ] EuclideanSpace ℂ (P B.toData n c)))
    (hdet : LinearMap.det (g : EuclideanSpace ℂ (P B.toData n c) →ₗ[ℂ]
      EuclideanSpace ℂ (P B.toData n c)) = 1) :
    ∃ h : (Function.update 1 c g : Lev B.toData n) ∈ unitary (Lev B.toData n),
      (⟨_, h⟩ : unitary (Lev B.toData n)) ∈ SU B n := by
  set G : Lev B.toData n := Function.update 1 c g
  have hGc : G c = g := Function.update_self _ _ _
  have hGd : ∀ d, d ≠ c → G d = 1 := fun d hd => Function.update_of_ne hd _ _
  obtain ⟨u1, u2⟩ := Unitary.mem_iff.1 hg
  refine ⟨(Unitary.mem_iff (R := Lev B.toData n)).2 ⟨funext fun d => ?_, funext fun d => ?_⟩, fun d => ?_⟩
  · show star (G d) * G d = 1
    by_cases hd : d = c
    · subst hd; rw [hGc]; exact u1
    · rw [hGd d hd, star_one, one_mul]
  · show G d * star (G d) = 1
    by_cases hd : d = c
    · subst hd; rw [hGc]; exact u2
    · rw [hGd d hd, star_one, one_mul]
  · refine (LinearMap.det_conj (G d).toLinearMap (WithLp.linearEquiv 2 ℂ (P B.toData n d → ℂ))).trans ?_
    by_cases hd : d = c
    · subst hd; rw [hGc]; exact hdet
    · rw [hGd d hd]; exact LinearMap.det_id

end General

end QOU.PathTower
