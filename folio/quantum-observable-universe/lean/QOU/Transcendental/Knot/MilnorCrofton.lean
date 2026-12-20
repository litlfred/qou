import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# Milnor's bound for closed polygons: total curvature is at least `2π` times the crookedness

The second step towards Milnor's total-curvature bridge (`prop:milnor-total-curvature-bridge`,
Milnor 1950). For a closed polygon `P` and a direction `u`, count the vertices at which the
height `⟪u, ·⟫` has a local maximum. The **crookedness** `μ(P)` is the least such count over
generic directions. Milnor's inequality for polygons is

    κ(P) ≥ 2π · μ(P),

with `κ(P)` the total curvature, the sum of the turning angles. It is stated as
`two_pi_mul_le_totalCurv`: if every generic height function has at least `μ` local maxima, then
`κ(P) ≥ 2πμ`; the crookedness is the largest such `μ`.
The bridge number of a knot type is the least crookedness of its representatives, so this is the
lower half of `inf κ = 2π b(L)` for polygonal representatives.

## Proof (Crofton's formula, by measure)

Work in a finite-dimensional real inner product space `V` with its volume, and average over the
unit ball `B` instead of the unit sphere: every set used is a cone, so the two averages agree.

1. **Lunes.** Vertex `p_{i+1}` is a local maximum for `u` exactly when `⟪u, e_i⟫ > 0` and
   `⟪u, e_{i+1}⟫ < 0`, where `e_i = p_{i+1} - p_i`. That set of `u` is the lune
   `lune e_i e_{i+1}`.
2. **A lune has volume proportional to its angle** (`luneVol_eq`):
   `vol (B ∩ lune x y) = ∠(x, y)/(2π) · vol B`. In the plane of `x, y`, put
   `F(t) = vol (B ∩ lune e₁ (cos t e₁ + sin t e₂))`. Splitting a lune along an intermediate ray
   (`luneF_add`, up to a null hyperplane) and rotating in the plane (a linear isometry, so
   volume-preserving) make `F` additive on `[0, π]`; it is nonnegative, hence monotone, hence
   linear (`linear_of_additive`). And `F(π)` is the volume of a half-ball, `vol B / 2`, by the
   symmetry `u ↦ -u`.
3. **Counting.** Integrating the number of local maxima over `B` gives
   `Σ_i vol (B ∩ lune e_i e_{i+1}) = κ/(2π) · vol B`. Off a null set (finitely many
   hyperplanes) every direction is generic and has at least `μ(P)` maxima, so the integral is at
   least `μ(P) · vol B`. Dividing by `vol B > 0` gives the inequality.

## Scope

Proved: `κ(P) ≥ 2π μ(P)` for every closed polygon with distinct consecutive vertices, in any
finite-dimensional real inner product space of positive dimension. Not proved, and cited
(Milnor 1950): that the bridge number of a knot type equals the least crookedness of its
representatives, the passage from polygons to smooth curves, and the upper bound
`inf κ ≤ 2π b(L)`. A link is not covered: the same Crofton count applies
verbatim to a disjoint union of closed polygons, but that is not formalised here.

## Base ring

`ℝ` and Lebesgue measure. No measured value enters.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

namespace QOU.Transcendental.Knot.MilnorCrofton

open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-! ## 1. Lunes -/

/-- The lune of directions `u` with `⟪u, x⟫ > 0` and `⟪u, y⟫ < 0`. -/
def lune (x y : V) : Set V := {u | 0 < ⟪u, x⟫ ∧ ⟪u, y⟫ < 0}

noncomputable instance (x y : V) : DecidablePred (· ∈ lune x y) := fun u =>
  inferInstanceAs (Decidable (0 < ⟪u, x⟫ ∧ ⟪u, y⟫ < 0))

theorem continuous_inner_left' (x : V) : Continuous fun u : V => ⟪u, x⟫ :=
  continuous_id.inner continuous_const

