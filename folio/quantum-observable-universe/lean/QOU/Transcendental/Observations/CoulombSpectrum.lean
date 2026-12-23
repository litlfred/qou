import QOU.Transcendental.Observations.CoulombGap

/-!
# The Coulomb spectrum, and completeness as a sum over states

`ν = ℓ + 1`, `b = ν β > 0`. For `x` in the form space let `μ` be its resolution over the energies
(`FormResolution.exists_resolution`). Then

* `ae_level`: `μ` is carried by the levels `−(b/(n + ν))²` and by `[0, ∞)`;
* `atom_level`: the weight of a level is `|⟨S_n, x⟩|² / ‖S_n‖²`, with the explicit state `S_n`;
* `atom_nonneg`: no single energy `E ≥ 0` has weight, so that part is a continuum;
* `integral_eq`: `∫ g dμ = ∑ₙ g(E_n) |⟨S_n, x⟩|²/‖S_n‖² + ∫_{[0,∞)} g dμ`.

With `g = 1`, `g = E + c` and `g = (E + k)⁻¹` the left side is the norm, the energy form and the
resolvent of `x`: completeness of the bound states together with the continuum.

Archimedean step: T3 ae_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The scale `b/(n + ν)` of the state `n`. -/
noncomputable def scale (ℓ : ℕ) (β : ℝ) (n : ℕ) : ℝ := ((ℓ : ℝ) + 1) * β / (n + ((ℓ : ℝ) + 1))

/-- The level `−(b/(n + ν))²`. -/
noncomputable def level (ℓ : ℕ) (β : ℝ) (n : ℕ) : ℝ := -(scale ℓ β n) ^ 2

theorem scale_pos (hβ : 0 < β) (n : ℕ) : 0 < scale ℓ β n := by unfold scale; positivity

theorem scale_mul (n : ℕ) : scale ℓ β n * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β :=
  div_mul_cancel₀ _ (by positivity)

theorem scale_le (hβ : 0 < β) (n : ℕ) : scale ℓ β n ≤ β := by
  unfold scale
  rw [div_le_iff₀ (by positivity)]
  have : 0 ≤ (n : ℝ) * β := by positivity
  linarith

theorem level_shift (hκ : κ ≠ 0) (hβ : 0 < β) (n : ℕ) : 0 < level ℓ β n + (β ^ 2 + κ ^ 2) := by
  have h1 := pow_le_pow_left₀ (scale_pos (ℓ := ℓ) hβ n).le (scale_le (ℓ := ℓ) hβ n) 2
  have : 0 < κ ^ 2 := by positivity
  unfold level; linarith

theorem level_injective (hβ : 0 < β) : Function.Injective (level ℓ β) := by
  intro m n h
  have h1 : scale ℓ β m = scale ℓ β n :=
    (sq_eq_sq₀ (scale_pos hβ m).le (scale_pos hβ n).le).1 (neg_injective h)
  have h2 := scale_mul (ℓ := ℓ) (β := β) m
  rw [h1, ← scale_mul (ℓ := ℓ) (β := β) n] at h2
  have h3 := mul_left_cancel₀ (scale_pos hβ n).ne' h2
  exact_mod_cast add_right_cancel h3

/-- The bound state `r^ν e^{−p_n r} lag_n(r)`. -/
noncomputable def state (ℓ : ℕ) {β : ℝ} (hβ : 0 < β) (n : ℕ) : L2 :=
  E (scale_pos (ℓ := ℓ) hβ n) (X ^ (ℓ + 1) * lg ℓ (scale ℓ β n) n)

/-- The weight `|⟨S_n, y⟩|² / ‖S_n‖²` of the bound state `n` in `y`. -/
noncomputable def weight (ℓ : ℕ) {β : ℝ} (hβ : 0 < β) (y : L2) (n : ℕ) : ℝ :=
  ‖⟪state ℓ hβ n, y⟫‖ ^ 2 / ‖state ℓ hβ n‖ ^ 2

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

