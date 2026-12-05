import QOU.Core.LogCutOrder
import QOU.MassTheory.MTower.ContactSpectralFunctional

/-!
# QOU.Core.ContactSpectralLogCuts — Construction B's log readings, on cuts

Strangler shard S2 (2026-12-05). `Transcendental/MassTheory/MTower/ContactSpectralFunctionalReal`
reads the polynomial inequalities of `QOU.MassTheory.MTower.ContactSpectralFunctional` through
`Real.log`. Here the same readings are stated on cuts at rational couplings: the log cut of
the smaller polynomial lies strictly below the log cut of the larger one (`CutBelow`, an
upper probe below a lower probe). Each is the polynomial inequality composed with
`logCut_below`, the strict monotonicity of `log` on cuts.

* `triangle_sub_pairwise_cut`: `log (1+3z)² < log (1+2z)³`, i.e. `B(K₃) < 3 B(K₂)` at one level.
* `tetra_sub_pairwise_cut`: `log (1+4z)³ < log (1+2z)⁶`, i.e. `B(K₄) < 6 B(K₂)`.
* `four_body_pos_cut`: `log (1+3z)⁸ < log ((1+4z)³ (1+2z)⁶)`, the four-body cumulant is positive.
* `slot_*_cut`: the same at every slot level `z = slotZ q s c m` with rational `q > 1`,
  `s ≥ 0`, `c > 0`.

The same readings hold at a *real* coupling, given as a located cut `Z` in `[lo, hi]`,
`0 < lo` (`*_cutArg`): the map `x ↦ logCut (P x)` is applied to `Z` with
`Cut.applyMono`, and `logComp_below` turns the polynomial gap on `[lo, hi]` into strict
order of the image cuts. By `realise_applyMono` these are the `Real.log` inequalities at
every real `z > 0`.

The log cut of a power is read as the multiple of the log (`log xᵏ = k log x`) only at the
real place, so the statements keep the powers inside the log. The real readings
(`Real.log` with a named consumer, the finite sums and the `tsum` over levels) stay in the Transcendental module.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.ContactSpectralLogCuts

open QOU.Core.LawvereCut QOU.Core.CutApply QOU.Core.OddModulus QOU.Core.CutApplyOrder QOU.Core.LogCutOrder QOU.MassTheory.MTower.ContactSpectralFunctional

/-- **Triangle versus pairwise, on cuts.** `log (1+3z)² < log (1+2z)³` for rational `z > 0`. -/
theorem triangle_sub_pairwise_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 3 * z) ^ 2)) (logCut ((1 + 2 * z) ^ 3)) :=
  logCut_below (by positivity) (triangle_poly_sub_pairwise hz)

/-- **Tetrahedron versus pairwise, on cuts.** `log (1+4z)³ < log (1+2z)⁶` for rational `z > 0`. -/
theorem tetra_sub_pairwise_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 4 * z) ^ 3)) (logCut ((1 + 2 * z) ^ 6)) := by
  have h : (1 + 4 * z) ^ 3 < (1 + 2 * z) ^ 6 := by
    rw [show (1 + 2 * z) ^ 6 = ((1 + 2 * z) ^ 2) ^ 3 by ring]
    exact pow_lt_pow_left₀ (tetra_poly_sub_pairwise hz) (by positivity) (by norm_num)
  exact logCut_below (by positivity) h

/-- **The four-body cumulant is positive, on cuts.**
`log (1+3z)⁸ < log ((1+4z)³ (1+2z)⁶)` for rational `z > 0`. -/
theorem four_body_pos_cut {z : ℚ} (hz : 0 < z) :
    CutBelow (logCut ((1 + 3 * z) ^ 8)) (logCut ((1 + 4 * z) ^ 3 * (1 + 2 * z) ^ 6)) :=
  logCut_below (by positivity) (four_body_poly_pos hz)

/-- The slot level is a positive rational coupling. -/
theorem slotZ_pos_rat {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    0 < slotZ q s c m := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have he := slotEps_pos hq hu m
  exact slotZ_pos hq hu hs hc m (isUnit_iff_ne_zero.mpr (by positivity))

/-- **B3 at slot level `m`, on cuts** (rational `q > 1`, `s ≥ 0`, `c > 0`). -/
theorem slot_triangle_sub_pairwise_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c)
    (m : ℕ) :
    CutBelow (logCut ((1 + 3 * slotZ q s c m) ^ 2)) (logCut ((1 + 2 * slotZ q s c m) ^ 3)) :=
  triangle_sub_pairwise_cut (slotZ_pos_rat hq hs hc m)

