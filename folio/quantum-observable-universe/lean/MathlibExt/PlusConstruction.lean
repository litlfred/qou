import MathlibExt.AcyclicCover
import MathlibExt.AlgebraicKOne
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.AlgebraicTopology.SimplicialSet.Nerve
import Mathlib.CategoryTheory.SingleObj
import Mathlib.CategoryTheory.Limits.Shapes.Pullback.HasPullback
import Mathlib.Topology.Category.TopCat.Limits.Basic
import Mathlib.Topology.Homotopy.HomotopyGroup

/-!
# The plus construction and the spaces `BGL(R)⁺`

For a group `P`, let `A = AcyclicCover P`, an acyclic group with a homomorphism onto the largest
perfect subgroup of `P`. The plus construction `plusSpace P` is the mapping cone of `BA ⟶ BP`, glued
along a cylinder. It is functorial in `P`.

* `HomotopyGroup.map`: the map of homotopy groups of a based map, with `HomotopyGroup.map_mul`.
* `classifyingSpace`: the realization of the nerve of a group.
* `TopCat.doubleCylinder`, `TopCat.mappingCone`: the double mapping cylinder and the mapping cone,
  functorial in commutative squares.
* `KTheory.range_proj_stableGL`: for `P = GL(R)` the largest perfect subgroup is `E(R)`.
* `KTheory.bglPlus R`: the space `BGL(R)⁺`, for any ring `R`.

This file contains definitions and their functoriality. It does not compute the fundamental group or
the homology of `plusSpace P`.
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial

universe u

/-! ### Maps induced on homotopy groups -/

namespace HomotopyGroup