theorem isOpen_pos (x : V) : IsOpen {u : V | 0 < ⟪u, x⟫} :=
  isOpen_lt continuous_const (continuous_inner_left' x)

theorem isOpen_neg' (x : V) : IsOpen {u : V | ⟪u, x⟫ < 0} :=
  isOpen_lt (continuous_inner_left' x) continuous_const

theorem isOpen_lune (x y : V) : IsOpen (lune x y) :=
  (isOpen_pos x).inter (isOpen_neg' y)

theorem lune_self (x : V) : lune x x = ∅ := by
  ext u; simp only [lune, Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_and, not_lt]
  intro h; exact h.le

theorem lune_neg (x : V) : lune x (-x) = {u | 0 < ⟪u, x⟫} := by
  ext u; simp [lune, inner_neg_right]

theorem lune_smul_left {r : ℝ} (hr : 0 < r) (x y : V) : lune (r • x) y = lune x y := by
  ext u; simp only [lune, Set.mem_setOf_eq, inner_smul_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨pos_of_mul_pos_right h1 hr.le, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨mul_pos hr h1, h2⟩

theorem lune_smul_right {r : ℝ} (hr : 0 < r) (x y : V) : lune x (r • y) = lune x y := by
  ext u; simp only [lune, Set.mem_setOf_eq, inner_smul_right]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, neg_of_mul_neg_right h2 hr.le⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, mul_neg_of_pos_of_neg hr h2⟩

/-- A linear isometry carries lunes to lunes. -/
theorem preimage_lune (f : V ≃ₗᵢ[ℝ] V) (x y : V) :
    f ⁻¹' lune x y = lune (f.symm x) (f.symm y) := by
  ext u
  simp only [lune, Set.mem_preimage, Set.mem_setOf_eq]
  have hx : ⟪f u, x⟫ = ⟪u, f.symm x⟫ := by
    conv_lhs => rw [← f.apply_symm_apply x]
    exact f.inner_map_map u (f.symm x)
  have hy : ⟪f u, y⟫ = ⟪u, f.symm y⟫ := by
    conv_lhs => rw [← f.apply_symm_apply y]
    exact f.inner_map_map u (f.symm y)
  rw [hx, hy]


/-! ## 2. Rotation in a plane -/

section Rotation

variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

/-- The unit vector at angle `t` in the plane of `e₁, e₂`. -/
noncomputable def dir (e₁ e₂ : V) (t : ℝ) : V := cos t • e₁ + sin t • e₂

/-- Rotation by `t` in the plane of `e₁, e₂`, the identity on its orthogonal complement. -/
noncomputable def rotLin (e₁ e₂ : V) (t : ℝ) : V →ₗ[ℝ] V where
  toFun v := v + ((cos t - 1) * ⟪v, e₁⟫ - sin t * ⟪v, e₂⟫) • e₁
    + (sin t * ⟪v, e₁⟫ + (cos t - 1) * ⟪v, e₂⟫) • e₂
  map_add' v w := by
    simp only [inner_add_left]
    module
  map_smul' c v := by
    simp only [inner_smul_left, conj_trivial, RingHom.id_apply]
    module

include h₁ h₂ h₁₂ in
theorem rotLin_inner (t : ℝ) (v w : V) :
    ⟪rotLin e₁ e₂ t v, rotLin e₁ e₂ t w⟫ = ⟪v, w⟫ := by
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  have hcs := sin_sq_add_cos_sq t
  simp only [rotLin, LinearMap.coe_mk, AddHom.coe_mk, inner_add_left, inner_add_right,
    inner_smul_left, inner_smul_right, conj_trivial, e11, e22, h₁₂, e21,
    real_inner_comm w e₁, real_inner_comm w e₂]
  linear_combination (⟪v, e₁⟫ * ⟪w, e₁⟫ + ⟪v, e₂⟫ * ⟪w, e₂⟫) * hcs

variable [FiniteDimensional ℝ V]

/-- The rotation as a linear isometry equivalence. -/
noncomputable def rot (t : ℝ) : V ≃ₗᵢ[ℝ] V :=
  ((rotLin e₁ e₂ t).isometryOfInner (rotLin_inner h₁ h₂ h₁₂ t)).toLinearIsometryEquiv rfl

theorem rot_apply (t : ℝ) (v : V) : rot h₁ h₂ h₁₂ t v = rotLin e₁ e₂ t v := rfl

include h₁ h₂ h₁₂ in
theorem rot_dir (t s : ℝ) : rot h₁ h₂ h₁₂ t (dir e₁ e₂ s) = dir e₁ e₂ (t + s) := by
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  simp only [rot_apply, rotLin, dir, LinearMap.coe_mk, AddHom.coe_mk, inner_add_left,
    inner_smul_left, conj_trivial, e11, e22, h₁₂, e21, cos_add, sin_add]
  module

include h₁ h₂ h₁₂ in
theorem rot_symm_dir (t s : ℝ) :
    (rot h₁ h₂ h₁₂ t).symm (dir e₁ e₂ (t + s)) = dir e₁ e₂ s := by
  rw [← rot_dir h₁ h₂ h₁₂ t s, LinearIsometryEquiv.symm_apply_apply]

omit [FiniteDimensional ℝ V] in
theorem dir_zero : dir e₁ e₂ 0 = e₁ := by simp [dir]

omit [FiniteDimensional ℝ V] in
theorem dir_pi : dir e₁ e₂ π = -e₁ := by simp [dir]

end Rotation

/-! ## 3. Volume of a lune -/

section Volume

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- The open unit ball. -/
abbrev ball1 : Set V := Metric.ball (0 : V) 1

theorem volume_ball1_lt_top : volume (ball1 : Set V) < ⊤ := measure_ball_lt_top

/-- The volume of the part of the unit ball in a lune, as a real number. -/
noncomputable def luneVol (x y : V) : ℝ := (volume (ball1 ∩ lune x y)).toReal

/-- A hyperplane `⟪u, c⟫ = 0`, `c ≠ 0`, is null. -/
theorem volume_hyperplane {c : V} (hc : c ≠ 0) : volume {u : V | ⟪u, c⟫ = 0} = 0 := by
  have hs : {u : V | ⟪u, c⟫ = 0} = ((Submodule.span ℝ {c})ᗮ : Set V) := by
    ext u
    simp only [Set.mem_setOf_eq, SetLike.mem_coe, Submodule.mem_orthogonal_singleton_iff_inner_right,
      real_inner_comm u c]
  rw [hs]
  refine Measure.addHaar_submodule _ _ ?_
  intro htop
  have : c ∈ (Submodule.span ℝ {c})ᗮ := by rw [htop]; trivial
  rw [Submodule.mem_orthogonal_singleton_iff_inner_right, real_inner_self_eq_norm_sq] at this
  exact hc (norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp this))

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem preimage_ball1 (f : V ≃ₗᵢ[ℝ] V) : f ⁻¹' (ball1 : Set V) = ball1 := by
  ext u; simp [Metric.mem_ball, dist_zero_right]

theorem luneVol_preimage (f : V ≃ₗᵢ[ℝ] V) (x y : V) :
    luneVol (f.symm x) (f.symm y) = luneVol x y := by
  have h := (f.measurePreserving).measure_preimage (s := ball1 ∩ lune x y)
    (measurableSet_ball.inter (isOpen_lune x y).measurableSet).nullMeasurableSet
  rw [Set.preimage_inter, preimage_ball1, preimage_lune] at h
  unfold luneVol
  rw [h]

/-- Splitting a lune along an intermediate direction: if every `u` of `lune x z` off the
hyperplane of `y` lies in `lune x y ∪ lune y z`, and both of those lie in `lune x z`, the
volumes add. -/
theorem luneVol_split {x y z : V} (hy : y ≠ 0)
    (h1 : lune x y ⊆ lune x z) (h2 : lune y z ⊆ lune x z) :
    luneVol x z = luneVol x y + luneVol y z := by
  have hdisj : Disjoint (ball1 ∩ lune x y) (ball1 ∩ lune y z : Set V) := by
    rw [Set.disjoint_left]
    rintro u ⟨_, _, hu⟩ ⟨_, hu', _⟩
    exact absurd hu' (not_lt.mpr hu.le)
  have hm2 : MeasurableSet (ball1 ∩ lune y z : Set V) :=
    measurableSet_ball.inter (isOpen_lune y z).measurableSet
  have hU : volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V)
      = volume (ball1 ∩ lune x y : Set V) + volume (ball1 ∩ lune y z : Set V) :=
    measure_union hdisj hm2
  have hsub : (ball1 ∩ lune x z : Set V)
      ⊆ (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) ∪ {u | ⟪u, y⟫ = 0} := by
    rintro u ⟨hb, hx, hz⟩
    rcases lt_trichotomy ⟪u, y⟫ 0 with h | h | h
    · exact Or.inl (Or.inl ⟨hb, hx, h⟩)
    · exact Or.inr h
    · exact Or.inl (Or.inr ⟨hb, h, hz⟩)
  have hsup : (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V) ⊆ ball1 ∩ lune x z := by
    rintro u (⟨hb, hu⟩ | ⟨hb, hu⟩)
    · exact ⟨hb, h1 hu⟩
    · exact ⟨hb, h2 hu⟩
  have heq : volume (ball1 ∩ lune x z : Set V)
      = volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z : Set V) := by
    refine le_antisymm ?_ (measure_mono hsup)
    calc volume (ball1 ∩ lune x z : Set V)
        ≤ volume ((ball1 ∩ lune x y ∪ ball1 ∩ lune y z) ∪ {u | ⟪u, y⟫ = 0}) := measure_mono hsub
      _ ≤ volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) + volume {u : V | ⟪u, y⟫ = 0} :=
          measure_union_le _ _
      _ = volume (ball1 ∩ lune x y ∪ ball1 ∩ lune y z) := by
          rw [volume_hyperplane hy, add_zero]
  have hf1 : volume (ball1 ∩ lune x y : Set V) ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  have hf2 : volume (ball1 ∩ lune y z : Set V) ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  unfold luneVol
  rw [heq, hU, ENNReal.toReal_add hf1 hf2]

