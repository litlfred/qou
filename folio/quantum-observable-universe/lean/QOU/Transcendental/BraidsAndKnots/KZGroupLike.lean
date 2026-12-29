import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.BraidsAndKnots.KZGroupLikeFormal

/-!
# The KZ associator is group-like

Bean `qou-tnz5`. `Φ(A + A', B + B') = Φ(A, B) Φ(A', B')` when `A, B` commute with `A', B'`: the products
`G₀ G₀'` and `G₁ G₁'` of the normalised solutions are the normalised solutions for the sums, and `Φ(A, B)`
commutes with `G₁'`. For `A' = 0` this is the central shift of `KZShiftPhi`.

Base: complete normed `ℂ`-algebra. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2

Archimedean step: T3 Φ_mul
-/

namespace QOU.KZ.KZShiftPhi

open QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.AssociatorKZ QOU.KZ.KZShift
  QOU.KZ.KZPentagon

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **Group-likeness**: `Φ(A + A', B + B') = Φ(A, B) Φ(A', B')` for commuting pairs. -/
theorem Φ_mul (A B A' B' : R) (hA : NonResonant A) (hB : NonResonant B) (hA' : NonResonant A')
    (hB' : NonResonant B') (hAA : NonResonant (A + A')) (hBB : NonResonant (B + B'))
    (cAA : Commute A A') (cAB : Commute A B') (cBA : Commute B A') (cBB : Commute B B') :
    Φ (A + A') (B + B') hAA hBB = Φ A B hA hB * Φ A' B' hA' hB' := by
  have a0 := commute_H0 hA cAA.symm cBA.symm
  have a1 := commute_H0 hB cBA.symm cAA.symm
  have b0 := commute_H0 hA cAB.symm cBB.symm
  have b1 := commute_H0 hB cBB.symm cAB.symm
  have a0' := commute_H0 hA' cAA cAB
  have b1' := commute_H0 hB' cBB cBA
  -- the coefficients of the two solutions commute
  have hh1 (i j) : Commute (H0 B A hB i) (H0 B' A' hB' j) :=
    commute_H0 hB' (b1 i).symm (a1 i).symm j
  have e₀ : H0 (A + A') (B + B') hAA = conv (H0 A B hA) (H0 A' B' hA') :=
    formalGauge_unique _ _ _ (fun k hk => (hAA k hk).1) (H0_zero _ _ hAA)
      (conv_zero _ _ (H0_zero _ _ hA) (H0_zero _ _ hA')) (H0_gauge _ _ hAA)
      (isFormalGauge_mul _ _ _ _ _ _ (H0_gauge _ _ hA) (H0_gauge _ _ hA') a0 b0 a0')
  have e₁ : H0 (B + B') (A + A') hBB = conv (H0 B A hB) (H0 B' A' hB') :=
    formalGauge_unique _ _ _ (fun k hk => (hBB k hk).1) (H0_zero _ _ hBB)
      (conv_zero _ _ (H0_zero _ _ hB) (H0_zero _ _ hB')) (H0_gauge _ _ hBB)
      (isFormalGauge_mul _ _ _ _ _ _ (H0_gauge _ _ hB) (H0_gauge _ _ hB') b1 a1 b1')
  obtain ⟨hu, hΦ⟩ := phiKZ_spec A B (H0 A B hA) (H0 B A hB) (H0_zero _ _ hA) (H0_gauge _ _ hA)
    (H0_zero _ _ hB) (H0_gauge _ _ hB)
  obtain ⟨hu', hΦ'⟩ := phiKZ_spec A' B' (H0 A' B' hA') (H0 B' A' hB') (H0_zero _ _ hA')
    (H0_gauge _ _ hA') (H0_zero _ _ hB') (H0_gauge _ _ hB')
  change IsUnit (Φ A B hA hB) at hu
  change IsUnit (Φ A' B' hA' hB') at hu'
  have hb := boundedOn_kz_solution A B _ (H0_zero _ _ hA) (H0_gauge _ _ hA)
  have hb' := boundedOn_kz_solution A' B' _ (H0_zero _ _ hA') (H0_gauge _ _ hA')
  have hc := boundedOn_kz_solution B A _ (H0_zero _ _ hB) (H0_gauge _ _ hB)
  have hc' := boundedOn_kz_solution B' A' _ (H0_zero _ _ hB') (H0_gauge _ _ hB')
  have hexp {X Y : R} (h : Commute X Y) (t : ℝ) : tpow (X + Y) t = tpow X t * tpow Y t := by
    simp only [tpow, smul_add]
    exact NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ) ((h.smul_left _).smul_right _)
      (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)
      (by rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _)
  have cΦA : Commute B' (Φ A B hA hB) := commute_phiKZ A B B' _ _ _ _ _ _ cAB.symm cBB.symm b0 b1
  have cΦH (j) : Commute (H0 B' A' hB' j) (Φ A B hA hB) :=
    commute_phiKZ A B _ _ _ _ _ _ _ (commute_H0 hB' cAB cAA j).symm (b1' j).symm
      (fun i => (commute_H0 hB' (b0 i).symm (a0 i).symm j).symm) fun i => (hh1 i j).symm
  refine (kz_associator _ _ _ _ (H0_zero _ _ hAA) (H0_gauge _ _ hAA) (H0_zero _ _ hBB)
    (H0_gauge _ _ hBB)).unique (phiKZ_spec _ _ _ _ _ _ _ _) ⟨hu.mul hu', fun t ht => ?_⟩
  have h1 : |t| < 1 := by rw [abs_of_pos ht.1]; exact ht.2
  have h2 : |1 - t| < 1 := by rw [abs_of_pos (by linarith [ht.2])]; linarith [ht.1]
  have s0 : Commute (tpow A t) (series (H0 A' B' hA') t) :=
    (commute_tpow (commute_series a0' t).symm t).symm
  have s1 : Commute (tpow B (1 - t)) (series (H0 B' A' hB') (1 - t)) :=
    (commute_tpow (commute_series b1' (1 - t)).symm (1 - t)).symm
  have s2 : Commute (Φ A B hA hB) (G₁ B' (H0 B' A' hB') t) :=
    (commute_series (fun k => (cΦH k).symm) _).mul_right (commute_tpow cΦA.symm _)
  have p0 : G₀ (A + A') (H0 (A + A') (B + B') hAA) t =
      G₀ A (H0 A B hA) t * G₀ A' (H0 A' B' hA') t := by
    rw [G₀, G₀, G₀, e₀, series_conv hb hb' h1, hexp cAA]
    simp only [mul_assoc]; rw [← mul_assoc (series (H0 A' B' hA') t), ← s0.eq, mul_assoc]
  have p1 : G₁ (B + B') (H0 (B + B') (A + A') hBB) t =
      G₁ B (H0 B A hB) t * G₁ B' (H0 B' A' hB') t := by
    rw [G₁, G₁, G₁, e₁, series_conv hc hc' h2, hexp cBB]
    simp only [mul_assoc]; rw [← mul_assoc (series (H0 B' A' hB') _), ← s1.eq, mul_assoc]
  rw [p0, p1, hΦ t ht, hΦ' t ht]
  change G₁ B (H0 B A hB) t * Φ A B hA hB * (G₁ B' (H0 B' A' hB') t * Φ A' B' hA' hB') = _
  rw [mul_assoc, ← mul_assoc (Φ A B hA hB), s2.eq]
  simp only [mul_assoc]

end QOU.KZ.KZShiftPhi
