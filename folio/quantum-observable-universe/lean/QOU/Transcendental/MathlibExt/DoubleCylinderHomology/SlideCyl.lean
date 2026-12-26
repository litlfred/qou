import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.HeightInr

/-!
# DoubleCylinderHomology: `slide_cyl`

* `slide`: a homotopy of the interval that fixes the ends moves the mapping cone.
* `slideAt`: the point `p` at time `s`.
* `slide_cyl`

Archimedean step: T3 `slide_cyl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- A homotopy of the interval that fixes the ends moves the mapping cone. -/
noncomputable def slide (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1) :
    doubleCylinder f g ⟶ of C(I, doubleCylinder f g) :=
  desc f g (ofHom (ContinuousMap.curry
      ⟨fun w : (X × I) × I => cyl f g (w.1.1, ρ (w.2, w.1.2)), (cyl f g).hom.continuous.comp
        (by fun_prop : Continuous fun w : (X × I) × I => (w.1.1, ρ (w.2, w.1.2)))⟩))
    (ofHom ⟨fun y => ContinuousMap.const _ (incl f g y),
      ContinuousMap.continuous_const'.comp (incl f g).hom.continuous⟩)
    (ofHom ⟨fun v => ContinuousMap.const _ (inr f g v),
      ContinuousMap.continuous_const'.comp (inr f g).hom.continuous⟩)
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f g (x, t)) (h₀ s)).trans (cyl_zero_apply f g x))
    (by
      refine TopCat.hom_ext (ContinuousMap.ext fun x => ContinuousMap.ext fun s => ?_)
      exact (congrArg (fun t => cyl f g (x, t)) (h₁ s)).trans (cyl_one_apply f g x))

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

/-- The point `p` at time `s`. -/
noncomputable def slideAt (s : I) (p : doubleCylinder f g) : doubleCylinder f g :=
  let c : C(I, doubleCylinder f g) := slide f g ρ h₀ h₁ p
  c s

theorem slide_cyl (x : X) (t s : I) :
    slideAt f g ρ h₀ h₁ s (cyl f g (x, t)) = cyl f g (x, ρ (s, t)) :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (cyl_desc f g (Z := of C(I, doubleCylinder f g)) ..) (x, t)) s

end

end TopCat.doubleCylinder
