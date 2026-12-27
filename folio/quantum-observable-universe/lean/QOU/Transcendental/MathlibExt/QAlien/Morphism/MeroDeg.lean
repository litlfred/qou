import QOU.Transcendental.MathlibExt.QAlien.Unique


/-!
# Morphisms respect the filtration by the slopes: `mero_deg`

A step of `Morphism`.

Archimedean step: T1 mero_deg
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

/-- A morphism `f : A → B` of `q`-difference modules over the germs of meromorphic functions at `0`:
`f(q z) A(z) = B(z) f(z)`. By this equation a germ extends to `ℂ \ {0}`, since `|q| > 1`. -/
structure IsMorphism (q : ℂ) (A B : QModule) (f : ℂ → A.E →L[ℂ] B.E) : Prop where
  holo : DifferentiableOn ℂ f {0}ᶜ
  mero : MeromorphicAt f 0
  intertwine : ∀ z, z ≠ 0 → (f (q * z)).comp (A.mat z) = (B.mat z).comp (f z)

end QModule

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- The part of a meromorphic family which lowers the slope by `δ` is meromorphic. -/
theorem mero_deg {f : ℂ → A.E →L[ℂ] B.E} (hf : MeromorphicAt f 0) (δ : ℤ) :
    MeromorphicAt (fun z => deg A.σ B.σ δ (f z)) 0 := by
  let L : (A.E →L[ℂ] B.E) →ₗ[ℂ] (A.E →L[ℂ] B.E) :=
    { toFun := deg A.σ B.σ δ
      map_add' := fun X Y => by
        simp only [deg, ContinuousLinearMap.add_comp, ContinuousLinearMap.comp_add,
          Finset.sum_add_distrib]
      map_smul' := fun a X => by
        simp only [deg, ContinuousLinearMap.smul_comp, ContinuousLinearMap.comp_smul,
          Finset.smul_sum, RingHom.id_apply] }
  obtain ⟨n, hn⟩ := hf
  refine ⟨n, ((LinearMap.toContinuousLinearMap L).analyticAt _ |>.comp hn).congr
    (.of_forall fun z => ?_)⟩
  exact (LinearMap.toContinuousLinearMap L).map_smul _ _

end QModule

end MathlibExt.QAlien