/-- **B4 at slot level `m`, on cuts.** -/
theorem slot_tetra_sub_pairwise_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c)
    (m : ℕ) :
    CutBelow (logCut ((1 + 4 * slotZ q s c m) ^ 3)) (logCut ((1 + 2 * slotZ q s c m) ^ 6)) :=
  tetra_sub_pairwise_cut (slotZ_pos_rat hq hs hc m)

/-- **Four-body positivity at slot level `m`, on cuts.** -/
theorem slot_four_body_pos_cut {q s c : ℚ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (m : ℕ) :
    CutBelow (logCut ((1 + 3 * slotZ q s c m) ^ 8))
      (logCut ((1 + 4 * slotZ q s c m) ^ 3 * (1 + 2 * slotZ q s c m) ^ 6)) :=
  four_body_pos_cut (slotZ_pos_rat hq hs hc m)

/-! ## Real couplings: a located cut `Z` in `[lo, hi]`, `0 < lo` -/

/-- `x ↦ (1 + k x)ⁿ` is monotone on `[lo, hi]` for `k, lo ≥ 0`. -/
theorem affPow_mono {k lo hi : ℚ} (hk : 0 ≤ k) (hlo : 0 ≤ lo) (n : ℕ) :
    MonotoneOn (fun x : ℚ => (1 + k * x) ^ n) (Set.Icc lo hi) := by
  intro a ha b _ hab
  have h0 : 0 ≤ 1 + k * a := by have := ha.1; nlinarith
  show (1 + k * a) ^ n ≤ (1 + k * b) ^ n
  exact pow_le_pow_left₀ h0 (by nlinarith) n

/-- `x ↦ (1 + k x)ⁿ` is Lipschitz on `[lo, hi]` for `k, lo ≥ 0`. -/
theorem affPow_lip {k lo hi : ℚ} (hk : 0 ≤ k) (hlo : 0 ≤ lo) (n : ℕ) :
    ∀ a' b', lo ≤ a' → a' ≤ b' → b' ≤ hi →
      (1 + k * b') ^ n - (1 + k * a') ^ n ≤
        (n * (1 + k * hi) ^ (n - 1) * k + 1) * (b' - a') := by
  intro a' b' h1 h2 h3
  have ha0 : 0 ≤ 1 + k * a' := by nlinarith
  have hb0 : 0 ≤ 1 + k * b' := by nlinarith
  have ha : |1 + k * a'| ≤ 1 + k * hi := by rw [abs_of_nonneg ha0]; nlinarith
  have hb : |1 + k * b'| ≤ 1 + k * hi := by rw [abs_of_nonneg hb0]; nlinarith
  have h := abs_pow_sub_pow_le hb ha n
  have e : |1 + k * b' - (1 + k * a')| = k * (b' - a') := by
    rw [show 1 + k * b' - (1 + k * a') = k * (b' - a') by ring]
    exact abs_of_nonneg (mul_nonneg hk (by linarith))
  rw [e] at h
  have h4 := le_abs_self ((1 + k * b') ^ n - (1 + k * a') ^ n)
  have e2 : ((n : ℚ) * (1 + k * hi) ^ (n - 1) * k + 1) * (b' - a')
      = (n : ℚ) * (1 + k * hi) ^ (n - 1) * (k * (b' - a')) + (b' - a') := by ring
  rw [e2]
  linarith

