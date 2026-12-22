import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply
import Mathlib.Analysis.Calculus.Deriv.Pi
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Topology.Compactness.Compact

/-!
# The KZ coefficient along a moving family of clusters

Points `x : Fin N` are grouped into clusters `b x : Fin n`. A *mover* is a path of cluster centres
`z t a` and of positions inside the clusters `w t x`, and point `x` sits at `z t (b x) + ε w t x`
(`Mover.path`). Along this path the KZ form is, for `ε ≠ 0`, the expression `Mover.coef`: inside a
cluster `ε` cancels, and across clusters the denominators do not vanish for `ε` near `0`. So the
coefficient is holomorphic in `ε` near `0`, although at `ε = 0` the points collide.

* `Mover.kzFormOf_path`: the KZ form along the path is `coef`.
* `Mover.exists_radius`: `coef` is jointly continuous on `[0,1] × {|ε| ≤ r}` and holomorphic in `ε`,
  for some `r > 0`.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric

variable {N n : ℕ}

/-- A motion of `N` points in `n` clusters: the centres move along `z`, the points inside the
clusters along `w`. The motion starts at the integers `b x` and the offsets `ζ`, and ends at the
permuted configuration. -/
structure Mover (b : Fin N → Fin n) (ζ : Fin N → ℝ) where
  /-- the permutation of the points -/
  perm : Equiv.Perm (Fin N)
  /-- the centres -/
  z : ℝ → Fin n → ℂ
  /-- the velocity of the centres -/
  z' : ℝ → Fin n → ℂ
  /-- the positions in the clusters -/
  w : ℝ → Fin N → ℂ
  /-- their velocity -/
  w' : ℝ → Fin N → ℂ
  hz : ∀ t, HasDerivAt z (z' t) t
  hw : ∀ t, HasDerivAt w (w' t) t
  cz' : Continuous z'
  cw' : Continuous w'
  z_zero : ∀ x, z 0 (b x) = (b x : ℕ)
  w_zero : ∀ x, w 0 x = ζ x
  z_one : ∀ x, z 1 (b x) = (b (perm x) : ℕ)
  w_one : ∀ x, w 1 x = ζ (perm x)
  z_sep : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y, b x ≠ b y → z t (b x) ≠ z t (b y)
  w_sep : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y, b x = b y → x ≠ y → w t x ≠ w t y

namespace Mover

variable {b : Fin N → Fin n} {ζ : Fin N → ℝ} (μ : Mover b ζ)

/-- The positions of the points when the clusters have size `ε`. -/
def path (ε : ℂ) (t : ℝ) : Fin N → ℂ := fun x => μ.z t (b x) + ε * μ.w t x

/-- The velocities. -/
def path' (ε : ℂ) (t : ℝ) : Fin N → ℂ := fun x => μ.z' t (b x) + ε * μ.w' t x

theorem hasDerivAt_path (ε : ℂ) (t : ℝ) : HasDerivAt (μ.path ε) (μ.path' ε t) t :=
  hasDerivAt_pi.2 fun x => (hasDerivAt_pi.1 (μ.hz t) (b x)).add
    ((hasDerivAt_pi.1 (μ.hw t) x).const_mul ε)

theorem continuous_z : Continuous μ.z :=
  continuous_iff_continuousAt.2 fun t => (μ.hz t).continuousAt

theorem continuous_w : Continuous μ.w :=
  continuous_iff_continuousAt.2 fun t => (μ.hw t).continuousAt

theorem continuous_path' (ε : ℂ) : Continuous (μ.path' ε) := by
  have h1 := μ.cz'
  have h2 := μ.cw'
  exact continuous_pi fun x => ((continuous_apply (b x)).comp h1).add
    (continuous_const.mul ((continuous_apply x).comp h2))

/-- The logarithmic derivative of the difference of the points `x` and `y`. -/
noncomputable def dlog (ε : ℂ) (t : ℝ) (x y : Fin N) : ℂ :=
  if b x = b y then (μ.w' t x - μ.w' t y) / (μ.w t x - μ.w t y)
  else (μ.path' ε t x - μ.path' ε t y) / (μ.path ε t x - μ.path ε t y)

theorem dlogPair_path {ε : ℂ} (hε : ε ≠ 0) (t : ℝ) :
    dlogPair (μ.path ε t) (μ.path' ε t) = μ.dlog ε t := by
  funext x y
  unfold dlogPair dlog
  split_ifs with h
  · simp only [path, path', h, add_sub_add_left_eq_sub, ← mul_sub]
    exact mul_div_mul_left _ _ hε
  · rfl

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The KZ coefficient along the motion, extended to `ε = 0`. -/
noncomputable def coef (Ω : Fin N → Fin N → A) (κ : ℂ) (t : ℝ) (ε : ℂ) : A :=
  κ • General.kzOpOf Ω (μ.dlog ε t)

theorem kzFormOf_path (Ω : Fin N → Fin N → A) (κ : ℂ) {ε : ℂ} (hε : ε ≠ 0) (t : ℝ) :
    kzFormOf Ω κ (μ.path ε t) (μ.path' ε t) = μ.coef Ω κ t ε := by
  rw [kzFormOf_apply, μ.dlogPair_path hε, coef]

theorem continuous_path (x : Fin N) : Continuous fun p : ℝ × ℂ => μ.path p.2 p.1 x := by
  have hz := μ.continuous_z
  have hw := μ.continuous_w
  unfold path
  fun_prop

theorem continuous_path'_apply (x : Fin N) : Continuous fun p : ℝ × ℂ => μ.path' p.2 p.1 x := by
  have hz := μ.cz'
  have hw := μ.cw'
  unfold path'
  fun_prop

/-- The pairs `(t, ε)` at which points of different clusters are apart. -/
def sepSet : Set (ℝ × ℂ) :=
  {p | ∀ x y, b x ≠ b y → μ.path p.2 p.1 x ≠ μ.path p.2 p.1 y}

theorem isOpen_sepSet : IsOpen μ.sepSet := by
  unfold sepSet
  simp only [setOf_forall]
  refine isOpen_iInter_of_finite fun x => isOpen_iInter_of_finite fun y => ?_
  by_cases h : b x = b y
  · simp [h]
  · simpa [h] using isOpen_ne_fun (μ.continuous_path x) (μ.continuous_path y)

/-- For small `ε` points of different clusters stay apart during the whole motion. -/
theorem exists_sep : ∃ r > 0, ∀ t ∈ Icc (0 : ℝ) 1, ∀ ε ∈ closedBall (0 : ℂ) r, ∀ x y, b x ≠ b y →
    μ.path ε t x - μ.path ε t y ≠ 0 := by
  have hsub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℂ) ⊆ μ.sepSet := by
    rintro ⟨t, ε⟩ ⟨ht, rfl⟩ x y h
    simpa [path] using μ.z_sep t ht x y h
  obtain ⟨u, v, -, hv, hu, h0, huv⟩ := generalized_tube_lemma isCompact_Icc
    isCompact_singleton μ.isOpen_sepSet hsub
  obtain ⟨r, hr, hrv⟩ := nhds_basis_closedBall.mem_iff.1 (hv.mem_nhds (h0 rfl))
  exact ⟨r, hr, fun t ht ε hε x y h =>
    sub_ne_zero.2 (huv (mk_mem_prod (hu ht) (hrv hε)) x y h)⟩

/-- **The coefficient is holomorphic in the size of the clusters**, down to size `0`. -/
theorem exists_radius (Ω : Fin N → Fin N → A) (κ : ℂ) : ∃ r > 0,
    ContinuousOn (fun p : ℝ × ℂ => μ.coef Ω κ p.1 p.2) (Icc 0 1 ×ˢ closedBall 0 r) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, DifferentiableOn ℂ (μ.coef Ω κ t) (ball 0 r) := by
  have hz := μ.continuous_z
  have hw := μ.continuous_w
  have hz' := μ.cz'
  have hw' := μ.cw'
  obtain ⟨r, hr, hsep⟩ := μ.exists_sep
  refine ⟨r, hr, ?_, fun t ht => ?_⟩
  · refine ContinuousOn.const_smul (continuousOn_finset_sum _ fun x _ =>
      continuousOn_finset_sum _ fun y _ => ContinuousOn.smul ?_ continuousOn_const) κ
    by_cases h : b x = b y
    · simp only [dlog, h, if_true]
      by_cases hxy : x = y
      · simp only [hxy, sub_self, div_zero]; exact continuousOn_const
      · refine ContinuousOn.div (by fun_prop) (by fun_prop) fun p hp =>
          sub_ne_zero.2 (μ.w_sep _ hp.1 x y h hxy)
    · simp only [dlog, h, if_false]
      refine ContinuousOn.div
        ((μ.continuous_path'_apply x).sub (μ.continuous_path'_apply y)).continuousOn
        ((μ.continuous_path x).sub (μ.continuous_path y)).continuousOn fun p hp =>
        hsep _ hp.1 _ hp.2 x y h
  · refine DifferentiableOn.const_smul (DifferentiableOn.fun_sum fun x _ =>
      DifferentiableOn.fun_sum fun y _ => DifferentiableOn.smul_const ?_ _) κ
    by_cases h : b x = b y
    · simp only [dlog, h, if_true]; exact differentiableOn_const _
    · simp only [dlog, h, if_false]
      refine DifferentiableOn.div (by unfold path'; fun_prop) (by unfold path; fun_prop)
        fun ε hε => hsep _ ht _ (ball_subset_closedBall hε) x y h

end Mover

end KZHolonomy.Cabling
