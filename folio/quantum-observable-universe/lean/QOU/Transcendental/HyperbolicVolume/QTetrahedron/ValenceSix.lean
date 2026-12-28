import QOU.Transcendental.HyperbolicVolume.QTetrahedron.ArctanSum

set_option autoImplicit false

/-!
# Six q-tetrahedra around every edge: `valence_eq_two`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `valence_eq_two`
-/

open Filter Topology

namespace QOU.HyperbolicVolume.QTetrahedron

/-- **Six cells around an edge.** Suppose `a`, `b`, `c` copies of the three angles of the
q-tetrahedron, with tangents `s`, `s / q`, `q s` where `s = √(1 + q + q⁻¹)`, fill a full turn
for every `q > 1`. Then `a = b = c = 2`. -/
theorem valence_eq_two {a b c : ℝ}
    (h : ∀ q : ℝ, 1 < q → a * Real.arctan √(1 + q + q⁻¹) + b * Real.arctan (√(1 + q + q⁻¹) / q)
      + c * Real.arctan (q * √(1 + q + q⁻¹)) = 2 * Real.pi) :
    a = 2 ∧ b = 2 ∧ c = 2 := by
  have hpi := Real.pi_pos
  -- the limit `q → 1`: all three angles are `π / 3`
  have one : a + b + c = 6 := by
    have ca : ContinuousAt (fun q : ℝ => a * Real.arctan √(1 + q + q⁻¹)
        + b * Real.arctan (√(1 + q + q⁻¹) / q)
        + c * Real.arctan (q * √(1 + q + q⁻¹))) 1 := by
      have h0 : (1 : ℝ) ≠ 0 := one_ne_zero
      have cs : ContinuousAt (fun q : ℝ => √(1 + q + q⁻¹)) 1 :=
        ((continuousAt_const.add continuousAt_id).add (continuousAt_inv₀ h0)).sqrt
      have at' : ∀ {f : ℝ → ℝ}, ContinuousAt f 1 → ContinuousAt (fun q => Real.arctan (f q)) 1 := by
        intro f hf
        exact (Real.continuous_arctan.tendsto (f 1)).comp (f := f) hf
      have c1 := at' cs
      have c2 := at' (cs.div continuousAt_id h0)
      have c3 := at' ((continuousAt_id (x := (1 : ℝ))).mul cs)
      exact ((c1.const_mul a).add (c2.const_mul b)).add (c3.const_mul c)
    have l1 := ca.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 1))
    have l2 : Tendsto (fun q : ℝ => a * Real.arctan √(1 + q + q⁻¹)
        + b * Real.arctan (√(1 + q + q⁻¹) / q)
        + c * Real.arctan (q * √(1 + q + q⁻¹))) (𝓝[>] 1) (𝓝 (2 * Real.pi)) :=
      tendsto_const_nhds.congr' (by
        filter_upwards [self_mem_nhdsWithin] with q hq using (h q hq).symm)
    have e := tendsto_nhds_unique l1 l2
    have h3 : (1 : ℝ) + 1 + 1⁻¹ = 3 := by norm_num
    have h4 : Real.arctan √3 = Real.pi / 3 := by
      rw [← Real.tan_pi_div_three]
      exact Real.arctan_tan (by linarith) (by linarith)
    simp only [h3, div_one, one_mul, h4] at e
    have : (a + b + c - 6) * Real.pi = 0 := by linear_combination 3 * e
    linarith [(mul_eq_zero.mp this).resolve_right hpi.ne']
  -- the limit `q → ∞`: the first and third angle tend to `π / 2`, the second to `0`
  have inf : a + c = 4 := by
    have ts : Tendsto (fun q : ℝ => √(1 + q + q⁻¹)) atTop atTop := by
      have sq : Tendsto (fun x : ℝ => √x) atTop atTop :=
        tendsto_atTop.mpr fun b => by
          filter_upwards [eventually_ge_atTop (b ^ 2)] with x hx using Real.le_sqrt_of_sq_le hx
      refine sq.comp (tendsto_atTop_mono' _ ?_ tendsto_id)
      filter_upwards [eventually_gt_atTop 0] with q hq
      have := inv_pos.mpr hq
      simp only [id]; linarith
    have t1 := (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp ts
    have t3 := (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp
      (tendsto_id.atTop_mul_atTop₀ ts)
    have t2 : Tendsto (fun q : ℝ => √(1 + q + q⁻¹) / q) atTop (𝓝 0) := by
      have i := tendsto_inv_atTop_zero (𝕜 := ℝ)
      have g : Tendsto (fun q : ℝ => (1 + q + q⁻¹) / q ^ 2) atTop (𝓝 0) := by
        have l : Tendsto (fun q : ℝ => q⁻¹ + q⁻¹ ^ 2 + q⁻¹ ^ 3) atTop (𝓝 0) := by
          simpa using (i.add (i.pow 2)).add (i.pow 3)
        refine l.congr' ?_
        filter_upwards [eventually_gt_atTop 0] with q hq
        field_simp; ring
      have g' := g.sqrt
      rw [Real.sqrt_zero] at g'
      refine g'.congr' ?_
      filter_upwards [eventually_gt_atTop 0] with q hq
      rw [Real.sqrt_div' _ (by positivity), Real.sqrt_sq hq.le]
    have t2' := (Real.continuous_arctan.tendsto 0).comp t2
    have l := ((t1.const_mul a).add (t2'.const_mul b)).add (t3.const_mul c)
    have l2 : Tendsto (fun _ : ℝ => 2 * Real.pi) atTop
        (𝓝 (a * (Real.pi / 2) + b * Real.arctan 0 + c * (Real.pi / 2))) :=
      l.congr' (by filter_upwards [eventually_gt_atTop 1] with q hq using h q hq)
    have e := tendsto_nhds_unique l2 tendsto_const_nhds
    rw [Real.arctan_zero] at e
    have : (a + c - 4) * Real.pi = 0 := by linear_combination 2 * e
    linarith [(mul_eq_zero.mp this).resolve_right hpi.ne']
  have hb : b = 2 := by linarith
  -- one value of `q` separates the first angle from the third
  have ha : a = 2 := by
    set s : ℝ := √(1 + 2 + 2⁻¹) with hs
    have s0 : 0 < s := Real.sqrt_pos.mpr (by norm_num)
    have e := h 2 (by norm_num)
    have t := arctan_angles_sum (q := 2) (s := s) (by norm_num) s0
      (Real.sq_sqrt (by norm_num))
    rw [← hs] at e
    have lt : Real.arctan s < Real.arctan (2 * s) := Real.arctan_strictMono (by linarith)
    have hc : c = 4 - a := by linarith
    subst hb hc
    have : (a - 2) * (Real.arctan (2 * s) - Real.arctan s) = 0 := by
      linear_combination 2 * t - e
    linarith [(mul_eq_zero.mp this).resolve_right (sub_pos.mpr lt).ne']
  exact ⟨ha, hb, by linarith⟩

end QOU.HyperbolicVolume.QTetrahedron