/-- **Triangle versus pairwise at a real coupling, on cuts.** -/
theorem triangle_sub_pairwise_cutArg {lo hi : ℚ} (hlo : 0 < lo) {Z : Cut ℚ}
    (hZ : Cut.InInterval Z lo hi) (hloc : Z.Located) :
    CutBelow
      (Cut.applyMono (fun x => logCut ((1 + 3 * x) ^ 2)) lo hi
        (logComp_monoOn (affPow_mono (by norm_num) hlo.le 2)
          (show (0 : ℚ) < (1 + 3 * lo) ^ 2 by positivity)) Z)
      (Cut.applyMono (fun x => logCut ((1 + 2 * x) ^ 3)) lo hi
        (logComp_monoOn (affPow_mono (by norm_num) hlo.le 3)
          (show (0 : ℚ) < (1 + 2 * lo) ^ 3 by positivity)) Z) := by
  refine logComp_below (affPow_mono (by norm_num) hlo.le 2) (affPow_mono (by norm_num) hlo.le 3)
    (show (0 : ℚ) < (1 + 3 * lo) ^ 2 by positivity) (show (0 : ℚ) < (1 + 2 * lo) ^ 3 by positivity)
    (by
      have h0 : (0 : ℚ) ≤ 1 + 3 * hi := by linarith [Z.ev lo hi hZ.1 hZ.2]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (mul_nonneg (by positivity) (pow_nonneg h0 _))
        (by norm_num)) one_pos) (affPow_lip (k := 3) (by norm_num) hlo.le 2)
    (D := lo ^ 2 * (3 + 8 * lo))
    (by positivity) (fun x hx1 _ => ?_) (M := (1 + 2 * hi) ^ 3 + 1) (fun x hx1 hx2 => ?_) hZ hloc
  · have key : (1 + 2 * x) ^ 3 - (1 + 3 * x) ^ 2 = x ^ 2 * (3 + 8 * x) := by ring
    have := mul_le_mul (pow_le_pow_left₀ hlo.le hx1 2) (show 3 + 8 * lo ≤ 3 + 8 * x by linarith)
      (by positivity) (by nlinarith)
    show (1 + 3 * x) ^ 2 + lo ^ 2 * (3 + 8 * lo) ≤ (1 + 2 * x) ^ 3
    linarith
  · have := affPow_mono (k := 2) (hi := hi) (by norm_num) hlo.le 3
      ⟨hx1, hx2⟩ ⟨hx1.trans hx2, le_rfl⟩ hx2
    show (1 + 2 * x) ^ 3 + 1 ≤ (1 + 2 * hi) ^ 3 + 1
    simp only at this
    linarith

/-- **Tetrahedron versus pairwise at a real coupling, on cuts.** -/
theorem tetra_sub_pairwise_cutArg {lo hi : ℚ} (hlo : 0 < lo) {Z : Cut ℚ}
    (hZ : Cut.InInterval Z lo hi) (hloc : Z.Located) :
    CutBelow
      (Cut.applyMono (fun x => logCut ((1 + 4 * x) ^ 3)) lo hi
        (logComp_monoOn (affPow_mono (by norm_num) hlo.le 3)
          (show (0 : ℚ) < (1 + 4 * lo) ^ 3 by positivity)) Z)
      (Cut.applyMono (fun x => logCut ((1 + 2 * x) ^ 6)) lo hi
        (logComp_monoOn (affPow_mono (by norm_num) hlo.le 6)
          (show (0 : ℚ) < (1 + 2 * lo) ^ 6 by positivity)) Z) := by
  refine logComp_below (affPow_mono (by norm_num) hlo.le 3) (affPow_mono (by norm_num) hlo.le 6)
    (show (0 : ℚ) < (1 + 4 * lo) ^ 3 by positivity) (show (0 : ℚ) < (1 + 2 * lo) ^ 6 by positivity)
    (by
      have h0 : (0 : ℚ) ≤ 1 + 4 * hi := by linarith [Z.ev lo hi hZ.1 hZ.2]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (mul_nonneg (by positivity) (pow_nonneg h0 _))
        (by norm_num)) one_pos) (affPow_lip (k := 4) (by norm_num) hlo.le 3)
    (D := 12 * lo ^ 2)
    (by positivity) (fun x hx1 _ => ?_) (M := (1 + 2 * hi) ^ 6 + 1) (fun x hx1 hx2 => ?_) hZ hloc
  · have hx : 0 < x := hlo.trans_le hx1
    have key : (1 + 2 * x) ^ 6 - (1 + 4 * x) ^ 3 = 4 * x ^ 2 *
        (((1 + 2 * x) ^ 2) ^ 2 + (1 + 2 * x) ^ 2 * (1 + 4 * x) + (1 + 4 * x) ^ 2) := by ring
    have hA : 1 ≤ 1 + 4 * x := by linarith
    have hB : 1 ≤ (1 + 2 * x) ^ 2 := by nlinarith
    have h3 : 3 ≤ ((1 + 2 * x) ^ 2) ^ 2 + (1 + 2 * x) ^ 2 * (1 + 4 * x) + (1 + 4 * x) ^ 2 := by
      nlinarith [mul_le_mul hB hA zero_le_one (by linarith)]
    have hx2 : lo ^ 2 ≤ x ^ 2 := pow_le_pow_left₀ hlo.le hx1 2
    have h4 := mul_le_mul_of_nonneg_left h3 (show (0 : ℚ) ≤ 4 * x ^ 2 by positivity)
    show (1 + 4 * x) ^ 3 + 12 * lo ^ 2 ≤ (1 + 2 * x) ^ 6
    linarith
  · have := affPow_mono (k := 2) (hi := hi) (by norm_num) hlo.le 6
      ⟨hx1, hx2⟩ ⟨hx1.trans hx2, le_rfl⟩ hx2
    show (1 + 2 * x) ^ 6 + 1 ≤ (1 + 2 * hi) ^ 6 + 1
    simp only at this
    linarith

