import QOU.PreTranscription.T2CausalChiralitySheaf
import Mathlib.Algebra.Ring.Idempotent
import Mathlib.Tactic.Ring

/-!
# What the descent of chirality roots says about the torsor of roots

Let `V` be a presheaf of commutative rings on the causal prefixes with a loop value `δ`. The roots of `u² + δ u + 1` at a
prefix carry the involution `u ↦ -u - δ`, which is `u ↦ u⁻¹`.

* `mix`: an idempotent `e` of the ring sends the root `x` to `e x + (1 - e) x⁻¹`, and `mix_mix` gives the composition.
* `exists_unique_idempotent`: where `δ² - 4` is a unit, any two roots `x`, `y` are related by exactly one idempotent `e`,
  `y = e x + (1 - e) x⁻¹`. So the roots at a prefix, if there is one, are a torsor under the idempotents of its ring, which are
  the choices of identity or involution on each part of the prefix. If the ring is not zero and has only the idempotents `0`
  and `1`, this is a torsor under the group of order two.
* `root_or_partner_iff`: every root is `x` or `x⁻¹` exactly if `0` and `1` are the only idempotents.
* `isJoinSheaf_iff`: the roots form a sheaf for all covers of a prefix by finitely many prefixes exactly if (G) holds and there
  is exactly one root at the empty prefix.
* `isJoinSheaf_iff_descent`: so if the ring of the empty prefix is zero, then (G) holds exactly when the roots form
  a sheaf for all finite covers.
* `mix_bijective`: so `e ↦ e x + (1 - e) x⁻¹` is a bijection from the idempotents to the roots.
* `roots_torsor`: these statements together.
* `descent_iff_binaryGluing`: in general (G) is the sheaf condition for covers by two prefixes, and nothing else.

Neither the ring presheaf nor (G) needs `δ² - 4` to be a unit.
-/

set_option autoImplicit false

open QOU.PreTranscription.T0PrefixCausalSite

namespace QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf

universe u v

variable {α : Type u} [DistribLattice α] [OrderBot α] (V : VacuumPresheaf.{u, v} α)

/-- **The roots are a torsor under the idempotents**, where `δ² - 4` is a unit. -/
theorem exists_unique_idempotent {a : α} (hu : IsUnit (V.δ a ^ 2 - 4)) (x y : V.Root a) :
    ∃! e : V.ring a, IsIdempotentElem e ∧ y.1 = e * x.1 + (1 - e) * (V.partner x).1 := by
  have hp : (V.partner x).1 = -x.1 - V.δ a := rfl
  have hsq : (2 * x.1 + V.δ a) * (2 * x.1 + V.δ a) = V.δ a ^ 2 - 4 := by linear_combination 4 * x.2
  have hd : IsUnit (2 * x.1 + V.δ a) := isUnit_of_mul_isUnit_left (hsq ▸ hu)
  obtain ⟨d, hd⟩ := hd
  have h1 : (d : V.ring a) * ((d⁻¹ : (V.ring a)ˣ) : V.ring a) = 1 := Units.mul_inv d
  have key : ∀ e : V.ring a, y.1 = e * x.1 + (1 - e) * (V.partner x).1 ↔ e * d = y.1 + x.1 + V.δ a := fun e => by
    rw [hp, hd]
    constructor <;> intro h
    · linear_combination -h
    · linear_combination -h
  refine ⟨(y.1 + x.1 + V.δ a) * ((d⁻¹ : (V.ring a)ˣ) : V.ring a), ⟨?_, (key _).2 ?_⟩, fun e he => ?_⟩
  · have h2 : (y.1 + x.1 + V.δ a) * (y.1 + x.1 + V.δ a) = (y.1 + x.1 + V.δ a) * d := by
      rw [hd]; linear_combination y.2 - x.2
    change _ * _ = _
    linear_combination (((d⁻¹ : (V.ring a)ˣ) : V.ring a) ^ 2) * h2 +
      (y.1 + x.1 + V.δ a) * ((d⁻¹ : (V.ring a)ˣ) : V.ring a) * h1
  · linear_combination (y.1 + x.1 + V.δ a) * h1
  · rw [← (key e).1 he.2]; linear_combination -e * h1

/-- **Idempotents act on the roots**: identity where `e = 1`, involution where `e = 0`. -/
def mix {a : α} (e : V.ring a) (he : IsIdempotentElem e) (x : V.Root a) : V.Root a :=
  ⟨e * x.1 + (1 - e) * (V.partner x).1, by
    have h : e * e = e := he
    change (e * x.1 + (1 - e) * (-x.1 - V.δ a)) ^ 2 + V.δ a * (e * x.1 + (1 - e) * (-x.1 - V.δ a)) + 1 = 0
    linear_combination x.2 + (4 * x.1 ^ 2 + 4 * x.1 * V.δ a + V.δ a ^ 2) * h⟩