/-- **The weight of a level.** -/
theorem atom_level (hκ : κ ≠ 0) (hβ : 0 < β) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ)
    (n : ℕ) : μ.real {level ℓ β n} = weight ℓ hβ (toL2 ℓ β κ x) n := by
  have hp := scale_pos (ℓ := ℓ) hβ n
  have hc : level ℓ β n + (β ^ 2 + κ ^ 2) = β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 := by
    unfold level; ring
  have hs0 := level_shift (ℓ := ℓ) hκ hβ n
  have hs : β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 ≠ 0 := by rw [← hc]; exact hs0.ne'
  set S := core ℓ β κ hp (lg ℓ (scale ℓ β n) n) with hS
  set s := β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 with hsd
  have hjS : toL2 ℓ β κ S = state ℓ hβ n := toL2_core hκ hp _
  have he : green (toL2 ℓ β κ) S = s⁻¹ • S := state_eigen hκ hp hs (scale_mul n)
  -- form inner products with `S` are `s` times those in `L²`
  have hin : ∀ w, ⟪S, w⟫ = (s : ℂ) * ⟪state ℓ hβ n, toL2 ℓ β κ w⟫ := by
    intro w
    have h1 := green_inner' (toL2 ℓ β κ) S w
    rw [he, ← Complex.coe_smul, inner_smul_left, Complex.conj_ofReal, hjS] at h1
    rw [← h1, ← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ hs, Complex.ofReal_one, one_mul]
  have hst : ⟪state ℓ hβ n, state ℓ hβ n⟫ ≠ 0 := by
    intro h0
    have h1 : toL2 ℓ β κ S = 0 := by rw [hjS]; exact inner_self_eq_zero.1 h0
    have h2 := lag_inner (ℓ := ℓ) hp n n
    rw [if_pos rfl, ← toL2_core hκ hp, h1, inner_zero_right] at h2
    exact (wgt_pos (ℓ := ℓ) hp n).ne' (Complex.ofReal_eq_zero.1 h2.symm)
  set a : ℂ := ⟪state ℓ hβ n, toL2 ℓ β κ x⟫ / ⟪state ℓ hβ n, state ℓ hβ n⟫ with ha
  have h1 := h.atom (level ℓ β n) hs0 (a • S) (by rw [hc, map_smul, he, smul_comm]) (by
    intro e' he'
    rw [hc] at he'
    obtain ⟨a', rfl⟩ := eigen_eq_smul hκ hp hs (scale_mul n) he'
    rw [inner_smul_left, hin, map_sub, map_smul, hjS, inner_sub_right, inner_smul_right, ha,
      div_mul_cancel₀ _ hst, sub_self, mul_zero, mul_zero])
  have hn : ‖state ℓ hβ n‖ ≠ 0 := by
    intro h0; exact hst (by rw [norm_eq_zero.1 h0, inner_zero_left])
  have hnn : ‖⟪state ℓ hβ n, state ℓ hβ n⟫‖ = ‖state ℓ hβ n‖ ^ 2 := by
    rw [inner_self_eq_norm_sq_to_K, norm_pow]; simp
  rw [h1, map_smul, hjS, norm_smul, ha, norm_div, hnn, weight]
  field_simp

