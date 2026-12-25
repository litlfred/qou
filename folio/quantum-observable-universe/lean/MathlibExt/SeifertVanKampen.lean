import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic.Group
import Mathlib.Topology.Homotopy.Path
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.UnitInterval

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Seifert–van Kampen theorem

`VanKampen.Cover.vanKampen`: let `X = U ∪ V` with `U`, `V` open, `U`, `V` and `U ∩ V`
path-connected, and `x₀ ∈ U ∩ V`. For every group `K` and homomorphisms `f_U : π₁(U) → K`,
`f_V : π₁(V) → K` that agree on `π₁(U ∩ V)`, there is exactly one homomorphism
`f : π₁(X) → K` with `f ∘ i_U = f_U` and `f ∘ i_V = f_V`. So `π₁(X)` is the pushout of
`π₁(U) ← π₁(U ∩ V) → π₁(V)` in groups.

**Why.** Fix for every point `y` a path `β y` from `x₀` (inside `U ∩ V`, `U` or `V`, whichever
contains `y`; deciding membership is a hypothesis, `DecidablePred`). A path `p` from `a` to `b`
inside `U` has the value `f_U [β a · p · (β b)⁻¹]`, and inside `V` likewise; on `U ∩ V` the two
agree because `f_U` and `f_V` agree there. Values multiply under concatenation and do not change
under a homotopy inside the piece. A path of `X` is cut, by a Lebesgue number, into `N` equal
pieces each inside `U` or `V`; its value is the product of the pieces' values. Refining every
piece (`chainVal_refine`) does not change the product, because straight paths inside a convex
set that is mapped into one piece can be redrawn (`segVal_triangle`), so any two subdivisions
give the same value. A homotopy is cut into an `N × N` grid of squares, each mapped into `U` or
`V`; pushing the bottom edge of a row across its squares one at a time (`staircase`) shows that
every row has the same value, and the sides of the square are constant. So the value of a loop
depends only on its class and is multiplicative: it is the homomorphism `f` (after conjugating
by the value of the base loop `β x₀`). Uniqueness: every compatible `f'` computes the same
product on the pieces of a fine subdivision (`cv_eq_pathVal`).

The axiom of choice enters only through Mathlib's chosen paths in path-connected sets and the
`choose` tactic inside the proofs of three existence statements (`exists_fine`,
`exists_gridFine`, `exists_loopVal`).
-/

set_option autoImplicit false

open CategoryTheory unitInterval

noncomputable section

namespace VanKampen

variable {X : Type} [TopologicalSpace X]

/-- The element of `π₁` represented by a loop. -/
def ofLoop {Y : Type} [TopologicalSpace Y] {y : Y} (q : Path y y) : FundamentalGroup Y y :=
  (Groupoid.isoEquivHom (FundamentalGroupoid.mk y) (FundamentalGroupoid.mk y)).symm ⟦q⟧

theorem ofLoop_trans {Y : Type} [TopologicalSpace Y] {y : Y} (p q : Path y y) :
    ofLoop (p.trans q) = ofLoop q * ofLoop p := by
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [ofLoop, Equiv.apply_symm_apply]
  rfl

theorem ofLoop_eq {Y : Type} [TopologicalSpace Y] {y : Y} {p q : Path y y}
    (h : p.Homotopic q) : ofLoop p = ofLoop q := by
  simp only [ofLoop]; congr 1; exact Quotient.sound h

theorem ofLoop_surjective {Y : Type} [TopologicalSpace Y] {y : Y} (g : FundamentalGroup Y y) :
    ∃ q : Path y y, ofLoop q = g := by
  obtain ⟨q, hq⟩ := Quotient.exists_rep
    (Groupoid.isoEquivHom (FundamentalGroupoid.mk y) (FundamentalGroupoid.mk y) g)
  exact ⟨q, by simp only [ofLoop]; erw [hq]; exact Equiv.symm_apply_apply _ g⟩

/-- The homomorphism of fundamental groups induced by a continuous map. -/
def piMap {Y : Type} [TopologicalSpace Y] (f : C(X, Y)) (x : X) :
    FundamentalGroup X x →* FundamentalGroup Y (f x) :=
  (FundamentalGroupoid.fundamentalGroupoidFunctor.map (TopCat.ofHom f)).mapAut
    (FundamentalGroupoid.mk x)

theorem piMap_ofLoop {Y : Type} [TopologicalSpace Y] (f : C(X, Y)) {x : X} (q : Path x x) :
    piMap f x (ofLoop q) = ofLoop (q.map f.continuous) := by
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [ofLoop, Equiv.apply_symm_apply]
  rfl

/-- A path of `X` that stays in `S`, as a path of the subspace `S`. -/
def toSub (S : Set X) {a b : X} (p : Path a b) (h : ∀ t, p t ∈ S) :
    Path (⟨a, p.source ▸ h 0⟩ : S) ⟨b, p.target ▸ h 1⟩ where
  toFun t := ⟨p t, h t⟩
  continuous_toFun := by fun_prop
  source' := by ext; simp
  target' := by ext; simp

theorem toSub_map (S : Set X) {a b : X} (p : Path a b) (h : ∀ t, p t ∈ S) :
    (toSub S p h).map continuous_subtype_val = p := by ext; rfl