/-- **The idempotents are in bijection with the roots**, where `δ² - 4` is a unit and `x` is a root. -/
theorem mix_bijective {a : α} (hu : IsUnit (V.δ a ^ 2 - 4)) (x : V.Root a) :
    Function.Bijective fun e : {e : V.ring a // IsIdempotentElem e} => V.mix e.1 e.2 x :=
  ⟨fun e f h => Subtype.ext ((V.exists_unique_idempotent hu x (V.mix e.1 e.2 x)).unique ⟨e.2, rfl⟩
    ⟨f.2, congrArg Subtype.val h⟩), fun y =>
    let ⟨e, ⟨he, hy⟩, _⟩ := V.exists_unique_idempotent hu x y
    ⟨⟨e, he⟩, Subtype.ext hy.symm⟩⟩

/-- Two such changes compose by `e, f ↦ f e + (1 - f) (1 - e)`. -/
theorem mix_mix {a : α} (e f : V.ring a) (he : IsIdempotentElem e) (hf : IsIdempotentElem f) (x : V.Root a) :
    (V.mix f hf (V.mix e he x)).1 = (f * e + (1 - f) * (1 - e)) * x.1 +
      (1 - (f * e + (1 - f) * (1 - e))) * (V.partner x).1 := by
  change f * (e * x.1 + (1 - e) * (-x.1 - V.δ a)) + (1 - f) * (-(e * x.1 + (1 - e) * (-x.1 - V.δ a)) - V.δ a) =
    (f * e + (1 - f) * (1 - e)) * x.1 + (1 - (f * e + (1 - f) * (1 - e))) * (-x.1 - V.δ a)
  ring

/-- **Every root is `x` or its inverse exactly if `0` and `1` are the only idempotents**, where `δ² - 4` is a unit. -/
theorem root_or_partner_iff {a : α} (hu : IsUnit (V.δ a ^ 2 - 4)) (x : V.Root a) :
    (∀ y : V.Root a, y = x ∨ y = V.partner x) ↔ ∀ e : V.ring a, IsIdempotentElem e → e = 0 ∨ e = 1 := by
  refine ⟨fun H e he => ?_, fun H y => ?_⟩
  · obtain ⟨_, _, hu⟩ := V.exists_unique_idempotent hu x (V.mix e he x)
    have h1 := hu e ⟨he, rfl⟩
    rcases H (V.mix e he x) with h | h
    · refine .inr (h1.trans (hu 1 ⟨.one, ?_⟩).symm)
      rw [h]; ring
    · refine .inl (h1.trans (hu 0 ⟨.zero, ?_⟩).symm)
      rw [h]; ring
  · obtain ⟨e, ⟨he, hy⟩, _⟩ := V.exists_unique_idempotent hu x y
    rcases H e he with h | h
    · exact .inr (Subtype.ext (by rw [hy, h]; ring))
    · exact .inl (Subtype.ext (by rw [hy, h]; ring))

/-- Chirality descent (G) is the sheaf condition for covers by two prefixes. -/
theorem descent_iff_binaryGluing : V.ChiralityDescent ↔ V.roots.BinaryGluing := ⟨fun h => h.glue, fun h => ⟨h⟩⟩

/-- **The roots are a sheaf for finite covers exactly if (G) holds and the empty prefix has exactly one root.** -/
theorem isJoinSheaf_iff : V.roots.IsJoinSheaf ↔ V.roots.UniqueInitial ∧ V.ChiralityDescent := by
  rw [PrefixPresheaf.isJoinSheaf_iff, descent_iff_binaryGluing]

/-- **If the ring of the empty prefix is zero, (G) says that the roots are a sheaf** for finite covers. -/
theorem isJoinSheaf_iff_descent [Subsingleton (V.ring ⊥)] : V.roots.IsJoinSheaf ↔ V.ChiralityDescent := by
  rw [PrefixPresheaf.isJoinSheaf_iff, descent_iff_binaryGluing]
  exact ⟨fun h => h.2, fun h => ⟨⟨⟨0, Subsingleton.elim _ _⟩, fun z => Subtype.ext (Subsingleton.elim _ _)⟩, h⟩⟩

/-- **Chirality roots as a torsor.** Where `δ² - 4` is a unit and `x` is a root, `e ↦ e x + (1 - e) x⁻¹` is a bijection from the
idempotents to the roots, and every root is `x` or `x⁻¹` exactly if `0` and `1` are the only idempotents. Chirality descent (G)
is the sheaf condition for covers by two prefixes; the roots are a sheaf for all finite covers exactly if (G) holds and the empty
prefix has exactly one root. -/
theorem roots_torsor :
    (∀ (a : α) (x : V.Root a), x.1 * (V.partner x).1 = 1 ∧ (IsUnit (V.δ a ^ 2 - 4) →
      (∀ e : {e : V.ring a // IsIdempotentElem e}, (V.mix e.1 e.2 x).1 = e.1 * x.1 + (1 - e.1) * (V.partner x).1) ∧
      (Function.Bijective fun e : {e : V.ring a // IsIdempotentElem e} => V.mix e.1 e.2 x) ∧
      ((∀ y : V.Root a, y = x ∨ y = V.partner x) ↔ ∀ e : V.ring a, IsIdempotentElem e → e = 0 ∨ e = 1))) ∧
    (V.ChiralityDescent ↔ V.roots.BinaryGluing) ∧
    (V.roots.IsJoinSheaf ↔ V.roots.UniqueInitial ∧ V.ChiralityDescent) := by
  refine ⟨fun a x => ⟨?_, fun hu => ⟨fun _ => rfl, V.mix_bijective hu x, V.root_or_partner_iff hu x⟩⟩,
    V.descent_iff_binaryGluing, V.isJoinSheaf_iff⟩
  change x.1 * (-x.1 - V.δ a) = 1
  linear_combination -x.2

end QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf
