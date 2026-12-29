import QOU.Transcendental.BraidsAndKnots.KZComplex.EqOnMulOfIsUnit
import QOU.Core.KZHalfMonodromy
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# `KZHalfMonodromy`, step 1 of 11: `eventuallyEq_of_gauge`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `eventuallyEq_of_gauge`
-/

set_option autoImplicit false



namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem eventuallyEq_of_gauge {A : R}
    (hinj : ∀ k : ℕ, 0 < k → Function.Injective (indicial A k))
    {M K H : ℂ → R} (hK : AnalyticAt ℂ K 0) (hH : AnalyticAt ℂ H 0)
    (hM : ContinuousAt M 0) (hM0 : M 0 = A)
    (hKe : ∀ᶠ z in 𝓝 0, z • deriv K z + K z * A = M z * K z)
    (hHe : ∀ᶠ z in 𝓝 0, z • deriv H z + H z * A = M z * H z)
    (h0 : K 0 = H 0) : K =ᶠ[𝓝 0] H := by
  set W : ℂ → R := fun z => K z - H z with hWdef
  have hW : AnalyticAt ℂ W 0 := hK.sub hH
  by_contra hne
  have hne' : ¬ (∀ᶠ z in 𝓝 (0:ℂ), W z = 0) := by
    intro h; apply hne; filter_upwards [h] with z hz; exact sub_eq_zero.mp hz
  obtain ⟨n, g, hg, hg0, hWg⟩ := hW.exists_eventuallyEq_pow_smul_nonzero_iff.mpr hne'
  have hW0 : W 0 = 0 := by simp [hWdef, h0]
  -- n ≥ 1
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := by
    rcases n with _ | m
    · exact absurd (by simpa [hW0] using hWg.self_of_nhds) (Ne.symm hg0)
    · exact ⟨m, rfl⟩
  -- W satisfies the gauge equation near 0
  have hWe : ∀ᶠ z in 𝓝 (0:ℂ), z • deriv W z + W z * A = M z * W z := by
    filter_upwards [hKe, hHe, hK.eventually_analyticAt, hH.eventually_analyticAt]
      with z h1 h2 h3 h4
    have : deriv W z = deriv K z - deriv H z :=
      deriv_sub h3.differentiableAt h4.differentiableAt
    rw [this]
    show z • (deriv K z - deriv H z) + (K z - H z) * A = M z * (K z - H z)
    rw [smul_sub, sub_mul, mul_sub, ← h1, ← h2]; abel
  -- derivative of W through the factorisation
  have hdW : ∀ᶠ z in 𝓝 (0:ℂ),
      deriv W z = z ^ (m + 1) • deriv g z + (((m + 1 : ℕ) : ℂ) * z ^ m) • g z := by
    have hev : ∀ᶠ z in 𝓝 (0:ℂ), W =ᶠ[𝓝 z] fun y => (y - 0) ^ (m + 1) • g y :=
      hWg.eventually_nhds
    filter_upwards [hev, hg.eventually_analyticAt] with z hz hgz
    rw [hz.deriv_eq]
    have := ((hasDerivAt_pow (m + 1) z).smul hgz.differentiableAt.hasDerivAt)
    simp only [sub_zero]
    convert this.deriv using 2
    all_goals try (funext y; simp; done)
    all_goals try rw [Nat.add_sub_cancel]
  -- the reduced equation, off 0
  set E : ℂ → R := fun z =>
    ((m + 1 : ℕ) : ℂ) • g z + z • deriv g z + g z * A - M z * g z with hEdef
  have hE : ∀ᶠ z in 𝓝[≠] (0:ℂ), E z = 0 := by
    have h := (hWe.and (hdW.and hWg))
    filter_upwards [nhdsWithin_le_nhds h, self_mem_nhdsWithin] with z ⟨he, hd, hwg⟩ hz
    have hz' : z ≠ 0 := hz
    rw [hd, hwg] at he
    simp only [sub_zero] at he
    have key : z ^ (m + 1) • E z = 0 := by
      have e2 := sub_eq_zero.mpr he
      rw [← e2]
      simp only [hEdef, smul_sub, smul_add, smul_smul, smul_mul_assoc, mul_smul_comm]
      rw [show z ^ (m + 1) * ((m + 1 : ℕ) : ℂ) = z * (((m + 1 : ℕ) : ℂ) * z ^ m) by ring,
        show z ^ (m + 1) * z = z * z ^ (m + 1) by ring]
      abel
    exact (eq_zero_or_eq_zero_of_smul_eq_zero key).resolve_left (pow_ne_zero _ hz')
  have hEc : ContinuousAt E 0 := by
    have hg' : ContinuousAt (deriv g) 0 := hg.deriv.continuousAt
    exact ((continuousAt_const.smul hg.continuousAt).add
      (continuousAt_id.smul hg')).add (hg.continuousAt.mul continuousAt_const) |>.sub
      (hM.mul hg.continuousAt)
  have hE0 : E 0 = 0 := by
    have t1 : Tendsto E (𝓝[≠] (0:ℂ)) (𝓝 (E 0)) := hEc.tendsto.mono_left nhdsWithin_le_nhds
    have t2 : Tendsto E (𝓝[≠] (0:ℂ)) (𝓝 0) := tendsto_const_nhds.congr' (hE.mono fun _ h => h.symm)
    exact tendsto_nhds_unique t1 t2
  apply hg0
  apply hinj (m + 1) (Nat.succ_pos m)
  rw [show indicial A (m + 1) 0 = 0 by simp [indicial, ad]]
  rw [← hE0]
  simp only [hEdef, indicial, ad, hM0, zero_smul]
  rw [Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
  abel

end QOU.KZ.KZHalfMonodromy
