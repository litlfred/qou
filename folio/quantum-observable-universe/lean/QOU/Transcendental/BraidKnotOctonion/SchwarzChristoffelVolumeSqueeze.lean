/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Convex.Deriv
import QOU.Core.ConcaveHermiteHadamardStagedCut
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume

/-!
# $q$-Schwarz–Christoffel Concave Hermite–Hadamard Squeeze for $4_1$ and $\mathcal{B}_3$

Specializes the pure ordered-field telescoping and multi-window squeeze of
`QOU.Core.ConcaveHermiteHadamardStagedCut` to the unit-circle Schwarz–Christoffel half-log chord
density $g(\theta) = \log(2\sin\theta)$ across **all** of $(0, \pi)$ (`0 sorry`, `0` custom axioms):

1. **§1 — Derivative-Free Concave Hermite–Hadamard Lemma (`concave_hermite_hadamard`):**
   For any `ConcaveOn ℝ (Set.Icc a b) g` (`a ≤ b`), proves both:
   - *Trapezoid lower bound:* `(b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t` via
     `(1 - s) * g a + s * g b ≤ g ((1 - s) * a + s * b)`;
   - *Midpoint upper bound:* `(∫ t in a..b, g t) ≤ (b - a) * g ((a + b) / 2)` via reflection
     `t ↦ a + b - t` and `(g t + g (a + b - t)) / 2 ≤ g ((a + b) / 2)`.

2. **§2 — Strict Concavity of $g(\theta) = \log(2\sin\theta)$ Across All of $(0, \pi)$:**
   Proves $g'(\theta) = \cos\theta / \sin\theta$, $g''(\theta) = -1 / \sin^2\theta < 0$, and
   `StrictConcaveOn ℝ (Set.Ioo 0 π) scHalfLogChord` **with zero $\pi / 2$ turning-point split**.

3. **§3 — Eliminating the `7×` Singular Blow-Up (`scUpperSlack` vs `masterErr`):**
   Instantiates `hermiteHadamard_prefixSum_slack_bounds` with primitive
   $G(x) = -\frac{1}{2}\mathrm{clausen}(2x)$ for $N \ge 6$:
   - `scUpperSlack N = -G(π/N) + (π * log 2) / (2 * N)`,
   - `scLowerSlack N = -(π / (2 * N)) * log(2 * sin(π / (2 * N)))`,
   and proves the exact reduction identity
   `masterErr N - scUpperSlack N = 8 * (π / N) * |log(2 sin(π / N))| + (13 / 2) * (π / N) * log 2 > 0`.

4. **§4 — Short Unified Volume-Conjecture Corollaries via `scLinearComb_squeeze`:**
   Derives both `(2π/N) * log ⟨4₁⟩_N → 2 * Cl₂(π/3)` (`figureEightWeights k = [(2, k)]`) and
   `(2π/N) * log ⟨𝓑₃⟩_N → 8 * Cl₂(π/2)` (`borromeanWeights N l = [(8, l), (-2, N - 1), (-2, 2l + 1 - N)]`)
   from the single multi-window theorem `scLinearComb_squeeze`.

-- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527
-- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-- Ref: [garoufalidis-le-2011] https://doi.org/10.2140/gt.2011.15.2135
-/

set_option autoImplicit false

namespace QOU.Knot.SchwarzChristoffelVolumeSqueeze

open Real MeasureTheory Filter Topology
open scoped BigOperators
open QOU.Core.ConcaveHermiteHadamardStagedCut
open QOU.Knot
open QOU.Knot.FigureEightVolume

/-! ## §1. Derivative-Free Concave Hermite–Hadamard Inequality -/

