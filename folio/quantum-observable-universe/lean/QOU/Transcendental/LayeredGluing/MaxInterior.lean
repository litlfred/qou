import QOU.Transcendental.LayeredGluing.LongFan
import QOU.Transcendental.LayeredGluing.MaxSymmetry

/-!
# The maximum of the volume of a word is an angle structure

If all angles are positive for some numbers of the layers, then they are positive at every maximum of the volume.

**Why.** Otherwise there is a flat layer `h`, between two different letters, and its neighbours are not flat. If the letters are `R R L` or `R L L` around `h`
(or the same with the letters exchanged), then `no_flat_after_fan` excludes it, for the word or for its mirror image. The only other case is `L R L R`, with `h` in the middle. Then the volume
grows if `h` opens and nothing else moves.

One layer may be a fold (`P`), whose number stays a quarter turn. Then the statement is about the other layers. For a cyclic word `P` is empty.

Archimedean step: T3 `pos_of_isBendMax`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 7 and § 8.
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open QOU.Archimedean.NZVolumeInteriorMax QOU.Archimedean.NZVolumeCritical

/-- **At a maximum of the volume all angles are positive,** except those of a fold. -/
theorem pos_of_isBendMax {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {W U : Fin m → ℝ}
    (hone : ∀ i j, P i → P j → i = j) (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j) (hW : IsBendMax σ w P W)
    (hU : ∀ i, ¬ P i → ∀ j, 0 < layerAngle σ w Real.pi U i j) (hUn : ∀ i j, 0 ≤ layerAngle σ w Real.pi U i j) (hUP : ∀ i, P i → U i = Real.pi / 2)
    {i : Fin m} (hPi : ¬ P i) (j : Fin 3) : 0 < layerAngle σ w Real.pi W i j := by
  have sym : ∀ (σ' : Equiv.Perm (Fin m)) (w' : Fin m → Bool) (V : Fin m → ℝ) i, (layerAngle σ' w' Real.pi V i 0 = layerAngle σ w Real.pi V i 0 ∧
      layerAngle σ' w' Real.pi V i 1 = layerAngle σ w Real.pi V i 2 ∧ layerAngle σ' w' Real.pi V i 2 = layerAngle σ w Real.pi V i 1) →
      ((∀ j, 0 < layerAngle σ' w' Real.pi V i j) ↔ ∀ j, 0 < layerAngle σ w Real.pi V i j) := fun σ' w' V i ⟨a, b, c⟩ => by
    constructor <;> intro h j <;> fin_cases j
    exacts [a ▸ h 0, c ▸ h 2, b ▸ h 1, a.symm ▸ h 0, b.symm ▸ h 2, c.symm ▸ h 1]
  have hP2 : ∀ i, P i → 2 * W i = Real.pi := fun i hi => by rw [hW.fold i hi]; ring
  -- some layer is not flat, because the volume is positive
  have hne : ∃ i, ∀ j, 0 < layerAngle σ w Real.pi W i j := by
    by_contra hall
    have hsum : ∀ (V : Fin m → ℝ) i, layerAngle σ w Real.pi V i 0 + layerAngle σ w Real.pi V i 1 + layerAngle σ w Real.pi V i 2 = Real.pi :=
      fun V i => by rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
    have hz : ∀ (V : Fin m → ℝ) i, V i = Real.pi / 2 → ∑ j, BlochWignerLobachevsky.Lob (layerAngle σ w Real.pi V i j) = 0 := fun V i hV => by
      have a : layerAngle σ w Real.pi V i 0 = 0 := by show Real.pi - 2 * V i = 0; rw [hV]; ring
      rw [Fin.sum_univ_three, show layerAngle σ w Real.pi V i 2 = Real.pi - layerAngle σ w Real.pi V i 1 by linarith [hsum V i],
        IdealTetrahedronConcavity.Lob_pi_sub, a, BlochWignerLobachevsky.Lob_zero]
      ring
    have h0 : bendVolume σ w W = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      by_cases hPi : P i
      · exact hz W i (hW.fold i hPi)
      obtain ⟨b, c⟩ := (dichotomy_of_max hW hU hUn hUP hPi).resolve_left fun h => hall ⟨i, h⟩
      have h1 := hsum W i; have h2 := hW.nonneg i 0; have hπ := Real.pi_pos
      rw [Fin.sum_univ_three]
      rcases b with b | b <;> rcases c with c | c
      · rw [b, c, show layerAngle σ w Real.pi W i 0 = Real.pi by linarith]; simp [BlochWignerLobachevsky.Lob_pi]
      · rw [b, c, show layerAngle σ w Real.pi W i 0 = 0 by linarith]; simp [BlochWignerLobachevsky.Lob_pi]
      · rw [b, c, show layerAngle σ w Real.pi W i 0 = 0 by linarith]; simp [BlochWignerLobachevsky.Lob_pi]
      · linarith
    have hUpos : ∀ i, ¬ P i → 0 < ∑ j, BlochWignerLobachevsky.Lob (layerAngle σ w Real.pi U i j) := fun i hi => by
      have := tetV_pos (hU i hi 1) (hU i hi 2) (by linarith [hsum U i, hU i hi 0])
      rw [tetV_eq_three_lob, show Real.pi - layerAngle σ w Real.pi U i 1 - layerAngle σ w Real.pi U i 2 = layerAngle σ w Real.pi U i 0 by
        linarith [hsum U i]] at this
      rw [Fin.sum_univ_three]
      linarith
    have h3 : 0 < bendVolume σ w U := by
      refine Finset.sum_pos' (fun k _ => ?_) ⟨i, Finset.mem_univ _, ?_⟩
      · by_cases hPk : P k
        · exact (hz U k (hUP k hPk)).ge
        · exact (hUpos k hPk).le
      · exact hUpos i hPi
    exact absurd (hW.le U hUn hUP) (by rw [h0]; exact not_le.2 h3)
  -- the case of the letters `R L`
  have case : ∀ (w : Fin m → Bool), IsBendMax σ w P W → (∀ i, ¬ P i → ∀ j, 0 < layerAngle σ w Real.pi U i j) → (∀ i j, 0 ≤ layerAngle σ w Real.pi U i j) →
      (∃ i, ∀ j, 0 < layerAngle σ w Real.pi W i j) →
      ∀ h, ¬ P h → w (σ.symm h) = true → w h = false → ∀ j, 0 < layerAngle σ w Real.pi W h j := by
    intro w hW hU hUn hne h hPh hp hq
    by_contra hflat
    have hpp : w (σ.symm (σ.symm h)) = false := by
      rw [← Bool.not_eq_true]; exact fun e => hflat (no_flat_after_fan hone hσ hW hU hUn hUP hne hPh hp hq e)
    have hqq : w (σ h) = true := by
      rw [← Bool.not_eq_false]
      intro e
      have sym : ∀ (V : Fin m → ℝ) i, (∀ j, 0 < layerAngle σ.symm (fun i => !w (σ.symm i)) Real.pi V i j) ↔ ∀ j, 0 < layerAngle σ w Real.pi V i j :=
        fun V i => by
          obtain ⟨a, b, c⟩ := layerAngle_mirror (σ := σ) (w := w) Real.pi V i
          constructor <;> intro h j <;> fin_cases j
          exacts [a ▸ h 0, c ▸ h 2, b ▸ h 1, a.symm ▸ h 0, b.symm ▸ h 2, c.symm ▸ h 1]
      have hσ' : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ.symm a = b) i j := fun i j => by
        refine Relation.reflTransGen_swap.1 (Relation.ReflTransGen.mono (fun a b e => ?_) _ _ (hσ j i))
        show σ.symm b = a
        rw [← e, Equiv.symm_apply_apply]
      refine hflat ((sym W h).1 (no_flat_after_fan hone hσ' (isBendMax_symmetry hW).2 (fun i hi => (sym U i).2 (hU i hi))
        (fun i j => by
          obtain ⟨a, b, c⟩ := layerAngle_mirror (σ := σ) (w := w) Real.pi U i
          have := hUn i
          fin_cases j
          exacts [a ▸ this 0, b ▸ this 2, c ▸ this 1]) hUP
        (hne.imp fun i => (sym W i).2) hPh ?_ ?_ ?_))
      · simp [hq]
      · simp [hp]
      · simp [e]
    have hd := fun i (hi : ¬ P i) => dichotomy_of_max hW hU hUn hUP hi
    obtain ⟨hh, -, -, hj, hi, -, -⟩ := flat_isolated hone hP2 hσ hW.nonneg hd hne hPh hflat
    have h1 := fun i => (layerAngle_eq (σ := σ) (w := w) Real.pi W i).2.1
    have h2 := fun i => (layerAngle_eq (σ := σ) (w := w) Real.pi W i).2.2
    have hsum : ∀ i, layerAngle σ w Real.pi W i 0 + layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 = Real.pi := fun i => by
      rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
    have hW0 : ∀ i, 0 ≤ W i := fun i => by linarith [hW.nonneg i 1, hW.nonneg i 2, h1 i, h2 i]
    -- the sum and the difference of two numbers
    have hsin : ∀ i u, (∀ j, 0 < layerAngle σ w Real.pi W i j) → 0 ≤ u → 0 < W i - u →
        Real.log (Real.sin (W i - u)) ≤ Real.log (Real.sin (W i + u)) := fun i u hi hu hlt => by
      have p0 : 2 * W i < Real.pi := by have := hi 0; rw [show layerAngle σ w Real.pi W i 0 = Real.pi - 2 * W i from rfl] at this; linarith
      refine Real.log_le_log (Real.sin_pos_of_pos_of_lt_pi hlt (by linarith)) ?_
      rw [Real.sin_sub, Real.sin_add]
      have := mul_nonneg (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith : -(Real.pi / 2) ≤ W i) (by linarith))
        (Real.sin_nonneg_of_nonneg_of_le_pi hu (by linarith))
      linarith
    have gj : 0 ≤ logSines σ w W (σ h) 1 - logSines σ w W (σ h) 2 := by
      have a1 := h1 (σ h); have a2 := h2 (σ h); have p2 := hj 2
      rw [Equiv.symm_apply_apply, hq, hqq, hh] at a1 a2
      simp only [slopeTerm, cond_true, cond_false, sub_zero] at a1 a2
      have e : layerAngle σ w Real.pi W (σ h) 2 = W (σ h) - W (σ (σ h)) := by rw [a2]; ring
      rw [e] at p2
      rw [logSines, logSines, a1, e]
      exact sub_nonneg.2 (hsin _ _ hj (hW0 _) p2)
    have gi : logSines σ w W (σ.symm h) 1 - logSines σ w W (σ.symm h) 2 ≤ 0 := by
      have a1 := h1 (σ.symm h); have a2 := h2 (σ.symm h); have p1 := hi 1
      rw [Equiv.apply_symm_apply, hp, hpp, hh] at a1 a2
      simp only [slopeTerm, cond_true, cond_false, add_zero] at a1 a2
      have e : layerAngle σ w Real.pi W (σ.symm h) 2 = W (σ.symm h) + W (σ.symm (σ.symm h)) := by rw [a2]; ring
      rw [a1] at p1
      rw [logSines, logSines, a1, e]
      exact sub_nonpos.2 (hsin _ _ hi (hW0 _) p1)
    -- the flat layer opens
    obtain ⟨b, c⟩ := (hd h hPh).resolve_left hflat
    have hπ := Real.pi_pos
    have a : layerAngle σ w Real.pi W h 0 = Real.pi := by show Real.pi - 2 * W h = _; rw [hh]; ring
    have hs := hsum h
    have b' : layerAngle σ w Real.pi W h 1 = 0 := by rcases b with b | b <;> rcases c with c | c <;> linarith
    have c' : layerAngle σ w Real.pi W h 2 = 0 := by linarith
    have hih : σ.symm h ≠ h := fun e => hflat (by rw [← e]; exact hi)
    have hjh : σ h ≠ h := fun e => hflat (by rw [← e]; exact hj)
    have hopen := slope_nonpos hW (Pi.single h 1) (Pi.single h (flatSlope 0)) (fun k hk => Pi.single_eq_of_ne (fun e => hPh (by rw [← e]; exact hk)) _) fun k => by
      by_cases hk : ∀ l, 0 < layerAngle σ w Real.pi W k l
      · exact .inl ⟨hk, Pi.single_eq_of_ne (fun e => hflat (by rw [← e]; exact hk)) _⟩
      · obtain ⟨e0, e1, e2⟩ := layerAngle_eq (σ := σ) (w := w) (0 : ℝ) (Pi.single h 1) k
        by_cases hkh : k = h
        · subst hkh
          rw [hp, hq] at e1 e2
          simp only [Pi.single_eq_same, Pi.single_eq_of_ne hih, Pi.single_eq_of_ne hjh, slopeTerm, cond_true, cond_false] at e1 e2
          exact .inr (.inr (.inr ⟨b', c', 0, by simp, e1.trans (by ring), e2.trans (by ring), Pi.single_eq_same _ _⟩))
        · by_cases hPk : P k
          · exact .inr (.inl ⟨⟨hPk, fold_pos_of_flat hone hP2 hσ hW.nonneg hd hne hPh hPk⟩, Pi.single_eq_of_ne hkh _⟩)
          have l1 : σ.symm k ≠ h := fun e => hk (by rw [show k = σ h by rw [← e, Equiv.apply_symm_apply]]; exact hj)
          have l2 : σ k ≠ h := fun e => hk (by rw [show k = σ.symm h by rw [← e, Equiv.symm_apply_apply]]; exact hi)
          rw [Pi.single_eq_of_ne l1, Pi.single_eq_of_ne l2, Pi.single_eq_of_ne hkh] at e1 e2
          rw [Pi.single_eq_of_ne hkh] at e0
          refine .inr (.inr (.inl ⟨fun l => ?_, Pi.single_eq_of_ne hkh _⟩))
          fin_cases l
          · simpa using e0
          · refine e1.trans ?_; cases w (σ.symm k) <;> cases w k <;> simp [slopeTerm]
          · refine e2.trans ?_; cases w (σ.symm k) <;> cases w k <;> simp [slopeTerm]
    have hopen' : layerSlope σ w (logSines σ w W) h + flatSlope 0 ≤ 0 := by
      simpa [Pi.single_apply, ite_mul, Finset.sum_ite_eq'] using hopen
    have hSh : logSines σ w W h 0 = 0 ∧ logSines σ w W h 1 = 0 ∧ logSines σ w W h 2 = 0 := by simp [logSines, a, b', c']
    have hf : 0 < flatSlope 0 := by simp [flatSlope, Real.log_pos]
    simp only [layerSlope, hp, hq, slopeTerm, cond_true, cond_false, hSh] at hopen'
    linarith
  by_contra hj
  have hflat : ¬ ∀ j, 0 < layerAngle σ w Real.pi W i j := fun h => hj (h j)
  obtain ⟨-, hpq, -⟩ := flat_isolated hone hP2 hσ hW.nonneg (fun i hi => dichotomy_of_max hW hU hUn hUP hi) hne hPi hflat
  cases hp : w (σ.symm i) <;> cases hq : w i
  · exact hpq (hp.trans hq.symm)
  · have s := fun V i => sym σ (fun i => !w i) V i (layerAngle_not _ _ _)
    exact hflat ((s W i).1 (case (fun i => !w i) (isBendMax_symmetry hW).1 (fun i hi => (s U i).2 (hU i hi)) (fun i j => by
        obtain ⟨a, b, c⟩ := layerAngle_not (σ := σ) (w := w) Real.pi U i
        have := hUn i
        fin_cases j
        exacts [a ▸ this 0, b ▸ this 2, c ▸ this 1]) (hne.imp fun i => (s W i).2) i hPi
      (by simp [hp]) (by simp [hq])))
  · exact hflat (case w hW hU hUn hne i hPi hp hq)
  · exact hpq (hp.trans hq.symm)

end QOU.Core.LayeredGluing
