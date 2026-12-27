import QOU.Core.LayeredGluing.Fan
import QOU.Core.LayeredGluing.FoldedCyclic
import QOU.Transcendental.LayeredGluing.CriticalOfLabels
import QOU.Transcendental.LayeredGluing.ExistsMax
import QOU.Transcendental.LayeredGluing.MaxInterior

/-!
# The layered triangulation of every 2-bridge link has a critical angle structure

The layers in a row have the angles of a cyclic word with one more layer, whose number stays a quarter turn (`foldAngle_eq`). So the volume has a maximum
at positive angles (`exists_isBendMax`, `pos_of_isBendMax`), and there the slopes in the directions of the other layers are zero. The labels of the edges
are simpler than for a cyclic word. Let `g i` be the logarithm of `sin y / sin z` for the layer `i`. The numbers `-g i / 2`, with the number `0` for a fold,
give the exponents of labels (`exists_foldedLabels`), and the equations of a critical point say that these are the differences of the logarithms
of the sines. There is no condition of closing up.

Archimedean step: T3 `exists_isCritical_folded`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.HyperbolicVolume.Angled QOU.Core.AngledGluing

/-- **A 2-bridge word with both letters** has an angle structure that is a critical point of the volume. -/
theorem exists_isCritical_folded {m : ℕ} {w : Fin (m + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ W : Fin m → ℝ, IsAngled (folded w) Real.pi (foldedAngle w (Real.pi / 2) W) ∧ IsCritical (folded w) (foldedAngle w (Real.pi / 2) W) := by
  set σ := finRotate (m + 1) with hσ'
  have hσ : ∀ i j : Fin (m + 1), Relation.ReflTransGen (fun a b => σ a = b) i j := finRotate_connected m
  have hprev : ∀ i : Fin m, σ.symm i.succ = i.castSucc := fun i => by rw [Equiv.symm_apply_eq, hσ', finRotate_succ_apply, Fin.coeSucc_eq_succ]
  -- two different letters that follow each other
  obtain ⟨k, hk0, hk⟩ : ∃ k, k ≠ 0 ∧ w (σ.symm k) ≠ w k := by
    by_contra hall
    simp only [not_exists, not_and, not_not] at hall
    have : ∀ j, w j = w 0 := fun j => by
      induction j using Fin.induction with
      | zero => rfl
      | succ i ih => rw [← hall i.succ (Fin.succ_ne_zero i), hprev, ih]
    obtain ⟨i, hi⟩ := hR
    obtain ⟨j, hj⟩ := hL
    rw [this, ← this j, hj] at hi
    exact Bool.false_ne_true hi
  have hm : 0 < m := Nat.pos_of_ne_zero fun e => hk0 (Fin.ext (by have := k.2; simp; omega))
  let P : Fin (m + 1) → Prop := fun i => i = 0
  have hone : ∀ i j, P i → P j → i = j := fun i j a b => a.trans b.symm
  have hN : (0 : ℝ) < 2 * (m + 1) ^ 4 + 1 := by positivity
  obtain ⟨U, hU0, hU, hUn⟩ := exists_pos_foldAngle (w := w) (div_pos (half_pos Real.pi_pos) hN) (mul_div_cancel₀ (Real.pi / 2) hN.ne').symm hk0 hk
  rw [add_halves] at hU hUn
  have hUP : ∀ i, P i → U i = Real.pi / 2 := fun i hi => by rw [show i = 0 from hi, hU0]
  obtain ⟨W, hW⟩ := exists_isBendMax (P := P) hUn hUP
  have hpos := fun i (hi : ¬ P i) => pos_of_isBendMax hone hσ hW hU hUn hUP hi
  have hW0 : W 0 = Real.pi / 2 := hW.fold 0 rfl
  have hfold : 0 < layerAngle σ w Real.pi W 0 1 ∧ 0 < layerAngle σ w Real.pi W 0 2 :=
    fold_pos_of_flat hone (fun i hi => by rw [hW.fold i hi]; ring) hσ hW.nonneg (fun i hi => .inl (hpos i hi)) ⟨k, hpos k hk0⟩ hk0 rfl
  have hcrit : ∀ k, k ≠ 0 → layerSlope σ w (logSines σ w W) k = 0 := fun k hk => by
    have hv : ∀ r : ℝ, r * layerSlope σ w (logSines σ w W) k ≤ 0 := fun r => by
      have := slope_nonpos hW (Pi.single k r) 0 (fun i hi => Pi.single_eq_of_ne (fun e => hk (e.symm.trans hi)) _) fun i => by
        by_cases hi : i = 0
        · subst hi; exact .inr (.inl ⟨⟨rfl, hfold⟩, rfl⟩)
        · exact .inl ⟨hpos i hi, rfl⟩
      simpa [Pi.single_apply, ite_mul, Finset.sum_ite_eq'] using this
    linarith [hv 1, hv (-1)]
  have hang : ∀ i : Fin m, foldAngle w (Real.pi / 2) (fun i => W i.succ) i = layerAngle σ w Real.pi W i.succ := fun i => by
    rw [foldAngle_eq w hW0, add_halves]
  have hp : IsAngled (folded w) Real.pi (foldedAngle w (Real.pi / 2) fun i => W i.succ) := by
    have := isAngled_foldedAngle (w := w) (h := Real.pi / 2) (W := fun i => W i.succ) hm fun i hi j => by
      rw [hang ⟨i, hi⟩]; exact hpos _ (Fin.succ_ne_zero _) j
    rwa [add_halves] at this
  refine ⟨_, hp, ?_⟩
  -- the labels
  let g : Fin (m + 1) → ℝ := fun i => logSines σ w W i 1 - logSines σ w W i 2
  have hg0 : g 0 = 0 := by
    have : layerAngle σ w Real.pi W 0 2 = Real.pi - layerAngle σ w Real.pi W 0 1 := by
      have h1 := sum_layerAngle (σ := σ) (w := w) Real.pi W 0
      rw [Fin.sum_univ_three, show layerAngle σ w Real.pi W 0 0 = Real.pi - 2 * W 0 from rfl, hW0] at h1
      linarith
    simp only [g, logSines, this, Real.sin_pi_sub, sub_self]
  let V : Fin (m + 1) → ℝ := fun i => -(g i / 2)
  have hV0 : V 0 = 0 := by simp only [V, hg0]; ring
  obtain ⟨ℓ, hℓ⟩ := exists_foldedLabels w (0 : ℝ) (fun i => V i.succ) (AddMonoidHom.id ℝ) (by simp)
  refine isCritical_of_exponents folded_wellFormed hp (fun _ _ => ℓ.holonomy_exponent) ?_
  rintro ⟨x, j⟩
  rw [hℓ]
  obtain ⟨i, c, rfl⟩ := exists_cell x
  have e1 : ∀ j, logSin (foldedAngle w (Real.pi / 2) fun i => W i.succ) (cell i c, j) = logSines σ w W i.succ j := fun j => by
    simp only [logSin, foldedAngle, cell, Equiv.symm_apply_apply, hang, logSines]
  have e2 : foldedAngle w (0 : ℝ) (fun i => V i.succ) (cell i c, j) = layerAngle σ w 0 V i.succ j := by
    simp only [foldedAngle, cell, Equiv.symm_apply_apply]
    rw [foldAngle_eq w hV0, add_zero]
  have h1 := hcrit i.succ (Fin.succ_ne_zero i)
  obtain ⟨a, b, d⟩ := layerAngle_eq (σ := σ) (w := w) (0 : ℝ) V i.succ
  show logSin _ (cell i c, j + 1) - logSin _ (cell i c, j + 2) = foldedAngle w (0 : ℝ) (fun i => V i.succ) (cell i c, j)
  rw [e1, e1, e2]
  have h2 : 2 * (logSines σ w W i.succ 0 - logSines σ w W i.succ 2) =
      slopeTerm (w (σ.symm i.succ)) (g i.succ) (g (σ.symm i.succ)) + slopeTerm (w i.succ) (g i.succ) (g (σ i.succ)) := by
    simp only [layerSlope] at h1
    simp only [g]
    linarith
  have h3 : ∀ (q : Bool) (x y : ℝ), slopeTerm q (-(x / 2)) (-(y / 2)) = -(slopeTerm q x y / 2) := fun q x y => by
    cases q
    · simp [slopeTerm]; ring
    · simp [slopeTerm]
  simp only [V, h3] at a b d
  have h4 : g i.succ = logSines σ w W i.succ 1 - logSines σ w W i.succ 2 := rfl
  fin_cases j
  · refine Eq.trans ?_ a.symm
    show logSines σ w W i.succ 1 - logSines σ w W i.succ 2 = _
    rw [← h4]; ring
  · refine Eq.trans ?_ b.symm
    show logSines σ w W i.succ 2 - logSines σ w W i.succ 0 = _
    linarith
  · refine Eq.trans ?_ d.symm
    show logSines σ w W i.succ 0 - logSines σ w W i.succ 1 = _
    linarith

end QOU.Core.LayeredGluing