/-- **Derivative-Free Concave Hermite–Hadamard Inequality (`concave_hermite_hadamard`):**
For any `g : ℝ → ℝ` concave on `[a, b]` (`a ≤ b`) and interval-integrable on `a..b`,
`(b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t ≤ (b - a) * g ((a + b) / 2)`. -/
theorem concave_hermite_hadamard {g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
    (hg : ConcaveOn ℝ (Set.Icc a b) g)
    (hint : IntervalIntegrable g volume a b) :
    (b - a) * ((g a + g b) / 2) ≤ ∫ t in a..b, g t ∧
      (∫ t in a..b, g t) ≤ (b - a) * g ((a + b) / 2) := by
  rcases eq_or_lt_of_le hab with rfl | hab_lt
  · simp
  · constructor
    · set c₀ : ℝ := (b * g a - a * g b) / (b - a)
      set c₁ : ℝ := (g b - g a) / (b - a)
      have hba : b - a ≠ 0 := sub_ne_zero.mpr hab_lt.ne'
      have hlin_int : IntervalIntegrable (fun t : ℝ => c₀ + c₁ * t) volume a b :=
        (by fun_prop : Continuous fun t : ℝ => c₀ + c₁ * t).intervalIntegrable a b
      have hpt : ∀ t ∈ Set.Icc a b, c₀ + c₁ * t ≤ g t := fun t ht => by
        have hu : 0 ≤ (b - t) / (b - a) := div_nonneg (by linarith [ht.2]) (by linarith)
        have hv : 0 ≤ (t - a) / (b - a) := div_nonneg (by linarith [ht.1]) (by linarith)
        have huv : (b - t) / (b - a) + (t - a) / (b - a) = 1 := by field_simp; ring
        have hcomb : ((b - t) / (b - a)) • a + ((t - a) / (b - a)) • b = t := by
          simp only [smul_eq_mul]; field_simp; ring
        have hconc := hg.2 ⟨le_rfl, hab⟩ ⟨hab, le_rfl⟩ hu hv huv
        rw [hcomb, smul_eq_mul, smul_eq_mul] at hconc
        have hlin : c₀ + c₁ * t = (b - t) / (b - a) * g a + (t - a) / (b - a) * g b := by
          dsimp [c₀, c₁]; field_simp; ring
        linarith
      have hmono := intervalIntegral.integral_mono_on hab hlin_int hint hpt
      have hftc : (∫ t in a..b, (c₀ + c₁ * t)) = (b - a) * ((g a + g b) / 2) := by
        have hd : ∀ x ∈ Set.uIcc a b,
            HasDerivAt (fun t : ℝ => c₀ * t + (c₁ / 2) * t ^ 2) (c₀ + c₁ * x) x := fun x _ => by
          convert ((hasDerivAt_id x).const_mul c₀).add
            ((hasDerivAt_pow 2 x).const_mul (c₁ / 2)) using 1
          ring
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd hlin_int]
        dsimp [c₀, c₁]; field_simp; ring
      linarith
    · have hrefl_int : IntervalIntegrable (fun t => g (a + b - t)) volume a b := by
        have h := (hint.comp_sub_left (a + b)).symm
        simpa [add_sub_cancel_left, add_sub_cancel_right] using h
      have hrefl_eq : (∫ t in a..b, g (a + b - t)) = ∫ t in a..b, g t := by
        rw [intervalIntegral.integral_comp_sub_left g (a + b)]
        simp [add_sub_cancel_left, add_sub_cancel_right]
      have hpt : ∀ t ∈ Set.Icc a b, g t + g (a + b - t) ≤ 2 * g ((a + b) / 2) := fun t ht => by
        have ht' : a + b - t ∈ Set.Icc a b := ⟨by linarith [ht.2], by linarith [ht.1]⟩
        have hconc := hg.2 ht ht' (by norm_num : (0 : ℝ) ≤ 1 / 2)
          (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
        have hmid : (1 / 2 : ℝ) • t + (1 / 2 : ℝ) • (a + b - t) = (a + b) / 2 := by
          simp only [smul_eq_mul]; ring
        rw [hmid, smul_eq_mul, smul_eq_mul] at hconc
        linarith
      have hmono := intervalIntegral.integral_mono_on hab (hint.add hrefl_int)
        intervalIntegrable_const hpt
      rw [intervalIntegral.integral_add hint hrefl_int, hrefl_eq,
        intervalIntegral.integral_const, smul_eq_mul] at hmono
      linarith

/-! ## §2. Strict Concavity of $g(\theta) = \log(2\sin\theta)$ Across All of $(0, \pi)$ -/

/-- Unit-circle Schwarz–Christoffel half-log chord density $g(\theta) = \log(2\sin\theta)$. -/
noncomputable def scHalfLogChord (θ : ℝ) : ℝ :=
  Real.log (2 * Real.sin θ)

/-- Lobachevsky / Clausen primitive $G(x) = -\frac{1}{2}\mathrm{clausen}(2x)$ of `scHalfLogChord`. -/
noncomputable def scPrimitive (x : ℝ) : ℝ :=
  -clausen (2 * x) / 2

@[simp]
theorem scPrimitive_zero : scPrimitive 0 = 0 := by
  simp [scPrimitive]

theorem integral_scHalfLogChord_window (a b : ℝ) :
    (∫ u in a..b, scHalfLogChord u) = scPrimitive b - scPrimitive a :=
  integral_log_sin_window a b

/-! ## §3. Eliminating the `7×` Singular Blow-Up (`scUpperSlack` & `scLowerSlack`) -/

/-- Tight Hermite–Hadamard upper slack `-G(π/N) + (π log 2)/(2N)` (`0` `log(sin(π/N))` blow-up). -/
noncomputable def scUpperSlack (N : ℕ) : ℝ :=
  -scPrimitive (π / N) + π * Real.log 2 / (2 * N)

/-- Tight Hermite–Hadamard lower slack `-(π/(2N)) * log(2 sin(π/(2N)))`. -/
noncomputable def scLowerSlack (N : ℕ) : ℝ :=
  -(π / (2 * N)) * scHalfLogChord (π / (2 * N))

theorem scHalfLogChord_nonpos_of_le_pi_div_six {u : ℝ} (h0 : 0 ≤ u) (hu : u ≤ π / 6) :
    scHalfLogChord u ≤ 0 := by
  unfold scHalfLogChord
  rcases eq_or_lt_of_le h0 with rfl | hpos
  · simp
  · have hpi := Real.pi_pos
    have hsin_le : Real.sin u ≤ 1 / 2 := by
      have h := Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) hu
      rwa [Real.sin_pi_div_six] at h
    have hs_pos : 0 < Real.sin u := Real.sin_pos_of_pos_of_lt_pi hpos (by linarith)
    exact Real.log_nonpos (by linarith) (by linarith)

