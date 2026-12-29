import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Algebra.QuadraticDiscriminant
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.ContinuousMap.Compact

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# How far a mean moves when the exponent of its weight changes

`m` is a normalised positive functional on the continuous functions of a compact space, and `⟨u⟩_S`
is the mean of `u` with weight `exp S`. Put `T = S + t h` for `0 ≤ t ≤ 1`. Suppose that `T` has mean
`0` and mean square at most `v₀`, and that

  `1 + T + a₀ T² ≤ exp T`,  `exp (2 T) ≤ 1 + 2 T + 4 b₀ T²`,
  `1 + 4 b₀ v ≤ ρ (1 + a₀ v)²` for `0 ≤ v ≤ v₀`.

If `h` has mean square at most `σ²` and `u` varies by at most `D`, then

  `|⟨u⟩_(S + h) - ⟨u⟩_S| ≤ (ρ / 2) σ D`   (`tilt_mean_le`).

The derivative of `⟨u⟩` along `S + t h` is the covariance of `u` and `h`. It is at most `D / 2`
times the mean of `|h - ⟨h⟩|`. By Cauchy's inequality for `m` that mean is at most `R σ`, where
`R = m (exp 2 T) / (m (exp T))² ≤ ρ`.

Archimedean step: T3 `tilt_mean_le`
-/

namespace QOU.Transcendental.Confinement.ExponentialTilt

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- The exponential of a continuous function. -/
noncomputable def expC (S : C(X, ℝ)) : C(X, ℝ) :=
  ⟨fun x => Real.exp (S x), Real.continuous_exp.comp S.continuous⟩

