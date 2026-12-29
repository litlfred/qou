import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Equation.IsLatticeDerivDerivEq

/-!
# A lattice is determined by `G₄` and `G₆`: `IsLattice.wp_eventuallyEq`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.wp_eventuallyEq`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

variable {G' : Type*} [AddCommGroup G'] {ω' : G' →+ ℂ}

/-- The Weierstrass functions of two lattices with the same `G₄` and `G₆` agree near `0`. -/
theorem IsLattice.wp_eventuallyEq (h : IsLattice ω) (h' : IsLattice ω') (h4 : eis ω 4 = eis ω' 4)
    (h6 : eis ω 6 = eis ω' 6) : wp ω =ᶠ[𝓝 0] wp ω' := by
  obtain ⟨k, hk, e⟩ := h.exists_expansion
  obtain ⟨l, hl, e'⟩ := h'.exists_expansion
  rw [← h4, ← h6] at e'
  suffices hkl : ∀ᶠ z in 𝓝 (0 : ℂ), k z - l z = 0 by
    filter_upwards [e, e', hkl] with z h1 h2 h3
    rw [h1, h2, sub_eq_zero.1 h3]
  by_contra hne
  obtain ⟨n, w, hw, hw0, ew⟩ := (hk.sub hl).exists_eventuallyEq_pow_smul_nonzero_iff.2 hne
  simp only [sub_zero, smul_eq_mul, Pi.sub_apply] at ew
  set u : ℂ → ℂ := fun z => 3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * k z with hu'
  set v : ℂ → ℂ := fun z => 3 * eis ω 4 + 5 * eis ω 6 * z ^ 2 + z ^ 3 * l z with hv'
  have hu : AnalyticAt ℂ u 0 := by fun_prop
  have hv : AnalyticAt ℂ v 0 := by fun_prop
  have hP : AnalyticAt ℂ (fun z => z ^ 2 * u z) 0 := by fun_prop
  have hQ : AnalyticAt ℂ (fun z => z ^ 2 * v z) 0 := by fun_prop
  have hd : (fun z => z ^ 2 * u z - z ^ 2 * v z) =ᶠ[𝓝 0] fun z => z ^ (n + 3 + 2) * w z := by
    filter_upwards [ew] with z hz
    simp only [u, v]
    linear_combination z ^ 5 * hz
  -- the second derivative of the difference, in two ways
  have hdd : ∀ᶠ z in 𝓝 (0 : ℂ), deriv (deriv fun z => z ^ 2 * u z) z -
      deriv (deriv fun z => z ^ 2 * v z) z = deriv (deriv fun z => z ^ (n + 3 + 2) * w z) z := by
    have h1 : ∀ᶠ z in 𝓝 (0 : ℂ), deriv (fun z => z ^ (n + 3 + 2) * w z) z =
        deriv (fun z => z ^ 2 * u z) z - deriv (fun z => z ^ 2 * v z) z := by
      filter_upwards [hd.eventually_nhds, hP.eventually_analyticAt, hQ.eventually_analyticAt]
        with z a1 a2 a3
      rw [← Filter.EventuallyEq.deriv_eq a1]
      exact (a2.differentiableAt.hasDerivAt.sub a3.differentiableAt.hasDerivAt).deriv
    filter_upwards [h1.eventually_nhds, hP.eventually_analyticAt, hQ.eventually_analyticAt]
      with z a1 a2 a3
    rw [Filter.EventuallyEq.deriv_eq a1]
    exact ((a2.deriv.differentiableAt.hasDerivAt.sub
      a3.deriv.differentiableAt.hasDerivAt).deriv).symm
  have key : ∀ᶠ z in 𝓝[≠] (0 : ℂ), (((n + 3 : ℕ) : ℂ) + 2) * ((n + 3 : ℕ) + 1) * w z +
      2 * ((n + 3 : ℕ) + 2) * z * deriv w z + z ^ 2 * deriv (deriv w) z =
      w z * (12 + 6 * z ^ 4 * (u z + v z)) := by
    filter_upwards [self_mem_nhdsWithin, deriv_deriv_wp hu e, deriv_deriv_wp hv e',
      h.eventually_off, h'.eventually_off, nhdsWithin_le_nhds e, nhdsWithin_le_nhds e',
      nhdsWithin_le_nhds hdd, nhdsWithin_le_nhds hd,
      nhdsWithin_le_nhds (deriv_deriv_pow_mul hw (n + 3))]
      with z hz a1 a2 a3 a4 a5 a6 a7 a8 a9
    rw [h.deriv_deriv_eq a3, a5] at a1
    rw [h'.deriv_deriv_eq a4, a6, ← h4] at a2
    rw [a9] at a7
    have hz' : z ≠ 0 := hz
    have hpow : z ^ (n + 3) ≠ 0 := pow_ne_zero _ hz'
    refine mul_left_cancel₀ hpow ?_
    rw [← a7]
    have a8' : u z - v z = z ^ (n + 3) * w z := by
      refine mul_left_cancel₀ (pow_ne_zero 2 hz') ?_
      rw [mul_sub, a8]; ring
    have a1' : deriv (deriv fun z => z ^ 2 * u z) z =
        12 * u z + 6 * z ^ 4 * u z ^ 2 - 30 * eis ω 4 := by
      rw [← sub_eq_iff_eq_add'.2 a1]; field_simp; ring
    have a2' : deriv (deriv fun z => z ^ 2 * v z) z =
        12 * v z + 6 * z ^ 4 * v z ^ 2 - 30 * eis ω 4 := by
      rw [← sub_eq_iff_eq_add'.2 a2]; field_simp; ring
    rw [a1', a2']
    linear_combination (12 + 6 * z ^ 4 * (u z + v z)) * a8'
  have d0 := hw.continuousAt
  have d1 := hw.deriv.continuousAt
  have d2 := hw.deriv.deriv.continuousAt
  have c0 := hu.continuousAt
  have c1 := hv.continuousAt
  have l1 : ContinuousAt (fun z => (((n + 3 : ℕ) : ℂ) + 2) * ((n + 3 : ℕ) + 1) * w z +
      2 * ((n + 3 : ℕ) + 2) * z * deriv w z + z ^ 2 * deriv (deriv w) z) 0 := by fun_prop
  have l2 : ContinuousAt (fun z => w z * (12 + 6 * z ^ 4 * (u z + v z))) 0 := by fun_prop
  have h1 := tendsto_nhds_unique ((l1.tendsto.mono_left nhdsWithin_le_nhds).congr' key)
    (l2.tendsto.mono_left nhdsWithin_le_nhds)
  have h2 : (((n + 3 : ℕ) : ℂ) + 2) * ((n + 3 : ℕ) + 1) = 12 := by
    refine mul_right_cancel₀ hw0 ?_
    simp only [mul_zero, zero_mul, add_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      zero_pow] at h1
    rw [h1]; ring
  have h3 : (n + 3 + 2) * (n + 3 + 1) = 12 := by exact_mod_cast h2
  nlinarith

end

end MathlibExt.ModularInvariantOrbits