theorem scPrimitive_nonpos_of_le_pi_div_six {x : ℝ} (hx0 : 0 ≤ x) (hx6 : x ≤ π / 6) :
    scPrimitive x ≤ 0 := by
  have heq := integral_scHalfLogChord_window 0 x
  rw [scPrimitive_zero, sub_zero] at heq
  rw [← heq]
  have hmono : (∫ u in (0 : ℝ)..x, scHalfLogChord u) ≤ ∫ _u in (0 : ℝ)..x, (0 : ℝ) :=
    intervalIntegral.integral_mono_on hx0 (intervalIntegrable_log_two_sin 0 x)
      intervalIntegrable_const fun u hu =>
        scHalfLogChord_nonpos_of_le_pi_div_six hu.1 (le_trans hu.2 hx6)
  simpa using hmono

theorem scUpperSlack_nonneg {N : ℕ} (hN : 6 ≤ N) : 0 ≤ scUpperSlack N := by
  unfold scUpperSlack
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
  have hstep : π / (N : ℝ) ≤ π / 6 := by gcongr
  have hG := scPrimitive_nonpos_of_le_pi_div_six (by positivity) hstep
  have hlog2 : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hterm2 : 0 ≤ π * Real.log 2 / (2 * (N : ℝ)) := by positivity
  linarith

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

theorem tendsto_scUpperSlack : Filter.Tendsto scUpperSlack Filter.atTop (nhds 0) := by
  /- **Exact `7×` Singular Blow-Up Elimination Identity (`scUpperSlack_eliminates_seven_x_blowup`):**
  For every `N ≥ 6`, `masterErr N` exceeds `scUpperSlack N` by the strictly positive quantity
  `8 * (π / N) * |log(2 sin(π / N))| + (13 / 2) * (π / N) * log 2`. -/
  have scUpperSlack_eliminates_seven_x_blowup {N : ℕ} (hN : 6 ≤ N) :
      masterErr N - scUpperSlack N =
          8 * (π / N) * |scHalfLogChord (π / N)| + (13 / 2) * (π / N) * Real.log 2 ∧
        scUpperSlack N < masterErr N := by
    have hpi := Real.pi_pos
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h6N : (6 : ℝ) ≤ N := by exact_mod_cast hN
    have hstep : π / (N : ℝ) ≤ π / 6 := by gcongr
    have hG : scPrimitive (π / N) ≤ 0 := scPrimitive_nonpos_of_le_pi_div_six (by positivity) hstep
    have habsG : |scPrimitive (π / N)| = -scPrimitive (π / N) := abs_of_nonpos hG
    have heq : masterErr N - scUpperSlack N =
        8 * (π / N) * |scHalfLogChord (π / N)| + (13 / 2) * (π / N) * Real.log 2 := by
      unfold masterErr scUpperSlack scPrimitive scHalfLogChord at *
      rw [habsG]
      field_simp
      ring
    refine ⟨heq, ?_⟩
    have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hpos2 : 0 < (13 / 2 : ℝ) * (π / N) * Real.log 2 := by positivity
    have hnn1 : 0 ≤ 8 * (π / N) * |scHalfLogChord (π / N)| := by positivity
    linarith
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_masterErr ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN
    exact scUpperSlack_nonneg hN
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN
    exact (scUpperSlack_eliminates_seven_x_blowup hN).2.le

