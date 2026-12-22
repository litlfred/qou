import Mathlib.Analysis.Quaternion
import Mathlib.Topology.Compactification.OnePoint.Sphere
import QOU.Transcendental.MathlibExt.PrincipalBundle.Hemispheres
import QOU.Transcendental.MathlibExt.PrincipalBundle.SquareLift
import QOU.Transcendental.MathlibExt.SphereMapExtension

/-!
# A principal bundle over the 2-sphere is trivial when its group is a sphere of dimension at least 2

`trivial_of_group_sphere`: let `G` be a topological group homeomorphic to the unit sphere of a real
vector space `F` with `dim F > 2`. Then every principal `G`-bundle `π : P → ℙ¹(ℂ) = ℂ ∪ {∞}` has a
continuous global section `s`, and `(x, g) ↦ g • s x` is a homeomorphism `ℙ¹(ℂ) × G ≃ P` over the
base.

The case used in the paper is `G = SU(2)`. The first row of an element of `SU(2)` is a unit vector
`(a, b)` of `ℂ²`, and every unit vector is the first row of exactly one element, with second row
`(−b̄, ā)`, so `SU(2)` is the unit sphere of a space of real dimension `4`.
The unit quaternions, which are the same group, are the `example` at the end.

## The argument

Each closed hemisphere is the image of a square under a continuous map of the plane
(`exists_hemispheres`), so the bundle has a section over it (`exists_lift_square`). On the equator
the two sections differ by a continuous map from the circle to `G`. Since `2 < dim F` this map
extends to the plane (`exists_unit_extension`); this is where `π₁(G) = 0` enters. Multiplying the
lower section by the extension makes the two agree on the equator, and they glue.

The classical source is N. Steenrod, *The Topology of Fibre Bundles* (1951), §18: bundles over a
sphere are classified by their clutching maps.

Archimedean step: T3 trivial_of_group_sphere
-/

namespace PrincipalBundle

open Set Topology Metric

variable {G P : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace P] [MulAction G P]
  [ContinuousSMul G P]

/-- **A principal bundle over `ℙ¹(ℂ)` whose group is a sphere of dimension at least `2` is
trivial.** -/
theorem trivial_of_group_sphere {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ F] (hF : 2 < Module.finrank ℝ F) (h : G ≃ₜ sphere (0 : F) 1)
    {π : P → OnePoint ℂ} (hπ : IsPrincipalBundle G π) :
    ∃ s : OnePoint ℂ → P, Continuous s ∧ (∀ x, π (s x) = x) ∧
      ∃ Φ : OnePoint ℂ × G ≃ₜ P, (∀ x g, Φ (x, g) = g • s x) ∧ ∀ z, π (Φ z) = z.1 := by
  -- the base as the sphere in `ℝ³`
  let e : OnePoint ℂ ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 :=
    onePointEquivSphereOfFinrankEq (ι := Fin 3) (V := ℂ) (by simp [Complex.finrank_real_complex])
  obtain ⟨ρ, u, v, cρ, cu, cv, hsq, hu, hv, huv, hcirc⟩ := exists_hemispheres
  -- a section over each hemisphere
  obtain ⟨A, cA, hA⟩ := exists_lift_square hπ (e.symm.continuous.comp cu)
  obtain ⟨B, cB, hB⟩ := exists_lift_square hπ (e.symm.continuous.comp cv)
  obtain ⟨τ, cτ, hτ⟩ := hπ.translation
  set C : Set (ℝ × ℝ) := {z | z.1 ^ 2 + z.2 ^ 2 = 1} with hC
  have hCsq : C ⊆ Icc (-1) 1 ×ˢ Icc (-1) 1 := by
    intro z hz
    have hz' : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
    refine ⟨abs_le.1 (abs_le_one_iff_mul_self_le_one.2 ?_),
      abs_le.1 (abs_le_one_iff_mul_self_le_one.2 ?_)⟩ <;>
    nlinarith [sq_nonneg z.1, sq_nonneg z.2]
  have hfib : ∀ z ∈ C, π (B z) = π (A z) := fun z hz => by
    rw [hA z (hCsq hz), hB z (hCsq hz), Function.comp_apply, Function.comp_apply, huv z hz]
  -- the clutching map on the circle, and its extension to the plane
  have cg : ContinuousOn (fun z => τ (B z, A z)) C :=
    cτ.comp ((cB.mono hCsq).prodMk (cA.mono hCsq)) hfib
  obtain ⟨k, ck, hk1, hk⟩ := SphereMapExtension.exists_unit_extension (E := ℝ × ℝ)
    (by simpa using hF) (isClosed_eq (by fun_prop) continuous_const : IsClosed C)
    (g := fun z => (h (τ (B z, A z)) : F))
    ((continuous_subtype_val.comp h.continuous).comp_continuousOn cg)
    fun z _ => mem_sphere_zero_iff_norm.1 (h _).2
  let κ : ℝ × ℝ → G := fun z => h.symm ⟨k z, mem_sphere_zero_iff_norm.2 (hk1 z)⟩
  have cκ : Continuous κ := h.symm.continuous.comp (ck.subtype_mk _)
  have hκ : ∀ z ∈ C, κ z = τ (B z, A z) := fun z hz =>
    h.symm_apply_eq.2 (Subtype.ext (hk hz))
  -- the glued section, on the sphere in `ℝ³`
  have c2 : Continuous fun x : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 => x.1 2 :=
    (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous.comp continuous_subtype_val
  let t : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 → P := fun x =>
    if 0 ≤ x.1 2 then A (ρ x) else κ (ρ x) • B (ρ x)
  have ct : Continuous t := by
    refine Continuous.if_le (cA.comp_continuous cρ hsq)
      ((cκ.comp cρ).smul (cB.comp_continuous cρ hsq)) continuous_const c2 fun x hx => ?_
    have hz : ρ x ∈ C := hcirc x hx.symm
    rw [hκ _ hz]
    exact (hτ (B (ρ x), A (ρ x)) (hfib _ hz)).symm
  have ht : ∀ x, π (t x) = e.symm x := fun x => by
    by_cases hx : 0 ≤ x.1 2
    · simp only [t, hx, if_true]
      rw [hA _ (hsq x), Function.comp_apply, hu x hx]
    · simp only [t, hx, if_false]
      rw [hπ.proj_smul, hB _ (hsq x), Function.comp_apply, hv x (not_le.1 hx).le]
  have hs : ∀ x, π ((t ∘ e) x) = x := fun x => by simp [ht]
  exact ⟨t ∘ e, ct.comp e.continuous, hs, exists_trivialisation hπ (ct.comp e.continuous) hs⟩

/-- The group of unit quaternions satisfies the hypotheses, so its principal bundles over `ℙ¹(ℂ)`
have global sections. -/
example [MulAction (sphere (0 : Quaternion ℝ) 1) P] [ContinuousSMul (sphere (0 : Quaternion ℝ) 1) P]
    {π : P → OnePoint ℂ} (hπ : IsPrincipalBundle (sphere (0 : Quaternion ℝ) 1) π) :
    ∃ s : OnePoint ℂ → P, Continuous s ∧ ∀ x, π (s x) = x := by
  obtain ⟨s, hs, hs', -⟩ := trivial_of_group_sphere (F := Quaternion ℝ)
    (by rw [Quaternion.finrank_eq_four]; norm_num) (Homeomorph.refl _) hπ
  exact ⟨s, hs, hs'⟩

end PrincipalBundle