/-- A homotopy that stays in `S` is a homotopy of the restricted paths. -/
theorem toSub_homotopic (S : Set X) {a b : X} {p q : Path a b} (F : p.Homotopy q)
    (hF : ∀ x, F x ∈ S) (hp : ∀ t, p t ∈ S) (hq : ∀ t, q t ∈ S) :
    (toSub S p hp).Homotopic (toSub S q hq) :=
  ⟨{ toFun := fun x => ⟨F x, hF x⟩
     continuous_toFun := by fun_prop
     map_zero_left := fun t => by ext; simp [toSub]
     map_one_left := fun t => by ext; simp [toSub]
     prop' := fun t s hs => by
       ext
       simp only [ContinuousMap.coe_mk, toSub]
       exact F.prop' t s hs }⟩

end VanKampen

namespace VanKampen

variable {Y : Type} [TopologicalSpace Y] {K : Type} [Group K]

/-- A path as a morphism of the fundamental groupoid. -/
def hq {a b : Y} (p : Path a b) : FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b := ⟦p⟧

theorem hq_trans {a b c : Y} (p : Path a b) (q : Path b c) : hq (p.trans q) = hq p ≫ hq q := rfl

theorem hq_eq {a b : Y} {p q : Path a b} (h : p.Homotopic q) : hq p = hq q := Quotient.sound h

/-- The value in `K` of a groupoid morphism `a ⟶ b`, conjugated to a loop at `y₀` by the
paths `βa`, `βb`. -/
def conjVal {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) {a b : Y} (βa : Path y₀ a)
    (βb : Path y₀ b) (p : FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b) : K :=
  f ((Groupoid.isoEquivHom _ _).symm (hq βa ≫ p ≫ Groupoid.inv (hq βb)))

theorem conjVal_comp {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) {a b c : Y} (βa : Path y₀ a)
    (βb : Path y₀ b) (βc : Path y₀ c)
    (p : FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b)
    (q : FundamentalGroupoid.mk b ⟶ FundamentalGroupoid.mk c) :
    conjVal f βa βc (p ≫ q) = conjVal f βb βc q * conjVal f βa βb p := by
  simp only [conjVal, ← map_mul]
  congr 1
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [Equiv.apply_symm_apply]
  change _ = (_ ≫ _)
  simp [Groupoid.isoEquivHom, Category.assoc]

theorem conjVal_id {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) {a : Y} (βa : Path y₀ a) :
    conjVal f βa βa (𝟙 _) = 1 := by
  simp only [conjVal, Category.id_comp, Groupoid.comp_inv]
  rw [← map_one f]; congr 1

theorem conjVal_refl_loop {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) (q : Path y₀ y₀) :
    conjVal f (Path.refl y₀) (Path.refl y₀) (hq q) = f (ofLoop q) := by
  simp only [conjVal]
  congr 1
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [ofLoop, Equiv.apply_symm_apply]
  change hq (Path.refl y₀) ≫ hq q ≫ Groupoid.inv (𝟙 _) = hq q
  rw [Groupoid.inv_eq_inv, IsIso.inv_id]; erw [Category.id_comp, Category.comp_id]

/-- Changing the conjugating paths by homotopic ones. -/
theorem conjVal_congr {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) {a b : Y} {βa βa' : Path y₀ a}
    {βb βb' : Path y₀ b} (ha : βa.Homotopic βa') (hb : βb.Homotopic βb')
    (p : FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b) :
    conjVal f βa βb p = conjVal f βa' βb' p := by
  simp only [conjVal, hq_eq ha, hq_eq hb]

/-- `conjVal` is natural in the space. -/
theorem conjVal_map {Z : Type} [TopologicalSpace Z] (g : C(Y, Z)) {y₀ : Y}
    (f : FundamentalGroup Z (g y₀) →* K) {a b : Y} (βa : Path y₀ a) (βb : Path y₀ b)
    (p : Path a b) :
    conjVal (f.comp (piMap g y₀)) βa βb (hq p) =
      conjVal f (βa.map g.continuous) (βb.map g.continuous) (hq (p.map g.continuous)) := by
  simp only [conjVal, MonoidHom.comp_apply]
  congr 1
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [Equiv.apply_symm_apply, piMap]
  change ((FundamentalGroupoid.fundamentalGroupoidFunctor.map (TopCat.ofHom g)).map
    (hq βa ≫ hq p ≫ Groupoid.inv (hq βb))) = _
  rw [Functor.map_comp, Functor.map_comp, Groupoid.inv_eq_inv, Groupoid.inv_eq_inv,
    Functor.map_inv]
  rfl

end VanKampen

namespace VanKampen

/-- The data of van Kampen's theorem for two open sets. -/
structure Cover (X : Type) [TopologicalSpace X] where
  U : Set X
  V : Set X
  isOpen_U : IsOpen U
  isOpen_V : IsOpen V
  cover : ∀ x, x ∈ U ∨ x ∈ V
  x₀ : X
  x₀U : x₀ ∈ U
  x₀V : x₀ ∈ V
  pcU : IsPathConnected U
  pcV : IsPathConnected V
  pcUV : IsPathConnected (U ∩ V)

variable {X : Type} [TopologicalSpace X] (C : Cover X)
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)]

namespace Cover

/-- The chosen path from `x₀` to `y`: inside `U ∩ V`, `U` or `V`, whichever holds first. -/
def base (y : X) : Path C.x₀ y :=
  if h : y ∈ C.U ∧ y ∈ C.V then (C.pcUV.joinedIn _ ⟨C.x₀U, C.x₀V⟩ y h).somePath
  else if hU : y ∈ C.U then (C.pcU.joinedIn _ C.x₀U y hU).somePath
  else (C.pcV.joinedIn _ C.x₀V y ((C.cover y).resolve_left hU)).somePath

theorem base_mem_U {y : X} (hy : y ∈ C.U) (t : I) : C.base y t ∈ C.U := by
  unfold base
  split_ifs with h
  · exact (JoinedIn.somePath_mem (F := C.U ∩ C.V) _ t).1
  · exact JoinedIn.somePath_mem (F := C.U) _ t

theorem base_mem_V {y : X} (hy : y ∈ C.V) (t : I) : C.base y t ∈ C.V := by
  unfold base
  split_ifs with h h'
  · exact (JoinedIn.somePath_mem (F := C.U ∩ C.V) _ t).2
  · exact absurd ⟨h', hy⟩ h
  · exact JoinedIn.somePath_mem (F := C.V) _ t

/-- The inclusions of `U ∩ V`. -/
def iU : C((C.U ∩ C.V : Set X), C.U) := ⟨fun x => ⟨x.1, x.2.1⟩, by fun_prop⟩
def iV : C((C.U ∩ C.V : Set X), C.V) := ⟨fun x => ⟨x.1, x.2.2⟩, by fun_prop⟩

variable {K : Type} [Group K]

/-- Two homomorphisms on `π₁(U)` and `π₁(V)` that agree on `π₁(U ∩ V)`. -/
structure Compatible where
  fU : FundamentalGroup C.U ⟨C.x₀, C.x₀U⟩ →* K
  fV : FundamentalGroup C.V ⟨C.x₀, C.x₀V⟩ →* K
  agree : fU.comp (piMap C.iU ⟨C.x₀, C.x₀U, C.x₀V⟩) = fV.comp (piMap C.iV ⟨C.x₀, C.x₀U, C.x₀V⟩)

theorem mem_of_range {S : Set X} {a b : X} {p : Path a b} (h : ∀ t, p t ∈ S) : a ∈ S ∧ b ∈ S :=
  ⟨p.source ▸ h 0, p.target ▸ h 1⟩

end Cover

section valIn
variable {X : Type} [TopologicalSpace X] {K : Type} [Group K] {S : Set X} {x₀ : X} (hx₀ : x₀ ∈ S)
  (β : ∀ y : X, Path x₀ y) (hβ : ∀ y ∈ S, ∀ t, β y t ∈ S)
  (f : FundamentalGroup S ⟨x₀, hx₀⟩ →* K)

/-- The value of a path inside `S`, conjugated to `x₀` by the chosen paths `β`. -/
def valIn {a b : X} (p : Path a b) (h : ∀ t, p t ∈ S) : K :=
  conjVal f (toSub S (β a) (hβ a (Cover.mem_of_range h).1))
    (toSub S (β b) (hβ b (Cover.mem_of_range h).2)) (hq (toSub S p h))

theorem toSub_trans {a b c : X} (p : Path a b) (q : Path b c) (hp : ∀ t, p t ∈ S)
    (hq' : ∀ t, q t ∈ S) (h : ∀ t, p.trans q t ∈ S) :
    toSub S (p.trans q) h = (toSub S p hp).trans (toSub S q hq') := by
  ext t
  simp only [toSub, Path.coe_mk', ContinuousMap.coe_mk, Path.trans_apply]
  split_ifs <;> rfl

theorem valIn_trans {a b c : X} (p : Path a b) (q : Path b c) (hp : ∀ t, p t ∈ S)
    (hq' : ∀ t, q t ∈ S) (h : ∀ t, p.trans q t ∈ S) :
    valIn hx₀ β hβ f (p.trans q) h = valIn hx₀ β hβ f q hq' * valIn hx₀ β hβ f p hp := by
  simp only [valIn, toSub_trans p q hp hq' h, hq_trans]
  exact conjVal_comp f _ _ _ _ _

theorem valIn_homotopy {a b : X} {p q : Path a b} (H : p.Homotopy q) (hH : ∀ x, H x ∈ S)
    (hp : ∀ t, p t ∈ S) (hq' : ∀ t, q t ∈ S) :
    valIn hx₀ β hβ f p hp = valIn hx₀ β hβ f q hq' := by
  simp only [valIn, hq_eq (toSub_homotopic S H hH hp hq')]

theorem valIn_refl (a : X) (h : ∀ t, (Path.refl a) t ∈ S) :
    valIn hx₀ β hβ f (Path.refl a) h = 1 := by
  have : toSub S (Path.refl a) h = Path.refl _ := by ext; rfl
  simp only [valIn, this]
  exact conjVal_id f _

end valIn

namespace Cover
variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

/-- The value of a path inside `U`. -/
def valU {a b : X} (p : Path a b) (h : ∀ t, p t ∈ C.U) : K :=
  valIn C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU p h

/-- The value of a path inside `V`. -/
def valV {a b : X} (p : Path a b) (h : ∀ t, p t ∈ C.V) : K :=
  valIn C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV p h

/-- On a path inside `U ∩ V` the two values agree. -/
theorem valU_eq_valV {a b : X} (p : Path a b) (hU : ∀ t, p t ∈ C.U) (hV : ∀ t, p t ∈ C.V) :
    valU F p hU = valV F p hV := by
  have hUV : ∀ t, p t ∈ C.U ∩ C.V := fun t => ⟨hU t, hV t⟩
  have ha := (mem_of_range hUV).1
  have hb := (mem_of_range hUV).2
  have e1 := conjVal_map C.iU F.fU (toSub (C.U ∩ C.V) (C.base a) fun t => ⟨C.base_mem_U ha.1 t,
    C.base_mem_V ha.2 t⟩) (toSub (C.U ∩ C.V) (C.base b) fun t => ⟨C.base_mem_U hb.1 t,
    C.base_mem_V hb.2 t⟩) (toSub (C.U ∩ C.V) p hUV)
  have e2 := conjVal_map C.iV F.fV (toSub (C.U ∩ C.V) (C.base a) fun t => ⟨C.base_mem_U ha.1 t,
    C.base_mem_V ha.2 t⟩) (toSub (C.U ∩ C.V) (C.base b) fun t => ⟨C.base_mem_U hb.1 t,
    C.base_mem_V hb.2 t⟩) (toSub (C.U ∩ C.V) p hUV)
  rw [F.agree] at e1
  rw [e1] at e2
  exact e2

/-- The piece of the cover named by a tag. -/
def W (C : Cover X) (c : Bool) : Set X := cond c C.U C.V

/-- The value of a path inside the piece tagged `c`. -/
def val (c : Bool) {a b : X} (p : Path a b) (h : ∀ t, p t ∈ C.W c) : K :=
  match c, h with
  | true, h => valU F p h
  | false, h => valV F p h

theorem val_tag {a b : X} (p : Path a b) (c d : Bool) (hc : ∀ t, p t ∈ C.W c)
    (hd : ∀ t, p t ∈ C.W d) : val F c p hc = val F d p hd := by
  cases c <;> cases d
  · rfl
  · exact (valU_eq_valV F p hd hc).symm
  · exact valU_eq_valV F p hc hd
  · rfl

theorem val_trans (c : Bool) {a b e : X} (p : Path a b) (q : Path b e) (hp : ∀ t, p t ∈ C.W c)
    (hq' : ∀ t, q t ∈ C.W c) (h : ∀ t, p.trans q t ∈ C.W c) :
    val F c (p.trans q) h = val F c q hq' * val F c p hp := by
  cases c
  · exact valIn_trans C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV p q hp hq' h
  · exact valIn_trans C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU p q hp hq' h

theorem val_homotopy (c : Bool) {a b : X} {p q : Path a b} (H : p.Homotopy q)
    (hH : ∀ x, H x ∈ C.W c) (hp : ∀ t, p t ∈ C.W c) (hq' : ∀ t, q t ∈ C.W c) :
    val F c p hp = val F c q hq' := by
  cases c
  · exact valIn_homotopy C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV H hH hp hq'
  · exact valIn_homotopy C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU H hH hp hq'

theorem val_refl (c : Bool) (a : X) (h : ∀ t, (Path.refl a) t ∈ C.W c) : val F c (Path.refl a) h = 1 := by
  cases c
  · exact valIn_refl C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV a h
  · exact valIn_refl C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU a h

end Cover
end VanKampen

namespace VanKampen

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]

/-- The straight-line homotopy between two paths of a real normed space. -/
def straight {P Q : E} (φ ψ : Path P Q) : φ.Homotopy ψ where
  toFun x := (1 - (x.1 : ℝ)) • φ x.2 + (x.1 : ℝ) • ψ x.2
  continuous_toFun := by fun_prop
  map_zero_left s := by simp
  map_one_left s := by simp
  prop' t s hs := by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs
    rcases hs with rfl | rfl <;>
    · show (1 - (t : ℝ)) • φ _ + (t : ℝ) • ψ _ = φ _
      simp only [Path.source, Path.target, ← add_smul, sub_add_cancel, one_smul]

theorem straight_mem {P Q : E} {S : Set E} (hS : Convex ℝ S) (φ ψ : Path P Q)
    (hφ : ∀ s, φ s ∈ S) (hψ : ∀ s, ψ s ∈ S) (x : I × I) : straight φ ψ x ∈ S :=
  hS (hφ x.2) (hψ x.2) (by linarith [x.1.2.2]) x.1.2.1 (by ring)

theorem segment_mem {P Q : E} {S : Set E} (hS : Convex ℝ S) (hP : P ∈ S) (hQ : Q ∈ S) (t : I) :
    Path.segment P Q t ∈ S :=
  hS.segment_subset hP hQ (by rw [← Path.range_segment]; exact ⟨t, rfl⟩)

theorem trans_mem {X : Type} [TopologicalSpace X] {a b c : X} {S : Set X} (p : Path a b)
    (q : Path b c) (hp : ∀ t, p t ∈ S) (hq : ∀ t, q t ∈ S) (t : I) : p.trans q t ∈ S := by
  rw [Path.trans_apply]; split_ifs <;> simp only [hp, hq]

namespace Cover
variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K)) (G : C(E, X))

theorem val_congr (c : Bool) {a b : X} {p q : Path a b} (e : p = q) (hp : ∀ t, p t ∈ C.W c)
    (hq : ∀ t, q t ∈ C.W c) : val F c p hp = val F c q hq := by
  subst e; rfl

/-- The value of the image under `G` of the segment `[P, Q]`, inside the piece tagged `c`. -/
def segVal (c : Bool) (P Q : E) (h : ∀ t, G (Path.segment P Q t) ∈ C.W c) : K :=
  val F c ((Path.segment P Q).map G.continuous) h

/-- **The triangle rule.** Inside a convex set that `G` maps into one piece, going straight
from `P` to `R` has the same value as going through `Q`. -/
theorem segVal_triangle (c : Bool) {S : Set E} (hS : Convex ℝ S) (hG : ∀ z ∈ S, G z ∈ C.W c)
    {P Q R : E} (hP : P ∈ S) (hQ : Q ∈ S) (hR : R ∈ S) :
    segVal F G c P R (fun t => hG _ (segment_mem hS hP hR t)) =
      segVal F G c Q R (fun t => hG _ (segment_mem hS hQ hR t)) *
        segVal F G c P Q (fun t => hG _ (segment_mem hS hP hQ t)) := by
  simp only [segVal]
  have hPQ := fun t => segment_mem hS hP hQ t
  have hQR := fun t => segment_mem hS hQ hR t
  rw [← val_trans F c _ _ _ _ (trans_mem _ _ (fun t => hG _ (hPQ t)) (fun t => hG _ (hQR t)))]
  rw [val_congr F c (Path.map_trans (Path.segment P Q) (Path.segment Q R) G.continuous).symm
    _ (fun t => hG _ (trans_mem _ _ hPQ hQR t))]
  exact val_homotopy F c
    ((straight (Path.segment P R) ((Path.segment P Q).trans (Path.segment Q R))).map G)
    (fun x => hG _ (straight_mem hS _ _ (segment_mem hS hP hR) (trans_mem _ _ hPQ hQR) x)) _ _

/-- A degenerate segment has value `1`. -/
theorem segVal_self (c : Bool) (P : E) (h : ∀ t, G (Path.segment P P t) ∈ C.W c) :
    segVal F G c P P h = 1 := by
  simp only [segVal, Path.segment_same]
  exact val_refl F c _ _

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]
variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K)) (G : C(E, X))

/-- The value of the polygon `z 0, z 1, …, z M`, each side inside the piece of its tag
(composition order: the last side is leftmost). -/
def chainVal (z : ℕ → E) (c : ℕ → Bool) :
    (M : ℕ) → (∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i)) → K
  | 0, _ => 1
  | M + 1, h => segVal F G (c M) (z M) (z (M + 1)) (h M (Nat.lt_succ_self M)) *
      chainVal z c M (fun i hi => h i (Nat.lt_succ_of_lt hi))

theorem chainVal_succ (z : ℕ → E) (c : ℕ → Bool) (M : ℕ)
    (h : ∀ i < M + 1, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i)) :
    chainVal F G z c (M + 1) h = segVal F G (c M) (z M) (z (M + 1)) (h M (Nat.lt_succ_self M)) *
      chainVal F G z c M (fun i hi => h i (Nat.lt_succ_of_lt hi)) := rfl

theorem segVal_tag (c d : Bool) (P Q : E) (hc : ∀ t, G (Path.segment P Q t) ∈ C.W c)
    (hd : ∀ t, G (Path.segment P Q t) ∈ C.W d) : segVal F G c P Q hc = segVal F G d P Q hd :=
  val_tag F _ c d hc hd

theorem segVal_congr (c : Bool) {P P' Q Q' : E} (hP : P = P') (hQ : Q = Q')
    (h : ∀ t, G (Path.segment P Q t) ∈ C.W c) (h' : ∀ t, G (Path.segment P' Q' t) ∈ C.W c) :
    segVal F G c P Q h = segVal F G c P' Q' h' := by
  subst hP hQ; rfl

theorem chainVal_tag (z : ℕ → E) (c d : ℕ → Bool) (M : ℕ)
    (hc : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i))
    (hd : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (d i)) :
    chainVal F G z c M hc = chainVal F G z d M hd := by
  induction M with
  | zero => rfl
  | succ M ih =>
    simp only [chainVal]
    rw [segVal_tag F G (c M) (d M), ih]

theorem chainVal_congr (z w : ℕ → E) (c : ℕ → Bool) (M : ℕ) (hzw : ∀ i ≤ M, z i = w i)
    (hz : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i))
    (hw : ∀ i < M, ∀ t, G (Path.segment (w i) (w (i + 1)) t) ∈ C.W (c i)) :
    chainVal F G z c M hz = chainVal F G w c M hw := by
  induction M with
  | zero => rfl
  | succ M ih =>
    simp only [chainVal]
    rw [ih (fun i hi => hzw i (Nat.le_succ_of_le hi)) _ (fun i hi => hw i (Nat.lt_succ_of_lt hi))]
    congr 1
    exact segVal_congr F G _ (hzw M (Nat.le_succ M)) (hzw (M + 1) le_rfl) _ _

/-- **Telescoping in one piece.** A polygon whose vertices lie in a convex set that `G` maps
into one piece has the value of its closing side. -/
theorem chainVal_tele (z : ℕ → E) (c : ℕ → Bool) (c₀ : Bool) {S : Set E} (hS : Convex ℝ S)
    (hG : ∀ y ∈ S, G y ∈ C.W c₀) (M : ℕ) (hz : ∀ i ≤ M, z i ∈ S)
    (h : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i)) :
    chainVal F G z c M h =
      segVal F G c₀ (z 0) (z M) (fun t => hG _ (segment_mem hS (hz 0 (Nat.zero_le _))
        (hz M le_rfl) t)) := by
  induction M with
  | zero => exact (segVal_self F G c₀ (z 0) _).symm
  | succ M ih =>
    simp only [chainVal]
    rw [ih (fun i hi => hz i (Nat.le_succ_of_le hi)) (fun i hi => h i (Nat.lt_succ_of_lt hi))]
    rw [segVal_tag F G (c M) c₀ _ _ _ (fun t => hG _ (segment_mem hS (hz M (Nat.le_succ M))
      (hz (M + 1) le_rfl) t))]
    exact (segVal_triangle F G c₀ hS hG (hz 0 (Nat.zero_le _)) (hz M (Nat.le_succ M))
      (hz (M + 1) le_rfl)).symm

/-- A polygon of `M₁ + M₂` sides is its last `M₂` sides after its first `M₁`. -/
theorem chainVal_add (z : ℕ → E) (c : ℕ → Bool) (M₁ M₂ : ℕ)
    (h : ∀ i < M₁ + M₂, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i)) :
    chainVal F G z c (M₁ + M₂) h =
      chainVal F G (fun i => z (M₁ + i)) (fun i => c (M₁ + i)) M₂
          (fun i hi t => h (M₁ + i) (by omega) t) *
        chainVal F G z c M₁ (fun i hi => h i (by omega)) := by
  induction M₂ with
  | zero => simp [chainVal]
  | succ M₂ ih =>
    erw [chainVal_succ F G z c (M₁ + M₂)]
    rw [ih (fun i hi => h i (by omega)), chainVal_succ, mul_assoc]
    rfl