theorem tendsto_scLowerSlack : Filter.Tendsto scLowerSlack Filter.atTop (nhds 0) := by
  have hmul2 : Filter.Tendsto (fun N : ℕ => 2 * N) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_mono (fun N => by omega : ∀ N, N ≤ 2 * N) Filter.tendsto_id
  have h2 := (tendsto_first_term.comp hmul2).neg
  rw [neg_zero] at h2
  refine h2.congr fun N => ?_
  simp only [Function.comp_apply]
  unfold scLowerSlack scHalfLogChord
  push_cast
  ring

/-! ## §4. Short Volume-Conjecture Corollaries for $4_1$ and $\mathcal{B}_3$ via `scLinearComb_squeeze` -/

/-- **Single-Line Multi-Window Squeeze for $\mathcal{B}_3$ (`[(+8, l), (-2, N - 1), (-2, 2l + 1 - N)]`):**
Applies the **exact same** `scLinearComb_squeeze` theorem to `borromeanWeights N l`, replacing
`12 * masterErr N` with `8 * scUpperSlack N + 4 * scLowerSlack N` above and
`8 * scLowerSlack N + 4 * scUpperSlack N` below! -/
theorem borromean_term_sc_squeeze {N l : ℕ} (hN : 6 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hl : l ≤ N - 1) :
    -(8 * scLowerSlack N + 4 * scUpperSlack N) ≤
        (π / N) * Real.log (borromeanTerm N l) -
          scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l) ∧
      (π / N) * Real.log (borromeanTerm N l) -
          scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l) ≤
        8 * scUpperSlack N + 4 * scLowerSlack N := by
  have hsq := scLinearComb_squeeze scPrimitive scHalfLogChord (π / N)
    (scLowerSlack N) (scUpperSlack N) (borromeanWeights N l) fun p hp => by
      simp only [borromeanWeights, List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl
      · exact sc_prefixSum_bounds_all_k hN hl
      · exact sc_prefixSum_bounds_all_k hN le_rfl
      · exact sc_prefixSum_bounds_all_k hN (by omega)
  rw [scDiscreteComb_borromean, scAsymLowerErr_borromean, scAsymUpperErr_borromean] at hsq
  have hlog : (π / N) * Real.log (borromeanTerm N l) =
      8 * ((π / N) * prefixGridSum scHalfLogChord (π / N) l) -
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) (N - 1)) -
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) (2 * l + 1 - N)) := by
    rw [log_borromeanTerm (by omega) hsurv (by omega) hl]
    unfold prefixGridSum scHalfLogChord
    ring
  rw [hlog]
  exact hsq

