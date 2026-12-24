import QOU.Transcendental.QCalculus.ExtendedBloch.ExistsLocalComp

/-!
# Analytic continuation of the lifted five-term sum: `altSum_eventually`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **The alternating sum is locally constant** on the lifts satisfying the linear
relations. -/
theorem altSum_eventually {W₀ : Fin 5 → ℂ × ℂ × ℂ} (h₀ : OverFT W₀) (hd : defect W₀ = 0) :
    ∀ᶠ W in 𝓝 W₀, OverFT W → altSum W = altSum W₀ := by
  obtain ⟨hl, x, y, hg, hW⟩ := h₀
  have hgood : ∀ᶠ e in 𝓝 (x, y), Good e.1 e.2 := isOpen_good.mem_nhds hg
  have hloc : ∀ i, ∃ a b r : ℂ × ℂ → ℂ, a (x, y) = (W₀ i).2.1 ∧ b (x, y) = (W₀ i).2.2 ∧
      ∀ᶠ e in 𝓝 (x, y), IsLift (five e.1 e.2 i, a e, b e) ∧
        rog (five e.1 e.2 i, a e, b e) = cls (r e) ∧
        ∃ α β : ℂ × ℂ →L[ℂ] ℂ, HasFDerivAt a α e ∧ HasFDerivAt b β e ∧
          HasFDerivAt r ((1 / 2 : ℂ) • (b e • α - a e • β)) e := fun i => by
    refine exists_local_comp (f := fun e => five e.1 e.2 i) (e₀ := (x, y)) ?_
      (hgood.mono fun e he => differentiableAt_five he i)
    simp only
    rw [← hW i]
    exact hl i
  choose a b r ha hb hev using hloc
  have hev' := eventually_all.mpr hev
  -- the tuple of local branches
  let L : ℂ × ℂ → Fin 5 → ℂ × ℂ × ℂ := fun e i => (five e.1 e.2 i, a i e, b i e)
  have hL₀ : L (x, y) = W₀ := by
    funext i
    exact Prod.ext (hW i).symm (Prod.ext (ha i) (hb i))
  have hLO : ∀ᶠ e in 𝓝 (x, y), OverFT (L e) := by
    filter_upwards [hev', hgood] with e he hge
    exact ⟨fun i => (he i).1, e.1, e.2, hge, fun i => rfl⟩
  have hca : ∀ i, ContinuousAt (a i) (x, y) := fun i => by
    obtain ⟨-, -, α, β, h1, -⟩ := (hev i).self_of_nhds
    exact h1.continuousAt
  have hcb : ∀ i, ContinuousAt (b i) (x, y) := fun i => by
    obtain ⟨-, -, α, β, -, h1, -⟩ := (hev i).self_of_nhds
    exact h1.continuousAt
  have hLc : ContinuousAt L (x, y) := by
    refine continuousAt_pi.mpr fun i => ?_
    exact (differentiableAt_five (e := (x, y)) hg i).continuousAt.prodMk
      ((hca i).prodMk (hcb i))
  have hLd : ∀ᶠ e in 𝓝 (x, y), defect (L e) = 0 := by
    have h1 : ∀ᶠ e in 𝓝 (x, y), OverFT (L e) → defect (L e) = defect W₀ := by
      have := defect_eventually (W₀ := L (x, y)) (by rw [hL₀]; exact ⟨hl, x, y, hg, hW⟩)
      rw [hL₀] at this
      rw [ContinuousAt, hL₀] at hLc
      exact hLc.eventually this
    filter_upwards [h1, hLO] with e he hO
    rw [he hO, hd]
  -- the primitive has vanishing derivative
  let G : ℂ × ℂ → ℂ := fun e => r 0 e - r 1 e + r 2 e - r 3 e + r 4 e
  have hG : ∀ᶠ e in 𝓝 (x, y), HasFDerivAt G (0 : ℂ × ℂ →L[ℂ] ℂ) e := by
    filter_upwards [hev', hLd.eventually_nhds] with e he hde
    choose _ _ α β hα hβ hr using he
    have e0 := hde.mono fun e' h => congrFun h 0
    have e1 := hde.mono fun e' h => congrFun h 1
    have e2 := hde.mono fun e' h => congrFun h 2
    have e3 := hde.mono fun e' h => congrFun h 3
    have e4 := hde.mono fun e' h => congrFun h 4
    have r0 : a 2 =ᶠ[𝓝 e] fun e => a 1 e - a 0 e := e0.mono fun e' h => sub_eq_zero.mp h
    have r1 : a 3 =ᶠ[𝓝 e] fun e => a 1 e - a 0 e + b 1 e - b 0 e :=
      e1.mono fun e' h => sub_eq_zero.mp h
    have r2 : b 3 =ᶠ[𝓝 e] fun e => b 2 e - b 1 e := e2.mono fun e' h => sub_eq_zero.mp h
    have r3 : a 4 =ᶠ[𝓝 e] fun e => b 1 e - b 0 e := e3.mono fun e' h => sub_eq_zero.mp h
    have r4 : b 4 =ᶠ[𝓝 e] fun e => b 2 e - b 1 e - a 0 e :=
      e4.mono fun e' h => sub_eq_zero.mp h
    have d0 : α 2 = α 1 - α 0 := (hα 2).unique (((hα 1).sub (hα 0)).congr_of_eventuallyEq r0)
    have d1 : α 3 = α 1 - α 0 + β 1 - β 0 := (hα 3).unique
      (((((hα 1).sub (hα 0)).add (hβ 1)).sub (hβ 0)).congr_of_eventuallyEq r1)
    have d2 : β 3 = β 2 - β 1 := (hβ 3).unique (((hβ 2).sub (hβ 1)).congr_of_eventuallyEq r2)
    have d3 : α 4 = β 1 - β 0 := (hα 4).unique (((hβ 1).sub (hβ 0)).congr_of_eventuallyEq r3)
    have d4 : β 4 = β 2 - β 1 - α 0 := (hβ 4).unique
      ((((hβ 2).sub (hβ 1)).sub (hα 0)).congr_of_eventuallyEq r4)
    have hsum := ((((hr 0).sub (hr 1)).add (hr 2)).sub (hr 3)).add (hr 4)
    refine hsum.congr_fderiv ?_
    rw [r0.self_of_nhds, r1.self_of_nhds, r2.self_of_nhds, r3.self_of_nhds, r4.self_of_nhds,
      d0, d1, d2, d3, d4]
    ext <;> simp <;> ring
  have hGc : ∀ᶠ e in 𝓝 (x, y), G e = G (x, y) := by
    obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.mp hG
    filter_upwards [Metric.ball_mem_nhds (x, y) hε] with e he
    exact Metric.isOpen_ball.is_const_of_fderiv_eq_zero (𝕜 := ℂ)
      (convex_ball (x, y) ε).isPreconnected
      (fun z hz => (hball z hz).differentiableAt.differentiableWithinAt)
      (fun z hz => (hball z hz).fderiv) he (Metric.mem_ball_self hε)
  have hsumL : ∀ᶠ e in 𝓝 (x, y), altSum (L e) = cls (G e) := by
    filter_upwards [hev'] with e he
    simp only [altSum, L, G, (he _).2.1, map_add, map_sub]
  -- every nearby lift is the tuple of local branches at its own parameters
  have hx0 : (W₀ 0).1 = x := hW 0
  have hy0 : (W₀ 1).1 = y := hW 1
  have hpar : Tendsto (fun W : Fin 5 → ℂ × ℂ × ℂ => ((W 0).1, (W 1).1)) (𝓝 W₀) (𝓝 (x, y)) := by
    have hc : Continuous fun W : Fin 5 → ℂ × ℂ × ℂ => ((W 0).1, (W 1).1) := by fun_prop
    have := hc.tendsto W₀
    rwa [hx0, hy0] at this
  have hna : ∀ i, ∀ᶠ W in 𝓝 W₀, ‖(W i).2.1 - a i ((W 0).1, (W 1).1)‖ < 2 := fun i => by
    have h1 : Tendsto (fun W : Fin 5 → ℂ × ℂ × ℂ => ‖(W i).2.1 - a i ((W 0).1, (W 1).1)‖)
        (𝓝 W₀) (𝓝 ‖(W₀ i).2.1 - a i (x, y)‖) :=
      (((by fun_prop : Continuous fun W : Fin 5 → ℂ × ℂ × ℂ => (W i).2.1).tendsto W₀).sub
        ((hca i).tendsto.comp hpar)).norm
    rw [ha i, sub_self, norm_zero] at h1
    exact h1.eventually_lt_const (by norm_num)
  have hnb : ∀ i, ∀ᶠ W in 𝓝 W₀, ‖(W i).2.2 - b i ((W 0).1, (W 1).1)‖ < 2 := fun i => by
    have h1 : Tendsto (fun W : Fin 5 → ℂ × ℂ × ℂ => ‖(W i).2.2 - b i ((W 0).1, (W 1).1)‖)
        (𝓝 W₀) (𝓝 ‖(W₀ i).2.2 - b i (x, y)‖) :=
      (((by fun_prop : Continuous fun W : Fin 5 → ℂ × ℂ × ℂ => (W i).2.2).tendsto W₀).sub
        ((hcb i).tendsto.comp hpar)).norm
    rw [hb i, sub_self, norm_zero] at h1
    exact h1.eventually_lt_const (by norm_num)
  have hfin : altSum W₀ = cls (G (x, y)) := by rw [← hL₀]; exact hsumL.self_of_nhds
  filter_upwards [eventually_all.mpr hna, eventually_all.mpr hnb, hpar.eventually hLO,
    hpar.eventually hsumL, hpar.eventually hGc] with W h1 h2 h3 h4 h5 hO
  have hWL : W = L ((W 0).1, (W 1).1) := by
    obtain ⟨hlW, x', y', hg', hW'⟩ := hO
    have hx' : (W 0).1 = x' := hW' 0
    have hy' : (W 1).1 = y' := hW' 1
    funext i
    have hz : (W i).1 = (L ((W 0).1, (W 1).1) i).1 := by
      change (W i).1 = five (W 0).1 (W 1).1 i
      rw [hW' i, hx', hy']
    refine Prod.ext hz (Prod.ext (eq_of_close ?_ (h1 i)) (eq_of_close ?_ (h2 i)))
    · rw [(hlW i).exp_a, hz]
      exact (h3.1 i).exp_a.symm
    · rw [(hlW i).exp_b, hz]
      exact (h3.1 i).exp_b.symm
  rw [hWL, h4, h5, hfin]

end ExtendedBloch