theorem chainVal_len (z : ℕ → E) (c : ℕ → Bool) {M M' : ℕ} (e : M = M')
    (h : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i))
    (h' : ∀ i < M', ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i)) :
    chainVal F G z c M h = chainVal F G z c M' h' := by
  subst e; rfl

/-- **Refinement.** Subdividing each side of a polygon inside a convex set that `G` maps into
the side's piece does not change the value. -/
theorem chainVal_refine (z w : ℕ → E) (c d : ℕ → Bool) (S : ℕ → Set E)
    (hS : ∀ i, Convex ℝ (S i)) (M : ℕ) : ∀ (N : ℕ) (_hG : ∀ i < N, ∀ y ∈ S i, G y ∈ C.W (c i))
    (_hw : ∀ i < N, ∀ k ≤ M, w (i * M + k) ∈ S i) (_hwz : ∀ i ≤ N, w (i * M) = z i)
    (hz : ∀ i < N, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i))
    (hw' : ∀ i < N * M, ∀ t, G (Path.segment (w i) (w (i + 1)) t) ∈ C.W (d i)),
    chainVal F G w d (N * M) hw' = chainVal F G z c N hz
  | 0, _, _, _, _, _ => by simp only [Nat.zero_mul]; rfl
  | N + 1, hG, hw, hwz, hz, hw' => by
    have e : (N + 1) * M = N * M + M := Nat.succ_mul N M
    rw [chainVal_len F G w d e hw' (fun i hi t => hw' i (by omega) t)]
    rw [chainVal_add, chainVal_succ]
    congr 1
    · rw [chainVal_tele F G _ _ (c N) (hS N) (hG N (Nat.lt_succ_self N)) M
        (fun k hk => hw N (Nat.lt_succ_self N) k hk)]
      refine segVal_congr F G _ ?_ ?_ _ _
      · simpa using hwz N (Nat.le_succ N)
      · rw [← e]; exact hwz (N + 1) le_rfl
    · exact chainVal_refine z w c d S hS M N (fun i hi => hG i (by omega))
        (fun i hi => hw i (by omega)) (fun i hi => hwz i (by omega)) _ _

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

