import QOU.Nuclear.AlphaStepLabelling

/-! # Proton sites in a tetrahedron of nearest neighbours: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaStepLabelling

/-- **Proton sites in a tetrahedron of the face-centred cubic lattice, every item.** The proton sites
are the points of the parity classes `(0,0,0)` and `(1,1,0)`. (a) Nearest neighbours have different
parity classes. (b) Of four lattice points that are pairwise nearest neighbours, exactly two are
proton sites. -/
theorem fcc_tetrahedron_every_item :
    (∀ p q : ℤ × ℤ × ℤ, NN p q → cls p ≠ cls q) ∧
    ∀ T : Finset (ℤ × ℤ × ℤ), T.card = 4 → (∀ p ∈ T, (2 : ℤ) ∣ p.1 + p.2.1 + p.2.2) →
      (∀ p ∈ T, ∀ q ∈ T, p ≠ q → NN p q) →
      (T.filter fun p => cls p = (0, 0, 0) ∨ cls p = (1, 1, 0)).card = 2 := by
  refine ⟨fun p q h => cls_ne_of_NN h, fun T hT hL hN => ?_⟩
  obtain ⟨p, q, r, s, hpq, hpr, hps, hqr, hqs, hrs, rfl⟩ := Finset.card_eq_four.mp hT
  have m : ∀ x, x ∈ pClasses ↔ x = (0, 0, 0) ∨ x = (1, 1, 0) := fun x => by simp [pClasses]
  have key := tetrahedron_two_protons p q r s (hL p (by simp)) (hL q (by simp)) (hL r (by simp))
    (hL s (by simp)) (hN p (by simp) q (by simp) hpq) (hN p (by simp) r (by simp) hpr)
    (hN p (by simp) s (by simp) hps) (hN q (by simp) r (by simp) hqr)
    (hN q (by simp) s (by simp) hqs) (hN r (by simp) s (by simp) hrs)
  simp only [m] at key
  rw [Finset.card_filter, Finset.sum_insert (by simp [hpq, hpr, hps]),
    Finset.sum_insert (by simp [hqr, hqs]), Finset.sum_insert (by simp [hrs]),
    Finset.sum_singleton]
  omega

end QOU.Nuclear.AlphaStepLabelling
