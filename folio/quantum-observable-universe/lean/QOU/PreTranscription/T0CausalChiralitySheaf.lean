import QOU.PreTranscription.T0PrefixCausalSite
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination

/-!
# Chirality choices form a sheaf on the causal prefix site

Setting: the causal prefix site of `T0PrefixCausalSite`, a distributive lattice `α` with `⊥` and
the coverage by finite joins (cited: Birkhoff 1937; Nielsen–Plotkin–Winskel 1981 for prefixes of
a causal history; Christensen–Crane, *Causal sites as quantum geometry*, gr-qc/0410104, for
causal sites; Johnstone, *Elephant* C2.1, for coverages and sheaves).

A **vacuum-ring presheaf** puts a commutative ring `A a` (the closed diagrams available at stage
`a`) at each stage, with ring maps restricting along `a ≤ b`, and a loop value `δ` that restricts
to itself. A **chirality choice** at stage `a` is a root `u ∈ A a` of `u² + δu + 1 = 0`.

Proved, with no `sorry`:

* `roots`: chirality choices form a presheaf of types.
* `roots_binaryGluing`: if the vacuum rings glue over binary joins (`A (a ⊔ b)` is the fibre
  product `A a ×_{A (a ⊓ b)} A b`), so do the chirality choices. Two choices made on two causal
  pieces that agree on the overlap glue to exactly one choice on the union.
* `roots_isJoinSheaf`: hence a sheaf of vacuum rings gives a sheaf of chirality choices.

The gluing hypothesis is the compatibility condition of the owner's remark: pieces that are
disconnected at one stage and joined at a later one carry chirality choices that must agree on
their overlap. Where the overlap ring is a domain the only two choices are `u` and `−u − δ`
(`QOU.Core.ComponentChirality.root_eq_or_partner`), so agreement is one sign per overlap.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0CausalChiralitySheaf

open QOU.PreTranscription.T0PrefixCausalSite

universe u v

variable {α : Type u} [DistribLattice α] [OrderBot α]

/-- A presheaf of commutative rings on the prefix order with a compatible loop value. -/
structure VacuumPresheaf (α : Type u) [DistribLattice α] [OrderBot α] where
  /-- The vacuum ring at each stage. -/
  ring : α → Type v
  [inst : ∀ a, CommRing (ring a)]
  /-- Restriction ring maps. -/
  res : ∀ {a b : α}, a ≤ b → ring b →+* ring a
  res_refl : ∀ {a : α} (x : ring a), res (le_refl a) x = x
  res_res : ∀ {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) (x : ring c),
    res hab (res hbc x) = res (le_trans hab hbc) x
  /-- The loop value at each stage. -/
  δ : ∀ a, ring a
  res_δ : ∀ {a b : α} (h : a ≤ b), res h (δ b) = δ a

attribute [instance] VacuumPresheaf.inst

namespace VacuumPresheaf

variable (V : VacuumPresheaf.{u, v} α)

/-- The underlying presheaf of types. -/
def toPresheaf : PrefixPresheaf.{u, v} α where
  obj := V.ring
  res h := V.res h
  res_refl := V.res_refl
  res_res := V.res_res

/-- A chirality choice at stage `a`: a root of `u² + δu + 1`. -/
def Root (a : α) : Type v := {u : V.ring a // u ^ 2 + V.δ a * u + 1 = 0}

/-- Chirality choices restrict along `a ≤ b`. -/
def roots : PrefixPresheaf.{u, v} α where
  obj := V.Root
  res {a b} h x := ⟨V.res h x.1, by
    have := congrArg (V.res h) x.2
    simpa [map_add, map_mul, map_pow, V.res_δ] using this⟩
  res_refl x := Subtype.ext (V.res_refl x.1)
  res_res hab hbc x := Subtype.ext (V.res_res hab hbc x.1)

/-- In a ring presheaf with binary gluing, an element whose two restrictions vanish is zero. -/
theorem eq_zero_of_res (hG : V.toPresheaf.BinaryGluing) {a b w : α} (h : a ⊔ b = w)
    (z : V.ring w) (ha : V.res (le_sup_left.trans h.le) z = 0)
    (hb : V.res (le_sup_right.trans h.le) z = 0) : z = 0 := by
  obtain ⟨y, _, huniq⟩ := hG a b w h (0 : V.ring a) (0 : V.ring b) (by simp [toPresheaf])
  have h1 := huniq z ⟨ha, hb⟩
  have h2 := huniq (0 : V.ring w) ⟨by simp [toPresheaf], by simp [toPresheaf]⟩
  rw [h1, h2]

/-- **Chirality choices glue.** -/
theorem roots_binaryGluing (hG : V.toPresheaf.BinaryGluing) : V.roots.BinaryGluing := by
  intro a b w h xa xb hab
  have hab' : V.res (inf_le_left : a ⊓ b ≤ a) xa.1 = V.res (inf_le_right : a ⊓ b ≤ b) xb.1 :=
    congrArg Subtype.val hab
  obtain ⟨y', ⟨hya, hyb⟩, huniq⟩ := hG a b w h xa.1 xb.1 hab'
  let y : V.ring w := y'
  have hroot : y ^ 2 + V.δ w * y + 1 = 0 := by
    apply V.eq_zero_of_res hG h
    · have : V.res (le_sup_left.trans h.le) y = xa.1 := hya
      simp only [map_add, map_mul, map_pow, map_one, V.res_δ, this, xa.2]
    · have : V.res (le_sup_right.trans h.le) y = xb.1 := hyb
      simp only [map_add, map_mul, map_pow, map_one, V.res_δ, this, xb.2]
  refine ⟨⟨y, hroot⟩, ⟨Subtype.ext hya, Subtype.ext hyb⟩, ?_⟩
  rintro z ⟨hza, hzb⟩
  exact Subtype.ext (huniq z.1 ⟨congrArg Subtype.val hza, congrArg Subtype.val hzb⟩)

/-- A unique initial vacuum ring (the zero ring at `⊥`) gives a unique initial choice. -/
theorem roots_uniqueInitial (h0 : V.toPresheaf.UniqueInitial) : V.roots.UniqueInitial := by
  obtain ⟨y, hy⟩ := h0
  have hs : Subsingleton (V.ring ⊥) := ⟨fun p q => (hy p).trans (hy q).symm⟩
  refine ⟨⟨0, Subsingleton.elim _ _⟩, fun z => Subtype.ext (Subsingleton.elim _ _)⟩

/-- **A sheaf of vacuum rings on the causal site gives a sheaf of chirality choices.** -/
theorem roots_isJoinSheaf (hV : V.toPresheaf.IsJoinSheaf) :
    V.roots.IsJoinSheaf := by
  rw [PrefixPresheaf.isJoinSheaf_iff] at hV ⊢
  exact ⟨V.roots_uniqueInitial hV.1, V.roots_binaryGluing hV.2⟩

end VacuumPresheaf

end QOU.PreTranscription.T0CausalChiralitySheaf