/-- The points `i / N` of the uniform subdivision. -/
def u (N i : ℕ) : ℝ := (i : ℝ) / N

theorem u_le_succ (N i : ℕ) : u N i ≤ u N (i + 1) := by
  unfold u; gcongr; linarith

/-- `γ.extend` as a continuous map. -/
def ext {a b : X} (γ : Path a b) : C(ℝ, X) := ⟨γ.extend, γ.continuous_extend⟩

/-- The uniform subdivision into `N` pieces is fine for `γ`, with tags `c`. -/
def Fine {a b : X} (γ : Path a b) (N : ℕ) (c : ℕ → Bool) : Prop :=
  ∀ i < N, ∀ r ∈ Set.Icc (u N i) (u N (i + 1)), γ.extend r ∈ C.W (c i)

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
theorem Fine.seg {a b : X} {γ : Path a b} {N : ℕ} {c : ℕ → Bool} (h : Fine (C := C) γ N c) :
    ∀ i < N, ∀ t, ext γ (Path.segment (u N i) (u N (i + 1)) t) ∈ C.W (c i) := fun i hi t =>
  h i hi _ (segment_mem (convex_Icc _ _) ⟨le_rfl, u_le_succ N i⟩ ⟨u_le_succ N i, le_rfl⟩ t)

/-- The value of `γ` computed on a fine uniform subdivision. -/
def pathVal {a b : X} (γ : Path a b) (N : ℕ) (c : ℕ → Bool) (h : Fine (C := C) γ N c) : K :=
  chainVal F (ext γ) (u N) c N h.seg

theorem u_mul (N M i k : ℕ) (hM : 0 < M) (hk : k ≤ M) :
    u N i ≤ u (N * M) (i * M + k) ∧ u (N * M) (i * M + k) ≤ u N (i + 1) := by
  unfold u
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · simp
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  have hk' : (k : ℝ) ≤ M := by exact_mod_cast hk
  push_cast
  constructor
  · rw [div_le_div_iff₀ hN' (by positivity)]; nlinarith
  · rw [div_le_div_iff₀ (by positivity) hN']; nlinarith

theorem u_mul_zero (N M i : ℕ) (hM : 0 < M) : u (N * M) (i * M) = u N i := by
  unfold u
  have hM' : (M : ℝ) ≠ 0 := by exact_mod_cast hM.ne'
  push_cast
  rw [mul_div_mul_right _ _ hM']

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
theorem Fine.mul {a b : X} {γ : Path a b} {N : ℕ} {c : ℕ → Bool} (h : Fine (C := C) γ N c)
    (M : ℕ) (hM : 0 < M) : Fine (C := C) γ (N * M) (fun j => c (j / M)) := by
  intro j hj r hr
  have hjN : j / M < N := by
    rw [Nat.div_lt_iff_lt_mul hM]; exact hj
  apply h (j / M) hjN
  have e : j = j / M * M + j % M := (Nat.div_add_mod' j M).symm
  have h1 := (u_mul N M (j / M) (j % M) hM (Nat.mod_lt j hM).le).1
  have h2 := (u_mul N M (j / M) (j % M + 1) hM (Nat.mod_lt j hM)).2
  rw [← e] at h1
  rw [← Nat.add_assoc, ← e] at h2
  exact ⟨h1.trans hr.1, hr.2.trans h2⟩

theorem pathVal_mul {a b : X} (γ : Path a b) (N : ℕ) (c : ℕ → Bool) (h : Fine (C := C) γ N c)
    (M : ℕ) (hM : 0 < M) :
    pathVal F γ (N * M) (fun j => c (j / M)) (h.mul M hM) = pathVal F γ N c h := by
  unfold pathVal
  refine chainVal_refine F (ext γ) (u N) (u (N * M)) c _ (fun i => Set.Icc (u N i) (u N (i + 1)))
    (fun _ => convex_Icc _ _) M N (fun i hi y hy => h i hi y hy) (fun i _ k hk => u_mul N M i k hM hk)
    (fun i _ => u_mul_zero N M i hM) _ _

/-- **Independence of the subdivision.** -/
theorem pathVal_indep {a b : X} (γ : Path a b) (N M : ℕ) (hN : 0 < N) (hM : 0 < M)
    (c d : ℕ → Bool) (hc : Fine (C := C) γ N c) (hd : Fine (C := C) γ M d) :
    pathVal F γ N c hc = pathVal F γ M d hd := by
  rw [← pathVal_mul F γ N c hc M hM, ← pathVal_mul F γ M d hd N hN]
  unfold pathVal
  have e : N * M = M * N := Nat.mul_comm N M
  rw [chainVal_len F (ext γ) _ _ e _ (fun i hi t => (hc.mul M hM).seg i (e ▸ hi) t)]
  rw [chainVal_congr F (ext γ) (u (N * M)) (u (M * N)) _ (M * N)
    (fun i _ => by rw [e]) _ (fun i hi t => by rw [← e]; exact (hc.mul M hM).seg i (e ▸ hi) t)]
  exact chainVal_tag F (ext γ) _ _ _ _ _ _

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}

theorem isOpen_W (c : Bool) : IsOpen (C.W c) := by
  cases c
  · exact C.isOpen_V
  · exact C.isOpen_U

theorem mem_W (x : X) : ∃ c, x ∈ C.W c := by
  rcases C.cover x with h | h
  · exact ⟨true, h⟩
  · exact ⟨false, h⟩

/-- **A Lebesgue number gives a fine uniform subdivision.** (The tags are chosen with the axiom
of choice, through the `choose` tactic, inside this proof of an existence statement.) -/
theorem exists_fine {a b : X} (γ : Path a b) : ∃ N, 0 < N ∧ ∃ c, Fine (C := C) γ N c := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric (s := Set.Icc (0 : ℝ) 1)
    (c := fun c : Bool => γ.extend ⁻¹' C.W c) isCompact_Icc
    (fun c => (isOpen_W c).preimage γ.continuous_extend)
    (fun x _ => Set.mem_iUnion.2 (mem_W (C := C) (γ.extend x)))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n + 1, Nat.succ_pos n, ?_⟩
  have key : ∀ i, ∃ c : Bool, i < n + 1 →
      ∀ r ∈ Set.Icc (u (n + 1) i) (u (n + 1) (i + 1)), γ.extend r ∈ C.W c := by
    intro i
    by_cases hi : i < n + 1
    · have h0 : u (n + 1) i ∈ Set.Icc (0 : ℝ) 1 := by
        unfold u
        constructor
        · positivity
        · rw [div_le_one (by positivity)]; exact_mod_cast hi.le
      obtain ⟨c, hc⟩ := hball _ h0
      refine ⟨c, fun _ r hr => hc ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have hw : u (n + 1) (i + 1) - u (n + 1) i = 1 / ((n : ℝ) + 1) := by
        unfold u; push_cast; rw [← sub_div]; congr 1; ring
      constructor <;> linarith [hr.1, hr.2]
    · exact ⟨true, fun h => absurd h hi⟩
  choose c hc using key
  exact ⟨c, fun i hi => hc i hi⟩

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul ℝ E]

/-- Paths with the same points have the same value. -/
theorem val_eq_of_coe (c : Bool) {a b a' b' : X} (p : Path a b) (q : Path a' b')
    (h : ∀ t, p t = q t) (hp : ∀ t, p t ∈ C.W c) (hq : ∀ t, q t ∈ C.W c) :
    val F c p hp = val F c q hq := by
  have ea : a = a' := by rw [← p.source, ← q.source, h]
  have eb : b = b' := by rw [← p.target, ← q.target, h]
  subst ea eb
  have e : p = q := Path.ext (funext h)
  subst e
  rfl

/-- Polygons with the same image paths have the same value. -/
theorem chainVal_map_congr {E' : Type} [AddCommGroup E'] [Module ℝ E'] [TopologicalSpace E']
    [IsTopologicalAddGroup E'] [ContinuousSMul ℝ E'] (G : C(E, X)) (G' : C(E', X)) (z : ℕ → E)
    (w : ℕ → E') (c : ℕ → Bool) (M : ℕ)
    (hzw : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) =
      G' (Path.segment (w i) (w (i + 1)) t))
    (hz : ∀ i < M, ∀ t, G (Path.segment (z i) (z (i + 1)) t) ∈ C.W (c i))
    (hw : ∀ i < M, ∀ t, G' (Path.segment (w i) (w (i + 1)) t) ∈ C.W (c i))
    (h0 : ∀ i ≤ M, G (z i) = G' (w i)) :
    chainVal F G z c M hz = chainVal F G' w c M hw := by
  induction M with
  | zero => rfl
  | succ M ih =>
    rw [chainVal_succ, chainVal_succ,
      ih (fun i hi => hzw i (Nat.lt_succ_of_lt hi)) _ (fun i hi => hw i (Nat.lt_succ_of_lt hi))
      (fun i hi => h0 i (Nat.le_succ_of_le hi))]
    congr 1
    exact val_eq_of_coe F _ _ _ (hzw M (Nat.lt_succ_self M)) _ _

/-- The value of a segment whose image is one point is `1`. -/
theorem segVal_const (G : C(E, X)) (c : Bool) (P Q : E) (x : X)
    (hx : ∀ t, G (Path.segment P Q t) = x) (h : ∀ t, G (Path.segment P Q t) ∈ C.W c) :
    segVal F G c P Q h = 1 := by
  unfold segVal
  rw [val_eq_of_coe F c ((Path.segment P Q).map G.continuous) (Path.refl x) hx h
    (fun t => by rw [← hx t]; exact h t)]
  exact val_refl F c x _

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K)) (G : C(ℝ × ℝ, X))

/-- The grid point `(i / N, j / N)`. -/
def Z (N i j : ℕ) : ℝ × ℝ := (u N i, u N j)

/-- The grid square with lower-left corner `(i / N, j / N)`. -/
def box (N i j : ℕ) : Set (ℝ × ℝ) := Set.Icc (u N i) (u N (i + 1)) ×ˢ Set.Icc (u N j) (u N (j + 1))

theorem convex_box (N i j : ℕ) : Convex ℝ (box N i j) := (convex_Icc _ _).prod (convex_Icc _ _)

theorem Z_mem_box (N i j : ℕ) (a b : ℕ) (ha : a = i ∨ a = i + 1) (hb : b = j ∨ b = j + 1) :
    Z N a b ∈ box N i j := by
  refine ⟨?_, ?_⟩
  · rcases ha with rfl | rfl
    · exact ⟨le_rfl, u_le_succ N _⟩
    · exact ⟨u_le_succ N _, le_rfl⟩
  · rcases hb with rfl | rfl
    · exact ⟨le_rfl, u_le_succ N _⟩
    · exact ⟨u_le_succ N _, le_rfl⟩

/-- Every grid square is mapped into the piece of its tag. -/
def GridFine (N : ℕ) (c : ℕ → ℕ → Bool) : Prop :=
  ∀ i < N, ∀ j < N, ∀ y ∈ box N i j, G y ∈ C.W (c i j)

variable {G}

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
theorem GridFine.seg {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) G N c) {i j : ℕ}
    (hi : i < N) (hj : j < N) {a b a' b' : ℕ} (ha : a = i ∨ a = i + 1) (hb : b = j ∨ b = j + 1)
    (ha' : a' = i ∨ a' = i + 1) (hb' : b' = j ∨ b' = j + 1) (t : I) :
    G (Path.segment (Z N a b) (Z N a' b') t) ∈ C.W (c i j) :=
  h i hi j hj _ (segment_mem (convex_box N i j) (Z_mem_box N i j a b ha hb)
    (Z_mem_box N i j a' b' ha' hb') t)

/-- The value of the bottom edge of row `j`, from column `0` to column `k`. -/
def rowVal {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) G N c) (j : ℕ) (hj : j < N)
    (k : ℕ) (hk : k ≤ N) : K :=
  chainVal F G (fun i => Z N i j) (fun i => c i j) k
    (fun i hi t => h.seg (by omega) hj (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) t)

/-- The value of the top edge of row `j`. -/
def rowValTop {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) G N c) (j : ℕ) (hj : j < N)
    (k : ℕ) (hk : k ≤ N) : K :=
  chainVal F G (fun i => Z N i (j + 1)) (fun i => c i j) k
    (fun i hi t => h.seg (by omega) hj (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) (Or.inr rfl) t)