variable {N X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A based map acts on generalized loops. -/
def genLoopMap (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x) : GenLoop N Y y :=
  ⟨f.comp p.1, fun t ht => by rw [ContinuousMap.comp_apply]; exact (congrArg f (p.2 t ht)).trans h⟩

/-- The map on homotopy groups induced by a based map. -/
def map (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) : HomotopyGroup N X x → HomotopyGroup N Y y :=
  Quotient.map (genLoopMap f h) fun _ _ H =>
    ContinuousMap.HomotopicRel.comp_continuousMap H f

theorem map_id (x : X) (a : HomotopyGroup N X x) : map (ContinuousMap.id X) rfl a = a := by
  induction a using Quotient.inductionOn; rfl

theorem map_comp (g : C(Y, Z)) (f : C(X, Y)) {x : X} {y : Y} {z : Z} (hf : f x = y) (hg : g y = z)
    (a : HomotopyGroup N X x) :
    map (g.comp f) (by rw [ContinuousMap.comp_apply, hf, hg]) a = map g hg (map f hf a) := by
  induction a using Quotient.inductionOn; rfl

theorem map_mul [DecidableEq N] [Nonempty N] (f : C(X, Y)) {x : X} {y : Y} (h : f x = y)
    (a b : HomotopyGroup N X x) : map f h (a * b) = map f h a * map f h b := by
  induction a using Quotient.inductionOn with | _ p
  induction b using Quotient.inductionOn with | _ q
  obtain ⟨i⟩ := ‹Nonempty N›
  have h1 : ((· * ·) : _ → _ → HomotopyGroup N X x) ⟦p⟧ ⟦q⟧ = ⟦GenLoop.transAt i q p⟧ := mul_spec
  have h2 : ((· * ·) : _ → _ → HomotopyGroup N Y y) ⟦genLoopMap f h p⟧ ⟦genLoopMap f h q⟧ =
      ⟦GenLoop.transAt i (genLoopMap f h q) (genLoopMap f h p)⟧ := mul_spec
  refine (congrArg (map f h) h1).trans (Eq.trans ?_ h2.symm)
  refine congrArg _ (GenLoop.ext _ _ fun t => ?_)
  change f (ite _ _ _) = ite _ _ _
  split_ifs <;> rfl

end HomotopyGroup

/-! ### Classifying spaces -/

namespace SSet

/-- The point of the realization given by a vertex. -/
noncomputable def vertex (K : SSet.{u}) (v : K _⦋0⦌) : toTop.obj K :=
  TopCat.toSSetObjEquiv _ (op ⦋0⦌) ((sSetTopAdj.unit.app K).app (op ⦋0⦌) v) default

theorem map_vertex {K L : SSet.{u}} (f : K ⟶ L) (v : K _⦋0⦌) :
    toTop.map f (vertex K v) = vertex L (f.app _ v) := by
  have h := congrFun (congrArg (fun g => NatTrans.app g (op ⦋0⦌)) (sSetTopAdj.unit.naturality f)) v
  exact (congrArg (fun s => TopCat.toSSetObjEquiv _ (op ⦋0⦌) s default) h).symm

end SSet

/-- The classifying space of a group: the realization of its nerve. -/
noncomputable def classifyingSpace (G : Type u) [Group G] : TopCat.{u} :=
  SSet.toTop.obj (nerve (SingleObj G))

namespace classifyingSpace

variable {G H K : Type u} [Group G] [Group H] [Group K]

/-- The base point. -/
noncomputable def pt (G : Type u) [Group G] : classifyingSpace G :=
  SSet.vertex _ ((nerveEquiv (SingleObj G)).symm (SingleObj.star G))

/-- The map of classifying spaces of a homomorphism. -/
noncomputable def map (f : G →* H) : classifyingSpace G ⟶ classifyingSpace H :=
  SSet.toTop.map (nerveMap (SingleObj.mapHom G H f))

theorem map_pt (f : G →* H) : map f (pt G) = pt H := by
  refine (SSet.map_vertex (nerveMap (SingleObj.mapHom G H f)) _).trans ?_
  exact congrArg (SSet.vertex _) (ComposableArrows.ext₀ rfl)

theorem map_id : map (MonoidHom.id G) = 𝟙 _ := SSet.toTop.map_id _

theorem map_comp (g : H →* K) (f : G →* H) : map (g.comp f) = map f ≫ map g :=
  SSet.toTop.map_comp (nerveMap (SingleObj.mapHom G H f)) (nerveMap (SingleObj.mapHom H K g))

end classifyingSpace

/-! ### The double mapping cylinder and the mapping cone -/

namespace TopCat

open unitInterval

variable {X Y V X' Y' V' X'' Y'' V'' : TopCat.{u}}

/-- The cylinder on `X`. -/
def cylinder (X : TopCat.{u}) : TopCat.{u} := of (X × I)

/-- The end of the cylinder at `t`. -/
def cylinderEnd (X : TopCat.{u}) (t : I) : X ⟶ cylinder X :=
  ofHom ⟨fun x => (x, t), by fun_prop⟩

/-- The map of cylinders of a map. -/
def cylinderMap (f : X ⟶ X') : cylinder X ⟶ cylinder X' :=
  ofHom ⟨fun x => (f x.1, x.2), by fun_prop⟩

theorem cylinderEnd_map (f : X ⟶ X') (t : I) :
    cylinderEnd X t ≫ cylinderMap f = f ≫ cylinderEnd X' t := rfl

/-- The double mapping cylinder of `f : X ⟶ Y` and `g : X ⟶ V`: the pushout of `Y ⨿ V` and
`X × [0, 1]` along the two ends of the cylinder. The end at `0` goes to `Y` by `f`, and the end at `1`
goes to `V` by `g`. -/
noncomputable def doubleCylinder (f : X ⟶ Y) (g : X ⟶ V) : TopCat.{u} :=
  pushout (coprod.desc (cylinderEnd X 0) (cylinderEnd X 1)) (coprod.map f g)

namespace doubleCylinder

/-- The inclusion of `Y` in the double mapping cylinder. -/
noncomputable def incl (f : X ⟶ Y) (g : X ⟶ V) : Y ⟶ doubleCylinder f g :=
  coprod.inl ≫ pushout.inr _ _

/-- The map of double mapping cylinders of two commutative squares. -/
noncomputable def map {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'} (a : X ⟶ X')
    (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c) :
    doubleCylinder f g ⟶ doubleCylinder f' g' :=
  pushout.map _ _ _ _ (cylinderMap a) (coprod.map b c) (coprod.map a a)
    (by ext1 <;> simp [cylinderEnd_map])
    (by ext1 <;> simp [reassoc_of% h, reassoc_of% h'])

theorem incl_map {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'} (a : X ⟶ X')
    (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c) :
    incl f g ≫ map a b c h h' = b ≫ incl f' g' := by
  simp [incl, map]

theorem map_id (f : X ⟶ Y) (g : X ⟶ V) :
    map (𝟙 X) (𝟙 Y) (𝟙 V) (by simp) (by simp) = 𝟙 (doubleCylinder f g) := by
  apply pushout.hom_ext
  · simp only [map, pushout.map, pushout.inl_desc]; exact Category.id_comp _
  · simp only [map, pushout.map, pushout.inr_desc, coprod.map_id_id]
    exact (Category.id_comp _).trans (Category.comp_id _).symm

theorem map_comp {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'} {f'' : X'' ⟶ Y''}
    {g'' : X'' ⟶ V''} (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b)
    (k : a ≫ g' = g ≫ c) (a' : X' ⟶ X'') (b' : Y' ⟶ Y'') (c' : V' ⟶ V'')
    (h' : a' ≫ f'' = f' ≫ b') (k' : a' ≫ g'' = g' ≫ c') :
    map (a ≫ a') (b ≫ b') (c ≫ c') (by simp [h', reassoc_of% h]) (by simp [k', reassoc_of% k]) =
      map a b c h k ≫ map a' b' c' h' k' := by
  apply pushout.hom_ext
  · simp only [map, pushout.map, pushout.inl_desc, pushout.inl_desc_assoc, Category.assoc]; rfl
  · simp [map]

end doubleCylinder

/-- The mapping cone of `f : X ⟶ Y`: the double mapping cylinder of `f` and the map to a point. -/
noncomputable abbrev mappingCone (f : X ⟶ Y) : TopCat.{u} := doubleCylinder f (terminal.from X)

namespace mappingCone

/-- The inclusion of `Y` in the mapping cone. -/
noncomputable abbrev incl (f : X ⟶ Y) : Y ⟶ mappingCone f := doubleCylinder.incl f _

/-- The map of mapping cones of a commutative square. -/
noncomputable def map {f : X ⟶ Y} {f' : X' ⟶ Y'} (a : X ⟶ X') (b : Y ⟶ Y') (h : a ≫ f' = f ≫ b) :
    mappingCone f ⟶ mappingCone f' :=
  doubleCylinder.map a b (𝟙 _) h (Subsingleton.elim _ _)

theorem incl_map {f : X ⟶ Y} {f' : X' ⟶ Y'} (a : X ⟶ X') (b : Y ⟶ Y') (h : a ≫ f' = f ≫ b) :
    incl f ≫ map a b h = b ≫ incl f' := doubleCylinder.incl_map _ _ _ _ _

theorem map_id (f : X ⟶ Y) : map (𝟙 X) (𝟙 Y) (by simp) = 𝟙 (mappingCone f) :=
  doubleCylinder.map_id _ _

theorem map_comp {f : X ⟶ Y} {f' : X' ⟶ Y'} {f'' : X'' ⟶ Y''} (a : X ⟶ X') (b : Y ⟶ Y')
    (h : a ≫ f' = f ≫ b) (a' : X' ⟶ X'') (b' : Y' ⟶ Y'') (h' : a' ≫ f'' = f' ≫ b') :
    map (a ≫ a') (b ≫ b') (by simp [h', reassoc_of% h]) = map a b h ≫ map a' b' h' := by
  refine Eq.trans ?_ (doubleCylinder.map_comp a b (𝟙 _) h (Subsingleton.elim _ _) a' b' (𝟙 _) h'
    (Subsingleton.elim _ _))
  simp only [map, Category.comp_id]

end mappingCone

end TopCat

/-! ### The plus construction -/

/-- Quillen's plus construction on the classifying space of a group `P`, with respect to the largest
perfect subgroup of `P`: the mapping cone of `BA ⟶ BP`, where `A` is an acyclic group with a
homomorphism to `P` whose image is that subgroup. -/
noncomputable def plusSpace (P : Type u) [Group P] : TopCat.{u} :=
  TopCat.mappingCone (classifyingSpace.map (AcyclicCover.proj P))

namespace plusSpace

variable {P P' P'' : Type u} [Group P] [Group P'] [Group P'']

/-- The map from the classifying space. -/
noncomputable def incl (P : Type u) [Group P] : classifyingSpace P ⟶ plusSpace P :=
  TopCat.mappingCone.incl _

/-- The base point. -/
noncomputable def pt (P : Type u) [Group P] : plusSpace P := incl P (classifyingSpace.pt P)

/-- The plus construction is functorial in the group. -/
noncomputable def map (f : P →* P') : plusSpace P ⟶ plusSpace P' :=
  TopCat.mappingCone.map (classifyingSpace.map (AcyclicCover.map f)) (classifyingSpace.map f) (by
    rw [← classifyingSpace.map_comp, ← classifyingSpace.map_comp, AcyclicCover.proj_map])

theorem incl_map (f : P →* P') : incl P ≫ map f = classifyingSpace.map f ≫ incl P' :=
  TopCat.mappingCone.incl_map _ _ _

theorem map_pt (f : P →* P') : map f (pt P) = pt P' := by
  have := ConcreteCategory.congr_hom (incl_map f) (classifyingSpace.pt P)
  exact this.trans (congrArg (incl P') (classifyingSpace.map_pt f))

theorem map_id : map (MonoidHom.id P) = 𝟙 (plusSpace P) := by
  simp only [map, AcyclicCover.map_id, classifyingSpace.map_id]
  exact TopCat.mappingCone.map_id _

theorem map_comp (g : P' →* P'') (f : P →* P') : map (g.comp f) = map f ≫ map g := by
  simp only [map, AcyclicCover.map_comp, classifyingSpace.map_comp]
  exact TopCat.mappingCone.map_comp _ _ _ _ _ _

end plusSpace

namespace KTheory

/-- The elementary group is perfect. -/
theorem commutator_elementary (R : Type u) [Ring R] :
    ⁅elementary R, elementary R⁆ = elementary R := by
  refine le_antisymm ((Subgroup.commutator_mono elementary_le_stableGL
    elementary_le_stableGL).trans (commutator_stableGL R).le) ?_
  rw [elementary, Subgroup.closure_le, ← elementary]
  rintro _ ⟨i, j, h, c, rfl⟩
  rw [SetLike.mem_coe, elem_eq_commutator h (k := i + j + 1) (by omega) (by omega)]
  exact Subgroup.commutator_mem_commutator (elem_mem_elementary _ _) (elem_mem_elementary _ _)

/-- The largest perfect subgroup of `GL(R)` is the group `E(R)` of elementary matrices. -/
theorem range_proj_stableGL (R : Type u) [Ring R] :
    (AcyclicCover.proj (stableGL R)).range = (elementary R).subgroupOf (stableGL R) := by
  apply le_antisymm
  · rw [← commutator_eq_elementary, ← AcyclicCover.commutator_range_proj, commutator_def]
    exact Subgroup.commutator_mono le_top le_top
  · refine AcyclicCover.le_range_proj _ ?_
    refine Subgroup.map_injective (stableGL R).subtype_injective ?_
    rw [Subgroup.map_commutator, Subgroup.subgroupOf_map_subtype,
      inf_eq_left.mpr elementary_le_stableGL, commutator_elementary]

/-- The space `BGL(R)⁺`. -/
noncomputable abbrev bglPlus (R : Type u) [Ring R] : TopCat.{u} := plusSpace (stableGL R)

end KTheory
