import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Comp
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.EqOfJet
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.OfAut
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ExistsSection

/-!
# Two homogeneous nearly Kähler 6-manifolds with the same infinitesimal data are locally homothetic

Let `A a` be automorphisms of a nearly Kähler 6-manifold `N` that depend on a parameter `a` near `0`,
with `A 0 = 1`. The derivative of the orbit map `a ↦ A a o` at `a` is `d(A a) ∘ ϑ a`, where `ϑ a` maps
the parameters to the tangent space at `o` (`IsOrbitFamily`). Let `B a` be a second family on `M` with
the point `x` and the forms `ϑ'`. Assume `ϑ' = T ∘ ϑ`, where `T` is a homothety of the tangent
spaces at `o` and `x`, and let `ϑ 0` be surjective.

Then `f (A a o) = B a x` defines a local homothety `f` near `o`, and `f ∘ A a = B a ∘ f` near `o`
(`exists_local_homothety`). Both sides are local homotheties with the same first jet at `o`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_local_homothety`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- A family of automorphisms with the logarithmic derivative `ϑ` of its orbit map at `x`. -/
structure IsOrbitFamily {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] (S : NKStructure M)
    (x : M) (A : W → M ≃ₜ M) (ϑ : W → W →L[ℝ] E6) : Prop where
  zero : ∀ z, A 0 z = z
  aut : ∀ᶠ a in 𝓝 0, IsNKAut S (A a)
  smooth : ∀ᶠ a in 𝓝 0, ContMDiffAt 𝓘(ℝ, W) 𝓘(ℝ, E6) ∞ (fun a => A a x) a
  deriv : ∀ᶠ a in 𝓝 0, HasMFDerivAt 𝓘(ℝ, W) 𝓘(ℝ, E6) (fun a => A a x) a
    ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A a) x : E6 →L[ℝ] E6).comp (ϑ a))

/-- **Two homogeneous nearly Kähler 6-manifolds with the same infinitesimal data are locally
homothetic.** -/
theorem exists_local_homothety {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N]
    [IsManifold 𝓘(ℝ, E6) ∞ N] [TopologicalSpace M] [ChartedSpace E6 M] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {o : N} {x : M} {A : W → N ≃ₜ N} {B : W → M ≃ₜ M}
    {ϑ ϑ' : W → W →L[ℝ] E6} (hA : IsOrbitFamily SN o A ϑ) (hB : IsOrbitFamily SM x B ϑ')
    (hs : Function.Surjective (ϑ 0)) {T : E6 →L[ℝ] E6} (hT : ∀ᶠ a in 𝓝 0, ϑ' a = T.comp (ϑ a))
    {c s : ℝ} (hc : 0 < c) (hTg : ∀ v w, SM.g x (T v) (T w) = c * SN.g o v w)
    (hTJ : ∀ v, T (SN.J o v) = s • SM.J x (T v)) :
    ∃ U : Set N, IsOpen U ∧ o ∈ U ∧ ∃ f : N → M, (∀ y ∈ U, IsNKHomothetyNear SN SM c s f y) ∧
      ∀ u ∈ U, ∃ a, A a o = u ∧ IsNKAut SM (B a) ∧ f ∘ A a =ᶠ[𝓝 o] B a ∘ f := by
  have D0 {K : Type} [TopologicalSpace K] [ChartedSpace E6 K] {A : K ≃ₜ K} (h : ∀ z, A z = z)
      (z : K) (v : E6) : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) A z v = v := by
    have : ⇑A = id := funext h
    rw [this, mfderiv_id]; rfl
  obtain ⟨σ, σ0, hσ⟩ := exists_section (hA.zero o) hA.smooth hA.deriv.self_of_nhds (by
    intro v
    obtain ⟨w, hw⟩ := hs v
    exact ⟨w, (D0 hA.zero o _).trans hw⟩)
  have cσ : Tendsto σ (𝓝 o) (𝓝 0) := by
    simpa only [σ0] using hσ.self_of_nhds.1.continuousAt.tendsto
  let f (y : N) : M := B (σ y) x
  -- the derivative of `f`
  have key : ∀ᶠ y in 𝓝 o, A (σ y) o = y ∧ IsNKAut SN (A (σ y)) ∧ IsNKAut SM (B (σ y)) ∧
      ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ f y ∧
      Function.Surjective (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o : E6 →L[ℝ] E6) ∧
      ∀ v : E6, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o v) =
        mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ y)) x (T v) := by
    filter_upwards [hσ.eventually_nhds, cσ.eventually hA.aut, cσ.eventually hB.aut,
      cσ.eventually hB.smooth, cσ.eventually hA.deriv, cσ.eventually hB.deriv,
      cσ.eventually hT] with y h1 h2 h3 h4 h5 h6 h7
    obtain ⟨k1, k2⟩ := h1.self_of_nhds
    let Dσ : E6 →L[ℝ] W := mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, W) σ y
    have dσ : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, W) σ y Dσ := (k1.mdifferentiableAt (by simp)).hasMFDerivAt
    have k3 : ∀ v : E6, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o (ϑ (σ y) (Dσ v)) = v := by
      have e1 := (h5.comp y dσ).congr_of_eventuallyEq
        (f₁ := id) (by filter_upwards [h1] with z hz using hz.2.symm)
      exact fun v => (DFunLike.congr_fun (hasMFDerivAt_unique e1 (hasMFDerivAt_id y)) v : _)
    have k4 : ∀ v : E6, mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y v =
        mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ y)) x (T (ϑ (σ y) (Dσ v))) := by
      intro v
      have e1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) f y _ := h6.comp y dσ
      rw [e1.mfderiv, h7]
      rfl
    refine ⟨k2, h2, h3, ContMDiffAt.comp (I' := 𝓘(ℝ, W)) y h4 k1, fun v => ⟨_, k3 v⟩, fun v => ?_⟩
    rw [k4]
    congr 2
    have e2 := k3 (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o v)
    by_contra hne
    have e3 := SN.g_pos o _ (sub_ne_zero.mpr hne)
    rw [← h2.1.2.1] at e3
    have e4 : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o (ϑ (σ y)
        (Dσ (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o v)) - v) = (0 : E6) :=
      (map_sub (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ y)) o) _ _).trans (sub_eq_zero.mpr e2)
    rw [e4] at e3
    exact e3.ne' (map_zero _)
  obtain ⟨U, hU, hUo, hoU⟩ := mem_nhds_iff.mp key
  have hom : ∀ y ∈ U, IsNKHomothetyNear SN SM c s f y := by
    intro y hy
    filter_upwards [hUo.mem_nhds hy] with z hz
    obtain ⟨k1, k2, k3, k4, k5, k6⟩ := hU hz
    refine ⟨k4, fun v w => ?_, fun v => ?_⟩
    · obtain ⟨v, rfl⟩ := k5 v
      obtain ⟨w, rfl⟩ := k5 w
      have e1 := k2.1.2.1 o v w
      rw [k1] at e1
      refine Eq.trans ?_ (congrArg (c * ·) e1).symm
      rw [← hTg, ← k3.1.2.1 x (T v) (T w)]
      exact congrArg₂ (fun a b : E6 => SM.g (f z) a b) (k6 v) (k6 w)
    · obtain ⟨v, rfl⟩ := k5 v
      have e1 := k2.1.2.2 o v
      rw [k1] at e1
      have e2 : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z (SN.J z
          (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (A (σ z)) o v)) =
          mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ z)) x (T (SN.J o v)) :=
        (congrArg (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z) e1.symm).trans (k6 _)
      refine e2.trans ?_
      rw [hTJ]
      refine (map_smul (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ z)) x) s _).trans ?_
      refine congrArg (s • ·) ((k3.1.2.2 x (T v)).trans ?_)
      exact congrArg (SM.J (f z)) (k6 v).symm
  refine ⟨U, hUo, hoU, f, hom, fun u hu => ⟨σ u, (hU hu).1, (hU hu).2.2.1, ?_⟩⟩
  obtain ⟨k1, k2, k3, k4, k5, k6⟩ := hU hu
  obtain ⟨l1, l2, l3, l4, l5, l6⟩ := hU hoU
  have fo : f o = x := by change B (σ o) x = x; rw [σ0]; exact hB.zero x
  have h1 : IsNKHomothetyNear SN SM c s (f ∘ A (σ u)) o := by
    have := (hom _ (by rw [k1]; exact hu)).comp (isNKHomothetyNear_iff.mpr k2.1 o)
    rwa [mul_one, mul_one] at this
  have h2 : IsNKHomothetyNear SN SM c s (B (σ u) ∘ f) o := by
    have := (isNKHomothetyNear_iff.mpr k3.1 (f o)).comp (hom o hoU)
    rwa [one_mul, one_mul] at this
  refine h1.eq_of_jet hc h2 ?_ ?_
  · change f (A (σ u) o) = B (σ u) (f o)
    rw [k1, fo]
  · have e1 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) f (A (σ u) o) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f u) := by
      rw [k1]; exact (k4.mdifferentiableAt (by simp)).hasMFDerivAt
    have e2 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ u)) (f o)
        (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ u)) x) := by
      rw [fo]; exact ((k3.1.1 x).mdifferentiableAt (by simp)).hasMFDerivAt
    rw [(e1.comp o ((k2.1.1 o).mdifferentiableAt (by simp)).hasMFDerivAt).mfderiv,
      (e2.comp o (l4.mdifferentiableAt (by simp)).hasMFDerivAt).mfderiv]
    ext1 v
    refine (k6 v).trans (congrArg (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (B (σ u)) x) ?_)
    have e3 := l6 v
    rw [σ0] at e3
    exact ((congrArg (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f o) (D0 hA.zero o v)).symm.trans
      (e3.trans (D0 hB.zero x (T v)))).symm

end QOU.Eightfold.ButruilleNK
