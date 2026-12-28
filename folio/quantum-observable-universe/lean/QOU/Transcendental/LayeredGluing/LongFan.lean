import QOU.Core.LayeredGluing.FlatLayers
import QOU.Transcendental.LayeredGluing.FanBound
import QOU.Transcendental.LayeredGluing.NoSemiflat

/-!
# No flat layer next to a fan

At a maximum of the volume there is no flat layer after two letters `R R` and before a letter `L`. If there were one, then the flat layer `h` could open, while
the layer before it moves with the speed `s`. The slope of the volume is
`g' - g + s M + flatSlope s`, where `g` and `g'` are the logarithms of `sin y / sin z` for the layers before and after `h`, and `M` is the slope in the direction of
the layer before `h`. For the best `s` this is `g' - g + log (1 + exp M) + log (1 + exp (-M))`. By `fan_bound`, `g < log (1 + exp M)`. On the other side,
`0 ≤ g'` if the next letter is `R`, and `-g' < log (1 + exp (-M))` by `fan_bound` for the mirror image if it is `L`. So the slope is positive.

One layer may be a fold (`P`), whose number stays a quarter turn. For a cyclic word `P` is empty.

Archimedean step: T3 `no_flat_after_fan`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, § 8 (ruling out all degeneracies).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

/-- **No flat layer after `R R` and before `L`** at a maximum of the volume. -/
theorem no_flat_after_fan {m : ℕ} {σ : Equiv.Perm (Fin m)} {w : Fin m → Bool} {P : Fin m → Prop} {W U : Fin m → ℝ}
    (hone : ∀ i j, P i → P j → i = j) (hσ : ∀ i j : Fin m, Relation.ReflTransGen (fun a b => σ a = b) i j) (hW : IsBendMax σ w P W)
    (hU : ∀ i, ¬ P i → ∀ j, 0 < layerAngle σ w Real.pi U i j) (hUn : ∀ i j, 0 ≤ layerAngle σ w Real.pi U i j) (hUP : ∀ i, P i → U i = Real.pi / 2) (hne : ∃ i, ∀ j, 0 < layerAngle σ w Real.pi W i j)
    {h : Fin m} (hPh : ¬ P h) (hp : w (σ.symm h) = true) (hq : w h = false) (hpp : w (σ.symm (σ.symm h)) = true) :
    ∀ j, 0 < layerAngle σ w Real.pi W h j := by
  by_contra hflat
  have hsum : ∀ i, layerAngle σ w Real.pi W i 0 + layerAngle σ w Real.pi W i 1 + layerAngle σ w Real.pi W i 2 = Real.pi := fun i => by
    rw [← Fin.sum_univ_three]; exact sum_layerAngle _ _ _
  have hd := fun i (hi : ¬ P i) => dichotomy_of_max hW hU hUn hUP hi
  have hP2 : ∀ i, P i → 2 * W i = Real.pi := fun i hi => by rw [hW.fold i hi]; ring
  have iso := fun {i : Fin m} => flat_isolated (i := i) hone hP2 hσ hW.nonneg hd hne
  have h1 := fun i => (layerAngle_eq (σ := σ) (w := w) Real.pi W i).2.1
  have h2 := fun i => (layerAngle_eq (σ := σ) (w := w) Real.pi W i).2.2
  have hposW : ∀ i, (∀ j, 0 < layerAngle σ w Real.pi W i j) → 0 < W i := fun i hi => by linarith [hi 1, hi 2, h1 i, h2 i]
  have hd' : ∀ i, ¬ P i → (∀ j, 0 < layerAngle σ w Real.pi W i j) ∨ W i = 0 := fun i hPi => or_iff_not_imp_left.2 fun hi => (iso hPi hi).1
  obtain ⟨hh, -, -, hj, hi, hPj, hPi⟩ := iso hPh hflat
  -- names: the layers `i`, `h`, `j` and their neighbours
  obtain ⟨i, hieq⟩ : ∃ i, σ.symm h = i := ⟨_, rfl⟩
  obtain ⟨j, hjeq⟩ : ∃ j, σ h = j := ⟨_, rfl⟩
  have hih : σ i = h := by rw [← hieq, Equiv.apply_symm_apply]
  have hjh : σ.symm j = h := by rw [← hjeq, Equiv.symm_apply_apply]
  rw [hieq] at hp hpp hi hPi
  rw [hjeq] at hj hPj
  have hij : i ≠ j := fun e => by rw [e, hjh, hq] at hpp; exact Bool.false_ne_true hpp
  -- a layer that is flat and not a fold
  let Fl : Fin m → Prop := fun k => ¬ P k ∧ ¬ ∀ l, 0 < layerAngle σ w Real.pi W k l
  have hi' : ¬ Fl (σ.symm i) := fun hf => by
    have a := hi 1
    rw [h1, hpp, hp, hih, hh, (iso hf.1 hf.2).1] at a
    simp [slopeTerm] at a
  -- the last two angles of a fold are positive, because its neighbours are not flat
  have hfold := fun k (hk : P k) => fold_pos_of_flat hone hP2 hσ hW.nonneg hd hne hPh hk
  -- the slopes in the directions that do not change a flat layer
  have slope : ∀ v : Fin m → ℝ, (∀ k, P k → v k = 0) → (∀ k, Fl k → ∀ l, layerAngle σ w 0 v k l = 0) →
      ∑ k, v k * layerSlope σ w (logSines σ w W) k ≤ 0 := fun v hv0 hv => by
    have := slope_nonpos hW v 0 hv0 fun k => by
      by_cases hk : ∀ l, 0 < layerAngle σ w Real.pi W k l
      · exact .inl ⟨hk, rfl⟩
      · by_cases hPk : P k
        · exact .inr (.inl ⟨⟨hPk, hfold k hPk⟩, rfl⟩)
        · exact .inr (.inr (.inl ⟨hv k ⟨hPk, hk⟩, rfl⟩))
    simpa using this
  have zero : ∀ (v : Fin m → ℝ) k, v k = 0 → v (σ.symm k) = 0 → v (σ k) = 0 → ∀ l, layerAngle σ w 0 v k l = 0 := fun v k a b c l => by
    obtain ⟨e0, e1, e2⟩ := layerAngle_eq (σ := σ) (w := w) 0 v k
    rw [a, b, c] at e1 e2
    rw [a] at e0
    fin_cases l
    · simpa using e0
    · refine e1.trans ?_; cases w (σ.symm k) <;> cases w k <;> simp [slopeTerm]
    · refine e2.trans ?_; cases w (σ.symm k) <;> cases w k <;> simp [slopeTerm]
  have hWi := hposW i hi
  have hWj := hposW j hj
  have hihne : i ≠ h := fun e => by rw [e, hh] at hWi; exact lt_irrefl _ hWi
  have hjhne : j ≠ h := fun e => by rw [e, hh] at hWj; exact lt_irrefl _ hWj
  set S := logSines σ w W with hS
  -- a layer between two layers that are not flat is critical
  have crit : ∀ k, ¬ P k → W (σ.symm k) ≠ 0 → W k ≠ 0 → W (σ k) ≠ 0 → layerSlope σ w S k = 0 := fun k hPk a b c => by
    have hv : ∀ r : ℝ, r * layerSlope σ w S k ≤ 0 := fun r => by
      have := slope (Pi.single k r) (fun l hl => Pi.single_eq_of_ne (fun e => hPk (by rw [← e]; exact hl)) _) fun l hl => by
        have hl0 := (iso hl.1 hl.2).1
        refine zero _ l (Pi.single_eq_of_ne (fun e => b (by rw [← e]; exact hl0)) _) (Pi.single_eq_of_ne (fun e => c ?_) _) (Pi.single_eq_of_ne (fun e => a ?_) _)
        · rw [← e, Equiv.apply_symm_apply]; exact hl0
        · rw [← e, Equiv.symm_apply_apply]; exact hl0
      simpa [Pi.single_apply, ite_mul, Finset.sum_ite_eq'] using this
    linarith [hv 1, hv (-1)]
  have hSh : S h 0 = 0 ∧ S h 1 = 0 ∧ S h 2 = 0 := by
    have a : layerAngle σ w Real.pi W h 0 = Real.pi := by show Real.pi - 2 * W h = _; rw [hh]; ring
    obtain ⟨b, c⟩ := (hd h hPh).resolve_left hflat
    have := hsum h
    have hπ := Real.pi_pos
    have b' : layerAngle σ w Real.pi W h 1 = 0 := by rcases b with b | b <;> rcases c with c | c <;> linarith
    have c' : layerAngle σ w Real.pi W h 2 = 0 := by linarith
    simp [hS, logSines, a, b', c']
  -- the bound for the layer before `h`
  have hbi : S i 1 - S i 2 < Real.log (1 + Real.exp (layerSlope σ w S i)) := by
    have hL : ∀ k, ∃ n, w (σ.symm^[n] k) = false := fun k => by
      have : ∃ n, σ.symm^[n] k = h := by
        induction hσ h k with
        | refl => exact ⟨0, rfl⟩
        | @tail a b _ e ih =>
          obtain ⟨n, hn⟩ := ih
          exact ⟨n + 1, by rw [Function.iterate_succ_apply, ← e, Equiv.symm_apply_apply, hn]⟩
      obtain ⟨n, hn⟩ := this
      exact ⟨n, by rw [hn, hq]⟩
    have := fan_bound hW.fold hW.nonneg hd' (fun k hk _ _ => crit k hk) hL hp (by rw [hih, hh]) hWi.ne'
    rw [Real.lt_log_iff_exp_lt (by positivity)]
    refine this.trans_eq ?_
    congr 2
    simp only [layerSlope, hpp, hp, hih, slopeTerm, cond_true, hSh, ← hS]
    ring
  -- the bound for the layer after `h`
  have hbj : -(S j 1 - S j 2) < Real.log (1 + Real.exp (-layerSlope σ w S i)) := by
    cases hqq : w j
    · -- the letters `L L`
      have hj' : ¬ Fl (σ j) := fun hf => by
        have a := hj 2
        rw [h2, hjh, hq, hqq, hh, (iso hf.1 hf.2).1] at a
        simp [slopeTerm] at a
        linarith
      have hsum0 : layerSlope σ w S i + layerSlope σ w S j = 0 := by
        have hv : ∀ r : ℝ, r * (layerSlope σ w S i + layerSlope σ w S j) ≤ 0 := fun r => by
          have := slope (Pi.single i r + Pi.single j r) (fun l hl => by
            simp [show l ≠ i from fun e => hPi (e ▸ hl), show l ≠ j from fun e => hPj (e ▸ hl)]) fun l hl => by
            have li : l ≠ i := fun e => by rw [e] at hl; exact hl.2 hi
            have lj : l ≠ j := fun e => by rw [e] at hl; exact hl.2 hj
            by_cases hlh : l = h
            · subst hlh
              obtain ⟨e0, e1, e2⟩ := layerAngle_eq (σ := σ) (w := w) (0 : ℝ) (Pi.single i r + Pi.single j r) l
              rw [hieq, hjeq, hp, hq] at e1 e2
              simp only [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne li, Pi.single_eq_of_ne lj, Pi.single_eq_of_ne hij,
                Pi.single_eq_of_ne hij.symm, slopeTerm, cond_true, cond_false] at e0 e1 e2
              intro k
              fin_cases k
              · simpa using e0
              · simpa using e1
              · simpa using e2
            · have l1 : σ.symm l ≠ i := fun e => hlh (by rw [← hih, ← e, Equiv.apply_symm_apply])
              have l2 : σ.symm l ≠ j := fun e => hj' (by rw [show σ j = l by rw [← e, Equiv.apply_symm_apply]]; exact hl)
              have l3 : σ l ≠ i := fun e => hi' (by rw [show σ.symm i = l by rw [← e, Equiv.symm_apply_apply]]; exact hl)
              have l4 : σ l ≠ j := fun e => hlh (by rw [← hjh, ← e, Equiv.symm_apply_apply])
              exact zero _ l (by simp [li, lj]) (by simp [l1, l2]) (by simp [l3, l4])
          simpa [Pi.single_apply, ite_mul, add_mul, Finset.sum_add_distrib, Finset.sum_ite_eq', mul_add] using this
        linarith [hv 1, hv (-1)]
      have hm := layerAngle_mirror (σ := σ) (w := w) Real.pi W
      have hS' : ∀ k, logSines σ.symm (fun k => !w (σ.symm k)) W k 0 = S k 0 ∧ logSines σ.symm (fun k => !w (σ.symm k)) W k 1 = S k 2 ∧
          logSines σ.symm (fun k => !w (σ.symm k)) W k 2 = S k 1 := fun k => by
        obtain ⟨a, b, c⟩ := hm k
        simp only [hS, logSines, a, b, c, and_self]
      have hL : ∀ k, ∃ n, (fun k => !w (σ.symm k)) (σ.symm.symm^[n] k) = false := fun k => by
        have : ∃ n, σ^[n] k = h := by
          have gen : ∀ {a b}, Relation.ReflTransGen (fun a b => σ a = b) a b → ∃ n, σ^[n] a = b := fun {a b} hab => by
            induction hab with
            | refl => exact ⟨0, rfl⟩
            | tail _ e ih =>
              obtain ⟨n, hn⟩ := ih
              exact ⟨n + 1, by rw [Function.iterate_succ_apply', hn, e]⟩
          exact gen (hσ k h)
        obtain ⟨n, hn⟩ := this
        exact ⟨n, by rw [Equiv.symm_symm, hn]; simp only [hieq, hp, Bool.not_true]⟩
      have := fan_bound (σ := σ.symm) (w := fun k => !w (σ.symm k)) (W := W) (i := j) hW.fold
        (fun k l => by obtain ⟨a, b, c⟩ := hm k; have := hW.nonneg k; fin_cases l; exacts [a ▸ this 0, b ▸ this 2, c ▸ this 1])
        (fun k hk => (hd' k hk).imp_left fun hk l => by obtain ⟨a, b, c⟩ := hm k; fin_cases l; exacts [a ▸ hk 0, b ▸ hk 2, c ▸ hk 1])
        (fun k hk _ _ a b c => by rw [layerSlope_mirror hS']; exact crit k hk c b a) hL (by simp only [hjh, hq, Bool.not_false]) (by rw [hjh, hh]) hWj.ne'
      rw [Real.lt_log_iff_exp_lt (by positivity), neg_eq_of_add_eq_zero_right hsum0]
      simp only [Equiv.symm_symm, hS'] at this
      rw [neg_sub]
      refine this.trans_eq ?_
      congr 2
      simp only [layerSlope, hqq, hq, hjh, slopeTerm, cond_false, hSh]
      ring
    · -- the letters `L R`
      have a1 := h1 j; have a2 := h2 j
      rw [hjh, hq, hqq, hh] at a1 a2
      simp only [slopeTerm, cond_true, cond_false, sub_zero] at a1 a2
      have hu : 0 ≤ W (σ j) := by linarith [hW.nonneg (σ j) 1, hW.nonneg (σ j) 2, h1 (σ j), h2 (σ j)]
      have p0 : 2 * W j < Real.pi := by have := hj 0; rw [show layerAngle σ w Real.pi W j 0 = Real.pi - 2 * W j from rfl] at this; linarith
      have p2 := hj 2
      have b2 : 0 < Real.sin (layerAngle σ w Real.pi W j 2) := Real.sin_pos_of_pos_of_lt_pi p2 (by linarith)
      have b1 : Real.sin (layerAngle σ w Real.pi W j 2) ≤ Real.sin (layerAngle σ w Real.pi W j 1) := by
        rw [a1, a2, show 2 * W j - (W j + W (σ j)) = W j - W (σ j) by ring, Real.sin_sub, Real.sin_add]
        have := mul_nonneg (Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith : -(Real.pi / 2) ≤ W j) (by linarith))
          (Real.sin_nonneg_of_nonneg_of_le_pi hu (by linarith))
        linarith
      have : S j 2 ≤ S j 1 := Real.log_le_log b2 b1
      have : 0 < Real.log (1 + Real.exp (-layerSlope σ w S i)) := Real.log_pos (by linarith [Real.exp_pos (-layerSlope σ w S i)])
      linarith
  -- the flat layer opens
  set M := layerSlope σ w S i with hM
  set Q := Real.exp M with hQ
  have hQ0 : 0 < Q := Real.exp_pos _
  have hlog : Real.log Q = M := Real.log_exp M
  let s : ℝ := (Q - 1) / (Q + 1)
  have s1 : 1 + s = 2 * Q / (Q + 1) := by simp only [s]; rw [one_add_div (by positivity)]; ring
  have s2 : 1 - s = 2 / (Q + 1) := by simp only [s]; rw [one_sub_div (by positivity)]; ring
  have hs : |s| < 1 := by
    have a : 0 < 1 + s := by rw [s1]; positivity
    have b : 0 < 1 - s := by rw [s2]; positivity
    exact abs_lt.2 ⟨by linarith, by linarith⟩
  have hfs : flatSlope s + s * M = 2 * Real.log (Q + 1) - M := by
    have a : Real.log (1 + s) = Real.log 2 + M - Real.log (Q + 1) := by
      rw [s1, Real.log_div (by positivity) (by positivity), Real.log_mul two_ne_zero hQ0.ne', hlog]
    have b : Real.log (1 - s) = Real.log 2 - Real.log (Q + 1) := by rw [s2, Real.log_div two_ne_zero (by positivity)]
    rw [flatSlope, a, b]; ring
  have hopen := slope_nonpos hW (Pi.single h 1 + Pi.single i s) (Pi.single h (flatSlope s)) (fun k hk => by
      simp [show k ≠ h from fun e => hPh (e ▸ hk), show k ≠ i from fun e => hPi (e ▸ hk)]) fun k => by
    by_cases hk : ∀ l, 0 < layerAngle σ w Real.pi W k l
    · exact .inl ⟨hk, Pi.single_eq_of_ne (fun e => hflat (by rw [← e]; exact hk)) _⟩
    · have ki : k ≠ i := fun e => hk (e ▸ hi)
      have kj : k ≠ j := fun e => hk (e ▸ hj)
      by_cases hkh : k = h
      · subst hkh
        obtain ⟨b, c⟩ := (hd k hPh).resolve_left hk
        have hπ := Real.pi_pos
        have a : layerAngle σ w Real.pi W k 0 = Real.pi := by show Real.pi - 2 * W k = _; rw [hh]; ring
        have := hsum k
        obtain ⟨-, e1, e2⟩ := layerAngle_eq (σ := σ) (w := w) (0 : ℝ) (Pi.single k 1 + Pi.single i s) k
        rw [hieq, hjeq, hp, hq] at e1 e2
        simp only [Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne ki, Pi.single_eq_of_ne ki.symm, Pi.single_eq_of_ne kj.symm,
          Pi.single_eq_of_ne hij.symm, slopeTerm, cond_true, cond_false] at e1 e2
        refine .inr (.inr (.inr ⟨?_, ?_, s, hs, e1.trans (by ring), e2.trans (by ring), Pi.single_eq_same _ _⟩))
        · rcases b with b | b <;> rcases c with c | c <;> linarith
        · rcases b with b | b <;> rcases c with c | c <;> linarith
      · by_cases hPk : P k
        · exact .inr (.inl ⟨⟨hPk, hfold k hPk⟩, Pi.single_eq_of_ne hkh _⟩)
        have l1 : σ.symm k ≠ i := fun e => hkh (by rw [← hih, ← e, Equiv.apply_symm_apply])
        have l2 : σ.symm k ≠ h := fun e => kj (by rw [← hjeq, ← e, Equiv.apply_symm_apply])
        have l3 : σ k ≠ i := fun e => hi' (by rw [show σ.symm i = k by rw [← e, Equiv.symm_apply_apply]]; exact ⟨hPk, hk⟩)
        have l4 : σ k ≠ h := fun e => ki (by rw [← hieq, ← e, Equiv.symm_apply_apply])
        exact .inr (.inr (.inl ⟨zero _ k (by simp [ki, hkh]) (by simp [l1, l2]) (by simp [l3, l4]), Pi.single_eq_of_ne hkh _⟩))
  have hslopeh : layerSlope σ w S h = (S j 1 - S j 2) - (S i 1 - S i 2) := by
    simp only [layerSlope, hieq, hjeq, hp, hq, slopeTerm, cond_true, cond_false, hSh]; ring
  have hopen' : layerSlope σ w S h + s * M + flatSlope s ≤ 0 := by
    simpa [Pi.single_apply, ite_mul, add_mul, Finset.sum_add_distrib, Finset.sum_ite_eq'] using hopen
  have hlast : Real.log (1 + Real.exp (-M)) = Real.log (Q + 1) - M := by
    rw [Real.exp_neg, ← hQ, show 1 + Q⁻¹ = (Q + 1) / Q by rw [add_div, div_self hQ0.ne', one_div], Real.log_div (by positivity) hQ0.ne', hlog]
  rw [hlast] at hbj
  rw [add_comm 1 Q] at hbi
  linarith

end QOU.Core.LayeredGluing
