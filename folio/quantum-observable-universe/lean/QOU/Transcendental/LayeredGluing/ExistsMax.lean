import QOU.Transcendental.LayeredGluing.SlopeAtMax

/-!
# The volume of a word has a maximum

The numbers of the layers whose angles are not negative form a compact set, and the volume is continuous.

Archimedean step: T3 `exists_isBendMax`
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **The volume has a maximum** if some numbers have nonnegative angles, with a quarter turn at the layers `P`. -/
theorem exists_isBendMax {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {U : Fin m → ℝ}
    (hU : ∀ i j, 0 ≤ layerAngle σ w Real.pi U i j) (hP : ∀ i, P i → U i = Real.pi / 2) : ∃ W, IsBendMax σ w P W := by
  let K : Set (Fin m → ℝ) := {W | (∀ i j, 0 ≤ layerAngle σ w Real.pi W i j) ∧ ∀ i, P i → W i = Real.pi / 2}
  have hcont : ∀ i j, Continuous fun W : Fin m → ℝ => layerAngle σ w Real.pi W i j := fun i j => by
    have h := fun W => layerAngle_eq (σ := σ) (w := w) Real.pi W i
    fin_cases j
    · exact (by fun_prop : Continuous fun W : Fin m → ℝ => Real.pi - 2 * W i)
    · refine (?_ : Continuous fun W : Fin m → ℝ => _).congr fun W => (h W).2.1.symm
      cases w (σ.symm i) <;> cases w i <;> simp only [slopeTerm, cond_true, cond_false] <;> fun_prop
    · refine (?_ : Continuous fun W : Fin m → ℝ => _).congr fun W => (h W).2.2.symm
      cases w (σ.symm i) <;> cases w i <;> simp only [slopeTerm, cond_true, cond_false] <;> fun_prop
  have hclosed : IsClosed K := by
    simp only [K, Set.setOf_and, Set.setOf_forall]
    exact (isClosed_iInter fun i => isClosed_iInter fun j => isClosed_le continuous_const (hcont i j)).inter
      (isClosed_iInter fun i => isClosed_iInter fun _ => isClosed_eq (continuous_apply i) continuous_const)
  have hK : IsCompact K := by
    refine (isCompact_univ_pi fun _ : Fin m => isCompact_Icc (a := (0 : ℝ)) (b := Real.pi)).of_isClosed_subset hclosed fun W hW i _ => ?_
    obtain ⟨h0, h1, h2⟩ := layerAngle_eq (σ := σ) (w := w) Real.pi W i
    have a := hW.1 i 0; have b := hW.1 i 1; have c := hW.1 i 2
    exact ⟨by linarith, by linarith⟩
  have hv : Continuous (bendVolume σ w) :=
    continuous_finset_sum _ fun i _ => continuous_finset_sum _ fun j _ => IdealTetrahedronConcavity.continuous_Lob.comp (hcont i j)
  obtain ⟨W, hW, hmax⟩ := hK.exists_isMaxOn ⟨U, hU, hP⟩ hv.continuousOn
  exact ⟨W, hW.1, hW.2, fun V hV hV' => hmax ⟨hV, hV'⟩⟩

end QOU.Core.LayeredGluing
