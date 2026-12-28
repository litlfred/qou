import QOU.Transcendental.LayeredGluing.SlopeAtMax

/-!
# The maximum of the volume and the symmetries of the word

If the letters of the word are exchanged, or if the mirror image of the word is taken, then the angles of every layer stay the same up to their order. So a
maximum of the volume stays a maximum.

Archimedean step: T3 `isBendMax_symmetry`
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **A maximum of the volume** is a maximum for the word with the letters exchanged and for the mirror image. -/
theorem isBendMax_symmetry {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {W : Fin m → ℝ} (hW : IsBendMax σ w P W) :
    IsBendMax σ (fun i => !w i) P W ∧ IsBendMax σ.symm (fun i => !w (σ.symm i)) P W := by
  have key : ∀ (σ' : Equiv.Perm (Fin m)) (w' : Fin m → Bool), (∀ (V : Fin m → ℝ) i, layerAngle σ' w' Real.pi V i 0 = layerAngle σ w Real.pi V i 0 ∧
      layerAngle σ' w' Real.pi V i 1 = layerAngle σ w Real.pi V i 2 ∧ layerAngle σ' w' Real.pi V i 2 = layerAngle σ w Real.pi V i 1) →
      IsBendMax σ' w' P W := by
    intro σ' w' h
    have hv : ∀ V, bendVolume σ' w' V = bendVolume σ w V := fun V => by
      refine Finset.sum_congr rfl fun i _ => ?_
      obtain ⟨a, b, c⟩ := h V i
      rw [Fin.sum_univ_three, Fin.sum_univ_three, a, b, c]; ring
    have hn : ∀ V, (∀ i j, 0 ≤ layerAngle σ' w' Real.pi V i j) ↔ ∀ i j, 0 ≤ layerAngle σ w Real.pi V i j := fun V => by
      refine forall_congr' fun i => ?_
      obtain ⟨a, b, c⟩ := h V i
      rw [Fin.forall_fin_succ, Fin.forall_fin_two, Fin.forall_fin_succ (P := fun j => 0 ≤ layerAngle σ w Real.pi V i j), Fin.forall_fin_two]
      show 0 ≤ layerAngle σ' w' Real.pi V i 0 ∧ 0 ≤ layerAngle σ' w' Real.pi V i 1 ∧ 0 ≤ layerAngle σ' w' Real.pi V i 2 ↔
        0 ≤ layerAngle σ w Real.pi V i 0 ∧ 0 ≤ layerAngle σ w Real.pi V i 1 ∧ 0 ≤ layerAngle σ w Real.pi V i 2
      rw [a, b, c, and_comm (a := 0 ≤ layerAngle σ w Real.pi V i 2)]
    exact ⟨(hn W).2 hW.nonneg, hW.fold, fun V hV hP => by rw [hv, hv]; exact hW.le V ((hn V).1 hV) hP⟩
  exact ⟨key _ _ fun V i => layerAngle_not _ _ _, key _ _ fun V i => layerAngle_mirror _ _ _⟩

end QOU.Core.LayeredGluing