/-- The four-body numerator `(1+4x)³(1+2x)⁶` is monotone on `[lo, hi]`, `lo ≥ 0`. -/
theorem fourBodyQ_mono {lo hi : ℚ} (hlo : 0 ≤ lo) :
    MonotoneOn (fun x : ℚ => (1 + 4 * x) ^ 3 * (1 + 2 * x) ^ 6) (Set.Icc lo hi) := by
  intro a ha b hb hab
  have h1 := affPow_mono (k := 4) (hi := hi) (by norm_num) hlo 3 ha hb hab
  have h2 := affPow_mono (k := 2) (hi := hi) (by norm_num) hlo 6 ha hb hab
  simp only at h1 h2
  have ha0 : 0 ≤ a := hlo.trans ha.1
  show (1 + 4 * a) ^ 3 * (1 + 2 * a) ^ 6 ≤ (1 + 4 * b) ^ 3 * (1 + 2 * b) ^ 6
  have hb0 : (0 : ℚ) ≤ 1 + 4 * b := by linarith [ha.1, hab]
  exact mul_le_mul h1 h2 (by positivity) (pow_nonneg hb0 3)

/-- **The four-body cumulant is positive at a real coupling, on cuts.** -/
theorem four_body_pos_cutArg {lo hi : ℚ} (hlo : 0 < lo) {Z : Cut ℚ}
    (hZ : Cut.InInterval Z lo hi) (hloc : Z.Located) :
    CutBelow
      (Cut.applyMono (fun x => logCut ((1 + 3 * x) ^ 8)) lo hi
        (logComp_monoOn (affPow_mono (by norm_num) hlo.le 8)
          (show (0 : ℚ) < (1 + 3 * lo) ^ 8 by positivity)) Z)
      (Cut.applyMono (fun x => logCut ((1 + 4 * x) ^ 3 * (1 + 2 * x) ^ 6)) lo hi
        (logComp_monoOn (fourBodyQ_mono hlo.le)
          (show (0 : ℚ) < (1 + 4 * lo) ^ 3 * (1 + 2 * lo) ^ 6 by positivity)) Z) := by
  refine logComp_below (affPow_mono (by norm_num) hlo.le 8) (fourBodyQ_mono hlo.le)
    (show (0 : ℚ) < (1 + 3 * lo) ^ 8 by positivity)
    (show (0 : ℚ) < (1 + 4 * lo) ^ 3 * (1 + 2 * lo) ^ 6 by positivity)
    (by
      have h0 : (0 : ℚ) ≤ 1 + 3 * hi := by linarith [Z.ev lo hi hZ.1 hZ.2]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (mul_nonneg (by positivity) (pow_nonneg h0 _))
        (by norm_num)) one_pos) (affPow_lip (k := 3) (by norm_num) hlo.le 8)
    (D := 8 * lo ^ 3)
    (by positivity) (fun x hx1 _ => ?_) (M := (1 + 4 * hi) ^ 3 * (1 + 2 * hi) ^ 6 + 1)
    (fun x hx1 hx2 => ?_) hZ hloc
  · have hx : 0 < x := hlo.trans_le hx1
    have key : (1 + 4 * x) ^ 3 * (1 + 2 * x) ^ 6 - (1 + 3 * x) ^ 8 =
        8 * x ^ 3 + x ^ 4 * (138 + 984 * x + 3716 * x ^ 2 + 7848 * x ^ 3 + 8799 * x ^ 4 +
          4096 * x ^ 5) := by ring
    have hpos : 0 ≤ x ^ 4 * (138 + 984 * x + 3716 * x ^ 2 + 7848 * x ^ 3 + 8799 * x ^ 4 +
          4096 * x ^ 5) := by positivity
    have hx3 : lo ^ 3 ≤ x ^ 3 := pow_le_pow_left₀ hlo.le hx1 3
    show (1 + 3 * x) ^ 8 + 8 * lo ^ 3 ≤ (1 + 4 * x) ^ 3 * (1 + 2 * x) ^ 6
    linarith
  · have := fourBodyQ_mono (hi := hi) hlo.le ⟨hx1, hx2⟩ ⟨hx1.trans hx2, le_rfl⟩ hx2
    show (1 + 4 * x) ^ 3 * (1 + 2 * x) ^ 6 + 1 ≤ (1 + 4 * hi) ^ 3 * (1 + 2 * hi) ^ 6 + 1
    simp only at this
    linarith

end QOU.Core.ContactSpectralLogCuts
