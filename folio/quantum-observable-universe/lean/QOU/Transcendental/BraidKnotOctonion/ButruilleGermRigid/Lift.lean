import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.ExistsLocalInverse
import QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid.Congr

/-!
# A lift of a local homothety through itself is a nearly Kähler map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleGermRigid`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.IsNKHomothetyNear.lift`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

variable {N M : Type} [TopologicalSpace N] [ChartedSpace E6 N] [TopologicalSpace M]
  [ChartedSpace E6 M]

/-- **A lift of a local homothety through itself is a nearly Kähler map.** If `p ∘ f = p`, then `f`
preserves the metric and `J`. -/
theorem IsNKHomothetyNear.lift [IsManifold 𝓘(ℝ, E6) ∞ N] [IsManifold 𝓘(ℝ, E6) ∞ M]
    {SN : NKStructure N} {SM : NKStructure M} {c s : ℝ} (hc : 0 < c) {p : N → M}
    (hp : ∀ y, IsNKHomothetyNear SN SM c s p y) {f : N → N} (hf : Continuous f)
    (hpf : ∀ y, p (f y) = p y) (y : N) : IsNKHomothetyNear SN SN 1 1 f y := by
  have smooth (y : N) : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ f y := by
    obtain ⟨e, h1, h2, h3⟩ := (hp (f y)).exists_localInverse hc
    rw [hpf] at h3
    refine (h3.comp y (hp y).self_of_nhds.1).congr_of_eventuallyEq ?_
    filter_upwards [hf.continuousAt.eventually_mem (e.open_source.mem_nhds h1)] with z hz
    change f z = e.symm (p z)
    rw [← hpf z, h2 hz, e.left_inv hz]
  refine Eventually.of_forall fun z => ⟨smooth z, ?_⟩
  obtain ⟨k1, k2, k3⟩ := (hp z).self_of_nhds
  obtain ⟨l1, l2, l3⟩ := (hp (f z)).self_of_nhds
  have hpf' : p ∘ f = p := funext hpf
  have h4 := mfderiv_comp z (l1.mdifferentiableAt (by simp))
    ((smooth z).mdifferentiableAt (by simp))
  rw [hpf'] at h4
  have h5 (v : E6) : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p z v =
      mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p (f z) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z v) :=
    DFunLike.congr_fun h4 v
  have inj (v : E6) (hv : mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p (f z) v = (0 : E6)) : v = 0 := by
    by_contra hne
    have h := l2 v v
    rw [hv] at h
    exact (mul_pos hc (SN.g_pos _ v hne)).ne ((map_zero (SM.g _ _)).symm.trans h)
  constructor
  · intro v w
    have e1 := k2 v w
    have e2 := congrArg₂ (fun a b : E6 => (SM.g (p (f z)) : E6 →L[ℝ] E6 →L[ℝ] ℝ) a b) (h5 v) (h5 w)
    have e3 := congrArg (fun q => (SM.g q : E6 →L[ℝ] E6 →L[ℝ] ℝ)
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p z v) (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p z w)) (hpf z)
    rw [one_mul]
    exact mul_left_cancel₀ hc.ne' ((l2 _ _).symm.trans (e2.symm.trans (e3.trans e1)))
  · intro v
    rw [one_smul]
    refine sub_eq_zero.mp (inj _ ?_)
    refine (map_sub (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p (f z)) _ _).trans ?_
    have e1 := k3 v
    have e2 := l3 (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) f z v)
    have e3 := congrArg (fun q => (s • (SM.J q : E6 →L[ℝ] E6)
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) p z v) : E6)) (hpf z)
    have e4 := congrArg (fun a : E6 => s • (SM.J (p (f z)) : E6 →L[ℝ] E6) a) (h5 v)
    exact sub_eq_zero.mpr
      ((h5 (SN.J z v)).symm.trans (e1.trans (e3.symm.trans (e4.trans e2.symm))))

end QOU.Eightfold.ButruilleNK
