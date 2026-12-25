import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import QOU.Transcendental.MathlibExt.CechRealLiftRefinement.ExistsRefinementIsRealLift

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Čech first Chern class does not depend on the refinement

Bean `qou-bvxd`. `CechRealLiftRefinement` shows that on a paracompact Hausdorff
space every `U(1)`-cocycle `γ` on an open cover `𝒰` has a local real lift on
some open refinement, so `cechChern` (`MathlibExt.CechChernClassH2`) is defined
there. This file shows that the resulting class in `Ȟ²(X; C(-,ℤ))` does not
depend on which refinement and which lift were chosen. So `c₁` is a
well-defined invariant of `γ`.

## The argument

Take two open refinements `𝒱₁, 𝒱₂` of `𝒰` with real lifts `ξ₁, ξ₂` of the
pulled-back cocycles.

1. Pass to the common refinement `𝒲 = {V¹ ∩ V²}` (`cechChern_pull`). There the
   two pullbacks are `γ_{R₁p R₁q}` and `γ_{R₂p R₂q}` for two index maps `R₁, R₂`.
2. **Gauge relation** (`pull_gauge`): `γ_{R₂p R₂q} = h_p · γ_{R₁p R₁q} · h_q⁻¹`
   with `h_p = γ_{R₂p R₁p}`. This is the cocycle identity, used twice.
3. **Local logarithms of `h`** (`exists_refinement_gaugeLift`): each `h_p` is
   within `1/2` of its value at `x` on a neighbourhood of `x`, and so has a
   continuous real logarithm `s` there. Refine to these neighbourhoods. This
   step needs no paracompactness: a 0-cochain has no overlaps to control.
4. Gauge invariance (`chernH2_conj`) gives equal classes on that refinement.

## Results

* `cechChern_indep_refinement`: any space, any open cover `𝒰`, and any two open
  refinements with real lifts give the same class in `Ȟ²`.
* `exists_unique_cechChern`: on a paracompact Hausdorff space, every
  `U(1)`-cocycle `γ` on an open cover has a class `c ∈ Ȟ²` that **every**
  open refinement with a real lift computes.

Sorry-free. It uses continuity and the norm on `ℂ`, hence the location under
`QOU/Transcendental/`.

Archimedean step: T3 `circle_ne_neg`. The remaining 4 statement(s) of this file are one per module in the `CechChernRefinementIndep/` chain; import `QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern` for all of them.

-/

-- Ref: [manuscript] lifting-and-descent, thm:qu-to-qou item 2 (c₁ well defined on Ȟ¹)

open CategoryTheory Opposite TopologicalSpace Filter Topology CentralExtension.CechGerbe

namespace CentralExtension

namespace Cech

variable {X : Type} [TopologicalSpace X]

/-! ### Step 2: the gauge relation between two pullbacks -/

section Gauge

variable {I K : Type} {U : I → Opens X} {W : K → Opens X}
  (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U)
  (R₁ R₂ : K → I) (f₁ : ∀ p, W p ⟶ U (R₁ p)) (f₂ : ∀ p, W p ⟶ U (R₂ p))

/-- The gauge 0-cochain `h_p = γ_{R₂p R₁p}` on `W p`. -/
def gauge (p : K) : (contPresheaf X _root_.Circle).obj (op (W p)) :=
  γ.ev (R₂ p) (R₁ p) (f₂ p) (f₁ p)

/-- **The two pullbacks are gauge equivalent**:
`γ_{R₂p R₂q} = h_p · γ_{R₁p R₁q} · h_q⁻¹`. -/
theorem pull_gauge (p q : K) {T : Opens X} (a : T ⟶ W p) (b : T ⟶ W q) :
    (pullOneCocycle U R₂ f₂ γ).ev p q a b =
      (contPresheaf X _root_.Circle).map a.op (gauge γ R₁ R₂ f₁ f₂ p) *
        (pullOneCocycle U R₁ f₁ γ).ev p q a b *
        ((contPresheaf X _root_.Circle).map b.op (gauge γ R₁ R₂ f₁ f₂ q))⁻¹ := by
  simp only [gauge, PresheafOfGroups.OneCochain.ev_precomp]
  change γ.ev (R₂ p) (R₂ q) (a ≫ f₂ p) (b ≫ f₂ q) =
    γ.ev (R₂ p) (R₁ p) (a ≫ f₂ p) (a ≫ f₁ p) * γ.ev (R₁ p) (R₁ q) (a ≫ f₁ p) (b ≫ f₁ q) *
      (γ.ev (R₂ q) (R₁ q) (b ≫ f₂ q) (b ≫ f₁ q))⁻¹
  rw [← γ.ev_symm, γ.ev_trans, γ.ev_trans]

end Gauge

/-! ### Step 3: local logarithms of a 0-cochain after refinement -/

/-- If `F` is within `1/2` of `c` on the circle, then `F ≠ −c`. -/
theorem circle_ne_neg (F c : _root_.Circle) (hF : ‖(F : ℂ) - c‖ < 1 / 2) :
    F ≠ _root_.Circle.exp Real.pi * c := by
  have := circle_mul_ne_neg F 1 c 1 hF (by simp)
  simpa using this


end Cech
end CentralExtension
