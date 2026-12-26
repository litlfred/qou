import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBump
import QOU.Transcendental.HyperbolicVolume.Neumann.UnfoldSum
import QOU.Transcendental.HyperbolicVolume.Neumann.SeparatedBalls
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# The divergence theorem on `ℍ³/Γ` for a field with poles along closed curves

Let the 2-form of `W` be invariant under `Γ` and smooth outside the closed curves `c j`. Let `ρ j x` be the limit of its flux through a small
circle around `c j x`. Then the integral of `div W` over a fundamental domain is the sum of the integrals of `-ρ j` over the curves.

Archimedean step: T3 setIntegral_div_of_poles
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology Function
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- A good ball at a point of `ℍ³`, for the partition of unity. -/
theorem exists_good_ball {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {ι : Type*} {c : ι → ℝ → Fin 3 → ℝ} (hcU : ∀ j x, c j x ∈ upperHalfSpace)
    {Λ : Set (Fin 3 → ℝ)} (hΛ : ∀ p, p ∈ Λ ↔ ∃ j x, ∃ γ : Γ, p = γ • c j x) (hΛo : IsOpen (upperHalfSpace \ Λ))
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {ρ : ι → ℝ → ℂ} (hP : ∀ j x, Nonempty (PoleChart W Λ (c j) (ρ j) x)) {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) :
    ∃ (q : Fin 3 → ℝ) (r : ℝ), 0 < r ∧ (∃ γ : Γ, γ • p = q) ∧ ball q r ⊆ upperHalfSpace ∧ (∀ γ : Γ, ∀ x ∈ ball q r, γ • x ∈ ball q r → γ = 1) ∧
      (ball q r ∩ Λ = ∅ ∨ ∃ j x₀, ∃ P : PoleChart W Λ (c j) (ρ j) x₀, ball q r ⊆ P.Ψ.target ∧
        ∀ x, ![x, 0, 0] ∈ P.Ψ.source ∩ P.Ψ ⁻¹' ball q r → |x - x₀| < 1 / 4) := by
  have hsep : ∀ q ∈ upperHalfSpace, ∀ᶠ r in 𝓝[>] (0 : ℝ), ball q r ⊆ upperHalfSpace ∧ ∀ γ : Γ, ∀ x ∈ ball q r, γ • x ∈ ball q r → γ = 1 := fun q hq => by
    obtain ⟨R, hR, hRe, hs⟩ := exists_separated h hfree (finite_singleton q) (singleton_subset_iff.2 hq)
    have hqR : q ∈ R := by
      obtain ⟨γ, hγ⟩ := hRe q rfl
      rwa [show γ • q = q from hR hγ] at hγ
    obtain ⟨ε, h0, hε⟩ := Metric.isOpen_iff.1 isOpen_upperHalfSpace q hq
    filter_upwards [hs, Ioo_mem_nhdsGT h0] with r h1 h2
    exact ⟨(ball_subset_ball h2.2.le).trans hε, fun γ x hx hx' => (h1 q hqR q hqR γ x hx hx').2⟩
  by_cases hpΛ : p ∈ Λ
  · obtain ⟨j, x, γ, rfl⟩ := (hΛ p).1 hpΛ
    obtain ⟨P⟩ := hP j x
    have h1 : c j x ∈ P.Ψ.target := by rw [← P.curve x P.mem]; exact P.Ψ.map_source P.mem
    have h2 : P.Ψ.symm (c j x) = ![x, 0, 0] := by rw [← P.curve x P.mem]; exact P.Ψ.left_inv P.mem
    have h3 : {q | q ∈ P.Ψ.target ∧ |P.Ψ.symm q 0 - x| < 1 / 4} ∈ 𝓝 (c j x) := by
      have h4 : ContinuousAt (fun q => |P.Ψ.symm q 0 - x|) (c j x) :=
        ((((continuous_apply 0).continuousAt.comp (P.Ψ.continuousAt_symm h1))).sub continuousAt_const).abs
      filter_upwards [P.Ψ.open_target.mem_nhds h1, h4.eventually_lt_const (show |P.Ψ.symm (c j x) 0 - x| < 1 / 4 by rw [h2]; simp)] with q a b
        using ⟨a, b⟩
    obtain ⟨ε, h0, hε⟩ := Metric.mem_nhds_iff.1 h3
    obtain ⟨r, ⟨h5, h6⟩, h7⟩ := ((hsep _ (hcU j x)).and (Ioo_mem_nhdsGT h0)).exists
    refine ⟨c j x, r, h7.1, ⟨γ⁻¹, inv_smul_smul γ _⟩, h5, h6, .inr ⟨j, x, P, fun q hq => (hε (ball_subset_ball h7.2.le hq)).1, fun y hy => ?_⟩⟩
    have h8 := (hε (ball_subset_ball h7.2.le hy.2)).2
    rw [P.Ψ.left_inv hy.1] at h8
    simpa using h8
  · obtain ⟨ε, h0, hε⟩ := Metric.isOpen_iff.1 hΛo p ⟨hp, hpΛ⟩
    obtain ⟨r, ⟨h5, h6⟩, h7⟩ := ((hsep p hp).and (Ioo_mem_nhdsGT h0)).exists
    exact ⟨p, r, h7.1, ⟨1, one_smul _ p⟩, h5, h6, .inl (eq_empty_of_forall_notMem fun q hq => (hε (ball_subset_ball h7.2.le hq.1)).2 hq.2)⟩

/-- **The divergence theorem with poles along closed curves.** -/
theorem setIntegral_div_of_poles {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {ι : Type*} [Fintype ι] {c : ι → ℝ → Fin 3 → ℝ} (hc : ∀ j, Continuous (c j)) (hcU : ∀ j x, c j x ∈ upperHalfSpace)
    (hper : ∀ j, ∃ γ : Γ, ∀ x, c j (x + 1) = γ • c j x) (hemb : ∀ j k x y, ∀ γ : Γ, γ • c j x = c k y → j = k ∧ ∃ m : ℤ, y = x + m)
    {Λ : Set (Fin 3 → ℝ)} (hΛ : ∀ p, p ∈ Λ ↔ ∃ j x, ∃ γ : Γ, p = γ • c j x) (hΛo : IsOpen (upperHalfSpace \ Λ)) (hΛ0 : volume Λ = 0)
    {W : (Fin 3 → ℝ) → Fin 3 → ℂ} (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) (upperHalfSpace \ Λ))
    (hinv : ∀ γ : Γ, ∀ p ∈ upperHalfSpace \ Λ, ∀ i, ((γ • p) 2 : ℂ) ^ 3 * W (γ • p) i =
      (p 2 : ℂ) ^ 3 * ∑ j, (fderiv ℝ (fun q => γ • q) p (Pi.single j 1) i : ℂ) * W p j)
    (hdiv : ∀ γ : Γ, ∀ p ∈ upperHalfSpace \ Λ, ((γ • p) 2 : ℂ) ^ 3 * div W (γ • p) = (p 2 : ℂ) ^ 3 * div W p)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace)
    (hsupp : ∀ p ∈ upperHalfSpace \ Λ, W p ≠ 0 → ∃ γ : Γ, γ • p ∈ K) (hcK : ∀ j x, ∃ γ : Γ, γ • c j x ∈ K)
    {ρ : ι → ℝ → ℂ} (hρc : ∀ j, Continuous (ρ j)) (hρ : ∀ j, Periodic (ρ j) 1) (hP : ∀ j x, Nonempty (PoleChart W Λ (c j) (ρ j) x)) :
    IntegrableOn (div W) D ∧ ∫ p in D, div W p = -∑ j, ∫ x in (0 : ℝ)..1, ρ j x := by
  have hUo := isOpen_upperHalfSpace
  have hcont : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, ContinuousAt (fun q => γ • q) p := fun γ p hp => (contDiffAt_smul γ hp).continuousAt
  have hΛΓ : ∀ γ : Γ, ∀ p, γ • p ∈ Λ ↔ p ∈ Λ := fun γ p => by
    rw [hΛ, hΛ]
    constructor
    · rintro ⟨j, x, δ, e⟩
      exact ⟨j, x, γ⁻¹ * δ, by rw [mul_smul, ← e, inv_smul_smul]⟩
    · rintro ⟨j, x, δ, rfl⟩
      exact ⟨j, x, γ * δ, (mul_smul _ _ _).symm⟩
  choose! q r hr hγ hqU hdis hcase using fun p (hp : p ∈ upperHalfSpace) => exists_good_ball h hfree hcU hΛ hΛo hP hp
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover (fun p => {x | x ∈ upperHalfSpace ∧ ∃ γ : Γ, γ • x ∈ ball (q p) (r p / 2)}) fun p hp => by
    obtain ⟨γ, e⟩ := hγ p (hKU hp)
    filter_upwards [hUo.mem_nhds (hKU hp), (hcont γ p (hKU hp)).preimage_mem_nhds (isOpen_ball.mem_nhds (by
      rw [e]; exact mem_ball_self (half_pos (hr p (hKU hp)))))] with x h1 h2 using ⟨h1, γ, h2⟩
  -- the bump functions
  let b : ∀ p : t, ContDiffBump (q p) := fun p => ⟨r p / 2, 3 * r p / 4, half_pos (hr p (hKU (htK p p.2))), by
    have := hr p (hKU (htK p p.2)); linarith⟩
  have hrp : ∀ p : t, 0 < r p := fun p => hr p (hKU (htK p p.2))
  have hAN : ∀ p : t, closedBall (q p) (3 * r p / 4) ⊆ ball (q p) (r p) := fun p => closedBall_subset_ball (by linarith [hrp p])
  have hNU : ∀ p : t, ball (q p) (r p) ⊆ upperHalfSpace := fun p => hqU p (hKU (htK p p.2))
  have hdis' : ∀ p : t, ∀ γ : Γ, ∀ x ∈ ball (q p) (r p), γ • x ∈ ball (q p) (r p) → γ = 1 := fun p => hdis p (hKU (htK p p.2))
  choose F hF hFΓ hF0 hFe hFA using fun p : t => exists_invariant_extension h (isCompact_closedBall (q p) (3 * r p / 4)) (hAN p) isOpen_ball
    (hNU p) (hdis' p) (f := b p) (b p).contDiff
    (fun x hx => by
      have : x ∈ support (b p) := hx
      rw [(b p).support_eq] at this
      exact ball_subset_closedBall this) fun x => (b p).nonneg
  let Φ : (Fin 3 → ℝ) → ℝ := fun x => ∑ p, F p x
  have hΦΓ : ∀ γ : Γ, ∀ x, Φ (γ • x) = Φ x := fun γ x => Finset.sum_congr rfl fun p _ => hFΓ p γ x
  have hΦ : ContDiffOn ℝ 1 Φ upperHalfSpace := ContDiffOn.sum fun p _ => hF p
  have hΦK : ∀ x, (∃ γ : Γ, γ • x ∈ K) → 1 ≤ Φ x := fun x ⟨γ, hx⟩ => by
    obtain ⟨p, hp, -, δ, hδ⟩ := mem_iUnion₂.1 (ht hx)
    have h1 : F ⟨p, hp⟩ (γ • x) = 1 := by
      rw [hFe ⟨p, hp⟩ δ _ (ball_subset_ball (by linarith [hr p (hKU (htK p hp))]) hδ)]
      exact (b ⟨p, hp⟩).one_of_mem_closedBall (ball_subset_closedBall hδ)
    rw [← hΦΓ γ x, ← h1]
    exact Finset.single_le_sum (f := fun p : t => F p (γ • x)) (fun p _ => hF0 p _) (Finset.mem_univ _)
  -- the partition of unity
  let lam : ℝ → ℝ := fun s => cutoff (4 * s) / s
  have hlam : ContDiff ℝ 1 lam := contDiff_iff_contDiffAt.2 fun s => by
    by_cases hs : s = 0
    · refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
      filter_upwards [Iio_mem_nhds (show s < 1 / 4 by rw [hs]; norm_num)] with u hu
      show cutoff _ / u = 0
      rw [cutoff_of_le (by linarith [show u < 1 / 4 from hu]), zero_div]
    · exact ((contDiff_cutoff.of_le (by norm_num)).comp (contDiff_const.mul contDiff_id)).contDiffAt.div contDiffAt_id hs
  let G : t → (Fin 3 → ℝ) → ℝ := fun p x => F p x * lam (Φ x)
  have hG : ∀ p, ContDiffOn ℝ 1 (G p) upperHalfSpace := fun p => (hF p).mul (hlam.comp_contDiffOn hΦ)
  have hGΓ : ∀ p, ∀ γ : Γ, ∀ x, G p (γ • x) = G p x := fun p γ x => by simp only [G, hFΓ, hΦΓ]
  have hGA : ∀ p x, G p x ≠ 0 → ∃ γ : Γ, γ • x ∈ closedBall (q p) (3 * r p / 4) := fun p x hx => hFA p x (left_ne_zero_of_mul hx)
  have hGs : ∀ x, 1 / 2 ≤ Φ x → ∑ p, G p x = 1 := fun x hx => by
    simp only [G, ← Finset.sum_mul]
    show Φ x * (cutoff (4 * Φ x) / Φ x) = 1
    rw [cutoff_of_ge (by linarith), mul_one_div_cancel (by linarith)]
  let f : t → (Fin 3 → ℝ) → ℂ := fun p => Λᶜ.indicator (div fun x i => (G p x : ℂ) * W x i)
  have hWd : ∀ x ∈ upperHalfSpace \ Λ, ∀ i, DifferentiableAt ℝ (fun q => W q i) x := fun x hx i =>
    ((hW i).contDiffAt (hΛo.mem_nhds hx)).differentiableAt le_rfl
  have hGd : ∀ p, ∀ x ∈ upperHalfSpace, DifferentiableAt ℝ (G p) x := fun p x hx => ((hG p).contDiffAt (hUo.mem_nhds hx)).differentiableAt le_rfl
  -- the terms
  have hstep : ∀ p : t, IntegrableOn (f p) (ball (q p) (r p)) ∧ ∫ x in ball (q p) (r p), f p x =
      -∑ j, ∫ x in (0 : ℝ)..1, (G p (c j x) : ℂ) * ρ j x := fun p =>
    setIntegral_div_bump hper hemb hΛ hΛ0 hW hρ (isCompact_closedBall _ _) (hAN p) isOpen_ball (hNU p) (hdis' p) (hG p) (hGΓ p) (hGA p)
      (hcase p (hKU (htK p p.2)))
  have hfinv : ∀ p : t, ∀ γ : Γ, ∀ x ∈ upperHalfSpace, ((γ • x) 2 : ℂ) ^ 3 * f p (γ • x) = (x 2 : ℂ) ^ 3 * f p x := fun p γ x hx => by
    by_cases hxΛ : x ∈ Λ
    · have h1 : γ • x ∈ Λ := (hΛΓ γ x).2 hxΛ
      rw [show f p x = 0 from indicator_of_notMem (not_not_intro hxΛ) _, show f p (γ • x) = 0 from indicator_of_notMem (not_not_intro h1) _,
        mul_zero, mul_zero]
    · have h1 : γ • x ∉ Λ := fun h => hxΛ ((hΛΓ γ x).1 h)
      have h2 : γ • x ∈ upperHalfSpace := (smul_mem_upperHalfSpace γ).2 hx
      rw [show f p x = _ from indicator_of_mem hxΛ _, show f p (γ • x) = _ from indicator_of_mem h1 _]
      rw [div_mul_comp (φ := fun q => γ • q) ((contDiffAt_smul γ hx).differentiableAt (by norm_num)) (hGd p _ h2) (hWd _ ⟨h2, h1⟩)
        (hinv γ x ⟨hx, hxΛ⟩) (hdiv γ x ⟨hx, hxΛ⟩), div_ofReal_mul (hGd p x hx) (hWd x ⟨hx, hxΛ⟩)]
      rw [show (fun q => G p (γ • q)) = G p from funext fun q => hGΓ p γ q, hGΓ p γ x]
      ring
  have hfsupp : ∀ p : t, ∀ x ∈ upperHalfSpace, f p x ≠ 0 → ∃ γ : Γ, γ • x ∈ ball (q p) (r p) := fun p x hx h0 => by
    by_contra hc
    push_neg at hc
    refine h0 (by_contra fun h1 => ?_)
    have h2 : (fun y => G p y) =ᶠ[𝓝 x] fun _ => 0 := by
      filter_upwards [eventually_smul_notMem h (isCompact_closedBall (q p) (3 * r p / 4)) ((hAN p).trans (hNU p)) hx fun γ hγ => hc γ (hAN p hγ)]
        with y hy
      by_contra h3
      obtain ⟨γ, hγ⟩ := hGA p y h3
      exact hy γ hγ
    refine h1 (indicator_apply_eq_zero.2 fun _ => Finset.sum_eq_zero fun i _ => ?_)
    have h3 : (fun y => (G p y : ℂ) * W y i) =ᶠ[𝓝 x] fun _ => 0 := h2.mono fun y hy => by
      show (G p y : ℂ) * W y i = 0
      rw [show G p y = 0 from hy]; simp
    rw [h3.fderiv_eq]; simp
  -- the sum of the terms
  have hsum : ∀ x ∈ upperHalfSpace \ Λ, div W x = ∑ p, f p x := fun x hx => by
    have e1 : ∀ p : t, f p x = (G p x : ℂ) * div W x + ∑ j, (fderiv ℝ (G p) x (Pi.single j 1) : ℂ) * W x j := fun p => by
      rw [show f p x = _ from indicator_of_mem hx.2 _, div_ofReal_mul (hGd p x hx.1) (hWd x hx)]
    by_cases hxK : ∃ γ : Γ, γ • x ∈ K
    · have h1 : ∀ᶠ y in 𝓝 x, 1 / 2 < Φ y := (hΦ.continuousOn.continuousAt (hUo.mem_nhds hx.1)).eventually_const_lt
        (lt_of_lt_of_le (by norm_num) (hΦK x hxK))
      have h2 : (fun y => ∑ p, G p y) =ᶠ[𝓝 x] fun _ => 1 := h1.mono fun y hy => hGs y hy.le
      have h3 : ∑ p, fderiv ℝ (G p) x = 0 := by
        rw [← fderiv_fun_sum fun p _ => hGd p x hx.1, h2.fderiv_eq]; simp
      have h4 : ∀ j : Fin 3, ∑ p, (fderiv ℝ (G p) x (Pi.single j 1) : ℂ) = 0 := fun j => by
        have := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single j 1)) h3
        simp only [ContinuousLinearMap.sum_apply, ContinuousLinearMap.zero_apply] at this
        exact_mod_cast this
      have h5 : ∑ p, (G p x : ℂ) = 1 := by exact_mod_cast h2.self_of_nhds
      rw [Finset.sum_congr rfl fun p _ => e1 p, Finset.sum_add_distrib, ← Finset.sum_mul, h5, one_mul, Finset.sum_comm]
      simp only [← Finset.sum_mul, h4, zero_mul, Finset.sum_const_zero, add_zero]
    · push_neg at hxK
      have h1 : ∀ᶠ y in 𝓝 x, W y = 0 := by
        filter_upwards [hΛo.mem_nhds hx, eventually_smul_notMem h hK hKU hx.1 hxK] with y h1 h2
        by_contra h3
        obtain ⟨γ, hγ⟩ := hsupp y h1 h3
        exact h2 γ hγ
      have h2 : div W x = 0 := Finset.sum_eq_zero fun i _ => by
        have : (fun y => W y i) =ᶠ[𝓝 x] fun _ => 0 := h1.mono fun y hy => congrFun hy i
        rw [this.fderiv_eq]; simp
      rw [h2]
      refine (Finset.sum_eq_zero fun p _ => ?_).symm
      rw [e1, h2, h1.self_of_nhds]; simp
  have hae : div W =ᵐ[volume.restrict D] fun x => ∑ p, f p x := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace),
      ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.1 hΛ0)] with x h1 h2 using hsum x ⟨h1, h2⟩
  obtain ⟨hint, hval⟩ := setIntegral_sum_eq_of_disjoint hD h hfinv (fun p => measurableSet_ball) hNU hdis' hfsupp fun p => (hstep p).1
  refine ⟨(integrable_congr hae).2 hint, ?_⟩
  rw [integral_congr_ae hae, hval, Finset.sum_congr rfl fun p _ => (hstep p).2, Finset.sum_neg_distrib, Finset.sum_comm]
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  have hGc : ∀ p, Continuous fun x => (G p (c j x) : ℂ) := fun p =>
    Complex.continuous_ofReal.comp ((hG p).continuousOn.comp_continuous (hc j) (hcU j))
  rw [← intervalIntegral.integral_finset_sum fun p _ => ((hGc p).mul (hρc j)).intervalIntegrable _ _]
  refine intervalIntegral.integral_congr fun x _ => ?_
  show ∑ p, (G p (c j x) : ℂ) * ρ j x = ρ j x
  rw [← Finset.sum_mul]
  have h5 : ∑ p, (G p (c j x) : ℂ) = 1 := by exact_mod_cast hGs _ (le_trans (by norm_num) (hΦK _ (hcK j x)))
  rw [h5, one_mul]

end QOU.HyperbolicVolume.Neumann
