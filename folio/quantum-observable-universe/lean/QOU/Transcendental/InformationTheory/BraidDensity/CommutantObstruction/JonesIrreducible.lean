import QOU.Transcendental.InformationTheory.BraidDensity.CommutantObstruction.NotDenseOfCommute

/-!
# jones irreducible

**The summands are irreducible.** Under the conditions of the density theorem, an operator on the
summand `W_c` that commutes with all braid generators is a scalar.

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `jones_irreducible`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Irreducible

variable {r : ℕ}

/-- **The summands are irreducible.** Under the conditions of the density theorem, an operator on the
summand `W_c` that commutes with all braid generators is a scalar. -/
theorem jones_irreducible (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) {n : ℕ} (hn : 2 ≤ n)
    (h10 : r = 10 → 4 ≤ n) (c : Fin (r - 1))
    {T : EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c) →L[ℂ]
      EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c)}
    (hT : ∀ i, (jones (three_le h5) hq n (σ i)).1 c * T = T * (jones (three_le h5) hq n (σ i)).1 c) :
    ∃ z : ℂ, T = z • 1 := by
  let S : Subgroup (unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1))) :=
    { carrier := {g | g.1 c * T = T * g.1 c}
      one_mem' := (one_mul T).trans (mul_one T).symm
      mul_mem' := fun {g h} hg hh => by
        have hg : g.1 c * T = T * g.1 c := hg
        have hh : h.1 c * T = T * h.1 c := hh
        show g.1 c * h.1 c * T = T * (g.1 c * h.1 c)
        rw [mul_assoc, hh, ← mul_assoc, hg, mul_assoc]
      inv_mem' := fun {g} hg => by
        have hg : g.1 c * T = T * g.1 c := hg
        have h1 : star (g.1 c) * g.1 c = 1 := congrFun (Unitary.star_mul_self_of_mem (R := Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) g.2) c
        have h2 : g.1 c * star (g.1 c) = 1 := congrFun (Unitary.mul_star_self_of_mem (R := Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) g.2) c
        show star (g.1 c) * T = T * star (g.1 c)
        calc star (g.1 c) * T = star (g.1 c) * T * (g.1 c * star (g.1 c)) := by rw [h2, mul_one]
          _ = star (g.1 c) * (T * g.1 c) * star (g.1 c) := by simp only [mul_assoc]
          _ = star (g.1 c) * g.1 c * T * star (g.1 c) := by rw [← hg]; simp only [mul_assoc]
          _ = _ := by rw [h1, one_mul] }
  have hcont : Continuous fun g : unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) => g.1 c :=
    (continuous_apply (A := fun c => EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c) →L[ℂ]
      EuclideanSpace ℂ (P (jonesBraiding (three_le h5) hq).toData (n + 1) c)) c).comp continuous_subtype_val
  have hSc : IsClosed (S : Set (unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1)))) :=
    isClosed_eq (hcont.mul continuous_const) (continuous_const.mul hcont)
  have hS : (jones (three_le h5) hq n).range ≤ S := by
    rintro _ ⟨β, rfl⟩
    have h1 : (⊤ : Subgroup (BraidGroup n)) ≤ S.comap (jones (three_le h5) hq n) := by
      rw [← (show Subgroup.closure (Set.range (σ : Fin n → BraidGroup n)) = ⊤ from
        PresentedGroup.closure_range_of _)]
      refine (Subgroup.closure_le _).2 ?_
      rintro _ ⟨i, rfl⟩; exact hT i
    exact h1 (Subgroup.mem_top β)
  have hle : SU (jonesBraiding (three_le h5) hq) (n + 1) ≤ S := (jones_dense h5 h6 hq hn h10).trans
    (Subgroup.topologicalClosure_minimal _ hS hSc)
  refine eq_scalar_of_forall (exists_eq_smul_of_commute fun g hg => ?_)
  obtain ⟨h1, h2⟩ := exists_block (jonesBraiding (three_le h5) hq) c hg.1 hg.2
  have h3 : (⟨_, h1⟩ : unitary (Lev (jonesBraiding (three_le h5) hq).toData (n + 1))) ∈ S := hle h2
  have h4 : (Function.update 1 c (g : _ →L[ℂ] _) : Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) c * T =
    T * (Function.update 1 c (g : _ →L[ℂ] _) : Lev (jonesBraiding (three_le h5) hq).toData (n + 1)) c := h3
  rwa [Function.update_self] at h4

end Irreducible

end QOU.PathTower
