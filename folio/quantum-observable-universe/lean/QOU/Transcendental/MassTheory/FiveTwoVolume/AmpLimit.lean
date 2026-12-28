import QOU.Transcendental.MassTheory.FiveTwoVolume.AmpEq

/-!
# Bound and limit of the amplitude

Archimedean step: T3 amp_bound_limit
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Filter Topology

/-- On `Im τ = η`, `|Re τ| ≤ 2`, the amplitude is bounded uniformly in `N`, and it converges to `-exp (-πiτ + (3/2) log (1 - e^{2πiτ}))` along
convergent sequences. -/
theorem amp_bound_limit {η : ℝ} (hη : 0 < η) :
    (∃ M : ℝ, ∀ N : ℕ, N ≠ 0 → ∀ t : ℝ, |t| ≤ 2 → ‖amp N (t + η * I)‖ ≤ M) ∧
      ∀ (s : ℕ → ℝ) (t : ℝ), (∀ N, |s N| ≤ 2) → Tendsto s atTop (𝓝 t) →
        Tendsto (fun N => amp N (s N + η * I)) atTop
          (𝓝 (-cexp (-(Real.pi * I * (t + η * I)) + 3 / 2 * log (1 - cexp (2 * Real.pi * I * (t + η * I)))))) := by
  have hπ := Real.pi_pos
  obtain ⟨C, hC, h⟩ := amp_eq hη (A := 2 + η) (by positivity)
  have him : ∀ t : ℝ, ((t : ℂ) + η * I).im = η := fun t => by simp
  have hnm : ∀ t : ℝ, |t| ≤ 2 → ‖(t : ℂ) + η * I‖ ≤ 2 + η := fun t ht => by
    refine (norm_add_le _ _).trans ?_
    rw [norm_real, Real.norm_eq_abs, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg hη.le]; linarith
  have hE : ∀ (x : ℝ) (t : ℝ), ‖cexp (2 * Real.pi * I * (x * (t + η * I)))‖ = Real.exp (-(2 * Real.pi * η * x)) := fun x t => by
    rw [norm_exp]; congr 1
    rw [show 2 * Real.pi * I * (x * (t + η * I)) = ((2 * Real.pi * x : ℝ) : ℂ) * (I * (t + η * I)) by push_cast; ring, re_ofReal_mul]; simp; ring
  have hsl : ∀ t : ℝ, 1 - cexp (2 * Real.pi * I * (t + η * I)) ∈ slitPlane := fun t => by
    have a := hE 1 t
    rw [ofReal_one, one_mul, mul_one] at a
    have b := (abs_le.1 (abs_re_le_norm (cexp (2 * Real.pi * I * (t + η * I))))).2
    have c : Real.exp (-(2 * Real.pi * η)) < 1 := Real.exp_lt_one_iff.2 (by have := mul_pos hπ hη; linarith)
    exact Or.inl (by rw [sub_re, one_re]; linarith)
  let G : ℝ → ℂ := fun t => -(Real.pi * I * (t + η * I)) + 3 / 2 * log (1 - cexp (2 * Real.pi * I * (t + η * I)))
  have cG : Continuous G := by
    refine Continuous.add (by fun_prop) (continuous_const.mul ?_)
    exact Continuous.clog (by fun_prop) hsl
  refine ⟨?_, fun s t hs ht => ?_⟩
  · obtain ⟨L, hL⟩ := (isCompact_Icc (a := (-2 : ℝ)) (b := 2)).exists_bound_of_continuousOn cG.continuousOn
    set ρ := Real.exp (-(2 * Real.pi * η)) with hρ
    have hρ1 : ρ < 1 := Real.exp_lt_one_iff.2 (by have := mul_pos hπ hη; linarith)
    refine ⟨Real.exp (L + C) / (1 - ρ), fun N hN t ht => ?_⟩
    have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
    obtain ⟨ε, h1, h2⟩ := h N hN _ (him t) (hnm t ht)
    rw [h2, norm_div]
    have hw : 1 - ρ ≤ ‖cexp (2 * Real.pi * I * (N * (t + η * I))) - 1‖ := by
      have a := hE N t
      rw [ofReal_natCast] at a
      have b := norm_sub_norm_le 1 (cexp (2 * Real.pi * I * (N * (t + η * I))))
      rw [norm_one, a, norm_sub_rev] at b
      have c : Real.exp (-(2 * Real.pi * η * N)) ≤ ρ := Real.exp_le_exp.2 (by nlinarith [mul_pos hπ hη])
      linarith
    refine div_le_div₀ (Real.exp_pos _).le ?_ (by linarith) hw
    rw [norm_exp]
    refine Real.exp_le_exp.2 ((re_le_norm _).trans ((norm_add_le _ _).trans (add_le_add (hL t (abs_le.1 ht)) (h1.trans ?_))))
    exact div_le_self hC hNr
  · -- the limit
    have h1 : ∀ N : ℕ, ∃ ε : ℂ, ‖ε‖ ≤ C / N ∧ (N ≠ 0 → amp N (s N + η * I) = cexp (G (s N) + ε) / (cexp (2 * Real.pi * I * (N * (s N + η * I))) - 1)) :=
      fun N => by
        rcases eq_or_ne N 0 with rfl | hN
        · exact ⟨0, by simp, fun h => absurd rfl h⟩
        · obtain ⟨ε, a, b⟩ := h N hN _ (him (s N)) (hnm _ (hs N))
          exact ⟨ε, a, fun _ => b⟩
    choose ε hε1 hε2 using h1
    have l1 : Tendsto ε atTop (𝓝 0) := squeeze_zero_norm hε1 (tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop)
    have l2 : Tendsto (fun N : ℕ => cexp (2 * Real.pi * I * (N * (s N + η * I)))) atTop (𝓝 0) := by
      refine squeeze_zero_norm (a := fun N : ℕ => Real.exp (-(2 * Real.pi * η * N))) (fun N => ?_) ?_
      · have a := hE N (s N)
        rw [ofReal_natCast] at a; exact a.le
      · refine Real.tendsto_exp_neg_atTop_nhds_zero.comp (Tendsto.const_mul_atTop (by positivity) tendsto_natCast_atTop_atTop)
    have l3 := ((((cG.tendsto t).comp ht).add l1).cexp).div (l2.sub_const 1) (by norm_num)
    have e : cexp (G t + 0) / (0 - 1) = -cexp (G t) := by rw [add_zero, zero_sub, div_neg, div_one]
    rw [e] at l3
    refine l3.congr' ?_
    filter_upwards [eventually_ne_atTop 0] with N hN
    exact (hε2 N hN).symm

end QOU.Mass.FiveTwoVolume
