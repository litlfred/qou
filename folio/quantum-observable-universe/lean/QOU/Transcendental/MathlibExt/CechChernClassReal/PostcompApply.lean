import MathlibExt.CechChernClass
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Instances.Int

/-!
# `CechChernClassReal`, step 1 of 13: `postcomp_apply`

Split from `QOU.Transcendental.MathlibExt.CechChernClassReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CechChernClassReal.lean`.

Archimedean step: T1 postcomp_apply
-/

set_option autoImplicit false

/-!
# Transcendental `U(1)` Exponential Sequence (`2π`, `Circle.exp`) & Kummer Cochain Obstruction

Analytic/transcendental companion to `MathlibExt/CechChernClass.lean` (`qou-bvxd`, `qou-dk7p`).

-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou items 2-3
-/

universe w' w v u

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension

namespace Cech

section Postcomp
variable (X : Type w) [TopologicalSpace X]

/-- Postcomposition with a continuous homomorphism, as a morphism of presheaves. -/
def postcomp {G H : Type w} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace H] [Group H] [IsTopologicalGroup H] (φ : G →* H) (hφ : Continuous φ) :
    contPresheaf X G ⟶ contPresheaf X H where
  app V := GrpCat.ofHom (φ.compLeftContinuous (α := V.unop) hφ)
  naturality _ _ _ := by ext; rfl

variable {X}

theorem postcomp_apply {G H : Type w} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [TopologicalSpace H] [Group H] [IsTopologicalGroup H] (φ : G →* H) (hφ : Continuous φ)
    (V : (Opens X)ᵒᵖ) (f : (contPresheaf X G).obj V) (x : V.unop) :
    sec ((postcomp X φ hφ).app V f) x = φ (sec f x) := rfl

end Postcomp

end Cech

end CentralExtension
