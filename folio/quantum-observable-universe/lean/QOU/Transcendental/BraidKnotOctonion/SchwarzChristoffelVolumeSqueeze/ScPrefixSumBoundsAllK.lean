import QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze.ScUpperSlackNonneg

/-!
# `SchwarzChristoffelVolumeSqueeze`, step 7 of 12: `sc_prefixSum_bounds_all_k`

Split from `QOU.Transcendental.BraidKnotOctonion.SchwarzChristoffelVolumeSqueeze` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SchwarzChristoffelVolumeSqueeze.lean`.

Archimedean step: T3 sc_prefixSum_bounds_all_k
-/

set_option autoImplicit false
namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze
open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-- **All-`k` Turning-Point-Free Schwarz–Christoffel Prefix-Sum Bounds (`sc_prefixSum_bounds_all_k`):**
Instantiates `hermiteHadamard_prefixSum_slack_bounds` across **all** `0 ≤ k ≤ N - 1` (`N ≥ 6`)
without splitting at `π / 2`. -/
theorem sc_prefixSum_bounds_all_k {N k : ℕ} (hN : 6 ≤ N) (hkN : k ≤ N - 1) :
    -scLowerSlack N ≤
        (π / N) * prefixGridSum scHalfLogChord (π / N) k - scPrimitive ((k : ℝ) * (π / N)) ∧
      (π / N) * prefixGridSum scHalfLogChord (π / N) k - scPrimitive ((k : ℝ) * (π / N)) ≤
        scUpperSlack N := by
  have scLowerSlack_nonneg {N : ℕ} (hN : 6 ≤ N) : 0 ≤ scLowerSlack N := by
    unfold scLowerSlack
    have hpi := Real.pi_pos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
    have hstep : π / (2 * (N : ℝ)) ≤ π / 6 := by
      have : (6 : ℝ) ≤ 2 * (N : ℝ) := by linarith
      exact div_le_div_of_nonneg_left hpi.le (by positivity) this
    have hg := scHalfLogChord_nonpos_of_le_pi_div_six (by positivity) hstep
    have hh : 0 ≤ π / (2 * (N : ℝ)) := by positivity
    nlinarith
  /- **Global Strict Concavity of `scHalfLogChord` on $(0, \pi)$ (Zero $\pi / 2$ Split):**
  Because $g'(\theta) = \cot\theta$ has strictly negative derivative $-\csc^2\theta < 0$ everywhere on
  $(0, \pi)$, $g(\theta) = \log(2\sin\theta)$ is strictly concave across the entire open interval
  $(0, \pi)$. -/
  have strictConcaveOn_scHalfLogChord :
      StrictConcaveOn ℝ (Set.Ioo 0 π) scHalfLogChord := by
    have csc_sq_neg_on_Ioo {θ : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
        -(1 / Real.sin θ ^ 2) < 0 := by
      have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 hπ
      exact neg_neg_of_pos (one_div_pos.mpr (sq_pos_of_pos hs))
    /- Second derivative $g''(\theta) = -1 / \sin^2\theta = -\csc^2\theta < 0$ on $(0, \pi)$. -/
    have hasDerivAt_cot_neg_csc_sq {θ : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
        HasDerivAt (fun t : ℝ => Real.cos t / Real.sin t) (-(1 / Real.sin θ ^ 2)) θ := by
      have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 hπ
      have hd := (Real.hasDerivAt_cos θ).div (Real.hasDerivAt_sin θ) hs.ne'
      convert hd using 1
      all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply]) <;> first | rfl | ring1)
      have hpyth := Real.sin_sq_add_cos_sq θ
      field_simp [hs.ne']
      linarith [hpyth]
    /- First derivative $g'(\theta) = \cos\theta / \sin\theta = \cot\theta$ on $(0, \pi)$. -/
    have hasDerivAt_scHalfLogChord {θ : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
        HasDerivAt scHalfLogChord (Real.cos θ / Real.sin θ) θ := by
      have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 hπ
      have h2s : 2 * Real.sin θ ≠ 0 := ne_of_gt (by linarith)
      have hinner : HasDerivAt (fun t : ℝ => 2 * Real.sin t) (2 * Real.cos θ) θ :=
        (Real.hasDerivAt_sin θ).const_mul 2
      convert hinner.log h2s using 1
      all_goals try (funext xx; (try simp only [Pi.div_apply, Pi.neg_apply, Pi.add_apply, Pi.sub_apply, Pi.mul_apply, id_eq, Function.comp_apply, scHalfLogChord]) <;> first | rfl | ring1)
      field_simp
    have hcont : ContinuousOn scHalfLogChord (Set.Ioo 0 π) := fun θ hθ =>
      (hasDerivAt_scHalfLogChord hθ.1 hθ.2).continuousAt.continuousWithinAt
    have hcot_cont : ContinuousOn (fun t : ℝ => Real.cos t / Real.sin t) (Set.Ioo 0 π) :=
      fun θ hθ => (hasDerivAt_cot_neg_csc_sq hθ.1 hθ.2).continuousAt.continuousWithinAt
    have hcot_anti : StrictAntiOn (fun t : ℝ => Real.cos t / Real.sin t) (Set.Ioo 0 π) := by
      refine strictAntiOn_of_deriv_neg (convex_Ioo 0 π) hcot_cont fun θ hθ => ?_
      rw [isOpen_Ioo.interior_eq] at hθ
      rw [(hasDerivAt_cot_neg_csc_sq hθ.1 hθ.2).deriv]
      exact csc_sq_neg_on_Ioo hθ.1 hθ.2
    have hderiv_anti : StrictAntiOn (deriv scHalfLogChord) (interior (Set.Ioo 0 π)) := by
      rw [isOpen_Ioo.interior_eq]
      refine hcot_anti.congr fun θ hθ => ?_
      exact (hasDerivAt_scHalfLogChord hθ.1 hθ.2).deriv.symm
    exact hderiv_anti.strictConcaveOn_of_deriv (convex_Ioo 0 π) hcont
  /- Concavity on every closed subinterval `[a, b] ⊆ (0, π)`. -/
  have concaveOn_scHalfLogChord_Icc {a b : ℝ} (ha : 0 < a) (_hab : a ≤ b) (hb : b < π) :
      ConcaveOn ℝ (Set.Icc a b) scHalfLogChord :=
    strictConcaveOn_scHalfLogChord.concaveOn.subset
      (fun _ hx => ⟨lt_of_lt_of_le ha hx.1, lt_of_le_of_lt hx.2 hb⟩) (convex_Icc a b)
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN0 : (N : ℝ) ≠ 0 := hNpos.ne'
  have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
  set h : ℝ := π / N with hh_def
  have hh_pos : 0 < h := by positivity
  have hNh : (N : ℝ) * h = π := by rw [hh_def]; field_simp
  refine hermiteHadamard_prefixSum_slack_bounds scPrimitive scHalfLogChord h
    (scLowerSlack N) (scUpperSlack N) hkN scPrimitive_zero
    (scLowerSlack_nonneg hN) (scUpperSlack_nonneg hN) ?_ ?_ ?_ ?_
  · intro j hj
    obtain ⟨hj1, hjN1⟩ := Finset.mem_Icc.mp hj
    have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
    have hjN1' : (j : ℝ) ≤ (N : ℝ) - 1 := by
      have hc : ((j : ℕ) : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast hjN1
      rwa [Nat.cast_sub (by omega), Nat.cast_one] at hc
    set a : ℝ := ((j : ℝ) - 1 / 2) * h
    set b : ℝ := ((j : ℝ) + 1 / 2) * h
    have ha : 0 < a := by dsimp [a]; nlinarith
    have hab : a ≤ b := by dsimp [a, b]; nlinarith
    have hb : b < π := by dsimp [b]; nlinarith
    have hhh := (concave_hermite_hadamard hab (concaveOn_scHalfLogChord_Icc ha hab hb)
      (intervalIntegrable_log_two_sin a b)).2
    rw [integral_scHalfLogChord_window] at hhh
    have hba : b - a = h := by dsimp [a, b]; ring
    have hmid : (a + b) / 2 = (j : ℝ) * h := by dsimp [a, b]; ring
    rwa [hba, hmid] at hhh
  · intro j hj
    obtain ⟨hj1, hjN2⟩ := Finset.mem_Icc.mp hj
    have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
    have hjN2' : (j : ℝ) ≤ (N : ℝ) - 2 := by
      have hc : ((j : ℕ) : ℝ) ≤ ((N - 2 : ℕ) : ℝ) := by exact_mod_cast hjN2
      rwa [Nat.cast_sub (by omega), Nat.cast_ofNat] at hc
    set a : ℝ := (j : ℝ) * h
    set b : ℝ := ((j : ℝ) + 1) * h
    have ha : 0 < a := by dsimp [a]; nlinarith
    have hab : a ≤ b := by dsimp [a, b]; nlinarith
    have hb : b < π := by dsimp [b]; nlinarith
    have hhh := (concave_hermite_hadamard hab (concaveOn_scHalfLogChord_Icc ha hab hb)
      (intervalIntegrable_log_two_sin a b)).1
    rw [integral_scHalfLogChord_window] at hhh
    have hba : b - a = h := by dsimp [a, b]; ring
    rw [hba] at hhh
    linarith
  · intro m hm
    obtain ⟨hm1, hmN1⟩ := Finset.mem_Icc.mp hm
    have hm1' : (1 : ℝ) ≤ m := by exact_mod_cast hm1
    have hmN1' : (m : ℝ) ≤ (N : ℝ) - 1 := by
      have hc : ((m : ℕ) : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast hmN1
      rwa [Nat.cast_sub (by omega), Nat.cast_one] at hc
    have hh2_pos : 0 < (1 / 2 : ℝ) * h := by positivity
    have hh2_6 : (1 / 2 : ℝ) * h ≤ π / 6 := by
      rw [hh_def]
      have : (6 : ℝ) ≤ 2 * (N : ℝ) := by linarith
      calc (1 / 2 : ℝ) * (π / N) = π / (2 * N) := by ring
        _ ≤ π / 6 := div_le_div_of_nonneg_left hpi.le (by positivity) this
    have hG_half : scPrimitive ((1 / 2 : ℝ) * h) ≤ 0 :=
      scPrimitive_nonpos_of_le_pi_div_six hh2_pos.le hh2_6
    set a : ℝ := (m : ℝ) * h
    set b : ℝ := ((m : ℝ) + 1 / 2) * h
    have hab : a ≤ b := by dsimp [a, b]; nlinarith
    have hfloor : ∀ u ∈ Set.Icc a b,
        Real.log (2 * Real.sin ((1 / 2 : ℝ) * h)) ≤ Real.log (2 * Real.sin u) :=
      fun u hu => log_two_sin_ge_boundary hh2_pos (by linarith)
        (by dsimp [a] at hu; nlinarith [hu.1])
        (by dsimp [b] at hu; nlinarith [hu.2])
    have hint := intervalIntegral.integral_mono_on hab intervalIntegrable_const
      (intervalIntegrable_log_two_sin a b) hfloor
    rw [intervalIntegral.integral_const, smul_eq_mul, integral_log_sin_window] at hint
    have hprim_ab : (-clausen (2 * b) / 2) - (-clausen (2 * a) / 2) =
        scPrimitive b - scPrimitive a := rfl
    rw [hprim_ab] at hint
    have hba : b - a = π / (2 * N) := by dsimp [a, b]; rw [hh_def]; ring
    have hh2_eq : (1 / 2 : ℝ) * h = π / (2 * N) := by rw [hh_def]; ring
    rw [hba, hh2_eq] at hint
    unfold scLowerSlack scHalfLogChord
    linarith
  · intro m hm
    obtain ⟨hm1, hmN1⟩ := Finset.mem_Icc.mp hm
    have hm1' : (1 : ℝ) ≤ m := by exact_mod_cast hm1
    have hmN1' : (m : ℝ) ≤ (N : ℝ) - 1 := by
      have hc : ((m : ℕ) : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by exact_mod_cast hmN1
      rwa [Nat.cast_sub (by omega), Nat.cast_one] at hc
    have hgh : scHalfLogChord h ≤ 0 :=
      scHalfLogChord_nonpos_of_le_pi_div_six hh_pos.le (by rw [hh_def]; gcongr)
    have hgm : scHalfLogChord ((m : ℝ) * h) ≤ Real.log 2 :=
      log_two_sin_le_log_two (by nlinarith) (by nlinarith)
    unfold scUpperSlack
    rw [← hh_def]
    have h2 : π * Real.log 2 / (2 * (N : ℝ)) = h * Real.log 2 / 2 := by rw [hh_def]; ring
    rw [h2]
    nlinarith

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