/-- **The mean of `u` moves by at most `(ρ / 2) σ D`.** -/
theorem tilt_mean_le (m : C(X, ℝ) →+ ℝ) (hnn : ∀ f : C(X, ℝ), (∀ x, 0 ≤ f x) → 0 ≤ m f)
    (hsm : ∀ (k : ℝ) (f : C(X, ℝ)), m (k • f) = k * m f) (h1 : m 1 = 1) {S h u : C(X, ℝ)} {σ D a₀ b₀ v₀ ρ : ℝ}
    (hσ : 0 ≤ σ) (ha₀ : 0 ≤ a₀) (hρ0 : 0 ≤ ρ) (hS0 : m S = 0) (hh0 : m h = 0)
    (hr : ∀ t ∈ Set.Icc (0 : ℝ) 1, ∀ x,
      1 + (S x + t * h x) + a₀ * (S x + t * h x) ^ 2 ≤ Real.exp (S x + t * h x) ∧
      Real.exp (2 * (S x + t * h x)) ≤
        1 + 2 * (S x + t * h x) + b₀ * (2 * (S x + t * h x)) ^ 2)
    (hρ : ∀ v, 0 ≤ v → v ≤ v₀ → 1 + 4 * b₀ * v ≤ ρ * (1 + a₀ * v) ^ 2)
    (hv : ∀ t ∈ Set.Icc (0 : ℝ) 1, m ((S + t • h) * (S + t • h)) ≤ v₀)
    (hh : m (h * h) ≤ σ ^ 2) (hu : ∀ x y, u x - u y ≤ D) :
    |m (expC (S + h) * u) / m (expC (S + h)) - m (expC S * u) / m (expC S)| ≤
      ρ / 2 * σ * D := by
  have mono : ∀ f g : C(X, ℝ), (∀ x, f x ≤ g x) → m f ≤ m g := fun f g hfg => by
    have := hnn (g - f) fun x => sub_nonneg.2 (hfg x)
    rw [map_sub] at this; linarith
  have hne : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    have : (1 : C(X, ℝ)) = 0 := by ext x; exact (hX.false x).elim
    rw [this, map_zero] at h1; exact zero_ne_one h1
  obtain ⟨x₀⟩ := hne
  have hD : 0 ≤ D := by have := hu x₀ x₀; rwa [sub_self] at this
  -- Cauchy's inequality
  have cs : ∀ f g : C(X, ℝ), m (f * g) ^ 2 ≤ m (f * f) * m (g * g) := fun f g => by
    have := discrim_le_zero (a := m (f * f)) (b := 2 * m (f * g)) (c := m (g * g)) fun x => by
      have h2 := hnn ((x • f + g) * (x • f + g)) fun y => mul_self_nonneg _
      rw [show (x • f + g) * (x • f + g) = (x * x) • (f * f) + ((2 * x) • (f * g) + g * g) by
        ext y; simp; ring, map_add, map_add, hsm, hsm] at h2
      linarith
    rw [discrim] at this; linarith
  -- the functional is continuous
  let L : C(X, ℝ) →L[ℝ] ℝ := LinearMap.mkContinuous
    { toFun := m, map_add' := map_add m, map_smul' := hsm } 1 fun f => by
      change ‖m f‖ ≤ 1 * ‖f‖
      rw [one_mul, Real.norm_eq_abs]
      have e : m (‖f‖ • (1 : C(X, ℝ))) = ‖f‖ := by rw [hsm, h1, mul_one]
      have a1 := mono f (‖f‖ • 1) fun x => by
        have := (le_abs_self _).trans (f.norm_coe_le_norm x); simpa using this
      have a2 := mono (-f) (‖f‖ • 1) fun x => by
        have := (neg_le_abs _).trans (f.norm_coe_le_norm x); simpa using this
      rw [map_neg] at a2
      exact abs_le.2 ⟨by linarith, by linarith⟩
  let E : ℝ → C(X, ℝ) := fun t => expC (S + t • h)
  have Epos : ∀ t x, 0 < E t x := fun t x => Real.exp_pos _
  -- the weight is differentiable in `t`
  have hE : ∀ t, HasDerivAt E (E t * h) t := fun t => by
    have he : ∀ f : C(X, ℝ), NormedSpace.exp ℝ f = expC f := fun f => by
      ext x
      have := NormedSpace.map_exp ℝ (ContinuousMap.evalAlgHom ℝ ℝ x)
        (continuous_eval_const x) f
      change NormedSpace.exp ℝ f x = Real.exp (f x)
      rw [Real.exp_eq_exp_ℝ]; exact this
    have h2 := (hasDerivAt_exp_smul_const (𝕂 := ℝ) h t).const_mul (expC S)
    have h3 : (fun t : ℝ => expC S * NormedSpace.exp ℝ (t • h)) = E := by
      funext t; rw [he]; ext x
      change Real.exp (S x) * Real.exp _ = Real.exp _
      rw [← Real.exp_add]; rfl
    rw [h3] at h2
    convert h2 using 1
    rw [← mul_assoc]; congr 1; exact (congrFun h3 t).symm
  have hZ' : ∀ t, HasDerivAt (fun t => m (E t)) (m (E t * h)) t := fun t =>
    L.hasFDerivAt.comp_hasDerivAt t (hE t)
  have hN' : ∀ t, HasDerivAt (fun t => m (E t * u)) (m (E t * h * u)) t := fun t =>
    L.hasFDerivAt.comp_hasDerivAt t ((hE t).mul_const u)
  -- bounds on the weight
  have hZ1 : ∀ t ∈ Set.Icc (0 : ℝ) 1, 1 ≤ m (E t) ∧
      m (E t * E t) ≤ ρ * m (E t) ^ 2 := by
    intro t ht
    set T := S + t • h with hT
    set v := m (T * T) with hvdef
    have hT0 : m T = 0 := by rw [hT, map_add, hsm, hS0, hh0, mul_zero, add_zero]
    have v0 : 0 ≤ v := hnn _ fun x => mul_self_nonneg _
    have v1 : v ≤ v₀ := hv t ht
    have b1 : 1 + a₀ * v ≤ m (E t) := by
      have := mono (1 + T + a₀ • (T * T)) (E t) fun x => by
        have := (hr t ht x).1
        change 1 + T x + a₀ * (T x * T x) ≤ Real.exp (T x)
        rwa [← sq]
      rwa [map_add, map_add, hsm, h1, hT0, add_zero] at this
    have b2 : m (E t * E t) ≤ 1 + 4 * b₀ * v := by
      have := mono (E t * E t) (1 + (2 : ℝ) • T + (4 * b₀) • (T * T)) fun x => by
        have := (hr t ht x).2
        change Real.exp (T x) * Real.exp (T x) ≤ 1 + 2 * T x + 4 * b₀ * (T x * T x)
        rw [← Real.exp_add, ← two_mul]
        refine this.trans (le_of_eq ?_)
        change 1 + 2 * T x + b₀ * (2 * T x) ^ 2 = _
        ring
      rwa [map_add, map_add, hsm, hsm, h1, hT0, mul_zero, add_zero] at this
    have b0 : 0 ≤ a₀ * v := mul_nonneg ha₀ v0
    refine ⟨by linarith, b2.trans ((hρ v v0 v1).trans ?_)⟩
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by linarith) b1 2) hρ0
  -- the derivative of the mean
  have hφ : ∀ t ∈ Set.Icc (0 : ℝ) 1, HasDerivWithinAt (fun t => m (E t * u) / m (E t))
      ((m (E t * h * u) * m (E t) - m (E t * u) * m (E t * h)) / m (E t) ^ 2) (Set.Icc 0 1) t :=
    fun t ht => ((hN' t).div (hZ' t) (by linarith [(hZ1 t ht).1])).hasDerivWithinAt
  have hb : ∀ t ∈ Set.Ico (0 : ℝ) 1,
      ‖(m (E t * h * u) * m (E t) - m (E t * u) * m (E t * h)) / m (E t) ^ 2‖ ≤
        ρ / 2 * σ * D := by
    intro t ht
    obtain ⟨z1, z2⟩ := hZ1 t ⟨ht.1, ht.2.le⟩
    set e := E t with he
    set Z := m e with hZdef
    set F := m (e * e) with hF
    have z0 : 0 < Z := by linarith
    set a := m (e * h) / Z with ha
    have haZ : m (e * h) = a * Z := by rw [ha, div_mul_cancel₀ _ z0.ne']
    have hD0 : 0 ≤ F := hnn _ fun x => mul_self_nonneg _
    -- the weighted mean of `h` is small
    have c1 : a ^ 2 * Z ^ 2 ≤ (F - Z ^ 2) * σ ^ 2 := by
      have := cs (e - Z • 1) h
      have q1 : m ((e - Z • 1) * h) = a * Z := by
        rw [show (e - Z • 1) * h = e * h - Z • h by ext y; simp; ring, map_sub, hsm, hh0, haZ]; ring
      have q2 : m ((e - Z • 1) * (e - Z • 1)) = F - Z ^ 2 := by
        rw [show (e - Z • 1) * (e - Z • 1) = e * e - (2 * Z) • e + (Z * Z) • 1 by
          ext y; simp; ring, map_add, map_sub, hsm, hsm, h1]; ring
      have q3 : 0 ≤ F - Z ^ 2 := q2 ▸ hnn _ fun x => mul_self_nonneg _
      rw [q1, q2, mul_pow] at this
      exact this.trans (mul_le_mul_of_nonneg_left hh q3)
    -- the mean of `|h - a|`
    let w : C(X, ℝ) := ⟨fun x => |h x - a * 1|, by fun_prop⟩
    have c2 : m (e * w) ^ 2 ≤ (ρ * Z * σ) ^ 2 := by
      have q1 := cs e w
      have q2 : m (w * w) = m (h * h) + a ^ 2 := by
        rw [show w * w = h * h - (2 * a) • h + (a * a) • 1 by
          ext y
          change |h y - a * 1| * |h y - a * 1| = h y * h y - 2 * a * h y + a * a * 1
          rw [abs_mul_abs_self]; ring, map_add, map_sub, hsm, hsm, h1, hh0]; ring
      rw [q2] at q1
      have q3 : (m (h * h) + a ^ 2) * Z ^ 2 ≤ F * σ ^ 2 := by nlinarith [sq_nonneg Z]
      have q4 : m (e * w) ^ 2 * Z ^ 2 ≤ F * (F * σ ^ 2) := by
        calc _ ≤ F * (m (h * h) + a ^ 2) * Z ^ 2 := mul_le_mul_of_nonneg_right q1 (sq_nonneg _)
          _ = F * ((m (h * h) + a ^ 2) * Z ^ 2) := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_left q3 hD0
      have q5 : F * F ≤ (ρ * Z ^ 2) * (ρ * Z ^ 2) := mul_self_le_mul_self hD0 z2
      have q6 := mul_le_mul_of_nonneg_right q5 (sq_nonneg σ)
      refine le_of_mul_le_mul_right ?_ (pow_pos z0 2)
      calc _ ≤ F * (F * σ ^ 2) := q4
        _ = F * F * σ ^ 2 := by ring
        _ ≤ _ := q6
        _ = _ := by ring
    have c3 : m (e * w) ≤ ρ * Z * σ := by
      have q0 : 0 ≤ ρ * Z * σ := by positivity
      exact (abs_le_of_sq_le_sq' c2 q0).2
    -- `u` lies within `D / 2` of a constant
    obtain ⟨y, -, hy⟩ := isCompact_univ.exists_isMinOn ⟨x₀, Set.mem_univ _⟩ u.continuous.continuousOn
    set b := u y + D / 2 with hbdef
    have hub : ∀ x, |u x - b| ≤ D / 2 := fun x => by
      have q1 : u y ≤ u x := hy (Set.mem_univ x)
      have q2 := hu x y
      exact abs_le.2 ⟨by rw [hbdef]; linarith, by rw [hbdef]; linarith⟩
    have c4 : m (e * h * u) * Z - m (e * u) * m (e * h) = Z * m (e * (h - a • 1) * (u - b • 1)) := by
      rw [show e * (h - a • 1) * (u - b • 1) = e * h * u - a • (e * u) - b • (e * h) + (a * b) • e by
        ext y; simp; ring, map_add, map_sub, map_sub, hsm, hsm, hsm, haZ]
      ring
    have c5 : |m (e * (h - a • 1) * (u - b • 1))| ≤ D / 2 * m (e * w) := by
      rw [← hsm]
      have key : ∀ x, |e x * (h x - a * 1) * (u x - b * 1)| ≤ D / 2 * (e x * |h x - a * 1|) := by
        intro x
        rw [abs_mul, abs_mul, abs_of_pos (Epos t x), mul_one b, mul_comm (D / 2)]
        exact mul_le_mul_of_nonneg_left (hub x) (mul_nonneg (Epos t x).le (abs_nonneg _))
      refine abs_le.2 ⟨?_, mono _ _ fun x => (abs_le.1 (key x)).2⟩
      rw [← map_neg]
      exact mono _ _ fun x => (abs_le.1 (key x)).1
    rw [c4, sq, mul_div_mul_left _ _ z0.ne', Real.norm_eq_abs, abs_div, abs_of_pos z0,
      div_le_iff₀ z0]
    refine c5.trans ((mul_le_mul_of_nonneg_left c3 (by linarith)).trans (le_of_eq ?_))
    ring
  have := norm_image_sub_le_of_norm_deriv_le_segment_01' hφ hb
  have e1 : E 1 = expC (S + h) := by simp only [E, one_smul]
  have e0 : E 0 = expC S := by simp only [E, zero_smul, add_zero]
  rwa [e1, e0, Real.norm_eq_abs] at this

end QOU.Transcendental.Confinement.ExponentialTilt
