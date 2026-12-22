import MathlibExt.Electrical.RingFoster
import Mathlib.LinearAlgebra.Determinant

/-!
# The matrix-tree theorem over a commutative ring

For a network `N` on a finite vertex set `V` with conductances in a commutative ring `R`, and a vertex
`r`, the determinant of the reduced Laplacian (`redLap`, row and column `r` removed) is the
spanning-tree polynomial

`det L_r = ∑_T ∏_{e ∈ T} c(e)`,

the sum over all spanning trees `T` of the complete graph on `V` (`det_redLap_eq_sum_trees`). A spanning
tree is a set of `|V| − 1` edges that joins every vertex to `r` (`IsSpanningTree`). There is no order and
no positivity, so "the reduced Laplacian is a unit", the hypothesis of `foster_of_unit`, says that the
spanning-tree polynomial is a unit (`isUnit_redLap_iff`).

## Proof

Column `y` of `L_r` is `∑_v c(y,v) (e_y − e_v)`, with `e_r = 0`. The determinant is multilinear in the
columns, so it is a sum over all functions `f` that choose a vertex `f y` for each `y ≠ r`, of
`∏ c(y, f y)` times the determinant of the vectors `e_y − e_{f y}` (`det_redLap_eq_sum`).

* If the iterates of `f` lead every vertex to `r`, this determinant is `1` (`det_parent_of_reaches`): in
  the expansion of the product, a term that uses some `−e_{f y}` has two parallel columns, or a zero
  column, at a chosen vertex `y` closest to `r`.
* Otherwise `f` has a cycle, the columns along the cycle add up to `0`, and the determinant is `0`
  (`det_parent_of_not_reaches`).

The functions of the first kind are the parent functions of the spanning trees, each tree once.

-- Ref: [biggs1993] Ch. 6
-/

set_option autoImplicit false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

section Parent

variable {r : V}

