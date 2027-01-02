import QOU.PreTranscription.T2CausalChiralitySheaf
import Mathlib.Algebra.Group.Units.Hom

/-!
# Pulling the chirality axioms back from QOU

Owner ruling 2026-12-13 (card "QU site, QU-model axioms"; "pullback as far as you can on each"):
each piece of the chirality descent axiom is stated at the weakest level where it makes sense.

* **Quantum universe (QU).** A QU assumes no addition on `C`, so `End(1)` is only a commutative
  monoid. The causal prefix site (`T0PrefixCausalSite`) carries a presheaf of commutative monoids
  `MonoidPresheaf`. The multiplicative shadow of a chirality choice is a **unit** of `End(1)`, with
  the involution `u ↦ u⁻¹`. Proved here: units form a presheaf (`units`), inversion is natural
  (`units_res_inv`), and monoid gluing implies unit gluing (`units_binaryGluing`). This is
  the part of (G) that a QU can state.
* **Model of a QU over a commutative ring `R`.** There `End(1_R) ≅ R`, so the vacuum presheaf is
  a presheaf of commutative rings (`VacuumPresheaf`, axiom (R)), and the roots of
  `u² + δu + 1` and their descent (axiom (G), `ChiralityDescent`) can be stated.
* **The two levels agree.** Forgetting addition sends a vacuum presheaf to a monoid presheaf with
  the same underlying presheaf of types (`toMonoidPresheaf_toPresheaf`, by `rfl`). Each root is a
  unit whose inverse is its partner root (`rootUnit`, `rootUnit_partner`), naturally in
  restriction (`rootUnit_res`) and injectively (`rootUnit_injective`).

QOU inherits all of this: no chirality axiom is needed at the QOU level.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0ChiralityPullback

open QOU.PreTranscription.T0PrefixCausalSite
open QOU.PreTranscription.T2CausalChiralitySheaf

universe u v

variable {α : Type u} [DistribLattice α] [OrderBot α]

/-- **QU level.** A presheaf of commutative monoids on the causal prefix order. -/
structure MonoidPresheaf (α : Type u) [DistribLattice α] [OrderBot α] where
  /-- The vacuum monoid at each stage. -/
  mon : α → Type v
  [inst : ∀ a, CommMonoid (mon a)]
  /-- Restriction monoid maps. -/
  res : ∀ {a b : α}, a ≤ b → mon b →* mon a
  res_refl : ∀ {a : α} (x : mon a), res (le_refl a) x = x
  res_res : ∀ {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) (x : mon c),
    res hab (res hbc x) = res (le_trans hab hbc) x

attribute [instance] MonoidPresheaf.inst

namespace MonoidPresheaf

variable (M : MonoidPresheaf.{u, v} α)

/-- The underlying presheaf of types. -/
abbrev toPresheaf : PrefixPresheaf.{u, v} α where
  obj := M.mon
  res h := M.res h
  res_refl := M.res_refl
  res_res := M.res_res

/-- The presheaf of units: the multiplicative chirality data a QU can state. -/
abbrev units : PrefixPresheaf.{u, v} α where
  obj a := (M.mon a)ˣ
  res h := Units.map (M.res h)
  res_refl x := Units.ext (M.res_refl x.1)
  res_res hab hbc x := Units.ext (M.res_res hab hbc x.1)

/-- Inversion commutes with restriction. -/
theorem units_res_inv {a b : α} (h : a ≤ b) (x : (M.mon b)ˣ) :
    M.units.res h x⁻¹ = (M.units.res h x)⁻¹ :=
  map_inv (Units.map (M.res h)) x

