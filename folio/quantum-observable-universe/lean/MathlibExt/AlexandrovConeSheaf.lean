import Mathlib.Topology.Sheaves.SheafCondition.UniqueGluing
import Mathlib.Topology.AlexandrovDiscrete

/-!
# Sections over an open set of an Alexandrov-discrete space are cone families

On an Alexandrov-discrete space (for instance a poset of events with the Alexandrov topology,
whose open sets are the up-sets: the causal futures) every point `x` has a smallest open
neighbourhood, its **cone** `cone x = nhdsKer {x}`. If `y ∈ cone x` then `cone y ≤ cone x`.

**Cone lemma (`toCone_bijective`).** For a sheaf of types `F` and any open `U`, restriction

  `F(U) → { (t_x)_{x ∈ U} | t_x ∈ F(cone x), t_x|_{cone y} = t_y whenever y ∈ cone x }`

is a bijection. So the limit of `F` over all open subsets of `U` is the limit over the cones of
the points of `U`, with the restrictions between cones as the only maps: a limit over open sets
is the same as a limit over points, provided each point carries its cone and not the bare
point.

Pure topology and sheaf theory; no measured value, no axiom.

## References

* P. Alexandroff, *Diskrete Räume*, Mat. Sb. 2 (1937) 501–519.
* J. Curry, *Sheaves, Cosheaves and Applications*, PhD thesis, U. Pennsylvania, 2014, §4
  (sheaves on an Alexandrov space are functors on the poset).
-/

universe u

namespace MathlibExt.AlexandrovCone

open CategoryTheory TopologicalSpace Opposite TopCat

-- Lean v4.35 port: `Types` morphisms are now a structure with their own `FunLike`.

set_option linter.unusedSectionVars false

variable {X : TopCat.{u}} [AlexandrovDiscrete X]

/-- The cone of `x`: its smallest open neighbourhood. -/
def cone (x : X) : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩

theorem mem_cone (x : X) : x ∈ cone x := subset_nhdsKer (Set.mem_singleton x)

theorem cone_le_of_mem {U : Opens X} {x : X} (hx : x ∈ U) : cone x ≤ U :=
  nhdsKer_minimal (Set.singleton_subset_iff.2 hx) U.isOpen

theorem cone_le {x y : X} (h : y ∈ cone x) : cone y ≤ cone x := cone_le_of_mem h

variable (F : TopCat.Sheaf (Type u) X)

/-- Restrictions compose: any two composites of inclusions act the same way. -/
theorem res_res {U V W : Opens X} (f : V ⟶ U) (g : W ⟶ V) (h : W ⟶ U) (s : F.1.obj (op U)) :
    F.1.map g.op (F.1.map f.op s) = F.1.map h.op s := by
  rw [← types_comp_apply, ← Functor.map_comp]
  exact congrArg (fun k => F.1.map k s) (Quiver.Hom.unop_inj (Subsingleton.elim _ _))

/-- Compatible cone families over `U`. -/
def ConeFamily (U : Opens X) : Type u :=
  { t : ∀ x : U, F.1.obj (op (cone (x : X))) //
      ∀ (x y : U) (h : (y : X) ∈ cone (x : X)), F.1.map (homOfLE (cone_le h)).op (t x) = t y }

/-- Restrict a section over `U` to every cone. -/
def toCone (U : Opens X) (s : F.1.obj (op U)) : ConeFamily F U :=
  ⟨fun x => F.1.map (homOfLE (cone_le_of_mem x.2)).op s,
    fun _ _ _ => res_res F _ _ _ s⟩

/-- The cones of the points of `V` cover `V`. -/
theorem le_iSup_cone (V : Opens X) : V ≤ ⨆ x : V, cone (x : X) := fun y hy =>
  Opens.mem_iSup.2 ⟨⟨y, hy⟩, mem_cone y⟩

theorem toCone_injective (U : Opens X) : Function.Injective (toCone F U) := by
  intro s s' h
  refine F.eq_of_locally_eq' (fun x : U => cone (x : X)) U
    (fun x => homOfLE (cone_le_of_mem x.2)) (le_iSup_cone U) s s' fun x => ?_
  exact congrFun (congrArg Subtype.val h) x

/-- A cone family is compatible on overlaps of cones. -/
theorem isCompatible {U : Opens X} (t : ConeFamily F U) :
    TopCat.Presheaf.IsCompatible F.1 (fun x : U => cone (x : X)) t.1 := by
  intro x y
  set V := cone (x : X) ⊓ cone (y : X)
  have hzU : ∀ z : V, (z : X) ∈ U := fun z => cone_le_of_mem x.2 z.2.1
  refine F.eq_of_locally_eq' (fun z : V => cone (z : X)) V
    (fun z => homOfLE (cone_le_of_mem z.2)) (le_iSup_cone V) _ _ fun z => ?_
  have h1 := res_res F ((cone (x : X)).infLELeft (cone (y : X))) (homOfLE (cone_le_of_mem z.2))
    (homOfLE (cone_le z.2.1)) (t.1 x)
  have h2 := res_res F ((cone (x : X)).infLERight (cone (y : X))) (homOfLE (cone_le_of_mem z.2))
    (homOfLE (cone_le z.2.2)) (t.1 y)
  exact (h1.trans (t.2 x ⟨z, hzU z⟩ z.2.1)).trans (h2.trans (t.2 y ⟨z, hzU z⟩ z.2.2)).symm

theorem toCone_surjective (U : Opens X) : Function.Surjective (toCone F U) := by
  intro t
  obtain ⟨s, hs, -⟩ := F.existsUnique_gluing' (fun x : U => cone (x : X)) U
    (fun x => homOfLE (cone_le_of_mem x.2)) (le_iSup_cone U) t.1 (isCompatible F t)
  exact ⟨s, Subtype.ext (funext hs)⟩

/-- **Cone lemma.** Sections over `U` are exactly the compatible cone families over `U`. -/
theorem toCone_bijective (U : Opens X) : Function.Bijective (toCone F U) :=
  ⟨toCone_injective F U, toCone_surjective F U⟩

/-- The same statement as an equivalence. -/
noncomputable def coneEquiv (U : Opens X) : F.1.obj (op U) ≃ ConeFamily F U :=
  Equiv.ofBijective _ (toCone_bijective F U)

end MathlibExt.AlexandrovCone
