import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.DerivDerivPowMul

/-!
# A linear differential equation of second order with zero initial values

If `d'' = s d` near `0` with `d` analytic, `s` continuous at `0` and `d(0) = d'(0) = 0`, then `d = 0`
near `0`. Otherwise `d` has a zero of finite order `n ≥ 2` at `0`; then `d''` has a zero of order
`n - 2`, and `s d` one of order at least `n`.

Archimedean step: T2 `eventually_eq_zero_of_deriv_deriv`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

theorem eventually_eq_zero_of_deriv_deriv {d s : ℂ → ℂ} (hda : AnalyticAt ℂ d 0)
    (hs : ContinuousAt s 0) (d0 : d 0 = 0) (d1 : deriv d 0 = 0)
    (hdd : ∀ᶠ z in 𝓝 (0 : ℂ), deriv (deriv d) z = s z * d z) : ∀ᶠ z in 𝓝 (0 : ℂ), d z = 0 := by
  by_contra hne
  obtain ⟨n, w, hw, hw0, e⟩ := hda.exists_eventuallyEq_pow_smul_nonzero_iff.2 hne
  simp only [sub_zero, smul_eq_mul] at e
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := by
    rcases n with - | - | m
    · exact absurd (by simpa [d0] using e.self_of_nhds.symm) hw0
    · refine absurd ?_ hw0
      have h2 : deriv d 0 = _ := Filter.EventuallyEq.deriv_eq e
      have h3 : HasDerivAt (fun z : ℂ => z ^ (0 + 1) * w z) (w 0) 0 := by
        have := (hasDerivAt_id (0 : ℂ)).fun_mul hw.differentiableAt.hasDerivAt
        simpa using this
      rw [d1, h3.deriv] at h2
      exact h2.symm
    · exact ⟨m, rfl⟩
  have key : ∀ᶠ z in 𝓝[≠] (0 : ℂ), ((m : ℂ) + 2) * (m + 1) * w z +
      2 * (m + 2) * z * deriv w z + z ^ 2 * deriv (deriv w) z = s z * (z ^ 2 * w z) := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hdd, nhdsWithin_le_nhds e,
      nhdsWithin_le_nhds (deriv_deriv_pow_mul hw m), nhdsWithin_le_nhds e.eventually_nhds]
      with z hz a1 a2 a3 a4
    have a5 : ∀ᶠ v in 𝓝 z, deriv d v = deriv (fun z => z ^ (m + 2) * w z) v := by
      filter_upwards [Filter.Eventually.eventually_nhds a4] with v hv using
        Filter.EventuallyEq.deriv_eq hv
    rw [Filter.EventuallyEq.deriv_eq a5, a3, a2] at a1
    refine mul_left_cancel₀ (pow_ne_zero m (show z ≠ 0 from hz)) ?_
    rw [a1]; ring
  have c0 := hw.continuousAt
  have c1 := hw.deriv.continuousAt
  have c2 := hw.deriv.deriv.continuousAt
  have l1 : ContinuousAt (fun z => ((m : ℂ) + 2) * (m + 1) * w z + 2 * (m + 2) * z * deriv w z +
      z ^ 2 * deriv (deriv w) z) 0 := by fun_prop
  have l2 : ContinuousAt (fun z => s z * (z ^ 2 * w z)) 0 := by fun_prop
  have h2 := tendsto_nhds_unique ((l1.tendsto.mono_left nhdsWithin_le_nhds).congr' key)
    (l2.tendsto.mono_left nhdsWithin_le_nhds)
  have h3 : ((m : ℂ) + 2) * (m + 1) * w 0 = 0 := by simpa using h2
  rcases mul_eq_zero.1 h3 with h4 | h4
  · exact absurd h4 (by exact_mod_cast (Nat.mul_pos (Nat.succ_pos (m + 1)) (Nat.succ_pos m)).ne')
  · exact hw0 h4

end MathlibExt.ModularInvariantOrbits
