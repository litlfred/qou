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

namespace QOU.PreTranscription.T2CausalChiralitySheaf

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

/-! ## Axiom (G): chirality descent, and the ℤ/2-torsor structure

Owner ruling 2026-12-13 (small QOU axiom change): (R) the vacuum rings on causal prefixes form a
presheaf of commutative rings keeping `δ` (the structure `VacuumPresheaf`), and (G) chirality
roots that agree on an overlap glue to a unique root on the union (`ChiralityDescent`). (G) is
weaker than binary gluing for the rings themselves (`chiralityDescent_of_ring_gluing`).

The roots carry the involution `u ↦ −u − δ` (the partner root, `u⁻¹`), natural in restriction.
Where `δ² − 4` is a unit it has no fixed point, and over a domain it is transitive: there the
roots are a torsor under `ℤ/2`, the étale double cover `R[q]/(q² + δq + 1)` (cited: SGA 1 Exp. I;
Milne, *Étale Cohomology*, III.4). (G) is the descent (sheaf) property of that torsor.
-/

/-- **Axiom (G).** Chirality roots that agree on the overlap of two causal prefixes glue to a
unique root on their join. -/
class ChiralityDescent : Prop where
  glue : V.roots.BinaryGluing

/-- Gluing of the vacuum rings implies (G). -/
theorem chiralityDescent_of_ring_gluing (hG : V.toPresheaf.BinaryGluing) : V.ChiralityDescent :=
  ⟨V.roots_binaryGluing hG⟩

/-- The partner root `−u − δ`. -/
def partner {a : α} (x : V.Root a) : V.Root a :=
  ⟨-x.1 - V.δ a, by linear_combination x.2⟩

theorem partner_partner {a : α} (x : V.Root a) : V.partner (V.partner x) = x :=
  Subtype.ext (by simp [partner])

/-- The partner involution commutes with restriction. -/
theorem partner_res {a b : α} (h : a ≤ b) (x : V.Root b) :
    V.roots.res h (V.partner x) = V.partner (V.roots.res h x) :=
  Subtype.ext (by simp [roots, partner, map_sub, map_neg, V.res_δ])

/-- Where `δ² − 4` is a unit (and the ring is nontrivial) the partner involution is free. -/
theorem partner_ne {a : α} [Nontrivial (V.ring a)] (hu : IsUnit (V.δ a ^ 2 - 4))
    (x : V.Root a) : V.partner x ≠ x := by
  intro hx
  have h0 : 2 * x.1 + V.δ a = 0 := by
    have := congrArg Subtype.val hx
    simp only [partner] at this
    linear_combination -this
  have hsq : V.δ a ^ 2 - 4 = (2 * x.1 + V.δ a) ^ 2 := by linear_combination -4 * x.2
  rw [hsq, h0] at hu
  simp at hu

/-- Over a domain the partner involution is transitive: any two roots are equal or partners. -/
theorem eq_or_partner {a : α} [IsDomain (V.ring a)] (x y : V.Root a) :
    y = x ∨ y = V.partner x := by
  have hm : (y.1 - x.1) * (y.1 - (-x.1 - V.δ a)) = 0 := by linear_combination y.2 - x.2
  rcases mul_eq_zero.mp hm with h | h
  · exact Or.inl (Subtype.ext (sub_eq_zero.mp h))
  · exact Or.inr (Subtype.ext (sub_eq_zero.mp h))

/-- **Chirality roots form a sheaf on the causal prefix site.**
1. `a ↦ Root(δ_a)`, with the restriction maps of the rings, is a presheaf of sets.
2. If the rings glue along binary joins and the ring at `⊥` is zero, the presheaf of roots is a
   sheaf for the finite-join coverage; in particular two roots that agree on `a ⊓ b` come from
   exactly one root on `a ⊔ b`. -/
theorem causal_chirality_sheaf :
    (∃ F : PrefixPresheaf.{u, v} α, ∃ e : ∀ a, F.obj a ≃ {u : V.ring a // u ^ 2 + V.δ a * u + 1 = 0},
      ∀ {a b : α} (h : a ≤ b) (x : F.obj b), (e a (F.res h x)).1 = V.res h (e b x).1) ∧
    (V.toPresheaf.BinaryGluing → Subsingleton (V.ring ⊥) →
      V.roots.IsJoinSheaf ∧
      ∀ (a b : α) (x : V.Root a) (y : V.Root b),
        V.res (inf_le_left : a ⊓ b ≤ a) x.1 = V.res (inf_le_right : a ⊓ b ≤ b) y.1 →
        ∃! z : V.Root (a ⊔ b), V.res le_sup_left z.1 = x.1 ∧ V.res le_sup_right z.1 = y.1) := by
  refine ⟨⟨V.roots, fun _ => Equiv.refl _, fun _ _ => rfl⟩, fun hG hs => ⟨?_, fun a b x y h => ?_⟩⟩
  · rw [PrefixPresheaf.isJoinSheaf_iff]
    exact ⟨V.roots_uniqueInitial ⟨(0 : V.ring ⊥), fun z => hs.elim z _⟩, V.roots_binaryGluing hG⟩
  · obtain ⟨z, ⟨h1, h2⟩, hz⟩ := V.roots_binaryGluing hG a b _ rfl x y (Subtype.ext h)
    exact ⟨z, ⟨congrArg Subtype.val h1, congrArg Subtype.val h2⟩,
      fun w hw => hz w ⟨Subtype.ext hw.1, Subtype.ext hw.2⟩⟩

end VacuumPresheaf

end QOU.PreTranscription.T2CausalChiralitySheaf