/-- A choice of a vertex for every `y ≠ r`, extended by `r ↦ r`. -/
def ext (f : {x // x ≠ r} → V) (x : V) : V := if h : x ≠ r then f ⟨x, h⟩ else r

omit [Fintype V] in
theorem ext_root (f : {x // x ≠ r} → V) : ext f r = r := by simp [ext]

omit [Fintype V] in
theorem ext_apply (f : {x // x ≠ r} → V) (y : {x // x ≠ r}) : ext f y = f y := by
  simp [ext, y.2]

omit [Fintype V] in
theorem iterate_root (f : {x // x ≠ r} → V) (k : ℕ) : (ext f)^[k] r = r :=
  Function.iterate_fixed (ext_root f) k

omit [Fintype V] in
theorem iterate_of_le (f : {x // x ≠ r} → V) {x : V} {k l : ℕ} (h : (ext f)^[k] x = r)
    (hkl : k ≤ l) : (ext f)^[l] x = r := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hkl
  rw [add_comm, Function.iterate_add_apply, h, iterate_root]

/-- Every vertex is led to `r` in at most `|V|` steps. -/
def Reaches (f : {x // x ≠ r} → V) : Prop := ∀ x, (ext f)^[Fintype.card V] x = r

instance (f : {x // x ≠ r} → V) : Decidable (Reaches f) :=
  inferInstanceAs (Decidable (∀ _, _))

/-- A vertex that is led to `r` arrives within `|V|` steps. -/
theorem iterate_card (f : {x // x ≠ r} → V) {x : V} (h : ∃ k, (ext f)^[k] x = r) :
    (ext f)^[Fintype.card V] x = r := by
  have hk := Nat.find_spec h
  refine iterate_of_le f hk ?_
  have hinj : Function.Injective fun i : Fin (Nat.find h) => (ext f)^[(i : ℕ)] x := by
    have key : ∀ i j : ℕ, i < j → j < Nat.find h → (ext f)^[i] x ≠ (ext f)^[j] x := by
      intro i j hij hj e
      have h1 : (ext f)^[Nat.find h - j + i] x = r := by
        rw [Function.iterate_add_apply, e, ← Function.iterate_add_apply]
        rwa [Nat.sub_add_cancel hj.le]
      exact Nat.find_min h (by omega) h1
    intro i j e
    rcases lt_trichotomy (i : ℕ) j with hij | hij | hij
    · exact absurd e (key _ _ hij j.2)
    · exact Fin.ext hij
    · exact absurd e.symm (key _ _ hij i.2)
  have := Fintype.card_le_of_injective _ hinj
  rwa [Fintype.card_fin] at this

/-- `f` is a parent function when some rank function decreases along it. -/
theorem reaches_of_rank (f : {x // x ≠ r} → V) (d : V → ℕ) (h : ∀ y, d (f y) < d y) :
    Reaches f := by
  have key : ∀ n x, d x ≤ n → ∃ k, (ext f)^[k] x = r := by
    intro n
    induction n with
    | zero =>
      intro x hx
      by_cases hxr : x = r
      · exact ⟨0, hxr⟩
      · have := h ⟨x, hxr⟩
        simp only at this
        omega
    | succ n ih =>
      intro x hx
      by_cases hxr : x = r
      · exact ⟨0, hxr⟩
      · have h1 := h ⟨x, hxr⟩
        simp only at h1
        obtain ⟨k, hk⟩ := ih (f ⟨x, hxr⟩) (by omega)
        refine ⟨k + 1, ?_⟩
        rw [Function.iterate_succ_apply, ext_apply f ⟨x, hxr⟩, hk]
  exact fun x => iterate_card f (key _ x le_rfl)

/-- The distance to `r` along `f`. -/
def depth (f : {x // x ≠ r} → V) (hf : Reaches f) (x : V) : ℕ :=
  Nat.find (⟨_, hf x⟩ : ∃ k, (ext f)^[k] x = r)

theorem depth_lt (f : {x // x ≠ r} → V) (hf : Reaches f) (y : {x // x ≠ r}) :
    depth f hf (f y) < depth f hf y := by
  have h := Nat.find_spec (⟨_, hf y⟩ : ∃ k, (ext f)^[k] (y : V) = r)
  change (ext f)^[depth f hf y] (y : V) = r at h
  rcases hd : depth f hf y with _ | k
  · rw [hd] at h; exact absurd h y.2
  · rw [hd, Function.iterate_succ_apply, ext_apply] at h
    exact Nat.lt_succ_of_le (Nat.find_min' _ h)

end Parent

/-! ## The determinant of a choice function -/

section Det

variable {R : Type*} [CommRing R] {r : V}

/-- The unit vector `e_v` of `V ∖ {r} → R`, with `e_r = 0`. -/
def unitVec (R : Type*) [CommRing R] (r v : V) : {x // x ≠ r} → R := fun x => if (x : V) = v then 1 else 0

omit [Fintype V] in
theorem unitVec_root : unitVec R r r = 0 := by
  funext x; simp [unitVec, x.2]

theorem basisFun_eq (y : {x // x ≠ r}) : Pi.basisFun R {x // x ≠ r} y = unitVec R r y := by
  funext x
  simp [unitVec, Pi.single_apply, Subtype.ext_iff]

/-- The determinant in the standard basis of `V ∖ {r} → R`. -/
noncomputable def D (R : Type*) [CommRing R] (r : V) :
    ({x // x ≠ r} → R) [⋀^{x // x ≠ r}]→ₗ[R] R := (Pi.basisFun R {x // x ≠ r}).det

theorem D_unitVec : D R r (fun y : {x // x ≠ r} => unitVec R r (y : V)) = 1 := by
  have h := (Pi.basisFun R {x // x ≠ r}).det_self
  have e : (Pi.basisFun R {x // x ≠ r} : {x // x ≠ r} → _) =
      fun y : {x // x ≠ r} => unitVec R r (y : V) :=
    funext basisFun_eq
  rw [e] at h
  exact h

/-- The determinant of `e_y − e_{f y}` is `1` when `f` leads every vertex to `r`. -/
theorem det_parent_of_reaches (f : {x // x ≠ r} → V) (hf : Reaches f) :
    D R r (fun y : {x // x ≠ r} => unitVec R r (y : V) - unitVec R r (f y)) = 1 := by
  have h := (D R r).toMultilinearMap.map_add_univ
    (fun y : {x // x ≠ r} => unitVec R r (y : V)) (fun y : {x // x ≠ r} => -unitVec R r (f y))
  have e : ((fun y : {x // x ≠ r} => unitVec R r (y : V)) + fun y => -unitVec R r (f y)) =
      fun y : {x // x ≠ r} => unitVec R r (y : V) - unitVec R r (f y) := by
    funext y; rw [Pi.add_apply, sub_eq_add_neg]
  rw [e] at h
  refine h.trans ?_
  rw [Finset.sum_eq_single univ]
  · rw [Finset.piecewise_univ]
    exact D_unitVec
  · intro s _ hs
    obtain ⟨y₀, hy₀⟩ : ∃ y, y ∉ s := by
      by_contra hc
      push_neg at hc
      exact hs (Finset.eq_univ_iff_forall.2 hc)
    obtain ⟨y, hy, hmin⟩ := Finset.exists_min_image sᶜ (fun y => depth f hf (y : V))
      ⟨y₀, Finset.mem_compl.2 hy₀⟩
    have hys := Finset.mem_compl.1 hy
    set w := s.piecewise (fun y : {x // x ≠ r} => unitVec R r (y : V)) fun y => -unitVec R r (f y)
      with hw
    have hwy : w y = -unitVec R r (f y) := Finset.piecewise_eq_of_notMem _ _ _ hys
    show D R r w = 0
    by_cases hr : f y = r
    · exact (D R r).map_coord_zero y (by rw [hwy, hr, unitVec_root, neg_zero])
    · have hfs : (⟨f y, hr⟩ : {x // x ≠ r}) ∈ s := by
        by_contra hc
        have := hmin _ (Finset.mem_compl.2 hc)
        exact absurd (depth_lt f hf y) (not_lt.2 this)
      have hwf : w ⟨f y, hr⟩ = unitVec R r (f y) := Finset.piecewise_eq_of_mem _ _ _ hfs
      have hne : y ≠ ⟨f y, hr⟩ := fun e => hys (by rw [e]; exact hfs)
      have hu : w = Function.update w y ((-1 : R) • w ⟨f y, hr⟩) := by
        rw [hwf, neg_smul, one_smul, ← hwy, Function.update_eq_self]
      rw [hu, (D R r).map_update_smul, (D R r).map_update_self w hne, smul_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

/-- The determinant of `e_y − e_{f y}` is `0` when some vertex is not led to `r`. -/
theorem det_parent_of_not_reaches (f : {x // x ≠ r} → V) (hf : ¬ Reaches f) :
    D R r (fun y : {x // x ≠ r} => unitVec R r (y : V) - unitVec R r (f y)) = 0 := by
  set v : {x // x ≠ r} → {x // x ≠ r} → R := fun y => unitVec R r (y : V) - unitVec R r (f y) with hv
  obtain ⟨x, hx⟩ : ∃ x, ∀ k, (ext f)^[k] x ≠ r := by
    by_contra hc
    push_neg at hc
    exact hf fun x => iterate_card f (hc x)
  obtain ⟨i, j, hij, hne⟩ : ∃ i j : ℕ, (ext f)^[i] x = (ext f)^[j] x ∧ i ≠ j := by
    by_contra hc
    push_neg at hc
    exact not_injective_infinite_finite (fun i : ℕ => (ext f)^[i] x) hc
  obtain ⟨z, hz, hper⟩ : ∃ z, (∀ k, (ext f)^[k] z ≠ r) ∧ ∃ p, 0 < p ∧ (ext f)^[p] z = z := by
    wlog hlt : i < j generalizing i j
    · exact this j i hij.symm hne.symm (by omega)
    refine ⟨(ext f)^[i] x, fun k => ?_, j - i, by omega, ?_⟩
    · rw [← Function.iterate_add_apply]; exact hx _
    · rw [← Function.iterate_add_apply, Nat.sub_add_cancel hlt.le, hij]
  obtain ⟨hp0, hp⟩ := Nat.find_spec hper
  have hmin : ∀ m, 0 < m → m < Nat.find hper → (ext f)^[m] z ≠ z :=
    fun m h0 hm e => Nat.find_min hper hm ⟨h0, e⟩
  generalize Nat.find hper = p at hp0 hp hmin
  let c : ℕ → {x // x ≠ r} := fun k => ⟨(ext f)^[k] z, hz k⟩
  have hvc : ∀ k, v (c k) = unitVec R r ((ext f)^[k] z) - unitVec R r ((ext f)^[k + 1] z) := by
    intro k
    rw [hv]
    simp only [c]
    rw [Function.iterate_succ_apply', ← ext_apply f ⟨(ext f)^[k] z, hz k⟩]
  have hsum : ∑ k ∈ range p, v (c k) = 0 := by
    simp only [hvc]
    rw [Finset.sum_range_sub' (fun k => unitVec R r ((ext f)^[k] z)), hp]
    simp
  have h1 := (D R r).map_update_sum (range p) (c 0) (fun k => v (c k)) v
  rw [hsum, (D R r).map_update_zero, Finset.sum_eq_single 0] at h1
  · rw [Function.update_eq_self] at h1
    exact h1.symm
  · intro k hk hk0
    refine (D R r).map_update_self v ?_
    intro e
    exact hmin k (by omega) (mem_range.1 hk) (congrArg Subtype.val e).symm
  · intro h; exact absurd (mem_range.2 hp0) h

end Det

/-! ## The expansion over choice functions -/

namespace RNetwork

variable {R : Type*} [CommRing R] (N : RNetwork V R)

/-- **The matrix-tree theorem, for parent functions**: `det L_r = ∑_f ∏_{y ≠ r} c(y, f y)`, over the
functions `f` whose iterates lead every vertex to `r`. -/
theorem det_redLap_eq_sum (r : V) :
    (N.redLap r).det = 
      ∑ f : {x // x ≠ r} → V, if Reaches f then ∏ y : {x // x ≠ r}, N.c y (f y) else 0 := by
  have hcol : ∀ y : {x // x ≠ r}, (fun x => N.redLap r x y) =
      ∑ v, N.c y v • (unitVec R r y - unitVec R r v) := by
    intro y
    funext x
    rw [Finset.sum_apply]
    simp only [Pi.smul_apply, Pi.sub_apply, smul_eq_mul, unitVec, redLap, lapOf, degree, mul_sub,
      Finset.sum_sub_distrib, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
    by_cases h : (x : V) = y
    · simp only [h, if_true]
      rw [← Finset.add_sum_erase univ _ (Finset.mem_univ (y : V)), add_sub_cancel_left]
    · simp only [if_neg h, Finset.sum_const_zero, zero_sub, N.symm x y]
  have h1 : (N.redLap r).det = D R r fun y x => N.redLap r x y :=
    (N.redLap r).det_transpose.symm.trans (Pi.basisFun_det_apply _).symm
  rw [h1, show (fun (y : {x // x ≠ r}) x => N.redLap r x y) = _ from funext hcol]
  have h2 := (D R r).toMultilinearMap.map_sum
    (fun (y : {x // x ≠ r}) (v : V) => N.c y v • (unitVec R r (y : V) - unitVec R r v))
  refine h2.trans (Finset.sum_congr rfl fun f _ => ?_)
  refine ((D R r).toMultilinearMap.map_smul_univ
    (fun y : {x // x ≠ r} => N.c y (f y))
    (fun y : {x // x ≠ r} => unitVec R r (y : V) - unitVec R r (f y))).trans ?_
  split_ifs with hf
  · exact (congrArg _ (det_parent_of_reaches f hf)).trans (by rw [smul_eq_mul, mul_one])
  · exact (congrArg _ (det_parent_of_not_reaches f hf)).trans (smul_zero _)

end RNetwork

/-! ## Spanning trees -/

section Trees

/-- A **spanning tree** of the complete graph on `V`, as a set of edges: `|V| − 1` edges, none of them a
loop, along which any two vertices are joined. -/
def IsSpanningTree (T : Finset (Sym2 V)) : Prop :=
  (∀ e ∈ T, ¬ e.IsDiag) ∧ T.card + 1 = Fintype.card V ∧
    ∀ x y, Relation.ReflTransGen (fun a b => s(a, b) ∈ T) x y

variable {r : V}

/-- The edges `{y, f y}`. -/
def parentEdges (f : {x // x ≠ r} → V) : Finset (Sym2 V) :=
  univ.image fun y : {x // x ≠ r} => s((y : V), f y)

theorem parentEdges_injective (f : {x // x ≠ r} → V) (hf : Reaches f) :
    Function.Injective fun y : {x // x ≠ r} => s((y : V), f y) := by
  intro y z h
  rcases Sym2.eq_iff.1 h with ⟨h1, -⟩ | ⟨h1, h2⟩
  · exact Subtype.ext h1
  · have a := depth_lt f hf y
    have b := depth_lt f hf z
    rw [h2] at a
    rw [← h1] at b
    omega

theorem isSpanningTree_parentEdges (f : {x // x ≠ r} → V) (hf : Reaches f) :
    IsSpanningTree (parentEdges f) := by
  have hmem : ∀ y : {x // x ≠ r}, s((y : V), f y) ∈ parentEdges f :=
    fun y => Finset.mem_image_of_mem _ (Finset.mem_univ y)
  refine ⟨?_, ?_, ?_⟩
  · intro e he hd
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 he
    have := depth_lt f hf y
    rw [← Sym2.mk_isDiag_iff.1 hd] at this
    exact lt_irrefl _ this
  · rw [parentEdges, Finset.card_image_of_injective _ (parentEdges_injective f hf), Finset.card_univ,
      Fintype.card_subtype_compl, Fintype.card_subtype_eq]
    exact Nat.sub_add_cancel (Fintype.card_pos_iff.2 ⟨r⟩)
  · have key : ∀ k x, (ext f)^[k] x = r →
        Relation.ReflTransGen (fun a b => s(a, b) ∈ parentEdges f) x r := by
      intro k
      induction k with
      | zero => intro x hx; rw [show x = r from hx]
      | succ k ih =>
        intro x hx
        by_cases hxr : x = r
        · rw [hxr]
        · refine Relation.ReflTransGen.head (hmem ⟨x, hxr⟩) (ih _ ?_)
          rwa [Function.iterate_succ_apply, ext_apply f ⟨x, hxr⟩] at hx
    intro x y
    refine (key _ x (hf x)).trans ?_
    refine Relation.ReflTransGen.symmetric ?_ (key _ y (hf y))
    intro a b hab
    rwa [Sym2.eq_swap]

/-- A parent function is determined by its edges. -/
theorem parentEdges_inj {f g : {x // x ≠ r} → V} (hf : Reaches f)
    (h : parentEdges f = parentEdges g) : f = g := by
  have key : ∀ n, ∀ x : {x // x ≠ r}, depth f hf x = n → f x = g x := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro x hx
      have hm : s((x : V), f x) ∈ parentEdges g := by
        rw [← h]; exact Finset.mem_image_of_mem _ (Finset.mem_univ x)
      obtain ⟨z, -, hz⟩ := Finset.mem_image.1 hm
      rcases Sym2.eq_iff.1 hz with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · rw [← h2, Subtype.ext h1]
      · exfalso
        have a := depth_lt f hf x
        have b := depth_lt f hf z
        rw [ih _ (by rw [h1]; omega) z rfl, h2, h1] at b
        omega
  exact funext fun x => key _ x rfl

/-- Every spanning tree has a parent function. -/
theorem exists_parent {T : Finset (Sym2 V)} (hT : IsSpanningTree T) :
    ∃ f : {x // x ≠ r} → V, Reaches f ∧ parentEdges f = T := by
  let W : ℕ → V → Prop := fun k => Nat.rec (fun x => x = r) (fun _ P x => ∃ y, s(x, y) ∈ T ∧ P y) k
  have hW : ∀ x, ∃ k, W k x := by
    intro x
    induction hT.2.2 x r using Relation.ReflTransGen.head_induction_on with
    | refl => exact ⟨0, rfl⟩
    | head hab _ ih => obtain ⟨k, hk⟩ := ih; exact ⟨k + 1, _, hab, hk⟩
  let d : V → ℕ := fun x => sInf {k | W k x}
  have hstep : ∀ x : {x // x ≠ r}, ∃ y, s((x : V), y) ∈ T ∧ d y < d x := by
    intro x
    have hx : W (d x) x := Nat.sInf_mem (hW x)
    rcases hd : d x with _ | k
    · rw [hd] at hx; exact absurd hx x.2
    · rw [hd] at hx
      obtain ⟨y, hy, hk⟩ := hx
      exact ⟨y, hy, Nat.lt_succ_of_le (Nat.sInf_le hk)⟩
  choose f hfT hfd using hstep
  have hf : Reaches f := reaches_of_rank f d hfd
  refine ⟨f, hf, Finset.eq_of_subset_of_card_le ?_ ?_⟩
  · intro e he
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 he
    exact hfT y
  · have h1 := (isSpanningTree_parentEdges f hf).2.1
    have h2 := hT.2.1
    omega

end Trees

namespace RNetwork

variable {R : Type*} [CommRing R] (N : RNetwork V R)

/-- The conductance of an edge. -/
def edge (e : Sym2 V) : R := Sym2.lift ⟨N.c, N.symm⟩ e

/-- The spanning-tree polynomial `∑_T ∏_{e ∈ T} c(e)`. -/
def treePoly [DecidablePred (IsSpanningTree (V := V))] : R :=
  ∑ T ∈ univ.filter (IsSpanningTree (V := V)), ∏ e ∈ T, N.edge e

/-- **Kirchhoff's matrix-tree theorem over a commutative ring**: the determinant of the reduced Laplacian
is the spanning-tree polynomial. In particular it does not depend on the vertex `r`. -/
theorem det_redLap_eq_sum_trees [DecidablePred (IsSpanningTree (V := V))] (r : V) :
    (N.redLap r).det = N.treePoly := by
  rw [N.det_redLap_eq_sum r, ← Finset.sum_filter, treePoly]
  refine Finset.sum_bij (fun f _ => parentEdges f) ?_ ?_ ?_ ?_
  · intro f hf
    exact Finset.mem_filter.2 ⟨Finset.mem_univ _,
      isSpanningTree_parentEdges f (Finset.mem_filter.1 hf).2⟩
  · intro f hf g _ h
    exact parentEdges_inj (Finset.mem_filter.1 hf).2 h
  · intro T hT
    obtain ⟨f, hf, h⟩ := exists_parent (r := r) (Finset.mem_filter.1 hT).2
    exact ⟨f, Finset.mem_filter.2 ⟨Finset.mem_univ _, hf⟩, h⟩
  · intro f hf
    exact (Finset.prod_image (f := N.edge) fun y _ z _ h =>
      parentEdges_injective f (Finset.mem_filter.1 hf).2 h).symm

/-- "The reduced Laplacian is a unit" means that the spanning-tree polynomial is a unit. -/
theorem isUnit_redLap_iff [DecidablePred (IsSpanningTree (V := V))] (r : V) :
    IsUnit (N.redLap r).det ↔ IsUnit N.treePoly := by
  rw [N.det_redLap_eq_sum_trees]

/-- **Foster's theorem when the spanning-tree polynomial is a unit.** -/
theorem foster_of_isUnit_treePoly [DecidablePred (IsSpanningTree (V := V))] (r : V)
    (hu : IsUnit N.treePoly) :
    ∑ x, ∑ y, N.c x y * (N.greenGround r x x + N.greenGround r y y - N.greenGround r x y
      - N.greenGround r y x) = 2 * ((Fintype.card V : R) - 1) :=
  N.foster_of_unit r ((N.isUnit_redLap_iff r).2 hu)

end RNetwork

end MathlibExt.Electrical