theorem luneVol_nonneg (x y : V) : 0 ≤ luneVol x y := ENNReal.toReal_nonneg

theorem luneVol_self (x : V) : luneVol x x = 0 := by simp [luneVol, lune_self]

/-- The half-ball `⟪u, x⟫ > 0` has half the volume of the ball. -/
theorem two_mul_luneVol_neg {x : V} (hx : x ≠ 0) :
    2 * luneVol x (-x) = (volume (ball1 : Set V)).toReal := by
  rw [luneVol, lune_neg]
  set P : Set V := ball1 ∩ {u | 0 < ⟪u, x⟫}
  set N : Set V := ball1 ∩ {u | ⟪u, x⟫ < 0}
  have hPN : volume N = volume P := by
    have hmp : MeasurePreserving (LinearIsometryEquiv.neg ℝ : V ≃ₗᵢ[ℝ] V) volume volume :=
      LinearIsometryEquiv.measurePreserving _
    have hmP : MeasurableSet P := measurableSet_ball.inter (isOpen_pos x).measurableSet
    have h := hmp.measure_preimage hmP.nullMeasurableSet
    have hpre : (LinearIsometryEquiv.neg ℝ : V ≃ₗᵢ[ℝ] V) ⁻¹' P = N := by
      ext u
      simp [P, N, inner_neg_left, Metric.mem_ball, dist_zero_right]
    rw [hpre] at h; exact h
  have hdisj : Disjoint P N := by
    rw [Set.disjoint_left]; rintro u ⟨_, hu⟩ ⟨_, hu'⟩
    simp only [Set.mem_setOf_eq] at hu hu'
    linarith
  have hmN : MeasurableSet N :=
    measurableSet_ball.inter (isOpen_neg' x).measurableSet
  have hball : volume (ball1 : Set V) = volume P + volume N := by
    rw [← measure_union hdisj hmN]
    refine le_antisymm ?_ (measure_mono (Set.union_subset Set.inter_subset_left
      Set.inter_subset_left))
    calc volume (ball1 : Set V) ≤ volume ((P ∪ N) ∪ {u | ⟪u, x⟫ = 0}) := by
          refine measure_mono ?_
          intro u hu
          rcases lt_trichotomy ⟪u, x⟫ 0 with h | h | h
          · exact Or.inl (Or.inr ⟨hu, h⟩)
          · exact Or.inr h
          · exact Or.inl (Or.inl ⟨hu, h⟩)
      _ ≤ volume (P ∪ N) + volume {u : V | ⟪u, x⟫ = 0} := measure_union_le _ _
      _ = volume (P ∪ N) := by rw [volume_hyperplane hx, add_zero]
  have hfP : volume P ≠ ⊤ :=
    (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  rw [hball, hPN, ENNReal.toReal_add hfP hfP]; ring

/-! ### The angle function in a plane -/

section Plane

variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

/-- `F t`: the volume of the ball in the lune between `e₁` and the direction at angle `t`. -/
noncomputable def luneF (e₁ e₂ : V) (t : ℝ) : ℝ := luneVol e₁ (dir e₁ e₂ t)

include h₁ h₂ h₁₂ in
omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem dir_ne_zero (t : ℝ) : dir e₁ e₂ t ≠ 0 := by
  intro h
  have e11 : ⟪e₁, e₁⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₁]; norm_num
  have e22 : ⟪e₂, e₂⟫ = 1 := by rw [real_inner_self_eq_norm_sq, h₂]; norm_num
  have e21 : ⟪e₂, e₁⟫ = 0 := by rw [real_inner_comm]; exact h₁₂
  have h' : ⟪dir e₁ e₂ t, dir e₁ e₂ t⟫ = 1 := by
    simp only [dir, inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      conj_trivial, e11, e22, h₁₂, e21]
    linear_combination sin_sq_add_cos_sq t
  rw [h, inner_zero_left] at h'; exact zero_ne_one h'

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem inner_dir_e₁ (t : ℝ) (u : V) :
    ⟪u, dir e₁ e₂ t⟫ = cos t * ⟪u, e₁⟫ + sin t * ⟪u, e₂⟫ := by
  simp [dir, inner_add_right, inner_smul_right]

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- `sin s · e₁ + sin t · dir (t + s) = sin (t + s) · dir t`, paired with any `u`. -/
theorem sine_rule (t s : ℝ) (u : V) :
    sin s * ⟪u, e₁⟫ + sin t * ⟪u, dir e₁ e₂ (t + s)⟫ = sin (t + s) * ⟪u, dir e₁ e₂ t⟫ := by
  rw [inner_dir_e₁, inner_dir_e₁, cos_add, sin_add]
  linear_combination (-(sin s * ⟪u, e₁⟫)) * sin_sq_add_cos_sq t

theorem luneF_zero : luneF e₁ e₂ 0 = 0 := by
  rw [luneF, dir_zero, luneVol_self]

include h₁ h₂ h₁₂ in
/-- Rotating by `t` carries the lune `(dir t, dir (t + s))` to `(e₁, dir s)`. -/
theorem luneVol_dir_dir (t s : ℝ) :
    luneVol (dir e₁ e₂ t) (dir e₁ e₂ (t + s)) = luneF e₁ e₂ s := by
  rw [luneF, ← luneVol_preimage (rot h₁ h₂ h₁₂ t), rot_symm_dir h₁ h₂ h₁₂]
  congr 1
  have := rot_symm_dir h₁ h₂ h₁₂ t 0
  rwa [add_zero, dir_zero] at this

include h₁ h₂ h₁₂ in
/-- **`F` is additive on `[0, π]`.** -/
theorem luneF_add {t s : ℝ} (ht : 0 ≤ t) (hs : 0 ≤ s) (hts : t + s ≤ π) :
    luneF e₁ e₂ (t + s) = luneF e₁ e₂ t + luneF e₁ e₂ s := by
  rcases ht.eq_or_lt with rfl | ht'
  · rw [zero_add, luneF_zero, zero_add]
  rcases hs.eq_or_lt with rfl | hs'
  · rw [add_zero, luneF_zero, add_zero]
  rw [← luneVol_dir_dir h₁ h₂ h₁₂ t s, luneF, luneF]
  have hy := dir_ne_zero h₁ h₂ h₁₂ (e₁ := e₁) (e₂ := e₂) t
  rcases hts.eq_or_lt with hπ | hπ
  · -- `t + s = π`: the far edge is `-e₁`
    rw [hπ, dir_pi]
    refine luneVol_split hy ?_ ?_
    · rintro u ⟨h1, _⟩; exact ⟨h1, by rw [inner_neg_right]; linarith⟩
    · rintro u ⟨h1, h2⟩
      rw [inner_neg_right] at h2
      exact ⟨by linarith, by rw [inner_neg_right]; linarith⟩
  · have st : 0 < sin t := sin_pos_of_pos_of_lt_pi ht' (by linarith)
    have ss : 0 < sin s := sin_pos_of_pos_of_lt_pi hs' (by linarith)
    have sts : 0 < sin (t + s) := sin_pos_of_pos_of_lt_pi (by linarith) hπ
    refine luneVol_split hy ?_ ?_
    · rintro u ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      have := sine_rule (e₁ := e₁) (e₂ := e₂) t s u
      by_contra hc; push_neg at hc
      nlinarith [mul_pos ss h1, mul_nonneg st.le hc, mul_neg_of_pos_of_neg sts h2]
    · rintro u ⟨h1, h2⟩
      refine ⟨?_, h2⟩
      have := sine_rule (e₁ := e₁) (e₂ := e₂) t s u
      by_contra hc; push_neg at hc
      nlinarith [mul_nonpos_of_nonneg_of_nonpos ss.le hc, mul_neg_of_pos_of_neg st h2,
        mul_pos sts h1]

end Plane

/-! ### A monotone additive function on `[0, π]` is linear -/

theorem linear_of_additive (F : ℝ → ℝ) (h0 : ∀ t, 0 ≤ t → t ≤ π → 0 ≤ F t)
    (hadd : ∀ t s, 0 ≤ t → 0 ≤ s → t + s ≤ π → F (t + s) = F t + F s) :
    ∀ t, 0 ≤ t → t ≤ π → F t = t / π * F π := by
  have hπ := pi_pos
  -- monotone
  have hmono : ∀ a b, 0 ≤ a → a ≤ b → b ≤ π → F a ≤ F b := by
    intro a b ha hab hb
    have := hadd a (b - a) ha (by linarith) (by linarith)
    rw [add_sub_cancel] at this
    rw [this]; linarith [h0 (b - a) (by linarith) (by linarith)]
  -- multiples of `π / n`
  have hmul : ∀ n : ℕ, 0 < n → ∀ k : ℕ, k ≤ n → F (k * (π / n)) = k * F (π / n) := by
    intro n hn k
    induction k with
    | zero => intro _; simp [show F 0 = 0 by have := hadd 0 0 le_rfl le_rfl (by linarith); simpa using this]
    | succ k ih =>
        intro hk
        have hpos : (0 : ℝ) < n := by exact_mod_cast hn
        have hk' : ((k : ℝ) + 1) * (π / n) ≤ π := by
          have h1 : ((k : ℝ) + 1) / n ≤ 1 := by
            rw [div_le_one hpos]; exact_mod_cast hk
          calc ((k : ℝ) + 1) * (π / n) = ((k + 1) / n) * π := by ring
            _ ≤ 1 * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = π := one_mul π
        have := hadd (k * (π / n)) (π / n) (by positivity) (by positivity) (by
          rw [show (k : ℝ) * (π / n) + π / n = ((k : ℝ) + 1) * (π / n) by ring]; exact hk')
        push_cast
        rw [show ((k : ℝ) + 1) * (π / n) = k * (π / n) + π / n by ring, this, ih (by omega)]
        ring
  intro t ht0 htπ
  -- squeeze: `|F t - t/π F π| ≤ F π / n` for every `n ≥ 1`
  have hFπ : 0 ≤ F π := h0 π hπ.le le_rfl
  have key : ∀ n : ℕ, 0 < n → |F t - t / π * F π| ≤ F π / n := by
    intro n hn
    have hpos : (0 : ℝ) < n := by exact_mod_cast hn
    have hπn : F π = n * F (π / n) := by
      have := hmul n hn n le_rfl
      rwa [mul_div_cancel₀ _ hpos.ne'] at this
    set k := ⌊t / π * n⌋₊ with hk
    have hk1 : (k : ℝ) ≤ t / π * n := Nat.floor_le (by positivity)
    have hk2 : t / π * n < k + 1 := Nat.lt_floor_add_one _
    have htπ1 : t / π ≤ 1 := (div_le_one hπ).mpr htπ
    have hkn : k ≤ n := by
      have : t / π * n ≤ n := by nlinarith
      exact_mod_cast hk1.trans this
    have hlo : (k : ℝ) * (π / n) ≤ t := by
      have h1 : (k : ℝ) / n ≤ t / π := by rw [div_le_iff₀ hpos]; linarith
      calc (k : ℝ) * (π / n) = (k / n) * π := by ring
        _ ≤ (t / π) * π := mul_le_mul_of_nonneg_right h1 hπ.le
        _ = t := div_mul_cancel₀ t hπ.ne'
    have hFlo : (k : ℝ) * F (π / n) ≤ F t := by
      rw [← hmul n hn k hkn]; exact hmono _ _ (by positivity) hlo htπ
    have hFhi : F t ≤ ((k : ℝ) + 1) * F (π / n) := by
      rcases Nat.lt_or_ge k n with hlt | hge
      · have hhi : t ≤ ((k : ℝ) + 1) * (π / n) := by
          have h1 : t / π ≤ ((k : ℝ) + 1) / n := by rw [le_div_iff₀ hpos]; linarith
          calc t = (t / π) * π := (div_mul_cancel₀ t hπ.ne').symm
            _ ≤ (((k : ℝ) + 1) / n) * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = ((k : ℝ) + 1) * (π / n) := by ring
        have := hmul n hn (k + 1) hlt
        push_cast at this
        rw [← this]
        exact hmono _ _ ht0 hhi (by
          have h1 : ((k : ℝ) + 1) / n ≤ 1 := by
            rw [div_le_one hpos]; exact_mod_cast hlt
          calc ((k : ℝ) + 1) * (π / n) = ((k + 1) / n) * π := by ring
            _ ≤ 1 * π := mul_le_mul_of_nonneg_right h1 hπ.le
            _ = π := one_mul π)
      · have hkn' : k = n := le_antisymm hkn hge
        have : F t ≤ F π := hmono _ _ ht0 htπ le_rfl
        rw [hπn] at this
        have hF0 : 0 ≤ F (π / n) := h0 _ (by positivity) (div_le_self hπ.le (by
          exact_mod_cast hn))
        rw [hkn']; nlinarith
    have hF0 : 0 ≤ F (π / n) := h0 _ (by positivity) (div_le_self hπ.le (by exact_mod_cast hn))
    have ht1 : t / π * F π = t / π * n * F (π / n) := by rw [hπn]; ring
    rw [abs_le, ht1, hπn, mul_div_cancel_left₀ _ hpos.ne']
    constructor <;> nlinarith
  -- conclude
  by_contra hne
  have hd : 0 < |F t - t / π * F π| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := exists_nat_gt (F π / |F t - t / π * F π|)
  have hn0 : 0 < n := by
    have : (0 : ℝ) < n := lt_of_le_of_lt (div_nonneg hFπ hd.le) hn
    exact_mod_cast this
  have h1 := key n hn0
  have hpos : (0 : ℝ) < n := by exact_mod_cast hn0
  rw [div_lt_iff₀ hd] at hn
  rw [le_div_iff₀ hpos] at h1
  linarith

/-- **The volume of a lune is proportional to its angle**:
`vol (B ∩ lune x y) = ∠(x, y)/(2π) · vol B` for nonzero `x, y`. -/
theorem luneVol_eq {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) :
    luneVol x y = angle x y / (2 * π) * (volume (ball1 : Set V)).toReal := by
  set x' := ‖x‖⁻¹ • x
  set y' := ‖y‖⁻¹ • y
  have px : 0 < ‖x‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hx)
  have py : 0 < ‖y‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hy)
  have hx1 : ‖x'‖ = 1 := norm_inv_norm_smul hx
  have hy1 : ‖y'‖ = 1 := norm_inv_norm_smul hy
  have hlune : lune x y = lune x' y' := by rw [lune_smul_left px, lune_smul_right py]
  have hang : angle x y = angle x' y' := by
    rw [angle_smul_left_of_pos _ _ px, angle_smul_right_of_pos _ _ py]
  have hL : luneVol x y = luneVol x' y' := by simp only [luneVol, hlune]
  rw [hL, hang]
  have hx0 : x' ≠ 0 := by intro h; rw [h, norm_zero] at hx1; exact zero_ne_one hx1
  set w := y' - ⟪y', x'⟫ • x'
  by_cases hw : w = 0
  · -- `y'` is `± x'`
    have hyx : y' = ⟪y', x'⟫ • x' := sub_eq_zero.mp hw
    have hc : ⟪y', x'⟫ ^ 2 = 1 := by
      have h := congrArg (fun v => ‖v‖) hyx
      simp only [norm_smul, hx1, hy1, mul_one, Real.norm_eq_abs] at h
      rw [← sq_abs, ← h]; norm_num
    rcases mul_self_eq_one_iff.mp (by nlinarith : ⟪y', x'⟫ * ⟪y', x'⟫ = 1) with h1 | h1
    · rw [h1, one_smul] at hyx
      rw [hyx, luneVol_self, angle_self hx0]; ring
    · rw [h1, neg_one_smul] at hyx
      have h2 := two_mul_luneVol_neg hx0
      rw [hyx, angle_self_neg_of_nonzero hx0, ← h2, div_mul_eq_mul_div,
        eq_div_iff (by positivity)]
      ring
  · set nn := ‖w‖⁻¹ • w
    have hw0 : 0 < ‖w‖ := norm_pos_iff.mpr hw
    have hn1 : ‖nn‖ = 1 := norm_inv_norm_smul hw
    have hxx : ⟪x', x'⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx1]; norm_num
    have hxn : ⟪x', nn⟫ = 0 := by
      simp only [nn, w, inner_smul_right, inner_sub_right, hxx, real_inner_comm y' x']
      ring
    set θ := angle x' y'
    have hcos : cos θ = ⟪y', x'⟫ := by
      simp only [θ]; rw [cos_angle, hx1, hy1, real_inner_comm]; simp
    have hsin : sin θ = ‖w‖ := by
      simp only [θ]; rw [angle_comm]; exact sin_angle_eq_norm_perp hy1 hx1
    have hdir : dir x' nn θ = y' := by
      simp only [dir, hcos, hsin, nn, smul_smul, mul_inv_cancel₀ hw0.ne', one_smul, w]
      abel
    have hF := linear_of_additive (luneF x' nn) (fun t _ _ => luneVol_nonneg _ _)
      (fun t s ht hs hts => luneF_add hx1 hn1 hxn ht hs hts) θ (angle_nonneg _ _)
      (angle_le_pi _ _)
    have hFπ : luneF x' nn π = luneVol x' (-x') := by rw [luneF, dir_pi]
    have h2 := two_mul_luneVol_neg hx0
    have hL : luneVol x' y' = luneF x' nn θ := by rw [luneF, hdir]
    rw [hL, hF, hFπ, ← h2, div_mul_eq_mul_div, div_mul_eq_mul_div,
      div_eq_div_iff (by positivity) (by positivity)]
    ring

end Volume

/-! ### Counting maxima: the Crofton bound -/

section Crofton

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
variable {n : ℕ}

/-- The `i`-th edge vector `p (i+1) - p i` of the closed polygon `p`. -/
def edge (p : Fin n → V) (i : Fin n) : V := p (finRotate n i) - p i

/-- The number of vertices of `p` at which the height `⟪u, ·⟫` has a strict local
maximum: the height rises along edge `i` and falls along edge `i+1`. -/
noncomputable def maxCount (p : Fin n → V) (u : V) : ℕ :=
  (Finset.univ.filter fun i => u ∈ lune (edge p i) (edge p (finRotate n i))).card

/-- A direction `u` is generic for `p` when the height is not constant on any edge. -/
def Generic (p : Fin n → V) (u : V) : Prop := ∀ i, ⟪u, edge p i⟫ ≠ 0

/-- The total curvature of the closed polygon `p`: the sum of its turning angles. -/
noncomputable def totalCurv (p : Fin n → V) : ℝ :=
  ∑ i, angle (edge p i) (edge p (finRotate n i))

theorem ae_generic (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) :
    ∀ᵐ u ∂(volume : Measure V), Generic p u := by
  unfold Generic
  rw [ae_all_iff]
  intro i
  rw [ae_iff]
  simpa only [not_not] using volume_hyperplane (he i)

omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem sum_indicator_eq_maxCount (p : Fin n → V) (u : V) :
    ∑ i, (lune (edge p i) (edge p (finRotate n i))).indicator (1 : V → ENNReal) u =
      (maxCount p u : ENNReal) := by
  simp only [maxCount, Set.indicator_apply, Pi.one_apply]
  rw [Finset.sum_boole]

/-- **Crofton's count.** If every generic height function of the closed polygon `p`
has at least `μ` local maxima, the ball volume times `μ` is at most the summed lune
volumes. -/
theorem nat_mul_volume_le (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) (μ : ℕ)
    (hμ : ∀ u, Generic p u → μ ≤ maxCount p u) :
    (μ : ENNReal) * volume (ball1 : Set V) ≤
      ∑ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) := by
  have hmeas : ∀ i, MeasurableSet (lune (edge p i) (edge p (finRotate n i))) :=
    fun i => (isOpen_lune _ _).measurableSet
  calc (μ : ENNReal) * volume (ball1 : Set V)
      = ∫⁻ _ in (ball1 : Set V), (μ : ENNReal) := (setLIntegral_const _ _).symm
    _ ≤ ∫⁻ u in (ball1 : Set V),
          ∑ i, (lune (edge p i) (edge p (finRotate n i))).indicator 1 u := by
        refine lintegral_mono_ae (ae_restrict_of_ae ((ae_generic p he).mono fun u hu => ?_))
        rw [sum_indicator_eq_maxCount]
        exact_mod_cast hμ u hu
    _ = ∑ i, ∫⁻ u in (ball1 : Set V),
          (lune (edge p i) (edge p (finRotate n i))).indicator 1 u :=
        lintegral_finset_sum _ fun i _ => measurable_one.indicator (hmeas i)
    _ = ∑ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [lintegral_indicator_one (hmeas i), Measure.restrict_apply (hmeas i),
          Set.inter_comm]

/-- **Milnor's total curvature bound** (Milnor 1950, Fáry 1949) for closed polygons:
if every generic height function has at least `μ` local maxima, the total curvature
is at least `2πμ`. -/
theorem two_pi_mul_le_totalCurv (p : Fin n → V) (he : ∀ i, edge p i ≠ 0) (μ : ℕ)
    (hμ : ∀ u, Generic p u → μ ≤ maxCount p u) :
    2 * π * μ ≤ totalCurv p := by
  set W := (volume (ball1 : Set V)).toReal
  have hW : 0 < W := ENNReal.toReal_pos (Metric.measure_ball_pos _ _ one_pos).ne'
    volume_ball1_lt_top.ne
  have hfin : ∀ i, volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i))) ≠ ⊤ :=
    fun i => (measure_mono Set.inter_subset_left |>.trans_lt volume_ball1_lt_top).ne
  have h := ENNReal.toReal_mono (ENNReal.sum_ne_top.mpr fun i _ => hfin i)
    (nat_mul_volume_le p he μ hμ)
  rw [ENNReal.toReal_mul, ENNReal.toReal_sum fun i _ => hfin i, ENNReal.toReal_natCast] at h
  have hsum : ∑ i, (volume (ball1 ∩ lune (edge p i) (edge p (finRotate n i)))).toReal =
      totalCurv p / (2 * π) * W := by
    simp only [totalCurv, Finset.sum_div, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => luneVol_eq (he i) (he _)
  rw [hsum] at h
  have h' : (μ : ℝ) ≤ totalCurv p / (2 * π) := le_of_mul_le_mul_right h hW
  rw [le_div_iff₀ (by positivity)] at h'
  linarith

omit [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
theorem sum_edge (p : Fin n → V) : ∑ i, edge p i = 0 := by
  simp only [edge, Finset.sum_sub_distrib]
  rw [Equiv.sum_comp (finRotate n) p, sub_self]

open Fin.NatCast in
omit [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V] in
/-- Every generic height function on a closed polygon has a local maximum. -/
theorem one_le_maxCount (p : Fin n → V) (hn : 0 < n) {u : V} (hu : Generic p u) :
    1 ≤ maxCount p u := by
  cases n with
  | zero => omega
  | succ m =>
  by_contra hlt
  have h0 : maxCount p u = 0 := by omega
  have hno : ∀ i, u ∉ lune (edge p i) (edge p (finRotate _ i)) := by
    intro i hi
    simp only [maxCount, Finset.card_eq_zero, Finset.filter_eq_empty_iff] at h0
    exact h0 (Finset.mem_univ i) hi
  have step : ∀ i, 0 < ⟪u, edge p i⟫ → 0 < ⟪u, edge p (finRotate _ i)⟫ := by
    intro i hi
    rcases (hu (finRotate _ i)).lt_or_gt with h | h
    · exact absurd ⟨hi, h⟩ (hno i)
    · exact h
  have hsum : ∑ i, ⟪u, edge p i⟫ = 0 := by rw [← inner_sum, sum_edge, inner_zero_right]
  obtain ⟨i, hi⟩ : ∃ i, 0 < ⟪u, edge p i⟫ := by
    by_contra h
    push_neg at h
    have : ∑ i, ⟪u, edge p i⟫ < 0 :=
      Finset.sum_neg (fun i _ => lt_of_le_of_ne (h i) (hu i)) Finset.univ_nonempty
    linarith
  have hall : ∀ k : ℕ, 0 < ⟪u, edge p (i + (k : Fin (m + 1)))⟫ := by
    intro k
    induction k with
    | zero => simpa using hi
    | succ k ih =>
      have := step _ ih
      rw [finRotate_succ_apply] at this
      rw [Nat.cast_succ, ← add_assoc]
      exact this
  have hpos : ∀ j, 0 < ⟪u, edge p j⟫ := fun j => by
    have := hall (j - i).val
    rwa [Fin.cast_val_eq_self, add_sub_cancel] at this
  have : 0 < ∑ i, ⟪u, edge p i⟫ := Finset.sum_pos (fun j _ => hpos j) Finset.univ_nonempty
  linarith

/-- Every closed polygon has `μ ≥ 1`, so the Crofton bound recovers Fenchel's `κ ≥ 2π`. -/
theorem two_pi_le_totalCurv (p : Fin n → V) (hn : 0 < n) (he : ∀ i, edge p i ≠ 0) :
    2 * π ≤ totalCurv p := by
  simpa using two_pi_mul_le_totalCurv p he 1 fun u hu => one_le_maxCount p hn hu

/-- Non-vacuity: the hypotheses are met by the doubled segment `0 → v → 0`. -/
example (v : V) (hv : v ≠ 0) : 2 * π ≤ totalCurv ![(0 : V), v] := by
  refine two_pi_le_totalCurv _ (by norm_num) fun i => ?_
  fin_cases i <;> simp [edge, finRotate_succ_apply, hv]

end Crofton

end QOU.Transcendental.Knot.MilnorCrofton