/-- **Corollary 1 ($4_1$ Volume Limit via Concave Hermite–Hadamard):**
Short proof of `(2π/N) * log ⟨4₁⟩_N → 2 * Cl₂(π/3)` driven by `figureEight_term_sc_squeeze` with
upper slack `4 * scUpperSlack N`. -/
theorem tendsto_figureEight_via_scHermiteHadamard :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
  /- **Single-Line Multi-Window Squeeze for $4_1$ (`[(+2, k)]`):**
  Applies `scLinearComb_squeeze` to `figureEightWeights k`, bounding the scaled Kashaev term-log
  with asymmetric upper slack `2 * scUpperSlack N` (zero `log(sin(π/N))` blow-up!). -/
  have figureEight_term_sc_squeeze {N k : ℕ} (hN : 6 ≤ N) (hkN : k ≤ N - 1) :
      -2 * scLowerSlack N ≤
          (π / N) * Real.log (kashaevProd N k) - 2 * scPrimitive ((k : ℝ) * (π / N)) ∧
        (π / N) * Real.log (kashaevProd N k) - 2 * scPrimitive ((k : ℝ) * (π / N)) ≤
          2 * scUpperSlack N := by
    have hsq := scLinearComb_squeeze scPrimitive scHalfLogChord (π / N)
      (scLowerSlack N) (scUpperSlack N) (figureEightWeights k) fun p hp => by
        simp only [figureEightWeights, List.mem_singleton] at hp
        subst hp
        exact sc_prefixSum_bounds_all_k hN hkN
    simp only [scDiscreteComb_figureEight, scPrimitiveComb_figureEight,
      scAsymLowerErr_figureEight, scAsymUpperErr_figureEight] at hsq
    have hlog : (π / N) * Real.log (kashaevProd N k) =
        2 * ((π / N) * prefixGridSum scHalfLogChord (π / N) k) := by
      rw [log_kashaevProd (by omega : k < N)]
      unfold prefixGridSum scHalfLogChord
      ring
    rw [hlog]
    exact ⟨by linarith [hsq.1], by linarith [hsq.2]⟩
  have hpi := Real.pi_pos
  have hlogN : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
    have h1 := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp only [Function.comp_apply, id_eq]; ring
  have hsaddle : Filter.Tendsto (fun N : ℕ => 2 * ((↑(5 * N / 6) : ℝ) * (π / N)))
      Filter.atTop (nhds (5 * π / 3)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (5 * π / 3)
    have hlow := Filter.Tendsto.const_sub (5 * π / 3) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h6 : (5 : ℝ) * N ≤ 6 * (↑(5 * N / 6) : ℝ) + 5 := by exact_mod_cast (by omega : 5 * N ≤ 6 * (5 * N / 6) + 5)
      have hmul := mul_le_mul_of_nonneg_right h6 hh.le
      have h5π : (5 : ℝ) * ↑N * (π / ↑N) = 5 * π := by field_simp
      rw [h5π] at hmul
      have hdivN : (5 : ℝ) * π / 3 / ↑N = 5 / 3 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h6 : (6 : ℝ) * (↑(5 * N / 6) : ℝ) ≤ 5 * N := by exact_mod_cast (by omega : 6 * (5 * N / 6) ≤ 5 * N)
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h6 hh.le, hfield]
  have hcl : Filter.Tendsto (fun N : ℕ => 4 * scPrimitive ((↑(5 * N / 6) : ℝ) * (π / N)) -
      4 * scLowerSlack N) Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have hc := (continuous_clausen.tendsto (5 * π / 3)).comp hsaddle
    have h53 : clausen (5 * π / 3) = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
      rw [clausen_eq_series ⟨by linarith, by linarith⟩,
        show (5 * π / 3 : ℝ) = 2 * π - π / 3 by ring, Cl_2_two_pi_sub]
    rw [h53] at hc
    have h1 : Filter.Tendsto (fun N : ℕ => 4 * (-clausen (2 * ((↑(5 * N / 6) : ℝ) * (π / N))) / 2) -
        4 * scLowerSlack N) Filter.atTop
        (nhds (4 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / 2) - 4 * 0)) :=
      (Filter.Tendsto.const_mul 4 ((hc.neg).div_const 2)).sub
        (Filter.Tendsto.const_mul 4 tendsto_scLowerSlack)
    convert h1 using 2; ring
  have hhi : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N +
      2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) + 4 * scUpperSlack N)
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
    have h1 := (hlogN.add (tendsto_const_nhds (x := 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)))).add
      (Filter.Tendsto.const_mul 4 tendsto_scUpperSlack)
    convert h1 using 2; ring
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hcl hhi ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set k := 5 * N / 6
    have hkN : k < N := by omega
    have hsq := (figureEight_term_sc_squeeze hN6 (by omega : k ≤ N - 1)).1
    have hle : kashaevProd N k ≤ kashaev N := by
      rw [kashaev_eq_sum]
      exact Finset.single_le_sum (fun i _ => kashaevProd_nonneg N i) (Finset.mem_range.mpr hkN)
    have hlog_le := Real.log_le_log (kashaevProd_pos hkN) hle
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hlog_le h2πN
    have hrw : (2 * π / (N : ℝ)) * Real.log (kashaevProd N k) =
        2 * ((π / N) * Real.log (kashaevProd N k)) := by ring
    linarith [hsq, hmul, hrw]
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hE1 := log_kashaev_le_log_add N (by omega)
    obtain ⟨k₀, hk₀mem, hEq⟩ := Finset.exists_mem_eq_sup'
      (Finset.nonempty_range_iff.mpr (show N ≠ 0 by omega)) (kashaevProd N)
    rw [hEq] at hE1
    have hk₀N : k₀ < N := Finset.mem_range.mp hk₀mem
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hE1 h2πN
    have hup_nn := scUpperSlack_nonneg hN6
    have hcl_pos := QOU.Knot.Cl_2_pi_div_three_pos
    rcases Nat.eq_zero_or_pos k₀ with rfl | hk₀1
    · rw [kashaevProd_zero, Real.log_one, add_zero] at hmul
      linarith
    · have hsq := (figureEight_term_sc_squeeze hN6 (by omega : k₀ ≤ N - 1)).2
      have hF : scPrimitive ((k₀ : ℝ) * (π / N)) ≤ ClausenFunctionMathlibFiller.Cl_2 (π / 3) / 2 :=
        F_le_half_vol hk₀1 (by omega)
      have hrw : (2 * π / (N : ℝ)) * (Real.log N + Real.log (kashaevProd N k₀)) =
          (2 * π / N) * Real.log N + 2 * ((π / N) * Real.log (kashaevProd N k₀)) := by ring
      linarith [hmul, hsq, hF, hrw]

