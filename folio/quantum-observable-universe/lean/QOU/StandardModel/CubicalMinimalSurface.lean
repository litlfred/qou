import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Data.Finsupp.Ext
import Mathlib.Data.Finsupp.SMul
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Group.PUnit
import QOU.StandardModel.ColourStringTensionValuation

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The flat surface is the unique smallest surface spanning a planar rectangle, over any ring (S6, `qou-f2xg`)

This file proves the geometric input `PlanarMinimalSurfaces` of
`QOU.StandardModel.ColourStringTensionValuation` on the cubic lattice of any dimension.

## Set-up

Split a lattice point into its two coordinates in the plane of the rectangle, `x : ℤ × ℤ`, and
its transverse part `t : T`. Here `T` is any additive group, with one step `ε k : T` for each
transverse direction `k : D`. The cubic lattice `ℤⁿ` is `T = Fin (n-2) → ℤ`,
`ε k = Pi.single k 1`. There are three kinds of plaquettes:
* `par x t`: parallel to the plane;
* `mix x t a k`: spanned by the plane direction `a` and the transverse direction `k`;
* `trans x t k l`: spanned by two transverse directions.

There are two kinds of edges, `pe x t a` (along the plane) and `te x t k` (transverse). Surfaces are
oriented chains `Plaq →₀ R` with coefficients in **any commutative ring** `R`. The boundary map
`bdry` takes each plaquette to its four edges, with orientation signs. Use `R = ℤ` for oriented
surfaces where several sheets may meet on an edge, `R = ZMod 3` for triality (SU(3) colour
sheets), and `R = ZMod 2` for unoriented surfaces.
The plane itself is the case `T = Unit`, `D = Empty`.

## Proof

1. **Projection.** Projecting onto the plane sends parallel plaquettes to their shadow and every
   other plaquette to `0`. It commutes with the boundary (`proj_bdry`). A `mix` plaquette has its
   two plane edges over the same shadow edge with opposite orientations, so they cancel over
   any ring.
2. **No planar cycles** (`par_eq_zero_of_bdry`). Take a chain of parallel plaquettes whose boundary
   has no `true`-direction edge at height `t`. Then it has no plaquette at height `t`. Proof: take
   a plaquette at height `t` furthest in the `x₁` direction. Its right-hand edge meets no other
   plaquette of the chain, so it survives in the boundary.
3. **Lower bound** (`flat_le_card`). If `∂S = ∂(rectangle)`, then the projection of `S` has the
   same boundary as the flat disc, so by step 2 it *is* the flat disc. Projection does not raise
   the number of plaquettes, so `Rt * Rx ≤ #S`.
4. **Uniqueness** (`eq_flat_of_card`). If `#S = Rt * Rx`, every plaquette of `S` is parallel, since
   otherwise the projection would lose one. By step 2 at every height `t ≠ 0`, `S` lies in the
   plane, so `S` is the flat disc.
5. **Payoff** (`cubicalPlanarMinimal`, `cubical_uadic_string_tension`): every finite family of
   spanning surfaces that contains the flat disc satisfies `PlanarMinimalSurfaces`, with area the
   number of plaquettes. So the `u`-adic string tension is exactly one order per plaquette in every
   dimension, with no geometric hypothesis left. An example of such a family is the strong-coupling
   sum truncated at any order.

The plaquette count is the size of the support, so a plaquette with any nonzero multiplicity counts
once. That makes the lower bound stronger, not weaker. The ring only needs `0 ≠ 1`
(`Nontrivial R`), so that the flat disc has `Rt * Rx` plaquettes. Pure combinatorics over a
commutative ring: no field, no `Matrix`, no measured values. The projection
argument is classical (Wilson, Phys. Rev. D 10 (1974) 2445; Drouffe–Zuber, Phys. Rep. 102 (1983) 1).
-/

namespace QOU.StandardModel.CubicalMinimalSurface

noncomputable section

open Finsupp Finset

/-- Unit step in the plane: `false ↦ (1,0)`, `true ↦ (0,1)`. -/
def u : Bool → ℤ × ℤ
  | false => (1, 0)
  | true => (0, 1)

variable (T D : Type*)