/-- The value of the vertical side at column `k` of row `j`. -/
def upVal {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) G N c) (j : ℕ) (hj : j < N)
    (k : ℕ) (hk : k ≤ N) (_hN : 0 < N) : K :=
  segVal F G (c (k - 1) j) (Z N k j) (Z N k (j + 1))
    (fun t => h.seg (i := k - 1) (by omega) hj (by omega) (Or.inl rfl) (by omega) (Or.inr rfl) t)

/-- **The staircase.** Going along the bottom of row `j` to column `k` and then up equals
going up at column `0` and then along the top. -/
theorem staircase {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) G N c) (j : ℕ) (hj : j < N)
    (hN : 0 < N) : ∀ (k : ℕ) (hk : k ≤ N),
    upVal F h j hj k hk hN * rowVal F h j hj k hk =
      rowValTop F h j hj k hk * upVal F h j hj 0 (Nat.zero_le _) hN
  | 0, _ => by simp [rowVal, rowValTop, chainVal]
  | k + 1, hk => by
    have ih := staircase h j hj hN k (by omega)
    unfold rowVal rowValTop at *
    rw [chainVal_succ, chainVal_succ, ← mul_assoc]
    -- the square `(k, j)`
    have sq1 := segVal_triangle F G (c k j) (convex_box N k j) (h k (by omega) j hj)
      (Z_mem_box N k j k j (Or.inl rfl) (Or.inl rfl))
      (Z_mem_box N k j (k + 1) j (Or.inr rfl) (Or.inl rfl))
      (Z_mem_box N k j (k + 1) (j + 1) (Or.inr rfl) (Or.inr rfl))
    have sq2 := segVal_triangle F G (c k j) (convex_box N k j) (h k (by omega) j hj)
      (Z_mem_box N k j k j (Or.inl rfl) (Or.inl rfl))
      (Z_mem_box N k j k (j + 1) (Or.inl rfl) (Or.inr rfl))
      (Z_mem_box N k j (k + 1) (j + 1) (Or.inr rfl) (Or.inr rfl))
    have hup : upVal F h j hj (k + 1) hk hN = segVal F G (c k j) (Z N (k + 1) j)
        (Z N (k + 1) (j + 1)) (fun t => h.seg (by omega) hj (Or.inr rfl) (Or.inl rfl)
          (Or.inr rfl) (Or.inr rfl) t) := rfl
    have hup0 : upVal F h j hj k (by omega) hN = segVal F G (c k j) (Z N k j) (Z N k (j + 1))
        (fun t => h.seg (by omega) hj (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) t) := by
      unfold upVal; exact segVal_tag F G _ _ _ _ _ _
    rw [hup]
    erw [← sq1, sq2, ← hup0, mul_assoc, ih, ← mul_assoc]

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

/-- A homotopy `H` as a map of the plane: `(x, y) ↦ H (y, x)`, clamped to the unit square. -/
def sq {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) : C(ℝ × ℝ, X) :=
  H.toContinuousMap.comp ⟨fun z => (Set.projIcc 0 1 zero_le_one z.2,
    Set.projIcc 0 1 zero_le_one z.1), by fun_prop⟩

theorem sq_apply {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) (z : ℝ × ℝ) :
    sq H z = H (Set.projIcc 0 1 zero_le_one z.2, Set.projIcc 0 1 zero_le_one z.1) := rfl

theorem segment_prod (P Q : ℝ × ℝ) (t : I) :
    Path.segment P Q t = (Path.segment P.1 Q.1 t, Path.segment P.2 Q.2 t) := by
  simp only [Path.segment_apply, AffineMap.lineMap_apply]
  rfl

theorem u_zero (N : ℕ) : u N 0 = 0 := by simp [u]
theorem u_self (N : ℕ) (hN : 0 < N) : u N N = 1 := by
  unfold u; exact div_self (by exact_mod_cast hN.ne')

theorem sq_left {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) (y : ℝ) :
    sq H (0, y) = a := by
  rw [sq_apply, Set.projIcc_left]; exact H.source _

theorem sq_right {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) (y : ℝ) :
    sq H (1, y) = b := by
  rw [sq_apply, Set.projIcc_right]; exact H.target _

theorem sq_bottom {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) (x : ℝ) :
    sq H (x, 0) = p₀.extend x := by
  rw [sq_apply, Set.projIcc_left]; exact H.apply_zero _

theorem sq_top {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁) (x : ℝ) :
    sq H (x, 1) = p₁.extend x := by
  rw [sq_apply, Set.projIcc_right]; exact H.apply_one _

variable {a b : X} {p₀ p₁ : Path a b} (H : p₀.Homotopy p₁)

theorem sq_seg_vert (N k j : ℕ) (t : I) :
    Path.segment (Z N k j) (Z N k (j + 1)) t = (u N k, Path.segment (u N j) (u N (j + 1)) t) := by
  rw [segment_prod]; simp [Z, Path.segment_same]

theorem sq_seg_horiz (N i j : ℕ) (t : I) :
    Path.segment (Z N i j) (Z N (i + 1) j) t = (Path.segment (u N i) (u N (i + 1)) t, u N j) := by
  rw [segment_prod]; simp [Z, Path.segment_same]

theorem row_eq {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) (sq H) N c) (hN : 0 < N)
    (j : ℕ) (hj : j < N) : rowVal F h j hj N le_rfl = rowValTop F h j hj N le_rfl := by
  have st := staircase F h j hj hN N le_rfl
  have e1 : upVal F h j hj N le_rfl hN = 1 :=
    segVal_const F _ _ _ _ b (fun t => by rw [sq_seg_vert, u_self N hN, sq_right]) _
  have e0 : upVal F h j hj 0 (Nat.zero_le _) hN = 1 :=
    segVal_const F _ _ _ _ a (fun t => by rw [sq_seg_vert, u_zero, sq_left]) _
  rw [e1, e0, one_mul, mul_one] at st
  exact st

