import QOU.Transcendental.MathlibExt.ConeSimplyConnected.SimplyConnectedSpace

/-!
# ConeSimplyConnected: `simplyConnectedSpace_of_fibers`

* `simplyConnectedSpace_of_fibers`: the first criterion with the choice of paths in `V` left out:
  it is enough that `g` is surjective, that two points of `X` with the same image in `V` are
  joined by a path on which `g` is constant, and that the paths of `V` are constant.

Archimedean step: T3 `simplyConnectedSpace_of_fibers`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

/-- The first criterion with the choice of paths in `V` left out: it is enough that `g` is surjective,
that two points of `X` with the same image in `V` are joined by a path on which `g` is constant, and
that the paths of `V` are constant. -/
theorem simplyConnectedSpace_of_fibers (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)
    (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')
    (hg : Function.Surjective g)
    (fib : ∀ x x', g x = g x' → ∃ δ : Path x x', ∀ t, g (δ t) = g x)
    (const : ∀ (v v' : V) (γ : Path v v') t, γ t = v) : SimplyConnectedSpace (doubleCylinder f g) := by
  choose s hs using hg
  refine simplyConnectedSpace W hW
    (fun v => endSection W (s v) ≫ eqToHom (fg_congr (congrArg (inr f g) (hs v)))) (fun v v' γ => ?_)
    fun x => ?_
  · obtain rfl : v = v' := (const v v' γ 1).symm.trans γ.target
    have h : γ.map (inr f g).hom.continuous = Path.refl _ :=
      Path.ext (funext fun t => congrArg (inr f g) (const _ _ γ t))
    exact (congrArg (_ ≫ ·) ((congrArg pathClass h).trans (pathClass_refl _))).trans
      (Category.comp_id _)
  · obtain ⟨δ, hδ⟩ := fib (s (g x)) x (hs _)
    exact (endSection_eq W hW δ (hs _) hδ).symm

end TopCat.doubleCylinder