/-- Plaquettes of the lattice `(ℤ × ℤ) × T`. -/
inductive Plaq
  | par (x : ℤ × ℤ) (t : T)
  | mix (x : ℤ × ℤ) (t : T) (a : Bool) (k : D)
  | trans (x : ℤ × ℤ) (t : T) (k l : D)
  deriving DecidableEq

/-- Edges of the lattice `(ℤ × ℤ) × T`. -/
inductive Edge
  | pe (x : ℤ × ℤ) (t : T) (a : Bool)
  | te (x : ℤ × ℤ) (t : T) (k : D)
  deriving DecidableEq

variable {T D} {R : Type*} [CommRing R]

/-- Extend a map on generators additively: `S ↦ ∑ S p • f p`. -/
def lin {α β : Type*} (f : α → β →₀ R) : (α →₀ R) →+ (β →₀ R) :=
  liftAddHom fun p =>
    { toFun := fun c => c • f p
      map_zero' := zero_smul _ _
      map_add' := fun a b => add_smul a b (f p) }

theorem lin_single {α β : Type*} (f : α → β →₀ R) (p : α) (c : R) :
    lin f (single p c) = c • f p := by
  rw [lin, liftAddHom_apply_single]; rfl

theorem lin_apply {α β : Type*} (f : α → β →₀ R) (S : α →₀ R) :
    lin f S = ∑ p ∈ S.support, S p • f p := by
  rw [lin, liftAddHom_apply]; rfl

theorem lin_smul {α β : Type*} (f : α → β →₀ R) (c : R) (S : α →₀ R) :
    lin f (c • S) = c • lin f S := by
  induction S using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw => rw [smul_add, map_add, map_add, hv, hw, smul_add]
  | single p c' => rw [smul_single, lin_single, lin_single, smul_eq_mul, mul_smul]

theorem lin_ext {α γ : Type*} {F G : (α →₀ R) →+ (γ →₀ R)}
    (hF : ∀ (c : R) v, F (c • v) = c • F v) (hG : ∀ (c : R) v, G (c • v) = c • G v)
    (h : ∀ p, F (single p 1) = G (single p 1)) : F = G := by
  refine Finsupp.addHom_ext fun p c => ?_
  have : single p c = c • single p (1 : R) := by rw [smul_single, smul_eq_mul, mul_one]
  rw [this, hF, hG, h]

variable [AddCommGroup T] [DecidableEq T] [DecidableEq D] (ε : D → T)

/-- Oriented boundary of a plaquette: its four edges, with signs. -/
def bd : Plaq T D → Edge T D →₀ R
  | .par x t => single (.pe x t false) 1 + single (.pe (x + u false) t true) 1 -
      single (.pe (x + u true) t false) 1 - single (.pe x t true) 1
  | .mix x t a k => single (.pe x t a) 1 + single (.te (x + u a) t k) 1 -
      single (.pe x (t + ε k) a) 1 - single (.te x t k) 1
  | .trans x t k l => single (.te x t k) 1 + single (.te x (t + ε k) l) 1 -
      single (.te x (t + ε l) k) 1 - single (.te x t l) 1

/-- The oriented boundary map on `R`-chains. -/
abbrev bdry : (Plaq T D →₀ R) →+ (Edge T D →₀ R) := lin (bd ε)

/-- Planar plaquettes and edges: the case `T = Unit`, `D = Empty`. -/
abbrev PPlaq := Plaq Unit Empty
abbrev PEdge := Edge Unit Empty

/-- The planar boundary map. -/
abbrev pbdry : (PPlaq →₀ R) →+ (PEdge →₀ R) := bdry (fun k : Empty => k.elim)

/-- Shadow of a plaquette in the plane. -/
def projP : Plaq T D → PPlaq →₀ R
  | .par x _ => single (.par x ()) 1
  | _ => 0

/-- Shadow of an edge in the plane. -/
def projE : Edge T D → PEdge →₀ R
  | .pe x _ a => single (.pe x () a) 1
  | .te _ _ _ => 0

/-- The plane at height `0`, on plaquettes. -/
def inclP : PPlaq → Plaq T D →₀ R
  | .par x _ => single (.par x 0) 1
  | .mix _ _ _ k => k.elim
  | .trans _ _ k _ => k.elim

/-- The plane at height `0`, on edges. -/
def inclE : PEdge → Edge T D →₀ R
  | .pe x _ a => single (.pe x 0 a) 1
  | .te _ _ k => k.elim

omit [DecidableEq T] [DecidableEq D] in
/-- **Projection commutes with the boundary.** -/
theorem proj_bdry :
    (lin (projE (R := R))).comp (bdry ε) = (pbdry (R := R)).comp (lin (projP (T := T) (D := D))) := by
  refine lin_ext (fun c v => by simp only [AddMonoidHom.comp_apply, lin_smul])
    (fun c v => by simp only [AddMonoidHom.comp_apply, lin_smul]) fun p => ?_
  simp only [AddMonoidHom.comp_apply, bdry, pbdry, lin_single, one_smul]
  cases p with
  | par x t => simp [bd, projP, projE, map_add, map_sub, lin_single]
  | mix x t a k =>
    simp [bd, projP, projE, map_add, map_sub, lin_single]
  | trans x t k l => simp [bd, projP, projE, map_add, map_sub, lin_single]

omit [DecidableEq T] [DecidableEq D] in
/-- Projection after inclusion is the identity on planar edges. -/
theorem proj_incl_E :
    (lin (projE (R := R) (T := T) (D := D))).comp (lin inclE) = AddMonoidHom.id _ := by
  refine lin_ext (fun c v => by simp only [AddMonoidHom.comp_apply, lin_smul])
    (fun c v => by simp only [AddMonoidHom.id_apply]) fun p => ?_
  cases p with
  | pe x t a => simp [lin_single, inclE, projE]
  | te x t k => exact k.elim

/-- Is `p` a parallel plaquette at height `t`? -/
def parAt (t : T) : Plaq T D → Bool
  | .par _ s => decide (s = t)
  | _ => false

/-- Is `p` a parallel plaquette? -/
def isPar : Plaq T D → Bool
  | .par _ _ => true
  | _ => false

/-- Coefficient of the boundary of a chain of parallel plaquettes on a `true`-direction edge. -/
theorem bdry_apply_pe_true (S : Plaq T D →₀ R)
    (hS : ∀ p ∈ S.support, isPar p = true) (z : ℤ × ℤ) (t : T) :
    bdry ε S (.pe z t true) = S (.par (z - u false) t) - S (.par z t) := by
  rw [bdry, lin_apply, Finsupp.finset_sum_apply]
  have key : ∀ p ∈ S.support, (S p • bd ε p) (.pe z t true) =
      (if p = .par (z - u false) t then S p else 0) - (if p = .par z t then S p else 0) := by
    intro p hp
    cases p with
    | par y s =>
      simp only [bd, Finsupp.smul_apply, Finsupp.add_apply, Finsupp.sub_apply, Finsupp.single_apply,
        smul_eq_mul, Edge.pe.injEq, Plaq.par.injEq, Bool.false_eq_true, and_false, if_false,
        zero_add, sub_zero, eq_sub_iff_add_eq, mul_sub, mul_ite, mul_one, mul_zero, and_true]
    | mix y s a k => exact absurd (hS _ hp) (by simp [isPar])
    | trans y s k l => exact absurd (hS _ hp) (by simp [isPar])
  rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
  split_ifs with h1 h2 h2 <;> simp_all [Finsupp.mem_support_iff]

/-- **No planar cycles at a given height.** A chain of parallel plaquettes whose boundary has no
`true`-direction edge at height `t` has no plaquette at height `t`. -/
theorem par_eq_zero_of_bdry (S : Plaq T D →₀ R)
    (hS : ∀ p ∈ S.support, isPar p = true) (t : T)
    (h0 : ∀ z, bdry ε S (.pe z t true) = 0) (y : ℤ × ℤ) : S (.par y t) = 0 := by
  by_contra hy
  set G := S.support.filter fun p => parAt t p = true
  have hG : (Plaq.par y t : Plaq T D) ∈ G := by
    simp [G, Finsupp.mem_support_iff, hy, parAt]
  let f : Plaq T D → ℤ := fun p => match p with
    | .par x _ => x.1
    | _ => 0
  obtain ⟨p, hpG, hmax⟩ := Finset.exists_max_image G f ⟨_, hG⟩
  simp only [G, Finset.mem_filter, Finsupp.mem_support_iff] at hpG
  obtain ⟨hp0, hpt⟩ := hpG
  cases p with
  | mix _ _ _ _ => simp [parAt] at hpt
  | trans _ _ _ _ => simp [parAt] at hpt
  | par w s =>
    simp only [parAt, decide_eq_true_eq] at hpt
    subst hpt
    have hright : S (.par (w + u false) s) = 0 := by
      by_contra hne
      have hmem : (Plaq.par (w + u false) s : Plaq T D) ∈ G := by
        simp [G, Finsupp.mem_support_iff, hne, parAt]
      have := hmax _ hmem
      simp [f, u] at this
    have := h0 (w + u false)
    rw [bdry_apply_pe_true ε S hS, hright, add_sub_cancel_right, sub_zero] at this
    exact hp0 this

/-- The flat disc spanning the `Rt × Rx` rectangle. -/
def rectPts (Rt Rx : ℕ) : Finset (ℤ × ℤ) :=
  (Finset.range Rt ×ˢ Finset.range Rx).map
    ⟨fun ij => ((ij.1 : ℤ), (ij.2 : ℤ)), fun a b h => by
      simp only [Prod.mk.injEq, Nat.cast_inj] at h; exact Prod.ext h.1 h.2⟩

theorem card_rectPts (Rt Rx : ℕ) : (rectPts Rt Rx).card = Rt * Rx := by
  simp [rectPts]

/-- The flat disc as a planar chain. -/
def flat (Rt Rx : ℕ) : PPlaq →₀ R := ∑ x ∈ rectPts Rt Rx, single (.par x ()) 1

theorem flat_apply (Rt Rx : ℕ) (p : PPlaq) :
    flat (R := R) Rt Rx p = match p with
      | .par x _ => if x ∈ rectPts Rt Rx then 1 else 0
      | _ => 0 := by
  rw [flat, Finsupp.finset_sum_apply]
  cases p with
  | par x t =>
    simp only [Finsupp.single_apply, Plaq.par.injEq, and_true]
    rw [Finset.sum_ite_eq']
  | mix _ _ _ k => exact k.elim
  | trans _ _ k _ => exact k.elim

/-- The corner of a planar plaquette. -/
def corner : PPlaq → ℤ × ℤ
  | .par x _ => x
  | .mix _ _ _ k => k.elim
  | .trans _ _ k _ => k.elim

theorem card_support_flat [Nontrivial R] (Rt Rx : ℕ) :
    (flat (R := R) Rt Rx).support.card = Rt * Rx := by
  rw [← card_rectPts]
  refine Finset.card_bij (fun p _ => corner p) ?_ ?_ ?_
  · intro p hp
    rw [Finsupp.mem_support_iff, flat_apply] at hp
    cases p with
    | par x t => simp only [corner]; by_contra h; simp [h] at hp
    | mix _ _ _ k => exact k.elim
    | trans _ _ k _ => exact k.elim
  · intro p _ q _ h
    cases p with
    | par x t => cases q with
      | par y s => simp only [corner] at h; subst h; rfl
      | mix _ _ _ k => exact k.elim
      | trans _ _ k _ => exact k.elim
    | mix _ _ _ k => exact k.elim
    | trans _ _ k _ => exact k.elim
  · intro x hx
    refine ⟨.par x (), ?_, rfl⟩
    rw [Finsupp.mem_support_iff, flat_apply]
    simp [hx]

/-- Every planar plaquette is parallel. -/
theorem planar_isPar (p : PPlaq) : isPar p = true := by
  cases p with
  | par _ _ => rfl
  | mix _ _ _ k => exact k.elim
  | trans _ _ k _ => exact k.elim

/-- **A planar chain is determined by its boundary.** -/
theorem planar_eq_of_pbdry_eq (c c' : PPlaq →₀ R) (h : pbdry c = pbdry c') : c = c' := by
  have hd : pbdry (c - c') = 0 := by rw [map_sub, h, sub_self]
  rw [← sub_eq_zero]
  ext p
  cases p with
  | par y t =>
    cases t
    refine par_eq_zero_of_bdry (fun k : Empty => k.elim) (c - c')
      (fun p _ => planar_isPar p) () (fun z => ?_) y
    have := congrArg (fun e => e (Edge.pe z () true)) hd
    exact this
  | mix _ _ _ k => exact k.elim
  | trans _ _ k _ => exact k.elim

/-- A surface spans the rectangle when its boundary is the rectangle's boundary at height `0`. -/
def Spans (Rt Rx : ℕ) (S : Plaq T D →₀ R) : Prop :=
  bdry ε S = lin inclE (pbdry (flat Rt Rx))

omit [DecidableEq T] [DecidableEq D] in
/-- The projection of a spanning surface is the flat disc. -/
theorem proj_eq_flat {Rt Rx : ℕ} {S : Plaq T D →₀ R} (hS : Spans ε Rt Rx S) :
    lin projP S = flat Rt Rx := by
  apply planar_eq_of_pbdry_eq
  have h1 := congrArg (fun F => F S) (proj_bdry (R := R) ε)
  simp only [AddMonoidHom.comp_apply] at h1
  rw [← h1, hS]
  have h2 := congrArg (fun F => F (pbdry (flat Rt Rx))) (proj_incl_E (R := R) (T := T) (D := D))
  simpa using h2

omit [AddCommGroup T] [DecidableEq T] [DecidableEq D] in
/-- Projection does not raise the number of plaquettes, and only parallel ones count. -/
theorem card_proj_le (S : Plaq T D →₀ R) :
    (lin projP S).support.card ≤ (S.support.filter fun p => isPar p = true).card := by
  rw [lin_apply]
  have hsub : (∑ p ∈ S.support, S p • projP (R := R) p).support ⊆
      (S.support.filter fun p => isPar p = true).image fun p => match p with
        | .par x _ => (Plaq.par x () : PPlaq) | _ => .par 0 () := by
    intro q hq
    rw [Finsupp.mem_support_iff, Finsupp.finset_sum_apply] at hq
    obtain ⟨p, hp, hpq⟩ := Finset.exists_ne_zero_of_sum_ne_zero hq
    refine Finset.mem_image.mpr ⟨p, ?_, ?_⟩
    · cases p with
      | par _ _ => simpa [isPar] using hp
      | mix _ _ _ _ => simp [projP] at hpq
      | trans _ _ _ _ => simp [projP] at hpq
    · cases p with
      | par x s =>
        simp only [projP, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul] at hpq
        by_contra hne
        exact hpq (by rw [if_neg (fun h => hne h)]; simp)
      | mix _ _ _ _ => simp [projP] at hpq
      | trans _ _ _ _ => simp [projP] at hpq
  exact (Finset.card_le_card hsub).trans Finset.card_image_le

omit [DecidableEq T] [DecidableEq D] in
/-- **Lower bound.** Every surface spanning the `Rt × Rx` rectangle has at least `Rt * Rx`
plaquettes, and at least that many parallel ones. -/
theorem flat_le_card [Nontrivial R] {Rt Rx : ℕ} {S : Plaq T D →₀ R} (hS : Spans ε Rt Rx S) :
    Rt * Rx ≤ (S.support.filter fun p => isPar p = true).card ∧ Rt * Rx ≤ S.support.card := by
  have h := card_proj_le S
  rw [proj_eq_flat ε hS, card_support_flat] at h
  exact ⟨h, h.trans (Finset.card_filter_le _ _)⟩

/-- The flat disc at height `0`. -/
def flatSurface (Rt Rx : ℕ) : Plaq T D →₀ R := lin inclP (flat Rt Rx)

/-- **Uniqueness.** A spanning surface with exactly `Rt * Rx` plaquettes is the flat disc. -/
theorem eq_flat_of_card [Nontrivial R] {Rt Rx : ℕ} {S : Plaq T D →₀ R}
    (hS : Spans ε Rt Rx S) (hc : S.support.card = Rt * Rx) : S = flatSurface Rt Rx := by
  -- every plaquette is parallel
  have hpar : ∀ p ∈ S.support, isPar p = true := by
    have h := (flat_le_card ε hS).1
    rw [← hc] at h
    have heq := Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _) h
    intro p hp
    rw [← heq] at hp
    exact (Finset.mem_filter.mp hp).2
  -- nothing off the plane
  have hoff : ∀ x (t : T), t ≠ 0 → S (.par x t) = 0 := by
    intro x t ht
    refine par_eq_zero_of_bdry ε S hpar t (fun z => ?_) x
    rw [hS, lin_apply, Finsupp.finset_sum_apply]
    refine Finset.sum_eq_zero fun e _ => ?_
    cases e with
    | pe y s a => simp [inclE, Ne.symm ht]
    | te _ _ k => exact k.elim
  -- on the plane, S agrees with the projection, which is the flat disc
  have hproj := proj_eq_flat ε hS
  ext p
  cases p with
  | par x t =>
    have hfl : flatSurface (R := R) (T := T) (D := D) Rt Rx (.par x t) =
        if t = 0 then flat (R := R) Rt Rx (.par x ()) else 0 := by
      rw [flatSurface, lin_apply, Finsupp.finset_sum_apply]
      rw [Finset.sum_eq_single (Plaq.par x ())]
      · simp [inclP, Finsupp.single_apply, eq_comm]
      · intro q _ hq
        cases q with
        | par y _ =>
          have : y ≠ x := fun h => hq (by rw [h])
          simp [inclP, this]
        | mix _ _ _ k => exact k.elim
        | trans _ _ k _ => exact k.elim
      · intro hn; rw [Finsupp.notMem_support_iff] at hn; simp [hn]
    rw [hfl]
    split_ifs with ht
    · subst ht
      rw [← hproj, lin_apply, Finsupp.finset_sum_apply]
      rw [Finset.sum_eq_single (Plaq.par x 0)]
      · simp [projP]
      · intro q hq hne
        cases q with
        | par y s =>
          by_cases hs : s = 0
          · subst hs
            have : y ≠ x := fun h => hne (by rw [h])
            simp [projP, this]
          · simp [hoff y s hs]
        | mix _ _ _ _ => exact absurd (hpar _ hq) (by simp [isPar])
        | trans _ _ _ _ => exact absurd (hpar _ hq) (by simp [isPar])
      · intro hn; rw [Finsupp.notMem_support_iff] at hn; simp [hn]
    · exact hoff x t ht
  | mix y s a k =>
    have : S (.mix y s a k) = 0 := by
      by_contra h
      exact absurd (hpar _ (Finsupp.mem_support_iff.mpr h)) (by simp [isPar])
    rw [this, flatSurface, lin_apply, Finsupp.finset_sum_apply]
    refine (Finset.sum_eq_zero fun q _ => ?_).symm
    cases q with
    | par _ _ => simp [inclP]
    | mix _ _ _ k => exact k.elim
    | trans _ _ k _ => exact k.elim
  | trans y s k l =>
    have : S (.trans y s k l) = 0 := by
      by_contra h
      exact absurd (hpar _ (Finsupp.mem_support_iff.mpr h)) (by simp [isPar])
    rw [this, flatSurface, lin_apply, Finsupp.finset_sum_apply]
    refine (Finset.sum_eq_zero fun q _ => ?_).symm
    cases q with
    | par _ _ => simp [inclP]
    | mix _ _ _ k => exact k.elim
    | trans _ _ k _ => exact k.elim

omit [DecidableEq T] [DecidableEq D] in
/-- Inclusion commutes with the boundary. -/
theorem incl_bdry :
    (bdry ε).comp (lin inclP) = (lin (inclE (R := R) (T := T) (D := D))).comp pbdry := by
  refine lin_ext (fun c v => by simp only [AddMonoidHom.comp_apply, lin_smul])
    (fun c v => by simp only [AddMonoidHom.comp_apply, lin_smul]) fun p => ?_
  cases p with
  | par x t => simp [bdry, pbdry, bd, inclP, inclE, map_add, map_sub, lin_single]
  | mix _ _ _ k => exact k.elim
  | trans _ _ k _ => exact k.elim

omit [DecidableEq T] [DecidableEq D] in
/-- The flat disc spans the rectangle. -/
theorem flatSurface_spans (Rt Rx : ℕ) : Spans ε Rt Rx (flatSurface (R := R) (T := T) (D := D) Rt Rx) := by
  have := congrArg (fun F => F (flat Rt Rx)) (incl_bdry (R := R) (T := T) (D := D) ε)
  simpa [Spans, flatSurface] using this

/-- A map sending each generator to a chain with at most one term does not raise the number of
terms. -/
theorem card_support_lin_le {α β : Type*} [DecidableEq β] (f : α → β →₀ R)
    (hf : ∀ p, (f p).support.card ≤ 1) (S : α →₀ R) :
    (lin f S).support.card ≤ S.support.card := by
  have hsub : (lin f S).support ⊆ S.support.biUnion fun p => (f p).support := by
    intro q hq
    rw [lin_apply, Finsupp.mem_support_iff, Finsupp.finset_sum_apply] at hq
    obtain ⟨p, hp, hpq⟩ := Finset.exists_ne_zero_of_sum_ne_zero hq
    refine Finset.mem_biUnion.mpr ⟨p, hp, Finsupp.mem_support_iff.mpr fun h => hpq ?_⟩
    simp [h]
  calc (lin f S).support.card ≤ (S.support.biUnion fun p => (f p).support).card :=
        Finset.card_le_card hsub
    _ ≤ ∑ p ∈ S.support, (f p).support.card := Finset.card_biUnion_le
    _ ≤ ∑ _p ∈ S.support, 1 := Finset.sum_le_sum fun p _ => hf p
    _ = S.support.card := by simp

include ε in
theorem card_support_flatSurface [Nontrivial R] (Rt Rx : ℕ) :
    (flatSurface (R := R) (T := T) (D := D) Rt Rx).support.card = Rt * Rx := by
  refine le_antisymm ?_ (flat_le_card ε (flatSurface_spans ε Rt Rx)).2
  rw [← card_support_flat (R := R) Rt Rx, flatSurface]
  refine card_support_lin_le _ (fun p => ?_) _
  cases p with
  | par x t =>
    simp only [inclP]
    rw [Finsupp.support_single_ne_zero _ one_ne_zero, Finset.card_singleton]
  | mix _ _ _ k => exact k.elim
  | trans _ _ k _ => exact k.elim

open QOU.StandardModel.ColourStringTensionValuation in
/-- **The geometric input of the string-tension valuation, proved.** Any finite family of
spanning surfaces that contains the flat disc (for instance all spanning surfaces up to a given
area, which is the strong-coupling sum truncated at that order) satisfies `PlanarMinimalSurfaces`
with area = number of plaquettes. -/
def cubicalPlanarMinimal [Nontrivial R] (fam : ℕ → ℕ → Finset (Plaq T D →₀ R))
    (hspan : ∀ Rt Rx, ∀ S ∈ fam Rt Rx, Spans ε Rt Rx S)
    (hflat : ∀ Rt Rx, flatSurface Rt Rx ∈ fam Rt Rx) :
    PlanarMinimalSurfaces (Plaq T D →₀ R) where
  surf := fam
  area S := S.support.card
  area_ge Rt Rx S hS := (flat_le_card ε (hspan Rt Rx S hS)).2
  unique_min Rt Rx := by
    rw [Finset.card_eq_one]
    refine ⟨flatSurface Rt Rx, Finset.ext fun S => ?_⟩
    simp only [Finset.mem_filter, Finset.mem_singleton]
    constructor
    · rintro ⟨hS, hc⟩
      exact eq_flat_of_card ε (hspan Rt Rx S hS) hc
    · rintro rfl
      exact ⟨hflat Rt Rx, card_support_flatSurface ε Rt Rx⟩

open QOU.StandardModel.ColourStringTensionValuation in
/-- **Unconditional `u`-adic string tension on the cubic lattice.** For any finite family of
spanning surfaces containing the flat disc, in any dimension, the cleared Creutz combination of
orders gains exactly one order of `u` per plaquette. -/
theorem cubical_uadic_string_tension [Nontrivial R] {K : Type*} [CommRing K]
    (fam : ℕ → ℕ → Finset (Plaq T D →₀ R))
    (hspan : ∀ Rt Rx, ∀ S ∈ fam Rt Rx, Spans ε Rt Rx S)
    (hflat : ∀ Rt Rx, flatSurface Rt Rx ∈ fam Rt Rx) (d : K) (hd : d ≠ 0) (n : ℕ) :
    let P := cubicalPlanarMinimal ε fam hspan hflat
    (wilsonPoly P d (n + 1) (n + 1)).natTrailingDegree + (wilsonPoly P d n n).natTrailingDegree =
      1 + ((wilsonPoly P d (n + 1) n).natTrailingDegree +
        (wilsonPoly P d n (n + 1)).natTrailingDegree) :=
  uadic_string_tension_eq_one _ d hd n

end

end QOU.StandardModel.CubicalMinimalSurface
