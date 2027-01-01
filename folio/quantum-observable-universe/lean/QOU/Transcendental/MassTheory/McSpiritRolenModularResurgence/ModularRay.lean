import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay.IsContinuedDirichletSeriesZero

/-!
# The series of ray integrals is modular resurgent

With the shift `κ = -p` the Borel transform is a polynomial plus
`K / Γ(-p) Σ_m b_m / (iλm) x^ℓ / (1 - x)` at `x = u / (iλm)`: simple poles at `iλm`, `m ≥ 1`.

Archimedean step: T2 isModularResurgent_raySeries
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

variable {G : ℂ → ℂ} {p lam : ℝ} {b : ℕ → ℂ} {ℓ : ℕ}

/-- **The series is modular resurgent**, with Stokes constants `2πi K b_m / Γ(-p)` at `iλm`. -/
theorem isModularResurgent_raySeries (hG : RayDecay G) (hD : DualExp G p lam b)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) (hpn : ∀ n : ℕ, p ≠ n) {K : ℂ}
    (hK : K ≠ 0) (hb1 : ∃ m, b m ≠ 0) : IsModularResurgent (raySeries G p K) := by
  have hl := hD.lam_pos
  have hl0 : (lam : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  have hα : I * (lam : ℂ) ≠ 0 := mul_ne_zero I_ne_zero hl0
  have hΓ : Gamma (-(p : ℂ)) ≠ 0 := Gamma_ne_zero fun n h => hpn n (by
    have := neg_injective h; exact_mod_cast this)
  set K' : ℂ := K / Gamma (-p) with hK'
  have hK0 : K' ≠ 0 := div_ne_zero hK hΓ
  have h2pi : (2 * π * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  set ψ := borel (-(p : ℂ)) (raySeries G p K) with hψ
  set B : ℂ → ℂ := fun u => (∑ n ∈ Finset.range ℓ, PowerSeries.coeff n ψ * u ^ n) +
    K' * kerSum b (I * lam) (geomKer ℓ) u with hB
  have hne : ∀ x : ℂ, ‖x‖ < 1 → x ≠ 1 := fun x hx h => by simp [h] at hx
  have hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖geomKer ℓ x‖ ≤ 2 * ‖x‖ ^ ℓ := fun x hx => geomKer_small ℓ hx
  have hRa : ∀ x : ℂ, ‖x‖ < 1 → AnalyticAt ℂ (geomKer ℓ) x :=
    fun x hx => analyticAt_geomKer ℓ (hne x hx)
  have hgerm : HasGerm ψ B := by
    refine hasGerm_poly_add_kerSum hD.zero hα hR hRa (fun x hx => hasSum_geomKer ℓ hx) hb
      fun n hn => ?_
    have h1 := bc_eq_Gamma hpn n
    have h2 : Gamma (n - (p : ℂ)) ≠ 0 := Gamma_ne_zero fun k h => hpn (n + k) (by
      have h3 : (p : ℂ) = ((n + k : ℕ) : ℂ) := by push_cast; linear_combination -h
      exact_mod_cast h3)
    rw [hψ, borel, PowerSeries.coeff_mk, raySeries, PowerSeries.coeff_mk,
      moment_eq hD (summable_pow_mono hn hb), ← sub_eq_add_neg, hK']
    rw [div_eq_iff h2, ← h1]
    field_simp
  -- where the terms are analytic
  have hcell : ∀ (u : ℂ) (m : ℕ), 0 < m → u ≠ I * lam * m →
      AnalyticAt ℂ (geomKer ℓ) (u / (I * lam * m)) := fun u m hm hu => by
    refine analyticAt_geomKer ℓ fun h => hu ?_
    have : I * (lam : ℂ) * m ≠ 0 := mul_ne_zero hα (by exact_mod_cast hm.ne')
    rwa [div_eq_one_iff_eq this] at h
  have hBan : ∀ u : ℂ, (∀ m : ℕ, 0 < m → u ≠ I * lam * m) → AnalyticAt ℂ B u := fun u hu => by
    refine AnalyticAt.add (by fun_prop) (analyticAt_const.mul
      (analyticAt_kerSum hD.zero hα hR hRa hb fun m hm _ => hcell u m hm (hu m hm)))
  set S : ℤ → ℂ := fun m => if 0 < m then 2 * π * I * K' * b m.toNat else 0 with hS
  refine ⟨(hasGerm_borelRay hD hb K).isGevrey1, -(p : ℂ), I * lam, S, B, fun n h => hpn n ?_, hα,
    ?_, hgerm, fun u hu => hBan u fun m hm => ?_, fun m hm => ?_, ?_, ?_⟩
  · have := neg_injective h; exact_mod_cast this
  · obtain ⟨m, hm⟩ := hb1
    have hm0 : 0 < m := Nat.pos_of_ne_zero fun h => hm (h ▸ hD.zero)
    refine ⟨m, by exact_mod_cast hm0.ne', ?_⟩
    simp only [hS, Int.natCast_pos, hm0, if_true, Int.toNat_natCast]
    exact mul_ne_zero (mul_ne_zero h2pi hK0) hm
  · have := hu m (by exact_mod_cast hm.ne')
    simpa using this
  · rcases lt_or_gt_of_ne hm with h0 | h0
    · refine ⟨B, hBan _ fun j hj h => ?_, .of_forall fun u => ?_⟩
      · have h1 := mul_left_cancel₀ hα h
        have h2 : m = j := by exact_mod_cast h1
        omega
      · simp only [hS, if_neg (not_lt.2 h0.le)]; simp
    · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h0.le
      have hm0 : 0 < m := by exact_mod_cast h0
      have hmc : (m : ℂ) ≠ 0 := by exact_mod_cast hm0.ne'
      have hρ : I * (lam : ℂ) * m ≠ 0 := mul_ne_zero hα hmc
      set b' := Function.update b m 0 with hb'
      have hb'0 : b' 0 = 0 := by rw [hb', Function.update_of_ne hm0.ne]; exact hD.zero
      have hle : ∀ j, ‖b' j‖ ≤ ‖b j‖ := fun j => by
        rcases eq_or_ne j m with rfl | h
        · simp [hb']
        · rw [hb', Function.update_of_ne h]
      have hb's : Summable fun j : ℕ => ‖b' j‖ / (j : ℝ) ^ (ℓ + 1) :=
        Summable.of_nonneg_of_le (fun j => by positivity) (fun j => by gcongr; exact hle j) hb
      have hsplit : ∀ u, kerSum b (I * lam) (geomKer ℓ) u = kerSum b' (I * lam) (geomKer ℓ) u +
          b m / (I * lam * m) * geomKer ℓ (u / (I * lam * m)) := fun u => by
        have h1 := (summable_kerSum hb'0 hα hR hb's u).hasSum.add
          (hasSum_ite_eq m (b m / (I * lam * m) * geomKer ℓ (u / (I * lam * m))))
        rw [kerSum, kerSum, ← h1.tsum_eq]
        refine tsum_congr fun j => ?_
        rcases eq_or_ne j m with rfl | h
        · simp [hb']
        · rw [hb', Function.update_of_ne h, if_neg h, add_zero]
      refine ⟨fun u => (∑ n ∈ Finset.range ℓ, PowerSeries.coeff n ψ * u ^ n) +
        K' * (kerSum b' (I * lam) (geomKer ℓ) u - b m / (I * lam * m) *
          ∑ j ∈ Finset.range ℓ, (u / (I * lam * m)) ^ j), ?_, ?_⟩
      · have h1 : AnalyticAt ℂ (kerSum b' (I * lam) (geomKer ℓ)) (I * lam * (m : ℤ)) := by
          refine analyticAt_kerSum hb'0 hα hR hRa hb's fun j hj hbj => hcell _ j hj fun h => hbj ?_
          have h1 := mul_left_cancel₀ hα h
          have h2 : m = j := by exact_mod_cast h1
          rw [hb', ← h2, Function.update_self]
        refine AnalyticAt.add (by fun_prop) (analyticAt_const.mul (h1.sub ?_))
        fun_prop (disch := exact hρ)
      · filter_upwards [self_mem_nhdsWithin] with u hu
        have hu' : u ≠ I * lam * m := by simpa using hu
        have hx : u / (I * lam * m) ≠ 1 := fun h => hu' ((div_eq_one_iff_eq hρ).1 h)
        simp only [hB, hS, if_pos h0, Int.toNat_natCast, Int.cast_natCast]
        have hgeom : ∀ {x : ℂ}, x ≠ 1 →
            geomKer ℓ x = (1 - x)⁻¹ - ∑ j ∈ Finset.range ℓ, x ^ j := fun {x} hx => by
          have h := geom_sum_mul x ℓ
          have h1 : 1 - x ≠ 0 := sub_ne_zero.2 hx.symm
          rw [geomKer]
          field_simp
          linear_combination -h
        rw [hsplit, hgeom hx]
        have h3 : (1 - u / (I * lam * m))⁻¹ = -(I * lam * m) / (u - I * lam * m) := by
          have h4 : u - I * lam * m ≠ 0 := sub_ne_zero.2 hu'
          have h5 : 1 - u / (I * lam * m) = -(u - I * lam * m) / (I * lam * m) := by
            field_simp; ring
          rw [h5, inv_div, neg_div, div_neg]
        have h4 : u - I * lam * m ≠ 0 := sub_ne_zero.2 hu'
        have h6 : b m / (I * lam * m) * (-(I * lam * m) / (u - I * lam * m)) =
            -(b m / (u - I * lam * m)) := by field_simp
        have h7 : 2 * π * I * K' * b m / (2 * π * I * (u - I * lam * m)) =
            K' * (b m / (u - I * lam * m)) := by field_simp
        rw [h3, mul_sub, h6, h7]
        ring
  · obtain ⟨L, hL, h1⟩ := exists_entire_lSeries hG hD hb
    refine ⟨fun s => 2 * π * I * K' * L s, fun s _ =>
      ((hL.const_mul _).analyticAt s).meromorphicAt, (ℓ : ℝ) + 1, fun s hs => ?_⟩
    refine (HasSum.mul_left (2 * π * I * K') (h1 s hs)).congr_fun fun m => ?_
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp
    · rw [LSeries.term_of_ne_zero h0.ne', LSeries.term_of_ne_zero h0.ne']
      simp only [hS, Int.natCast_pos, h0, if_true, Int.toNat_natCast]
      ring
  · have h3 : (fun m : ℕ => -S (-(m : ℤ))) = fun _ => 0 := by
      funext m
      simp only [hS]
      rw [if_neg (by omega), neg_zero]
    rw [h3]; exact .zero

end QOU.MassTheory.McSpiritRolenModularResurgence