/-- **Corollary 2 ($\mathcal{B}_3$ Volume Limit via Concave Hermite–Hadamard):**
Short proof of `(2π/N) * log ⟨𝓑₃⟩_N → 8 * Cl₂(π/2)` driven by `borromean_term_sc_squeeze` on
`borromeanWeights N l = [(+8, l), (-2, N - 1), (-2, 2l + 1 - N)]`. -/
theorem tendsto_borromean_via_scHermiteHadamard :
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have hpi := Real.pi_pos
  have hlogN : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N)
      Filter.atTop (nhds 0) := by
    have h1 := Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
    have h2 := Filter.Tendsto.const_mul (2 * π) (h1.comp tendsto_natCast_atTop_atTop)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp only [Function.comp_apply, id_eq]; ring
  have hA : Filter.Tendsto (fun N : ℕ => 2 * ((↑(3 * N / 4) : ℝ) * (π / N)))
      Filter.atTop (nhds (3 * π / 2)) := by
    have h0 := tendsto_const_div_atTop_nhds_zero_nat (3 * π / 2)
    have hlow := Filter.Tendsto.const_sub (3 * π / 2) h0
    rw [sub_zero] at hlow
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h4 : (3 : ℝ) * N ≤ 4 * (↑(3 * N / 4) : ℝ) + 3 := by exact_mod_cast (by omega : 3 * N ≤ 4 * (3 * N / 4) + 3)
      have hmul := mul_le_mul_of_nonneg_right h4 hh.le
      have h3π : (3 : ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      rw [h3π] at hmul
      have hdivN : (3 : ℝ) * π / 2 / ↑N = 3 / 2 * (π / ↑N) := by ring
      rw [hdivN]
      linarith [hmul]
    · filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
      have hNpos : (0 : ℝ) < N := by exact_mod_cast hN1
      have hh : (0 : ℝ) < π / N := by positivity
      have h4 : (4 : ℝ) * (↑(3 * N / 4) : ℝ) ≤ 3 * N := by exact_mod_cast (by omega : 4 * (3 * N / 4) ≤ 3 * N)
      have h3π : (3 : ℝ) * ↑N * (π / ↑N) = 3 * π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right h4 hh.le, h3π]
  have hB : Filter.Tendsto (fun N : ℕ => 2 * ((↑(N - 1) : ℝ) * (π / N)))
      Filter.atTop (nhds (2 * π)) := by
    have h1 := Filter.Tendsto.const_sub (2 * π) (tendsto_const_div_atTop_nhds_zero_nat (2 * π))
    rw [sub_zero] at h1
    refine h1.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with N hN1
    have hN0 : (N : ℝ) ≠ 0 := ne_of_gt (by exact_mod_cast hN1)
    rw [Nat.cast_sub (by omega), Nat.cast_one]; field_simp
  have hC : Filter.Tendsto (fun N : ℕ => 2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N)))
      Filter.atTop (nhds π) := by
    have hlow := Filter.Tendsto.const_sub π (tendsto_const_div_atTop_nhds_zero_nat π)
    rw [sub_zero] at hlow
    have hupp : Filter.Tendsto (fun N : ℕ => π + 4 * π / N) Filter.atTop (nhds π) := by
      simpa using Filter.Tendsto.const_add π (tendsto_const_div_atTop_nhds_zero_nat (4 * π))
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hupp ?_ ?_
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0 : ℝ) < π / N := by positivity
      have hm : (N : ℝ) ≤ 2 * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) + 1 := by
        exact_mod_cast (by omega : N ≤ 2 * (2 * (3 * N / 4) + 1 - N) + 1)
      have hfield : (N : ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right hm hh.le, hfield]
    · filter_upwards [Filter.eventually_ge_atTop 4] with N hN4
      have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
      have hh : (0 : ℝ) < π / N := by positivity
      have hm : (2 : ℝ) * (↑(2 * (3 * N / 4) + 1 - N) : ℝ) ≤ (N : ℝ) + 2 := by
        exact_mod_cast (by omega : 2 * (2 * (3 * N / 4) + 1 - N) ≤ N + 2)
      have hexp : ((N : ℝ) + 2) * (π / ↑N) = π + 2 * (π / ↑N) := by field_simp
      have hprod := mul_le_mul_of_nonneg_right hm hh.le
      rw [hexp] at hprod
      have h4 : 4 * π / (↑N : ℝ) = 4 * (π / ↑N) := by ring
      linarith
  have hcA : Filter.Tendsto (fun N : ℕ => clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))))
      Filter.atTop (nhds (-ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hv : clausen (3 * π / 2) = -ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by
      rw [clausen_eq_series ⟨by linarith, by linarith⟩,
        show (3 * π / 2 : ℝ) = 2 * π - π / 2 by ring, Cl_2_two_pi_sub]
    simpa [hv] using (continuous_clausen.tendsto (3 * π / 2)).comp hA
  have hcB : Filter.Tendsto (fun N : ℕ => clausen (2 * ((↑(N - 1) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    simpa [clausen_two_pi] using (continuous_clausen.tendsto (2 * π)).comp hB
  have hcC : Filter.Tendsto
      (fun N : ℕ => clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))))
      Filter.atTop (nhds 0) := by
    simpa [clausen_pi] using (continuous_clausen.tendsto π).comp hC
  have hlo : Filter.Tendsto (fun N : ℕ =>
      2 * scPrimitiveComb scPrimitive (π / N) (borromeanWeights N (3 * N / 4)) -
        2 * (8 * scLowerSlack N + 4 * scUpperSlack N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hp : Filter.Tendsto (fun N : ℕ =>
        2 * (8 * (-clausen (2 * ((↑(3 * N / 4) : ℝ) * (π / N))) / 2) -
          2 * (-clausen (2 * ((↑(N - 1) : ℝ) * (π / N))) / 2) -
          2 * (-clausen (2 * ((↑(2 * (3 * N / 4) + 1 - N) : ℝ) * (π / N))) / 2)) -
        2 * (8 * scLowerSlack N + 4 * scUpperSlack N))
        Filter.atTop (nhds (2 * (8 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2) -
          2 * (-(0 : ℝ) / 2) - 2 * (-(0 : ℝ) / 2)) - 2 * (8 * 0 + 4 * 0))) :=
      (Filter.Tendsto.const_mul 2 (((Filter.Tendsto.const_mul 8 ((hcA.neg).div_const 2)).sub
        (Filter.Tendsto.const_mul 2 ((hcB.neg).div_const 2))).sub
        (Filter.Tendsto.const_mul 2 ((hcC.neg).div_const 2)))).sub
        (Filter.Tendsto.const_mul 2 ((Filter.Tendsto.const_mul 8 tendsto_scLowerSlack).add
          (Filter.Tendsto.const_mul 4 tendsto_scUpperSlack)))
    have hval : (2 : ℝ) * (8 * (-(-ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / 2) -
        2 * (-(0 : ℝ) / 2) - 2 * (-(0 : ℝ) / 2)) - 2 * (8 * 0 + 4 * 0) =
        8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) := by ring
    rw [hval] at hp
    refine hp.congr fun N => ?_
    rw [scPrimitiveComb_borromean]
    unfold scPrimitive
    ring
  have hhi : Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log N +
      8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + 2 * borromeanSlack N +
      2 * (8 * scUpperSlack N + 4 * scLowerSlack N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
    have hp := ((hlogN.add (tendsto_const_nhds (x := 8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)))).add
      (Filter.Tendsto.const_mul 2 tendsto_borromeanSlack)).add
      (Filter.Tendsto.const_mul 2 ((Filter.Tendsto.const_mul 8 tendsto_scUpperSlack).add
        (Filter.Tendsto.const_mul 4 tendsto_scLowerSlack)))
    convert hp using 2; ring
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi ?_ ?_
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    set l := 3 * N / 4
    have hmem : l ∈ Finset.Icc (N / 2) (N - 1) := Finset.mem_Icc.mpr ⟨by omega, by omega⟩
    have hT := borromeanTerm_le_borromeanKashaev (by omega) hmem
    have hlog := Real.log_le_log (borromeanTerm_pos (by omega) (by omega) (by omega)) hT
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hmul := mul_le_mul_of_nonneg_left hlog h2πN
    have hsq := (borromean_term_sc_squeeze hN6 (by omega) (by omega : l ≤ N - 1)).1
    have hrw : (2 * π / (N : ℝ)) * Real.log (borromeanTerm N l) =
        2 * ((π / N) * Real.log (borromeanTerm N l)) := by ring
    linarith [hmul, hsq, hrw]
  · filter_upwards [Filter.eventually_ge_atTop 6] with N hN6
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h2πN : (0 : ℝ) ≤ 2 * π / N := by positivity
    have hne : (Finset.Icc (N / 2) (N - 1)).Nonempty :=
      ⟨N / 2, Finset.mem_Icc.mpr ⟨le_rfl, by omega⟩⟩
    obtain ⟨l₀, hl₀, hEq⟩ := Finset.exists_mem_eq_sup' hne (borromeanTerm N)
    obtain ⟨hl₀1, hl₀2⟩ := Finset.mem_Icc.mp hl₀
    have hT0 : 0 < borromeanTerm N l₀ := borromeanTerm_pos (by omega) (by omega) hl₀2
    have hsum : borromeanKashaev N ≤ (N : ℝ) * borromeanTerm N l₀ := by
      unfold borromeanKashaev
      calc ∑ i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N i
          ≤ ∑ _i ∈ Finset.Icc (N / 2) (N - 1), borromeanTerm N l₀ :=
            Finset.sum_le_sum fun i hi => hEq ▸ Finset.le_sup' (borromeanTerm N) hi
        _ = ((Finset.Icc (N / 2) (N - 1)).card : ℝ) * borromeanTerm N l₀ := by
            rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ (N : ℝ) * borromeanTerm N l₀ := by
            have hcard : ((Finset.Icc (N / 2) (N - 1)).card : ℝ) ≤ N := by
              exact_mod_cast (by rw [Nat.card_Icc]; omega : (Finset.Icc (N / 2) (N - 1)).card ≤ N)
            nlinarith
    have hlogle : Real.log (borromeanKashaev N) ≤ Real.log N + Real.log (borromeanTerm N l₀) := by
      calc Real.log (borromeanKashaev N)
          ≤ Real.log ((N : ℝ) * borromeanTerm N l₀) :=
            Real.log_le_log (borromeanKashaev_pos N (by omega)) hsum
        _ = Real.log N + Real.log (borromeanTerm N l₀) := Real.log_mul hNpos.ne' hT0.ne'
    have hmul := mul_le_mul_of_nonneg_left hlogle h2πN
    have hsq := (borromean_term_sc_squeeze hN6 (by omega) hl₀2).2
    have hpsi := psi_le hN6 hl₀1 hl₀2
    have hprim : scPrimitiveComb scPrimitive (π / N) (borromeanWeights N l₀) ≤
        4 * ClausenFunctionMathlibFiller.Cl_2 (π / 2) + borromeanSlack N := by
      rw [scPrimitiveComb_borromean]
      simpa [scPrimitive] using hpsi
    have hrw : (2 * π / (N : ℝ)) * (Real.log N + Real.log (borromeanTerm N l₀)) =
        (2 * π / N) * Real.log N + 2 * ((π / N) * Real.log (borromeanTerm N l₀)) := by ring
    linarith [hmul, hsq, hprim, hrw]

end QOU.Knot.SchwarzChristoffelVolumeSqueeze