/-- Gluing uniqueness: an element whose two restrictions are those of `y` equals `y`. -/
theorem eq_of_res (hG : M.toPresheaf.BinaryGluing) {a b w : α} (h : a ⊔ b = w)
    (y z : M.mon w) (ha : M.res (le_sup_left.trans h.le) z = M.res (le_sup_left.trans h.le) y)
    (hb : M.res (le_sup_right.trans h.le) z = M.res (le_sup_right.trans h.le) y) : z = y := by
  obtain ⟨g, _, huniq⟩ := hG a b w h (M.res (le_sup_left.trans h.le) y)
    (M.res (le_sup_right.trans h.le) y) (by
      simp only [toPresheaf, M.res_res])
  exact (huniq z ⟨ha, hb⟩).trans (huniq y ⟨rfl, rfl⟩).symm

/-- **(G) at QU level.** If the vacuum monoids glue over binary joins, so do their units. -/
theorem units_binaryGluing (hG : M.toPresheaf.BinaryGluing) : M.units.BinaryGluing := by
  intro a b w h xa xb hab
  have hv : M.res (inf_le_left : a ⊓ b ≤ a) xa.1 = M.res (inf_le_right : a ⊓ b ≤ b) xb.1 :=
    congrArg Units.val hab
  have hi : M.res (inf_le_left : a ⊓ b ≤ a) xa⁻¹.1 = M.res (inf_le_right : a ⊓ b ≤ b) xb⁻¹.1 := by
    have := congrArg Units.val (congrArg Inv.inv hab)
    simpa [units] using this
  obtain ⟨y, ⟨hya, hyb⟩, huniq⟩ := hG a b w h xa.1 xb.1 hv
  obtain ⟨y', ⟨hya', hyb'⟩, _⟩ := hG a b w h xa⁻¹.1 xb⁻¹.1 hi
  have hya : M.res (le_sup_left.trans h.le) y = xa.1 := hya
  have hyb : M.res (le_sup_right.trans h.le) y = xb.1 := hyb
  have hya' : M.res (le_sup_left.trans h.le) y' = xa⁻¹.1 := hya'
  have hyb' : M.res (le_sup_right.trans h.le) y' = xb⁻¹.1 := hyb'
  have h1 : y * y' = 1 := M.eq_of_res hG h 1 (y * y')
    (by rw [map_mul, hya, hya', Units.mul_inv, map_one])
    (by rw [map_mul, hyb, hyb', Units.mul_inv, map_one])
  have h2 : y' * y = 1 := M.eq_of_res hG h 1 (y' * y)
    (by rw [map_mul, hya, hya', Units.inv_mul, map_one])
    (by rw [map_mul, hyb, hyb', Units.inv_mul, map_one])
  refine ⟨⟨y, y', h1, h2⟩, ⟨Units.ext hya, Units.ext hyb⟩, ?_⟩
  rintro z ⟨hza, hzb⟩
  exact Units.ext (huniq z.1 ⟨congrArg Units.val hza, congrArg Units.val hzb⟩)

end MonoidPresheaf

end QOU.PreTranscription.T0ChiralityPullback

namespace QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf

open QOU.PreTranscription.T0PrefixCausalSite
open QOU.PreTranscription.T0ChiralityPullback

universe u v

variable {α : Type u} [DistribLattice α] [OrderBot α]

variable (V : VacuumPresheaf.{u, v} α)

/-- **QU model to QU.** Forget addition: a vacuum ring presheaf is a vacuum monoid presheaf. -/
def toMonoidPresheaf : MonoidPresheaf.{u, v} α where
  mon := V.ring
  res h := (V.res h : V.ring _ →* V.ring _)
  res_refl := V.res_refl
  res_res := V.res_res

/-- Forgetting addition does not change the underlying presheaf of types, so ring gluing and
monoid gluing are the same condition. -/
theorem toMonoidPresheaf_toPresheaf : V.toMonoidPresheaf.toPresheaf = V.toPresheaf := rfl

/-- A chirality root is a unit, with inverse its partner root `−u − δ`. -/
def rootUnit {a : α} (x : V.Root a) : (V.ring a)ˣ :=
  ⟨x.1, (V.partner x).1, by simp only [partner]; linear_combination -x.2,
    by simp only [partner]; linear_combination -x.2⟩

@[simp] theorem rootUnit_val {a : α} (x : V.Root a) : (V.rootUnit x : V.ring a) = x.1 := rfl

theorem rootUnit_injective {a : α} : Function.Injective (V.rootUnit (a := a)) :=
  fun _ _ h => Subtype.ext (congrArg Units.val h)

/-- The partner root is the inverse unit. -/
theorem rootUnit_partner {a : α} (x : V.Root a) :
    V.rootUnit (V.partner x) = (V.rootUnit x)⁻¹ := by
  apply Units.ext
  show (V.partner x).1 = ((V.rootUnit x)⁻¹ : (V.ring a)ˣ).1
  rfl

/-- Roots map to units naturally in restriction. -/
theorem rootUnit_res {a b : α} (h : a ≤ b) (x : V.Root b) :
    V.rootUnit (V.roots.res h x) = V.toMonoidPresheaf.units.res h (V.rootUnit x) :=
  Units.ext rfl

/-- Ring gluing gives both forms of (G): roots glue (QU model) and units glue (QU). -/
theorem descent_both_levels (hG : V.toPresheaf.BinaryGluing) :
    V.ChiralityDescent ∧ V.toMonoidPresheaf.units.BinaryGluing :=
  ⟨V.chiralityDescent_of_ring_gluing hG,
    V.toMonoidPresheaf.units_binaryGluing (by rw [toMonoidPresheaf_toPresheaf]; exact hG)⟩

omit V in
/-- **Chirality descent without addition**, every item of `prop:chirality-pullback`. (1) Restriction of
units is a group map. (2) Units glue when the monoids do. (3) Forgetting addition keeps the underlying
presheaf. (4) A root is a unit with inverse the partner root, injectively and naturally. (5) Gluing of
the rings gives gluing of the roots and of the units. -/
theorem chirality_pullback :
    (∀ (M : MonoidPresheaf.{u, v} α) {a b : α} (h : a ≤ b) (x y : (M.mon b)ˣ),
      M.units.res h (x * y) = M.units.res h x * M.units.res h y ∧
        M.units.res h x⁻¹ = (M.units.res h x)⁻¹) ∧
    (∀ M : MonoidPresheaf.{u, v} α, M.toPresheaf.BinaryGluing → M.units.BinaryGluing) ∧
    ∀ V : VacuumPresheaf.{u, v} α,
      (V.toMonoidPresheaf.toPresheaf = V.toPresheaf ∧
        (V.toMonoidPresheaf.toPresheaf.BinaryGluing ↔ V.toPresheaf.BinaryGluing)) ∧
      ((∀ (a : α) (x : V.Root a), (V.rootUnit x : V.ring a) = x.1 ∧
          (((V.rootUnit x)⁻¹ : (V.ring a)ˣ) : V.ring a) = -x.1 - V.δ a) ∧
        (∀ a : α, Function.Injective (V.rootUnit (a := a))) ∧
        ∀ {a b : α} (h : a ≤ b) (x : V.Root b),
          V.rootUnit (V.roots.res h x) = V.toMonoidPresheaf.units.res h (V.rootUnit x)) ∧
      (V.toPresheaf.BinaryGluing →
        V.roots.BinaryGluing ∧ V.toMonoidPresheaf.units.BinaryGluing) :=
  ⟨fun M _ _ h x y => ⟨map_mul (Units.map (M.res h)) x y, M.units_res_inv h x⟩,
    fun M => M.units_binaryGluing, fun V => ⟨⟨V.toMonoidPresheaf_toPresheaf, Iff.rfl⟩,
      ⟨fun _ _ => ⟨rfl, rfl⟩, fun _ => V.rootUnit_injective, V.rootUnit_res⟩,
      fun hG => ⟨V.roots_binaryGluing hG, (V.descent_both_levels hG).2⟩⟩⟩

end QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf
