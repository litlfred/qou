import QOU.Transcendental.MassTheory.DilogPartBAEFinal
import QOU.Transcendental.MassTheory.DilogPartBAEFinal.AeBdryTendstoZero
import QOU.Transcendental.MassTheory.DilogPartBJointAssembly

/-!
# `DilogPartBAECapstone`, step 1 of 5: `tendsto_wp1_sum_of_bdry_tendsto_zero`

Split from `QOU.Transcendental.MassTheory.DilogPartBAECapstone` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBAECapstone.lean`.

Archimedean step: T2 tendsto_wp1_sum_of_bdry_tendsto_zero
-/

set_option autoImplicit false
namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Boundary-Driven W-P1 Riemann Convergence (Generalizing `tendsto_wp1_sum_of_no_resonance`):**
Along any filter `l` with `1 < q_i` eventually, `q_i → 1`, `x · q_i^{n_i} → 1⁻`, and vanishing
branch-point boundary term `(q_i - 1)(-log(1 - x q_i^{n_i})) → 0`, the positive-factor W-P1 sum
`(q_i - 1) ∑_{k < n_i} log(1 - x q_i^k)` converges to `Li₂(x) - π² / 6`. -/
theorem tendsto_wp1_sum_of_bdry_tendsto_zero
    {ι : Type*} {l : Filter ι} {x : ℝ} {q : ι → ℝ} {n : ι → ℕ}
    (hx0 : 0 < x)
    (hq1 : ∀ᶠ i in l, 1 < q i)
    (hbdry : Tendsto (fun i => (q i - 1) * (-Real.log (1 - x * q i ^ n i))) l (𝓝 0))
    (hxqn : Tendsto (fun i => x * q i ^ n i) l (𝓝[<] (1 : ℝ)))
    (hq : Tendsto q l (𝓝 (1 : ℝ))) :
    Tendsto (fun i => (q i - 1) * ∑ k ∈ Finset.range (n i), Real.log (1 - x * q i ^ k)) l
      (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
  set b : ι → ℝ := fun i => x * q i ^ n i with hb_def
  have hb1 : ∀ᶠ i in l, b i < 1 := hxqn self_mem_nhdsWithin
  have hq0 : ∀ᶠ i in l, 0 < q i := hq1.mono fun i hi => lt_trans one_pos hi
  set S : ι → ℝ := fun i =>
    ∑ k ∈ Finset.range (n i),
      (-Real.log (1 - x * q i ^ k) / q i ^ k) * (q i ^ (k + 1) - q i ^ k) with hS_def
  set I : ι → ℝ := fun i => ∫ u in (1 : ℝ)..q i ^ n i, -Real.log (1 - x * u) / u with hI_def
  have hI_eq : ∀ᶠ i in l, I i = LiTwo (b i) - LiTwo x := by
    filter_upwards [hq1, hb1] with i hqi hbi
    have h1c : (1 : ℝ) ≤ q i ^ n i := one_le_pow₀ hqi.le
    simpa [hI_def, hb_def] using integral_one_to_c_eq_LiTwo_sub hx0 h1c hbi
  have hI_tendsto : Tendsto I l (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    have hLi : Tendsto (fun i => LiTwo (b i)) l (𝓝 (Real.pi ^ 2 / 6)) :=
      tendsto_LiTwo_nhdsWithin_lt_one.comp hxqn
    exact (hLi.sub_const (LiTwo x)).congr' (hI_eq.mono fun i hi => hi.symm)
  set Ub : ι → ℝ := fun i =>
    q i ^ n i * (q i - 1) *
      ((-Real.log (1 - x * q i ^ n i) / q i ^ n i) - (-Real.log (1 - x * 1) / 1)) with hUb_def
  have hErr : ∀ᶠ i in l, 0 ≤ I i - S i ∧ I i - S i ≤ Ub i := by
    filter_upwards [hq1, hb1] with i hqi hbi
    simpa [hI_def, hS_def, hUb_def] using riemann_error_bound_up hx0 hqi (n i) hbi
  have hqn_tendsto : Tendsto (fun i => q i ^ n i) l (𝓝 x⁻¹) := by
    have hbnh : Tendsto b l (𝓝 (1 : ℝ)) := hxqn.mono_right nhdsWithin_le_nhds
    have hmul := hbnh.const_mul x⁻¹
    have heq : ∀ᶠ i in l, x⁻¹ * b i = q i ^ n i := by
      filter_upwards with i; rw [hb_def]; field_simp
    refine (hmul.congr' heq).mono_right (le_of_eq ?_)
    rw [mul_one]
  have hTermB :
      Tendsto (fun i => q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1)) l (𝓝 0) := by
    have hqm1 : Tendsto (fun i => q i - 1) l (𝓝 0) := by simpa using hq.sub_const 1
    have hprod : Tendsto (fun i => q i ^ n i * (q i - 1)) l (𝓝 0) := by
      simpa using hqn_tendsto.mul hqm1
    simpa using hprod.mul_const (-Real.log (1 - x * 1) / 1)
  have hUb_tendsto : Tendsto Ub l (𝓝 0) := by
    have hcong : ∀ᶠ i in l, Ub i =
        (q i - 1) * (-Real.log (1 - b i)) -
          q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1) := by
      filter_upwards [hq0] with i hqi
      have hpow : q i ^ n i ≠ 0 := ne_of_gt (pow_pos hqi _)
      rw [hUb_def, hb_def]; field_simp
    have hdiff : Tendsto
        (fun i => (q i - 1) * (-Real.log (1 - b i)) -
          q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1)) l (𝓝 (0 - 0)) :=
      hbdry.sub hTermB
    rw [sub_zero] at hdiff
    exact hdiff.congr' (hcong.mono fun i hi => hi.symm)
  have hE_tendsto : Tendsto (fun i => I i - S i) l (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hUb_tendsto
      (hErr.mono fun i hi => hi.1) (hErr.mono fun i hi => hi.2)
  have hS_tendsto : Tendsto S l (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    have hsub : Tendsto (fun i => I i - (I i - S i)) l (𝓝 ((Real.pi ^ 2 / 6 - LiTwo x) - 0)) :=
      hI_tendsto.sub hE_tendsto
    simpa using hsub
  have hWP1_eq : ∀ᶠ i in l,
      (q i - 1) * ∑ k ∈ Finset.range (n i), Real.log (1 - x * q i ^ k) = -S i := by
    filter_upwards [hq0] with i hqi
    have hp := partialSum_up_eq (x := x) (q := q i) hqi (n i)
    rw [hS_def]
    simp only at hp ⊢
    rw [hp]; ring
  have hneg : Tendsto (fun i => -S i) l (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
    simpa [neg_sub] using hS_tendsto.neg
  exact hneg.congr' (hWP1_eq.mono fun i hi => hi.symm)

end QOU.Archimedean
