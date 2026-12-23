import MathlibExt.HomotopyGroupFunctor
import Mathlib.Topology.Homotopy.Lifting

/-!
# Homotopy groups of a covering space

* `IsCoveringMap.injective_homotopyGroupMap`: a covering map is injective on homotopy groups in
  positive degrees.
* `IsCoveringMap.bijective_homotopyGroupMap`: it is bijective on homotopy groups in degrees at
  least `2`.

The cubes `I^N` have any index set `N`; degree at least `2` means that `N` has two elements.
-/

open Topology unitInterval

variable {N E X : Type*} [TopologicalSpace E] [TopologicalSpace X]

theorem continuous_unitInterval_mul {A : Type*} [TopologicalSpace A] {f g : A → I}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun a => f a * g a :=
  Continuous.subtype_mk ((continuous_subtype_val.comp hf).mul (continuous_subtype_val.comp hg)) _

namespace Cube

/-- Scale the coordinates of a point of the cube. -/
def scale (y : I^N) : C(I, I^N) := ⟨fun t i => t * y i, continuous_pi fun _ => continuous_unitInterval_mul continuous_id continuous_const⟩

theorem scale_zero (y : I^N) : scale y 0 = 0 := funext fun _ => zero_mul _

theorem scale_one (y : I^N) : scale y 1 = y := funext fun _ => one_mul _

theorem zero_mem_boundary [Nonempty N] : (0 : I^N) ∈ boundary N :=
  let ⟨i⟩ := ‹Nonempty N›
  ⟨i, Or.inl rfl⟩

theorem scale_mem {y : I^N} {i : N} (h : y i = 0) (t : I) : scale y t ∈ boundary N :=
  ⟨i, Or.inl ((congrArg (t * ·) h).trans (mul_zero t))⟩

end Cube

/-- The contraction of a cube to a corner, followed by a map. -/
def Cube.contract (f : C(I^N, X)) : C(I × (I^N), X) :=
  ⟨fun w => f (fun i => w.1 * w.2 i), f.continuous.comp (continuous_pi fun i =>
    continuous_unitInterval_mul continuous_fst ((continuous_apply i).comp continuous_snd))⟩

/-- The segment from a point of the cube to the face where the coordinate `j` vanishes. -/
def Cube.scaleCoord [DecidableEq N] (y : I^N) (j : N) : C(I, I^N) :=
  ⟨fun t => Function.update y j (t * y j),
    continuous_const.update j (continuous_unitInterval_mul continuous_id continuous_const)⟩

namespace IsCoveringMap

variable {p : E → X} (cov : IsCoveringMap p) {e : E} {x : X}

include cov

theorem injective_homotopyGroupMap [Nonempty N] (h : p e = x) : Function.Injective
    (HomotopyGroupFunctor.homotopyGroupMap (N := N) ⟨p, cov.continuous⟩ h) := by
  intro a b hab
  induction a using Quotient.inductionOn with | _ f
  induction b using Quotient.inductionOn with | _ g
  refine Quotient.sound ((cov.homotopicRel_iff_comp ⟨0, Cube.zero_mem_boundary, ?_⟩).mpr
    (Quotient.exact hab))
  exact (f.2 0 Cube.zero_mem_boundary).trans (g.2 0 Cube.zero_mem_boundary).symm

/-- A cube in the base lifts. -/
theorem exists_lift_cube (f : C(I^N, X)) (h : p e = f 0) :
    ∃ F : C(I^N, E), F 0 = e ∧ ∀ y, p (F y) = f y := by
  let H : C(I × (I^N), X) := Cube.contract f
  let L := cov.liftHomotopy H (.const _ e) fun y => by
    refine Eq.trans ?_ h.symm
    exact congrArg f (Cube.scale_zero y)
  have hL (w) : p (L w) = H w := congrFun (cov.liftHomotopy_lifts H _ _) w
  refine ⟨⟨fun y => L (1, y), by fun_prop⟩, ?_, fun y => ?_⟩
  · have c := cov.const_of_comp (g := fun t : I => L (t, 0)) (by fun_prop) (fun s t => by
      rw [hL, hL]
      exact congrArg f (funext fun _ => (mul_zero s).trans (mul_zero t).symm)) 1 0
    exact c.trans (cov.liftHomotopy_zero H _ _ 0)
  · exact (hL _).trans (congrArg f (Cube.scale_one y))

/-- A lift is constant along a path in the boundary, if the cube in the base is constant there. -/
theorem lift_eq_of_path (f : GenLoop N X x) (F : C(I^N, E)) (hF : ∀ y, p (F y) = f y)
    (γ : C(I, I^N)) (hγ : ∀ t, γ t ∈ Cube.boundary N) : F (γ 0) = F (γ 1) :=
  cov.const_of_comp (g := fun t => F (γ t)) (by fun_prop)
    (fun s t => (hF _).trans (((f.2 _ (hγ s)).trans (f.2 _ (hγ t)).symm).trans (hF _).symm)) 0 1

theorem surjective_homotopyGroupMap [DecidableEq N] [Nontrivial N] (h : p e = x) :
    Function.Surjective (HomotopyGroupFunctor.homotopyGroupMap (N := N) ⟨p, cov.continuous⟩ h) := by
  intro b
  induction b using Quotient.inductionOn with | _ f
  obtain ⟨F, hF₀, hF⟩ := cov.exists_lift_cube f.1
    (h.trans (f.2 0 Cube.zero_mem_boundary).symm)
  have zero {y : I^N} {i : N} (hy : y i = 0) : F y = e := by
    have := cov.lift_eq_of_path f F hF (Cube.scale y) (Cube.scale_mem hy)
    rw [Cube.scale_zero, Cube.scale_one] at this
    exact this.symm.trans hF₀
  refine ⟨⟦⟨F, fun y ⟨i, hy⟩ => ?_⟩⟧, congrArg _ (GenLoop.ext _ _ hF)⟩
  rcases hy with hy | hy
  · exact zero hy
  · obtain ⟨j, hj⟩ := exists_ne i
    let γ : C(I, I^N) := Cube.scaleCoord y j
    have := cov.lift_eq_of_path f F hF γ fun t => ⟨i, Or.inr
      ((Function.update_of_ne hj.symm _ _).trans hy)⟩
    have h₁ : γ 1 = y := (congrArg (Function.update y j) (one_mul _)).trans (Function.update_eq_self _ _)
    rw [h₁] at this
    refine this.symm.trans (zero (i := j) ?_)
    exact (Function.update_self _ _ _).trans (zero_mul _)

/-- **A covering map is bijective on homotopy groups in degrees at least `2`.** -/
theorem bijective_homotopyGroupMap [DecidableEq N] [Nontrivial N] (h : p e = x) :
    Function.Bijective (HomotopyGroupFunctor.homotopyGroupMap (N := N) ⟨p, cov.continuous⟩ h) :=
  ⟨cov.injective_homotopyGroupMap h, cov.surjective_homotopyGroupMap h⟩

end IsCoveringMap