/-- **The continuum**: no single energy `E ≥ 0` has weight. -/
theorem atom_nonneg (hκ : κ ≠ 0) (hβ : 0 < β) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ)
    {E : ℝ} (hE : 0 ≤ E) : μ.real {E} = 0 := by
  have := h.atom E (by positivity) 0 (by simp) fun e' he' => by
    rw [no_level hκ hβ.le hE he', inner_zero_left]
  simpa using this

/-- **Below zero there are only the levels.** -/
theorem ae_level (hκ : κ ≠ 0) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) :
    ∀ᵐ E ∂μ, E ∈ range (level ℓ β) ∨ 0 ≤ E := by
  set N : Set ℝ := {E | E ∉ range (level ℓ β) ∧ E < 0 ∧ 0 < E + (β ^ 2 + κ ^ 2)} with hN
  have key : μ N = 0 := by
    refine measure_null_of_locally_null N fun E hE => ?_
    obtain ⟨h1, h2, h3⟩ := hE
    set q := √(-E) with hq'
    have hq : 0 < q := Real.sqrt_pos.2 (by linarith)
    have hqE : q ^ 2 = -E := Real.sq_sqrt (by linarith)
    have hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β := by
      intro n hn
      refine h1 ⟨n, ?_⟩
      have : scale ℓ β n = q := by unfold scale; rw [← hn, mul_div_cancel_right₀ _ (by positivity)]
      unfold level; rw [this, hqE, neg_neg]
    obtain ⟨ρ, hρ, hb⟩ := defect_bounded_below (κ := κ) hκ hq hn
    have hs : β ^ 2 + κ ^ 2 - q ^ 2 = E + (β ^ 2 + κ ^ 2) := by rw [hqE]; ring
    rw [hs] at hb
    set s := E + (β ^ 2 + κ ^ 2) with hsd
    have hg := h.gap s⁻¹ (s⁻¹ * ρ) fun v => by
      have e : green (toL2 ℓ β κ) v - s⁻¹ • v = -(s⁻¹ • (v - s • green (toL2 ℓ β κ) v)) := by
        rw [smul_sub, smul_smul, inv_mul_cancel₀ h3.ne', one_smul, neg_sub]
      rw [e, norm_neg, norm_smul, Real.norm_of_nonneg (inv_pos.2 h3).le, mul_assoc]
      exact mul_le_mul_of_nonneg_left (hb v) (inv_pos.2 h3).le
    refine ⟨{E' | |(E' + (β ^ 2 + κ ^ 2))⁻¹ - s⁻¹| < s⁻¹ * ρ}, mem_nhdsWithin_of_mem_nhds ?_, ?_⟩
    · have ha : ContinuousAt (fun E' : ℝ => E' + (β ^ 2 + κ ^ 2)) E := by fun_prop
      have hc : ContinuousAt (fun E' : ℝ => |(E' + (β ^ 2 + κ ^ 2))⁻¹ - s⁻¹|) E :=
        ((ha.inv₀ h3.ne').sub continuousAt_const).abs
      refine hc.eventually_lt continuousAt_const ?_
      rw [← hsd, sub_self, abs_zero]
      exact mul_pos (inv_pos.2 h3) hρ
    · rw [ae_iff] at hg
      simpa only [not_le] using hg
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 key, h.pos] with E h1 h2
  by_contra hc
  push_neg at hc
  exact h1 ⟨hc.1, hc.2, h2⟩

/-- **Completeness.** Every integral over the energies is the sum over the bound states plus the
integral over the continuum. -/
theorem hasSum_level (hκ : κ ≠ 0) (hβ : 0 < β)
    (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) {g : ℝ → ℝ} (hg : Integrable g μ) :
    HasSum (fun n => weight ℓ hβ (toL2 ℓ β κ x) n * g (level ℓ β n))
      (∫ E, g E ∂μ - ∫ E in Ici 0, g E ∂μ) := by
  haveI := h.finite
  have hneg : ∀ n, level ℓ β n < 0 := fun n => neg_neg_of_pos (pow_pos (scale_pos hβ n) 2)
  have h1 : ∫ E, g E ∂μ - ∫ E in Ici 0, g E ∂μ = ∫ E in ⋃ n, {level ℓ β n}, g E ∂μ := by
    rw [← integral_add_compl (measurableSet_Ici (a := (0 : ℝ))) hg, add_sub_cancel_left]
    refine setIntegral_congr_set ?_
    filter_upwards [ae_level hκ h] with E hE
    refine propext ?_
    constructor
    · intro h2
      obtain ⟨n, rfl⟩ := hE.resolve_right h2
      exact mem_iUnion.2 ⟨n, rfl⟩
    · intro h2
      obtain ⟨n, hn⟩ := mem_iUnion.1 h2
      rw [mem_singleton_iff.1 hn]
      exact not_le.2 (hneg n)
  rw [h1]
  have h2 := hasSum_integral_iUnion (μ := μ) (f := g) (s := fun n => {level ℓ β n})
    (fun n => measurableSet_singleton _) (fun m n hmn => by
      simpa using fun h => hmn (level_injective hβ h)) hg.integrableOn
  refine h2.congr_fun ?_
  intro n
  rw [integral_singleton, atom_level hκ hβ h, smul_eq_mul]

theorem integral_eq (hκ : κ ≠ 0) (hβ : 0 < β)
    (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ) {g : ℝ → ℝ} (hg : Integrable g μ) :
    ∫ E, g E ∂μ = ∑' n, weight ℓ hβ (toL2 ℓ β κ x) n * g (level ℓ β n)
      + ∫ E in Ici 0, g E ∂μ := by
  rw [(hasSum_level hκ hβ h hg).tsum_eq, sub_add_cancel]

end QOU.Transcendental.Observations.CoulombSpectrum
