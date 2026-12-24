import Mathlib.Analysis.InnerProductSpace.Projection.Submodule
import Mathlib.Topology.Homotopy.Lifting

/-!
# Maps from a sphere lift to a covering

Archimedean step: T3 `MathlibExt.SplitSphere.exists_lift`

Let `S` be the unit sphere of a real inner product space `W` and `u` a unit vector, and suppose that
the equator of `u` is connected and compact. Every continuous map from `S` to a space lifts to each
covering of that space (`MathlibExt.SplitSphere.exists_lift`).

**Why.** `S` is a quotient of `[0, 1] × A`, where `A` is the equator: `(t, a)` goes to the point of
height `2t - 1` over `a` (`polar`). The map from `[0, 1] × A` lifts, starting from a constant, by
homotopy lifting. At height `-1` the lift is constant by the choice of the start. At height `1` it
is a map from the connected space `A` to a fibre, so it is constant too. So the lift descends to
`S`.
-/

set_option autoImplicit false

namespace MathlibExt.SplitSphere

open Metric Set
open scoped unitInterval

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W]

/-- The point of the unit sphere at the height `s` over the point `a` of the equator of `u`. -/
noncomputable def polar (u a : W) (s : ℝ) : W := √(1 - s ^ 2) • a + s • u

/-- **Maps from a sphere lift to a covering**, for a sphere whose equator is connected. -/
theorem exists_lift {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {p : Y → X} (hp : IsCoveringMap p)
    (hsurj : Function.Surjective p) {u : W} (hu : ‖u‖ = 1) (hc : IsPreconnected (sphere (0 : (ℝ ∙ u)ᗮ) 1))
    (hne : (sphere (0 : (ℝ ∙ u)ᗮ) 1).Nonempty) [CompactSpace (sphere (0 : (ℝ ∙ u)ᗮ) 1)]
    (f : C(sphere (0 : W) 1, X)) :
    ∃ g : sphere (0 : W) 1 → Y, Continuous g ∧ ∀ x, p (g x) = f x := by
  have norm_polar : ∀ {a : W}, ‖a‖ = 1 → inner ℝ a u = 0 → ∀ {s : ℝ}, s ^ 2 ≤ 1 →
      ‖polar u a s‖ = 1 := by
    intro a ha h s hs
    have h1 : ‖polar u a s‖ ^ 2 = 1 := by
      rw [polar, norm_add_sq_real, norm_smul, norm_smul, inner_smul_left, inner_smul_right, h, hu, ha, mul_one,
        mul_one, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs, Real.sq_sqrt (by linarith)]
      simp
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).mp h1
  have inner_polar : ∀ {a : W}, inner ℝ a u = 0 → ∀ s : ℝ, inner ℝ (polar u a s) u = s := by
    intro a h s
    rw [polar, inner_add_left, inner_smul_left, inner_smul_left, h, real_inner_self_eq_norm_sq, hu]
    simp
  let A := sphere (0 : (ℝ ∙ u)ᗮ) 1
  haveI : PreconnectedSpace A := Subtype.preconnectedSpace hc
  haveI : Nonempty A := hne.to_subtype
  have hA : ∀ a : A, ‖((a : (ℝ ∙ u)ᗮ) : W)‖ = 1 := fun a => mem_sphere_zero_iff_norm.mp a.2
  have hAu : ∀ a : A, inner ℝ ((a : (ℝ ∙ u)ᗮ) : W) u = 0 := fun a =>
    Submodule.mem_orthogonal_singleton_iff_inner_left.mp (a : (ℝ ∙ u)ᗮ).2
  have hI : ∀ t : I, (2 * (t : ℝ) - 1) ^ 2 ≤ 1 := fun t => by nlinarith [t.2.1, t.2.2]
  let Q : C(I × A, sphere (0 : W) 1) :=
    ⟨fun z => ⟨polar u (z.2 : (ℝ ∙ u)ᗮ) (2 * (z.1 : ℝ) - 1),
      mem_sphere_zero_iff_norm.mpr (norm_polar (hA z.2) (hAu z.2) (hI z.1))⟩, by unfold polar; fun_prop⟩
  have hQ : ∀ z, ((Q z : sphere (0 : W) 1) : W) = polar u (z.2 : (ℝ ∙ u)ᗮ) (2 * (z.1 : ℝ) - 1) := fun _ => rfl
  have h0 : ∀ a a' : A, Q (0, a) = Q (0, a') := fun a a' => Subtype.ext (by
    rw [hQ, hQ, polar, polar]; norm_num)
  have h1 : ∀ a a' : A, Q (1, a) = Q (1, a') := fun a a' => Subtype.ext (by
    rw [hQ, hQ, polar, polar]; norm_num)
  obtain ⟨a₀⟩ := ‹Nonempty A›
  obtain ⟨y₀, hy₀⟩ := hsurj (f (Q (0, a₀)))
  let H : C(I × A, X) := f.comp Q
  have H0 : ∀ a, H (0, a) = p (ContinuousMap.const A y₀ a) := fun a => by
    change f (Q (0, a)) = p y₀
    rw [hy₀, h0 a a₀]
  let G := hp.liftHomotopy H (ContinuousMap.const A y₀) H0
  have hG : ∀ z, p (G z) = f (Q z) := fun z => congrFun (hp.liftHomotopy_lifts H _ H0) z
  have G0 : ∀ a, G (0, a) = y₀ := fun a => hp.liftHomotopy_zero H _ H0 a
  have G1 : ∀ a a', G (1, a) = G (1, a') := fun a a' => by
    have hc1 : Continuous fun a : A => G (1, a) := G.continuous.comp (by fun_prop)
    have h2 := hp.eq_of_comp_eq hc1 continuous_const (by
      funext b
      change p (G (1, b)) = p (G (1, a'))
      rw [hG, hG, h1 b a']) a' rfl
    exact congrFun h2 a
  have hfib : ∀ z z', Q z = Q z' → G z = G z' := by
    rintro ⟨t, a⟩ ⟨t', a'⟩ h
    have h2 := congrArg (Subtype.val : sphere (0 : W) 1 → W) h
    rw [hQ, hQ] at h2
    have h3 : (t : ℝ) = t' := by
      have := congrArg (fun w => inner ℝ w u) h2
      simp only [inner_polar (hAu _)] at this
      linarith
    obtain rfl : t = t' := Subtype.ext h3
    by_cases ht0 : t = 0
    · subst ht0; rw [G0, G0]
    by_cases ht1 : t = 1
    · subst ht1; exact G1 a a'
    · have h4 : 0 < 1 - (2 * (t : ℝ) - 1) ^ 2 := by
        have h5 : 0 < (t : ℝ) := lt_of_le_of_ne t.2.1 fun h => ht0 (Subtype.ext h.symm)
        have h6 : (t : ℝ) < 1 := lt_of_le_of_ne t.2.2 fun h => ht1 (Subtype.ext h)
        nlinarith
      have h5 : ((a : (ℝ ∙ u)ᗮ) : W) = ((a' : (ℝ ∙ u)ᗮ) : W) :=
        smul_right_injective W (Real.sqrt_pos.mpr h4).ne' (add_right_cancel h2)
      rw [show a = a' from Subtype.ext (Subtype.ext h5)]
  have hQs : Function.Surjective Q := by
    intro x
    have hx : ‖(x : W)‖ = 1 := mem_sphere_zero_iff_norm.mp x.2
    set s : ℝ := inner ℝ (x : W) u with hs
    have hs1 : |s| ≤ 1 := by
      have := abs_real_inner_le_norm (x : W) u
      rwa [hx, hu, mul_one] at this
    obtain ⟨hs2, hs3⟩ := abs_le.mp hs1
    let t : I := ⟨(s + 1) / 2, by constructor <;> linarith⟩
    have ht : 2 * (t : ℝ) - 1 = s := by change 2 * ((s + 1) / 2) - 1 = s; ring
    have hb : (x : W) - s • u ∈ (ℝ ∙ u)ᗮ := by
      rw [Submodule.mem_orthogonal_singleton_iff_inner_left, inner_sub_left, inner_smul_left,
        real_inner_self_eq_norm_sq, hu, ← hs]
      simp
    have hbn : ‖(x : W) - s • u‖ ^ 2 = 1 - s ^ 2 := by
      rw [norm_sub_sq_real, hx, inner_smul_right, norm_smul, hu, ← hs, mul_one, Real.norm_eq_abs, sq_abs]; ring
    have hbn' : ‖(x : W) - s • u‖ = √(1 - s ^ 2) := by rw [← hbn, Real.sqrt_sq (norm_nonneg _)]
    by_cases h2 : 1 - s ^ 2 = 0
    · refine ⟨(t, a₀), Subtype.ext ?_⟩
      have h3 : (x : W) - s • u = 0 := by
        rw [← norm_eq_zero, hbn', h2, Real.sqrt_zero]
      rw [hQ, polar, ht, h2, Real.sqrt_zero, zero_smul, zero_add]
      exact (sub_eq_zero.mp h3).symm
    · have h3 : √(1 - s ^ 2) ≠ 0 := fun h4 => h2 (by
        rw [← hbn, hbn', h4]; norm_num)
      let a : (ℝ ∙ u)ᗮ := (√(1 - s ^ 2))⁻¹ • ⟨(x : W) - s • u, hb⟩
      have ha : a ∈ sphere (0 : (ℝ ∙ u)ᗮ) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, Submodule.coe_norm]
        change _ * ‖(x : W) - s • u‖ = 1
        rw [hbn', norm_inv, Real.norm_of_nonneg (Real.sqrt_nonneg _), inv_mul_cancel₀ h3]
      refine ⟨(t, ⟨a, ha⟩), Subtype.ext ?_⟩
      rw [hQ, polar, ht]
      change √(1 - s ^ 2) • ((√(1 - s ^ 2))⁻¹ • ((x : W) - s • u)) + s • u = x
      rw [smul_smul, mul_inv_cancel₀ h3, one_smul, sub_add_cancel]
  have hq : Topology.IsQuotientMap Q := Q.continuous.isClosedMap.isQuotientMap Q.continuous hQs
  refine ⟨hq.lift G hfib, (hq.lift G hfib).continuous, fun x => ?_⟩
  obtain ⟨z, rfl⟩ := hQs x
  rw [← hG z]
  exact congrArg p (congrFun (congrArg DFunLike.coe (hq.lift_comp G hfib)) z)

end MathlibExt.SplitSphere