/-- The value of the horizontal line at height `j / N`, with any valid tags. -/
theorem level_succ {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) (sq H) N c) (hN : 0 < N)
    (j : ℕ) (hj : j < N) (d d' : ℕ → Bool)
    (hd : ∀ i < N, ∀ t, sq H (Path.segment (Z N i j) (Z N (i + 1) j) t) ∈ C.W (d i))
    (hd' : ∀ i < N, ∀ t, sq H (Path.segment (Z N i (j + 1)) (Z N (i + 1) (j + 1)) t) ∈
      C.W (d' i)) :
    chainVal F (sq H) (fun i => Z N i j) d N hd =
      chainVal F (sq H) (fun i => Z N i (j + 1)) d' N hd' := by
  have := row_eq F H h hN j hj
  unfold rowVal rowValTop at this
  rw [chainVal_tag F _ _ d (fun i => c i j) N hd
    (fun i hi t => h.seg hi hj (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) t), this]
  exact chainVal_tag F _ _ _ _ _ _ _

theorem level_all {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) (sq H) N c) (hN : 0 < N)
    (d d' : ℕ → Bool)
    (hd : ∀ i < N, ∀ t, sq H (Path.segment (Z N i 0) (Z N (i + 1) 0) t) ∈ C.W (d i)) :
    ∀ (j : ℕ) (_hj : j ≤ N)
    (hd' : ∀ i < N, ∀ t, sq H (Path.segment (Z N i j) (Z N (i + 1) j) t) ∈ C.W (d' i)),
    chainVal F (sq H) (fun i => Z N i 0) d N hd = chainVal F (sq H) (fun i => Z N i j) d' N hd'
  | 0, _, hd' => chainVal_tag F _ _ _ _ _ _ _
  | j + 1, hj, hd' => by
    rw [level_all h hN d (fun i => c i j) hd j (by omega)
      (fun i hi t => h.seg hi (by omega) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) t)]
    exact level_succ F H h hN j (by omega) _ _ _ _

/-- **Homotopy invariance on a grid.** -/
theorem pathVal_homotopy {N : ℕ} {c : ℕ → ℕ → Bool} (h : GridFine (C := C) (sq H) N c)
    (hN : 0 < N) (d₀ d₁ : ℕ → Bool) (h₀ : Fine (C := C) p₀ N d₀) (h₁ : Fine (C := C) p₁ N d₁) :
    pathVal F p₀ N d₀ h₀ = pathVal F p₁ N d₁ h₁ := by
  have b0 : ∀ i < N, ∀ t, sq H (Path.segment (Z N i 0) (Z N (i + 1) 0) t) =
      ext p₀ (Path.segment (u N i) (u N (i + 1)) t) := fun i _ t => by
    rw [sq_seg_horiz, u_zero, sq_bottom]; rfl
  have b1 : ∀ i < N, ∀ t, sq H (Path.segment (Z N i N) (Z N (i + 1) N) t) =
      ext p₁ (Path.segment (u N i) (u N (i + 1)) t) := fun i _ t => by
    rw [sq_seg_horiz, u_self N hN, sq_top]; rfl
  unfold pathVal
  rw [← chainVal_map_congr F (sq H) (ext p₀) (fun i => Z N i 0) (u N) d₀ N b0
      (fun i hi t => (b0 i hi t) ▸ h₀.seg i hi t) h₀.seg (fun i _ => by
        show sq H (u N i, u N 0) = _; rw [u_zero, sq_bottom]; rfl),
    ← chainVal_map_congr F (sq H) (ext p₁) (fun i => Z N i N) (u N) d₁ N b1
      (fun i hi t => (b1 i hi t) ▸ h₁.seg i hi t) h₁.seg (fun i _ => by
        show sq H (u N i, u N N) = _; rw [u_self N hN, sq_top]; rfl)]
  exact level_all F H h hN _ _ _ N le_rfl _

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

theorem u_mem (N i : ℕ) (hi : i ≤ N) : u N i ∈ Set.Icc (0 : ℝ) 1 := by
  unfold u
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · simp
  constructor
  · positivity
  · rw [div_le_one (by exact_mod_cast hN)]; exact_mod_cast hi

theorem u_succ_sub (n i : ℕ) : u (n + 1) (i + 1) - u (n + 1) i = 1 / ((n : ℝ) + 1) := by
  unfold u; push_cast; rw [← sub_div]; congr 1; ring

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
/-- **A Lebesgue number gives a fine grid.** (Tags chosen with the axiom of choice, through the
`choose` tactic, inside this proof of an existence statement.) -/
theorem exists_gridFine (G : C(ℝ × ℝ, X)) : ∃ N, 0 < N ∧ ∃ c, GridFine (C := C) G N c := by
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric
    (s := Set.Icc (0 : ℝ) 1 ×ˢ Set.Icc (0 : ℝ) 1)
    (c := fun c : Bool => G ⁻¹' C.W c) (isCompact_Icc.prod isCompact_Icc)
    (fun c => (isOpen_W c).preimage G.continuous)
    (fun x _ => Set.mem_iUnion.2 (mem_W (C := C) (G x)))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n + 1, Nat.succ_pos n, ?_⟩
  have key : ∀ i j, ∃ c : Bool, i < n + 1 → j < n + 1 →
      ∀ y ∈ box (n + 1) i j, G y ∈ C.W c := by
    intro i j
    by_cases hij : i < n + 1 ∧ j < n + 1
    · obtain ⟨c, hc⟩ := hball (Z (n + 1) i j) ⟨u_mem _ _ hij.1.le, u_mem _ _ hij.2.le⟩
      refine ⟨c, fun _ _ y hy => hc ?_⟩
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
      have h1 := u_succ_sub n i
      have h2 := u_succ_sub n j
      obtain ⟨⟨hy1, hy2⟩, hy3, hy4⟩ := hy
      simp only [Z]
      refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
    · exact ⟨true, fun hi hj => absurd ⟨hi, hj⟩ hij⟩
  choose c hc using key
  exact ⟨c, fun i hi j hj => hc i j hi hj⟩

/-- **Homotopy invariance.** Homotopic paths have the same value, on any fine subdivisions. -/
theorem pathVal_homotopic {a b : X} {p₀ p₁ : Path a b} (hp : p₀.Homotopic p₁) (N M : ℕ)
    (hN : 0 < N) (hM : 0 < M) (d₀ d₁ : ℕ → Bool) (h₀ : Fine (C := C) p₀ N d₀)
    (h₁ : Fine (C := C) p₁ M d₁) : pathVal F p₀ N d₀ h₀ = pathVal F p₁ M d₁ h₁ := by
  obtain ⟨H⟩ := hp
  obtain ⟨L, hL, c, hc⟩ := exists_gridFine (C := C) (sq H)
  have f₀ : Fine (C := C) p₀ L (fun i => c i 0) := fun i hi r hr => by
    have := hc i hi 0 hL (r, 0) ⟨hr, ⟨le_of_eq (u_zero L), u_le_succ L 0 |>.trans' (le_of_eq (u_zero L).symm) |>.trans' le_rfl⟩⟩
    rwa [sq_bottom] at this
  have f₁ : Fine (C := C) p₁ L (fun i => c i (L - 1)) := fun i hi r hr => by
    have e : L - 1 + 1 = L := Nat.sub_add_cancel hL
    have := hc i hi (L - 1) (by omega) (r, 1) ⟨hr, ⟨(u_mem L (L - 1) (by omega)).2, by
      rw [e, u_self L hL]⟩⟩
    rwa [sq_top] at this
  rw [pathVal_indep F p₀ N L hN hL d₀ _ h₀ f₀, pathVal_homotopy F H hc hL _ _ f₀ f₁,
    pathVal_indep F p₁ L M hL hM _ d₁ f₁ h₁]

end Cover
end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

theorem trans_extend_le {a b e : X} (p : Path a b) (q : Path b e) {x : ℝ} (h0 : 0 ≤ x)
    (h : x ≤ 1 / 2) : (p.trans q).extend x = p.extend (2 * x) := by
  rw [Path.extend_extends _ ⟨h0, by linarith⟩, Path.trans_apply, dif_pos h,
    Path.extend_extends]

theorem trans_extend_ge {a b e : X} (p : Path a b) (q : Path b e) {x : ℝ} (h : 1 / 2 ≤ x)
    (h1 : x ≤ 1) : (p.trans q).extend x = q.extend (2 * x - 1) := by
  by_cases hx : x ≤ 1 / 2
  · have : x = 1 / 2 := le_antisymm hx h
    subst this
    rw [trans_extend_le p q (by norm_num) le_rfl]
    norm_num
  · rw [Path.extend_extends _ ⟨by linarith, h1⟩, Path.trans_apply, dif_neg hx,
      Path.extend_extends]

theorem seg_real (P Q : ℝ) (t : I) : Path.segment P Q t = P + t * (Q - P) := by
  simp only [Path.segment_apply, AffineMap.lineMap_apply, smul_eq_mul, vsub_eq_sub, vadd_eq_add]
  ring

theorem u_double (N i : ℕ) (_hN : 0 < N) : 2 * u (N + N) i = u N i := by
  unfold u
  have : ((N + N : ℕ) : ℝ) = 2 * N := by push_cast; ring
  rw [this]
  rw [mul_div_assoc', mul_div_mul_left _ _ two_ne_zero]

theorem u_double_shift (N i : ℕ) (hN : 0 < N) : 2 * u (N + N) (N + i) - 1 = u N i := by
  unfold u
  have : ((N + N : ℕ) : ℝ) = 2 * N := by push_cast; ring
  rw [this]
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  rw [mul_div_assoc', mul_div_mul_left _ _ two_ne_zero, Nat.cast_add, add_div, div_self hN',
    add_sub_cancel_left]

/-- The tags of a concatenation. -/
def catTags (N : ℕ) (c d : ℕ → Bool) (i : ℕ) : Bool := if i < N then c i else d (i - N)

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
theorem Fine.trans {a b e : X} {p : Path a b} {q : Path b e} {N : ℕ} (hN : 0 < N)
    {c d : ℕ → Bool} (hp : Fine (C := C) p N c) (hq : Fine (C := C) q N d) :
    Fine (C := C) (p.trans q) (N + N) (catTags N c d) := by
  intro i hi r hr
  have hu := u_mem (N + N) i (by omega)
  have hu' := u_mem (N + N) (i + 1) (by omega)
  by_cases hiN : i < N
  · simp only [catTags, if_pos hiN]
    have hhalf : u (N + N) (i + 1) ≤ 1 / 2 := by
      have := u_double N (i + 1) hN
      have := (u_mem N (i + 1) hiN).2
      linarith
    rw [trans_extend_le p q (hu.1.trans hr.1) (hr.2.trans hhalf)]
    apply hp i hiN
    rw [← u_double N i hN, ← u_double N (i + 1) hN]
    exact ⟨by linarith [hr.1], by linarith [hr.2]⟩
  · simp only [catTags, if_neg hiN]
    obtain ⟨k, rfl⟩ : ∃ k, i = N + k := ⟨i - N, by omega⟩
    have hhalf : 1 / 2 ≤ u (N + N) (N + k) := by
      have := u_double_shift N k hN
      have := (u_mem N k (by omega)).1
      linarith
    rw [trans_extend_ge p q (hhalf.trans hr.1) (hr.2.trans hu'.2)]
    have e1 : N + k - N = k := by omega
    rw [e1]
    apply hq k (by omega)
    rw [← u_double_shift N k hN, ← u_double_shift N (k + 1) hN]
    exact ⟨by linarith [hr.1], by rw [← Nat.add_assoc]; linarith [hr.2]⟩

/-- **Multiplicativity.** -/
theorem pathVal_trans {a b e : X} (p : Path a b) (q : Path b e) (N : ℕ) (hN : 0 < N)
    (c d : ℕ → Bool) (hp : Fine (C := C) p N c) (hq : Fine (C := C) q N d) :
    pathVal F (p.trans q) (N + N) (catTags N c d) (hp.trans hN hq) =
      pathVal F q N d hq * pathVal F p N c hp := by
  unfold pathVal
  rw [chainVal_add F (ext (p.trans q)) (u (N + N)) (catTags N c d) N N]
  congr 1
  · refine (chainVal_tag F _ _ _ d N _ (fun i hi t => ?_)).trans
      (chainVal_map_congr F (ext (p.trans q)) (ext q) (fun i => u (N + N) (N + i)) (u N) d N
      (fun i hi t => ?_) _ _ (fun i hi => ?_))
    · have := (hp.trans hN hq).seg (N + i) (by omega) t
      have e1 : ¬ (N + i < N) := by omega
      have e2 : N + i - N = i := by omega
      simp only [catTags, if_neg e1, e2] at this
      exact this
    · have hs : ∀ s : ℝ, ext (p.trans q) s = (p.trans q).extend s := fun _ => rfl
      rw [hs, seg_real, seg_real]
      simp only [← Nat.add_assoc]
      have h1 := u_double_shift N i hN
      have h2 := u_double_shift N (i + 1) hN
      have m0 := (u_mem N i (by omega)).1
      have m1 := (u_mem N (i + 1) (by omega)).2
      have ht0 := t.2.1
      have ht1 := t.2.2
      rw [← Nat.add_assoc] at h2
      have lu := u_le_succ (N + N) (N + i)
      have ha : 1 / 2 ≤ u (N + N) (N + i) := by linarith
      have hb : u (N + N) (N + i + 1) ≤ 1 := by linarith
      rw [trans_extend_ge p q (by nlinarith) (by nlinarith)]
      show q.extend _ = q.extend _
      congr 1
      rw [← h1, ← h2]; ring
    · show (p.trans q).extend _ = q.extend _
      have h1 := u_double_shift N i hN
      have m0 := (u_mem N i hi).1
      have m1 := (u_mem N i hi).2
      rw [trans_extend_ge p q (by linarith) (by linarith), h1]
  · refine (chainVal_tag F _ _ _ c N _ (fun i hi t => ?_)).trans
      (chainVal_map_congr F (ext (p.trans q)) (ext p) (u (N + N)) (u N) c N (fun i hi t => ?_) _ _
        (fun i hi => ?_))
    · have := (hp.trans hN hq).seg i (by omega) t
      simp only [catTags, if_pos hi] at this
      exact this
    · have hs : ∀ s : ℝ, ext (p.trans q) s = (p.trans q).extend s := fun _ => rfl
      rw [hs, seg_real, seg_real]
      have h1 := u_double N i hN
      have h2 := u_double N (i + 1) hN
      have m0 := (u_mem N i (by omega)).1
      have m1 := (u_mem N (i + 1) (by omega)).2
      have m1' := (u_mem (N + N) i (by omega)).1
      have lu := u_le_succ (N + N) i
      have ht0 := t.2.1
      have ht1 := t.2.2
      have hb : u (N + N) (i + 1) ≤ 1 / 2 := by linarith
      rw [trans_extend_le p q (by nlinarith) (by nlinarith)]
      show p.extend _ = p.extend _
      congr 1
      rw [← h1, ← h2]; ring
    · show (p.trans q).extend _ = p.extend _
      have h1 := u_double N i hN
      have m0 := (u_mem (N + N) i (by omega)).1
      have m1 := (u_mem N i hi).2
      rw [trans_extend_le p q m0 (by linarith), h1]

end Cover
end VanKampen

namespace VanKampen

variable {Y : Type} [TopologicalSpace Y] {K : Type} [Group K]

/-- Conjugating a loop class by a loop. -/
theorem conjVal_loop {y₀ : Y} (f : FundamentalGroup Y y₀ →* K) (β : Path y₀ y₀)
    (p : FundamentalGroupoid.mk y₀ ⟶ FundamentalGroupoid.mk y₀) :
    conjVal f β β p = (f (ofLoop β))⁻¹ *
      f ((Groupoid.isoEquivHom _ _).symm p) * f (ofLoop β) := by
  rw [← map_inv, ← map_mul, ← map_mul]
  unfold conjVal
  congr 1
  apply (Groupoid.isoEquivHom _ _).injective
  simp only [Equiv.apply_symm_apply]
  change _ = (ofLoop β).hom ≫ ((Groupoid.isoEquivHom _ _).symm p).hom ≫ ((ofLoop β)⁻¹).hom
  simp only [ofLoop, Groupoid.isoEquivHom, Equiv.coe_fn_symm_mk]
  rfl

/-- The hom of the element `ofLoop`. -/
theorem ofLoop_hom {y₀ : Y} (q : Path y₀ y₀) :
    Groupoid.isoEquivHom _ _ (ofLoop q) = hq q := by
  simp only [ofLoop, Equiv.apply_symm_apply]; rfl

/-- Groupoid triangle rule: no smallness needed. -/
theorem hq_segment_trans {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] (G : C(E, Y)) (P Q R : E) :
    hq ((Path.segment P R).map G.continuous) =
      hq ((Path.segment P Q).map G.continuous) ≫ hq ((Path.segment Q R).map G.continuous) := by
  rw [← hq_trans, ← Path.map_trans]
  exact hq_eq ⟨(straight (Path.segment P R) ((Path.segment P Q).trans (Path.segment Q R))).map G⟩

namespace Cover
variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)]
  (F : Compatible C (K := K))

/-- The inclusions of `U` and `V`. -/
def incU (C : Cover X) : C(C.U, X) := ⟨Subtype.val, continuous_subtype_val⟩
def incV (C : Cover X) : C(C.V, X) := ⟨Subtype.val, continuous_subtype_val⟩

omit [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] in
theorem fine_one {a b : X} (p : Path a b) (c : Bool) (hp : ∀ t, p t ∈ C.W c) :
    Fine (C := C) p 1 (fun _ => c) := fun i hi r hr => by
  have hi0 : i = 0 := by omega
  subst hi0
  have h0 : (0 : ℝ) ≤ r := by simpa [u] using hr.1
  have h1 : r ≤ 1 := by simpa [u] using hr.2
  rw [Path.extend_extends _ ⟨h0, h1⟩]
  exact hp _

theorem pathVal_one {a b : X} (p : Path a b) (c : Bool) (hp : ∀ t, p t ∈ C.W c) :
    pathVal F p 1 (fun _ => c) (fine_one p c hp) = val F c p hp := by
  unfold pathVal
  rw [chainVal_succ]
  simp only [chainVal, mul_one, segVal]
  refine val_eq_of_coe F c _ p (fun t => ?_) _ hp
  show p.extend (Path.segment (u 1 0) (u 1 1) t) = p t
  rw [seg_real]
  simp only [u, Nat.cast_zero, Nat.cast_one, div_one, sub_zero, zero_add, mul_one]
  exact Path.extend_extends' p t

variable (C) in
/-- The conjugated value of a path of `X` under a homomorphism `f'` on `π₁(X)`. -/
def cv (f' : FundamentalGroup X C.x₀ →* K) {a b : X} (p : Path a b) : K :=
  conjVal f' (C.base a) (C.base b) (hq p)

theorem cv_eq_of_coe (f' : FundamentalGroup X C.x₀ →* K) {a b a' b' : X} (p : Path a b)
    (q : Path a' b') (h : ∀ t, p t = q t) : cv C f' p = cv C f' q := by
  have ea : a = a' := by rw [← p.source, ← q.source, h]
  have eb : b = b' := by rw [← p.target, ← q.target, h]
  subst ea eb
  have e : p = q := Path.ext (funext h)
  subst e
  rfl

/-- On a path inside one piece, `cv` of a compatible homomorphism is the local value. -/
theorem cv_small (f' : FundamentalGroup X C.x₀ →* K)
    (hU : f'.comp (piMap (incU C) ⟨C.x₀, C.x₀U⟩) = F.fU)
    (hV : f'.comp (piMap (incV C) ⟨C.x₀, C.x₀V⟩) = F.fV)
    (c : Bool) {a b : X} (p : Path a b) (hp : ∀ t, p t ∈ C.W c) : cv C f' p = val F c p hp := by
  cases c
  · show _ = valIn C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV p hp
    unfold valIn
    rw [← hV, conjVal_map (incV C) (y₀ := ⟨C.x₀, C.x₀V⟩) f']
    rfl
  · show _ = valIn C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU p hp
    unfold valIn
    rw [← hU, conjVal_map (incU C) (y₀ := ⟨C.x₀, C.x₀U⟩) f']
    rfl

/-- **Every compatible homomorphism computes the path value.** -/
theorem cv_eq_pathVal (f' : FundamentalGroup X C.x₀ →* K)
    (hU : f'.comp (piMap (incU C) ⟨C.x₀, C.x₀U⟩) = F.fU)
    (hV : f'.comp (piMap (incV C) ⟨C.x₀, C.x₀V⟩) = F.fV)
    {a b : X} (p : Path a b) (N : ℕ) (hN : 0 < N) (c : ℕ → Bool) (h : Fine (C := C) p N c) :
    cv C f' p = pathVal F p N c h := by
  have key : ∀ k, (hk : k ≤ N) → cv C f' ((Path.segment (u N 0) (u N k)).map (ext p).continuous) =
      chainVal F (ext p) (u N) c k (fun i hi t => h.seg i (Nat.lt_of_lt_of_le hi hk) t) := by
    intro k
    induction k with
    | zero =>
      intro _
      simp only [Path.segment_same, chainVal]
      exact conjVal_id f' _
    | succ k ih =>
      intro hk
      rw [chainVal_succ, ← ih (by omega)]
      unfold segVal
      rw [← cv_small F f' hU hV (c k) _ (h.seg k (by omega))]
      unfold cv
      rw [hq_segment_trans (ext p) (u N 0) (u N k) (u N (k + 1))]
      exact conjVal_comp f' _ _ _ _ _
  unfold pathVal
  rw [← key N le_rfl]
  refine cv_eq_of_coe f' _ _ (fun t => ?_)
  show p t = p.extend (Path.segment (u N 0) (u N N) t)
  rw [seg_real, u_zero, u_self N hN]
  simp only [sub_zero, zero_add, mul_one]
  exact (Path.extend_extends' p t).symm

end Cover

end VanKampen

namespace VanKampen
namespace Cover

variable {X : Type} [TopologicalSpace X] {C : Cover X}
  [DecidablePred (· ∈ C.U)] [DecidablePred (· ∈ C.V)] {K : Type} [Group K]
  (F : Compatible C (K := K))

variable (C) in
/-- The base loop at `x₀`, as a loop of `U`, of `V` and of `U ∩ V`. -/
def baseU : Path (⟨C.x₀, C.x₀U⟩ : C.U) ⟨C.x₀, C.x₀U⟩ :=
  toSub C.U (C.base C.x₀) (C.base_mem_U C.x₀U)
variable (C) in
def baseV : Path (⟨C.x₀, C.x₀V⟩ : C.V) ⟨C.x₀, C.x₀V⟩ :=
  toSub C.V (C.base C.x₀) (C.base_mem_V C.x₀V)
variable (C) in
def baseUV : Path (⟨C.x₀, C.x₀U, C.x₀V⟩ : (C.U ∩ C.V : Set X)) ⟨C.x₀, C.x₀U, C.x₀V⟩ :=
  toSub (C.U ∩ C.V) (C.base C.x₀) fun t => ⟨C.base_mem_U C.x₀U t, C.base_mem_V C.x₀V t⟩

theorem fV_baseV : F.fV (ofLoop (baseV C)) = F.fU (ofLoop (baseU C)) := by
  have e := congrArg (fun g => g (ofLoop (baseUV C))) F.agree
  (try simp only [MonoidHom.comp_apply] at e)
  erw [piMap_ofLoop, piMap_ofLoop] at e
  exact e.symm

/-- Loops of `X` at `x₀` have a well-defined value. (Choice of one value per loop, through the
`choose` tactic inside this proof of an existence statement.) -/
theorem exists_loopVal : ∃ v : Path C.x₀ C.x₀ → K,
    ∀ (ℓ : Path C.x₀ C.x₀) (N : ℕ) (c : ℕ → Bool) (h : Fine (C := C) ℓ N c), 0 < N →
      pathVal F ℓ N c h = v ℓ := by
  have : ∀ ℓ : Path C.x₀ C.x₀, ∃ k : K, ∀ (N : ℕ) (c : ℕ → Bool) (h : Fine (C := C) ℓ N c),
      0 < N → pathVal F ℓ N c h = k := by
    intro ℓ
    obtain ⟨M, hM, d, hd⟩ := exists_fine (C := C) ℓ
    exact ⟨pathVal F ℓ M d hd, fun N c h hN => pathVal_indep F ℓ N M hN hM c d h hd⟩
  choose v hv using this
  exact ⟨v, hv⟩

/-- **The Seifert–van Kampen theorem** for two open sets. If `X = U ∪ V` with `U`, `V` open and
`U`, `V`, `U ∩ V` path-connected, and `x₀ ∈ U ∩ V`, then for every group `K` and every pair of
homomorphisms `π₁(U) → K`, `π₁(V) → K` that agree on `π₁(U ∩ V)`, there is exactly one
homomorphism `π₁(X) → K` restricting to both: `π₁(X)` is the pushout of
`π₁(U) ← π₁(U ∩ V) → π₁(V)`. -/
theorem vanKampen : ∃! f : FundamentalGroup X C.x₀ →* K,
    f.comp (piMap (incU C) ⟨C.x₀, C.x₀U⟩) = F.fU ∧ f.comp (piMap (incV C) ⟨C.x₀, C.x₀V⟩) = F.fV := by
  set k := F.fU (ofLoop (baseU C)) with hk
  -- any compatible homomorphism is `k · value · k⁻¹`
  have formula : ∀ f' : FundamentalGroup X C.x₀ →* K,
      f'.comp (piMap (incU C) ⟨C.x₀, C.x₀U⟩) = F.fU →
      f'.comp (piMap (incV C) ⟨C.x₀, C.x₀V⟩) = F.fV →
      ∀ (ℓ : Path C.x₀ C.x₀) (N : ℕ) (hN : 0 < N) (c : ℕ → Bool) (h : Fine (C := C) ℓ N c),
        f' (ofLoop ℓ) = k * pathVal F ℓ N c h * k⁻¹ := by
    intro f' hU hV ℓ N hN c h
    have e := cv_eq_pathVal F f' hU hV ℓ N hN c h
    unfold cv at e
    rw [conjVal_loop] at e
    have hB : f' (ofLoop (C.base C.x₀)) = k := by
      have := congrArg (fun g => g (ofLoop (baseU C))) hU
      (try simp only [MonoidHom.comp_apply] at this)
      erw [piMap_ofLoop] at this
      exact this
    have hL : (Groupoid.isoEquivHom _ _).symm (hq ℓ) = ofLoop ℓ := rfl
    rw [hL, hB] at e
    rw [← e]
    group
  obtain ⟨v, hv⟩ := exists_loopVal F
  have v_homotopic : ∀ ℓ ℓ' : Path C.x₀ C.x₀, ℓ.Homotopic ℓ' → v ℓ = v ℓ' := by
    intro ℓ ℓ' hl
    obtain ⟨N, hN, c, hc⟩ := exists_fine (C := C) ℓ
    obtain ⟨M, hM, d, hd⟩ := exists_fine (C := C) ℓ'
    rw [← hv ℓ N c hc hN, ← hv ℓ' M d hd hM]
    exact pathVal_homotopic F hl N M hN hM c d hc hd
  have v_trans : ∀ ℓ ℓ' : Path C.x₀ C.x₀, v (ℓ.trans ℓ') = v ℓ' * v ℓ := by
    intro ℓ ℓ'
    obtain ⟨N, hN, c, hc⟩ := exists_fine (C := C) ℓ
    obtain ⟨M, hM, d, hd⟩ := exists_fine (C := C) ℓ'
    have hc' := hc.mul M hM
    have hd' : Fine (C := C) ℓ' (N * M) (fun j => d (j / N)) := Nat.mul_comm M N ▸ hd.mul N hN
    have hNM : 0 < N * M := Nat.mul_pos hN hM
    rw [← hv ℓ _ _ hc' hNM, ← hv ℓ' _ _ hd' hNM,
      ← hv _ _ _ (hc'.trans hNM hd') (by omega)]
    exact pathVal_trans F ℓ ℓ' (N * M) hNM _ _ hc' hd'
  let w : Path.Homotopic.Quotient C.x₀ C.x₀ → K :=
    Quotient.lift v (fun ℓ ℓ' h => v_homotopic ℓ ℓ' h)
  let φ : FundamentalGroup X C.x₀ → K := fun g => k * w (Groupoid.isoEquivHom _ _ g) * k⁻¹
  have φ_ofLoop : ∀ ℓ : Path C.x₀ C.x₀, φ (ofLoop ℓ) = k * v ℓ * k⁻¹ := by
    intro ℓ
    simp only [φ, ofLoop_hom]
    rfl
  let f : FundamentalGroup X C.x₀ →* K := MonoidHom.mk' φ (by
    intro g h
    obtain ⟨ℓg, rfl⟩ := ofLoop_surjective g
    obtain ⟨ℓh, rfl⟩ := ofLoop_surjective h
    rw [← ofLoop_trans, φ_ofLoop, φ_ofLoop, φ_ofLoop, v_trans]
    group)
  have f_ofLoop : ∀ ℓ : Path C.x₀ C.x₀, f (ofLoop ℓ) = k * v ℓ * k⁻¹ := φ_ofLoop
  refine ⟨f, ⟨?_, ?_⟩, fun f' ⟨hU, hV⟩ => ?_⟩
  · ext g
    obtain ⟨q, rfl⟩ := ofLoop_surjective g
    simp only [MonoidHom.comp_apply]
    erw [piMap_ofLoop]
    rw [f_ofLoop]
    have hq' : ∀ t, (q.map (incU C).continuous) t ∈ C.W true := fun t => (q t).2
    rw [← hv _ 1 _ (fine_one _ true hq') one_pos, pathVal_one]
    show k * valIn C.x₀U C.base (fun _ hy => C.base_mem_U hy) F.fU _ hq' * k⁻¹ = _
    unfold valIn
    have e : toSub C.U (q.map (incU C).continuous) hq' = q := by ext; rfl
    rw [e, conjVal_loop]
    show k * ((F.fU (ofLoop (baseU C)))⁻¹ * F.fU (ofLoop q) * F.fU (ofLoop (baseU C))) * k⁻¹ = _
    rw [← hk]
    group
  · ext g
    obtain ⟨q, rfl⟩ := ofLoop_surjective g
    simp only [MonoidHom.comp_apply]
    erw [piMap_ofLoop]
    rw [f_ofLoop]
    have hq' : ∀ t, (q.map (incV C).continuous) t ∈ C.W false := fun t => (q t).2
    rw [← hv _ 1 _ (fine_one _ false hq') one_pos, pathVal_one]
    show k * valIn C.x₀V C.base (fun _ hy => C.base_mem_V hy) F.fV _ hq' * k⁻¹ = _
    unfold valIn
    have e : toSub C.V (q.map (incV C).continuous) hq' = q := by ext; rfl
    rw [e, conjVal_loop]
    show k * ((F.fV (ofLoop (baseV C)))⁻¹ * F.fV (ofLoop q) * F.fV (ofLoop (baseV C))) * k⁻¹ = _
    rw [fV_baseV, ← hk]
    group
  · ext g
    obtain ⟨ℓ, rfl⟩ := ofLoop_surjective g
    obtain ⟨N, hN, c, hc⟩ := exists_fine (C := C) ℓ
    rw [formula f' hU hV ℓ N hN c hc, f_ofLoop, hv ℓ N c hc hN]

end Cover
end VanKampen
