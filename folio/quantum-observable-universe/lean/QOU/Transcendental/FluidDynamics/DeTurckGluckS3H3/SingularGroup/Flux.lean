import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SingularGroup.Flow

/-!
# The divergence theorem on a group for fields with a singularity at the identity

`F a` are functions on `G`, singular at `1`, and `F' a` is the derivative of `F a` along the flow of `g a`. If the flux of `F` through small
spheres about `1`, measured by the functions `χ n` that cut out `1`, tends to `v₀`, then `∫ ∑ a, F' a = - v₀` (`integral_sum_flow`).

Archimedean step: T2 limit of the integrals with a cutoff

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §§5–7.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology

namespace QOU.FluidDynamics.SingularGroup

/-- A function that is continuous off `1` becomes continuous after multiplication with a function that vanishes near `1`. -/
lemma continuous_cut {G : Type*} [One G] [TopologicalSpace G] [T2Space G] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {a : G → ℝ} {f : G → E} (ha : Continuous a) (h0 : ∀ᶠ x in 𝓝 (1 : G), a x = 0) (hf : ContinuousOn f {1}ᶜ) :
    Continuous fun x => a x • f x := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x = 1
  · subst hx
    exact (continuousAt_const (y := (0 : E))).congr (h0.mono fun y hy => by simp [hy])
  · exact ha.continuousAt.smul (hf.continuousAt (isOpen_compl_singleton.mem_nhds hx))

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G] [LocallyCompactSpace G]
variable {ι : Type*} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Functions `χ n` that vanish near `1` and tend to `1` elsewhere. Their derivatives are `ρ n * c' a`, and `ρ n * w` is an approximate
unit at `1`. -/
structure Cut (g : ι → ℝ → G) (μ : Measure G) (c' : ι → G → ℝ) (w : G → ℝ) (χ ρ : ℕ → G → ℝ) : Prop where
  flow : ∀ n, HasFlow g (χ n) fun a x => ρ n x * c' a x
  zero : ∀ n, ∀ᶠ x in 𝓝 (1 : G), χ n x = 0
  zero' : ∀ n, ∀ᶠ x in 𝓝 (1 : G), ρ n x = 0
  bound : ∀ n x, |χ n x| ≤ 1
  one : ∀ x, x ≠ 1 → ∀ᶠ n in atTop, χ n x = 1
  nonneg : ∀ n x, 0 ≤ ρ n x * w x
  int : ∀ n, Integrable (fun x => ρ n x * w x) μ
  lim : Tendsto (fun n => ∫ x, ρ n x * w x ∂μ) atTop (𝓝 1)
  shrink : ∀ U ∈ 𝓝 (1 : G), ∀ᶠ n in atTop, ∀ x ∉ U, ρ n x = 0
  crit : ∀ a x, w x = 0 → c' a x = 0

variable {g : ι → ℝ → G} {μ : Measure G} {c' : ι → G → ℝ} {w : G → ℝ} {χ ρ : ℕ → G → ℝ} {F F' : ι → G → E}

/-- The product of a cutoff function and a function that is singular at `1`. -/
lemma hasFlow_cut (hg : Flows g) (a : ι) {χ₁ ρ₁ : G → ℝ} (hχ : HasFlow g χ₁ fun a x => ρ₁ x * c' a x)
    (h0 : ∀ᶠ x in 𝓝 (1 : G), χ₁ x = 0) (h0' : ∀ᶠ x in 𝓝 (1 : G), ρ₁ x = 0) {F₁ F₁' : G → E} (hF : ContinuousOn F₁ {1}ᶜ)
    (hF' : ContinuousOn F₁' {1}ᶜ) (hd : ∀ x, x ≠ 1 → HasDerivAt (fun s => F₁ (g a s * x)) (F₁' x) 0) :
    HasFlow (fun _ : Unit => g a) (fun x => χ₁ x • F₁ x) fun _ x => χ₁ x • F₁' x + (ρ₁ x * c' a x) • F₁ x := by
  refine ⟨continuous_cut hχ.cont h0 hF, fun _ => (continuous_cut hχ.cont h0 hF').add
    (continuous_cut (hχ.cont' a) (h0'.mono fun x hx => by rw [hx, zero_mul]) hF), fun _ x => ?_⟩
  by_cases hx : x = 1
  · subst hx
    have ht : Tendsto (fun s => g a s * 1) (𝓝 0) (𝓝 (1 : G)) := by
      have := ((hg.cont a).mul (continuous_const (y := (1 : G)))).tendsto 0
      simpa [hg.zero] using this
    rw [h0.self_of_nhds, h0'.self_of_nhds, zero_smul, zero_mul, zero_smul, add_zero]
    exact (hasDerivAt_const (0 : ℝ) (0 : E)).congr_of_eventuallyEq
      ((ht.eventually h0).mono fun s hs => by simp only [hs, zero_smul])
  · have := (hχ.deriv a x).smul (hd x hx)
    simpa only [hg.zero, one_mul] using this

theorem integral_sum_flow [Fintype ι] [μ.IsMulLeftInvariant] [IsFiniteMeasureOnCompacts μ] (hg : Flows g) (hχ : Cut g μ c' w χ ρ)
    (h1 : μ {1} = 0) (hF : ∀ a, ContinuousOn (F a) {1}ᶜ) (hF' : ∀ a, ContinuousOn (F' a) {1}ᶜ)
    (hd : ∀ a x, x ≠ 1 → HasDerivAt (fun s => F a (g a s * x)) (F' a x) 0) (hs : ∀ a, HasCompactSupport (F a))
    (hi : Integrable (fun x => ∑ a, F' a x) μ) {v₀ : E}
    (hv : Tendsto (fun x => (w x)⁻¹ • ∑ a, c' a x • F a x) (𝓝[≠] 1) (𝓝 v₀)) : ∫ x, ∑ a, F' a x ∂μ = -v₀ := by
  -- the products with the cutoffs
  have hc' : ∀ n a, Continuous fun x => (ρ n x * c' a x) • F a x := fun n a =>
    continuous_cut ((hχ.flow n).cont' a) ((hχ.zero' n).mono fun x hx => by rw [hx, zero_mul]) (hF a)
  have hcF : ∀ n a, Continuous fun x => χ n x • F' a x := fun n a =>
    continuous_cut (hχ.flow n).cont (hχ.zero n) (hF' a)
  have hcs : ∀ n a, HasCompactSupport fun x => χ n x • F a x := fun n a => (hs a).smul_left
  have hfl : ∀ n a, HasFlow (fun _ : Unit => g a) (fun x => χ n x • F a x)
      fun _ x => χ n x • F' a x + (ρ n x * c' a x) • F a x := fun n a =>
    hasFlow_cut hg a (hχ.flow n) (hχ.zero n) (hχ.zero' n) (hF a) (hF' a) (hd a)
  have hu : ∀ a, Flows fun _ : Unit => g a := fun a => ⟨fun _ => hg.add a, fun _ => hg.cont a⟩
  have hsF' : ∀ n a, HasCompactSupport fun x => χ n x • F' a x + (ρ n x * c' a x) • F a x := fun n a =>
    (hfl n a).hasCompactSupport (hu a) (hcs n a) ()
  have hs2 : ∀ n a, HasCompactSupport fun x => (ρ n x * c' a x) • F a x := fun n a => (hs a).smul_left
  have hs1 : ∀ n a, HasCompactSupport fun x => χ n x • F' a x := fun n a => by
    have := (hsF' n a).add (hs2 n a).neg
    refine this.mono' (subset_closure.trans' fun x hx => ?_)
    simpa using hx
  have hI1 : ∀ n a, Integrable (fun x => χ n x • F' a x) μ := fun n a => (hcF n a).integrable_of_hasCompactSupport (hs1 n a)
  have hI2 : ∀ n a, Integrable (fun x => (ρ n x * c' a x) • F a x) μ := fun n a =>
    (hc' n a).integrable_of_hasCompactSupport (hs2 n a)
  have e : ∀ n, ∫ x, χ n x • ∑ a, F' a x ∂μ = -∫ x, ∑ a, (ρ n x * c' a x) • F a x ∂μ := fun n => by
    simp only [Finset.smul_sum]
    rw [integral_finset_sum _ fun a _ => hI1 n a, integral_finset_sum _ fun a _ => hI2 n a, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun a _ => ?_
    have := integral_flow (μ := μ) (hu a) (hfl n a) (hcs n a) ()
    rw [integral_add (hI1 n a) (hI2 n a)] at this
    exact eq_neg_of_add_eq_zero_left this
  -- the first limit
  have hne : ∀ᵐ x ∂μ, x ≠ 1 := by simpa [ae_iff] using h1
  have L1 : Tendsto (fun n => ∫ x, χ n x • ∑ a, F' a x ∂μ) atTop (𝓝 (∫ x, ∑ a, F' a x ∂μ)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => ‖∑ a, F' a x‖)
      (fun n => (hχ.flow n).cont.aestronglyMeasurable.smul hi.1) hi.norm (fun n => Eventually.of_forall fun x => ?_)
      (hne.mono fun x hx => ?_)
    · rw [norm_smul, Real.norm_eq_abs]
      exact mul_le_of_le_one_left (norm_nonneg _) (hχ.bound n x)
    · exact tendsto_const_nhds.congr' ((hχ.one x hx).mono fun n hn => by simp only [hn, one_smul])
  -- the second limit
  set v : G → E := fun x => (w x)⁻¹ • ∑ a, c' a x • F a x with hvd
  have ev : ∀ n x, ∑ a, (ρ n x * c' a x) • F a x = (ρ n x * w x) • v x := fun n x => by
    by_cases hw : w x = 0
    · simp [hw, hχ.crit _ x hw]
    · rw [hvd]; simp only [smul_smul, Finset.smul_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      congr 1; field_simp
  have hI3 : ∀ n, Integrable (fun x => (ρ n x * w x) • v x) μ := fun n => by
    simp only [← ev]; exact integrable_finset_sum _ fun a _ => hI2 n a
  have L2 : Tendsto (fun n => ∫ x, (ρ n x * w x) • v x ∂μ) atTop (𝓝 v₀) := by
    have e2 : ∀ n, ∫ x, (ρ n x * w x) • v x ∂μ =
        (∫ x, (ρ n x * w x) • (v x - v₀) ∂μ) + (∫ x, ρ n x * w x ∂μ) • v₀ := fun n => by
      simp only [smul_sub]
      rw [integral_sub (hI3 n) ((hχ.int n).smul_const v₀), integral_smul_const, sub_add_cancel]
    simp only [e2]
    have L3 : Tendsto (fun n => ∫ x, (ρ n x * w x) • (v x - v₀) ∂μ) atTop (𝓝 0) := by
      refine Metric.tendsto_nhds.2 fun ε hε => ?_
      have hU : ∀ᶠ x in 𝓝 (1 : G), x ≠ 1 → ‖v x - v₀‖ ≤ ε / 4 := by
        have := (Metric.tendsto_nhds.1 hv) (ε / 4) (by positivity)
        rw [eventually_nhdsWithin_iff] at this
        exact this.mono fun x hx hx1 => by rw [← dist_eq_norm]; exact (hx hx1).le
      filter_upwards [hχ.shrink _ hU, (Metric.tendsto_nhds.1 hχ.lim) 1 one_pos] with n hn hn'
      rw [dist_zero_right]
      have h2 : ∫ x, ρ n x * w x ∂μ ≤ 2 := by
        rw [Real.dist_eq, abs_lt] at hn'; linarith [hn'.2]
      calc ‖∫ x, (ρ n x * w x) • (v x - v₀) ∂μ‖ ≤ ∫ x, (ρ n x * w x) * (ε / 4) ∂μ := by
            refine norm_integral_le_of_norm_le ((hχ.int n).mul_const _) (Eventually.of_forall fun x => ?_)
            rw [norm_smul, Real.norm_of_nonneg (hχ.nonneg n x)]
            by_cases hx1 : x = 1
            · subst hx1; rw [(hχ.zero' n).self_of_nhds]; simp
            by_cases hx : x ∈ {x | x ≠ 1 → ‖v x - v₀‖ ≤ ε / 4}
            · exact mul_le_mul_of_nonneg_left (hx hx1) (hχ.nonneg n x)
            · rw [hn x hx]; simp
        _ = (∫ x, ρ n x * w x ∂μ) * (ε / 4) := integral_mul_const _ _
        _ ≤ 2 * (ε / 4) := by gcongr
        _ < ε := by linarith
    simpa using L3.add (hχ.lim.smul_const v₀)
  simp only [ev] at e
  exact tendsto_nhds_unique L1 (by simpa only [e] using L2.neg)

end QOU.FluidDynamics.SingularGroup
