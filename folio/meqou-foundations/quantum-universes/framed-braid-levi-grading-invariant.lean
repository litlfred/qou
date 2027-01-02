import Mathlib.CategoryTheory.Groupoid
import Mathlib.Data.Rat.Defs

/-!
# A second charge beside the writhe

The existence statement of the class below is proved equivalent to two orbits sharing a writhe:
`QOU.StandardModel.HyperchargeIsWritheDegeneracy.hypercharge_exists_iff`. What stays open is a charge
whose partner `I₃` is fixed independently and whose values match a prescribed spectrum.

The framing-phase analysis (2026-06-02 hypercharge audit) derived the
Coulomb charge `Q = w/2` and the writhe-to-isospin map `w ↦ I₃`, and
*falsified* the writhe as a hypercharge assignment: the proton and
neutron share `Y = +1` while their writhes differ. The precisely
identified missing object is a second invariant, independent of the
writhe, from which `Y` is read.

This file is the formalize-first artifact for that gap (bean
`qou-q377`): a content-bearing conjecture class stating exactly what
the missing invariant must satisfy — gauge-orbit invariance, the
Gell-Mann–Nishijima relation against the given charge, and
non-factorization through the writhe — together with a *proved*
factorization criterion showing the non-factorization clause is
equivalent to the existence of a writhe-degenerate pair separated by
`Y` (the proton–neutron configuration). No instance is provided; the
open state is a content-bearing class with no instance.

## References

- [leitner2026] Appendix: Toward the Standard Model
- [bilson-thompson2005] helon model — charge from ribbon twist
-/

namespace QOU.StandardModel

open CategoryTheory

universe u v

/-- **Factorization criterion** (proved). A function `Y` factors
through `w` iff `Y` is constant on the fibres of `w`. The reverse
direction builds the factoring map by choice on nonempty fibres. -/
theorem factors_through_iff {α β γ : Type*} [Inhabited β]
    (Y : α → β) (w : α → γ) [∀ z, Decidable (∃ X, w X = z)] :
    (∃ f : γ → β, ∀ X, Y X = f (w X)) ↔
      ∀ X X', w X = w X' → Y X = Y X' := by
  constructor
  · rintro ⟨f, hf⟩ X X' hw
    rw [hf X, hf X', hw]
  · intro h
    refine ⟨fun z => if hz : ∃ X, w X = z then Y hz.choose else default,
      fun X => ?_⟩
    have hex : ∃ X', w X' = w X := ⟨X, rfl⟩
    simp only [dif_pos hex]
    exact (h hex.choose X hex.choose_spec).symm

/-- **Conjecture (hypercharge invariant).** Over a groupoid `S` of
topological states with a charge function `Q` and a writhe function
`w`, there exist isospin and hypercharge functions `I₃, Y` that are
constant on gauge orbits, satisfy the Gell-Mann–Nishijima relation
`Q = I₃ + Y/2`, and — the sharp clause — `Y` does **not** factor
through the writhe. By `factors_through_iff`, the last clause is
equivalent to the existence of a writhe-degenerate pair of states
separated by `Y`; physically, the missing second invariant must
separate states the writhe cannot.

Intended instantiation: `S` = knot-state groupoid, `Q` the Coulomb
charge `w/2` reading at the hadron level, `w` the writhe. Open: no
candidate invariant currently passes; the ribbon-framing twist is a
recorded candidate direction, untested. -/
class HyperchargeInvariant (S : Type u) [Groupoid.{v} S]
    (Q : S → ℚ) (w : S → ℤ) : Prop where
  /-- Existence of gauge-invariant `I₃` and `Y` with Gell-Mann–Nishijima
  holding and `Y` not a function of the writhe. -/
  exists_hypercharge :
    ∃ I3 Y : S → ℚ,
      (∀ {X X' : S}, (X ⟶ X') → I3 X = I3 X') ∧
      (∀ {X X' : S}, (X ⟶ X') → Y X = Y X') ∧
      (∀ X, Q X = I3 X + Y X / 2) ∧
      ¬∃ f : ℤ → ℚ, ∀ X, Y X = f (w X)

/-- Any hypercharge invariant forces a writhe-degenerate pair: two
states with equal writhe but distinct hypercharge (the proton–neutron
configuration). Proved from the factorization criterion. -/
theorem HyperchargeInvariant.exists_writhe_degenerate_pair
    {S : Type u} [Groupoid.{v} S] {Q : S → ℚ} {w : S → ℤ}
    [inst : HyperchargeInvariant S Q w] [∀ z, Decidable (∃ X, w X = z)] :
    ∃ Y : S → ℚ, ∃ X X' : S, w X = w X' ∧ Y X ≠ Y X' := by
  obtain ⟨I3, Y, _, _, _, hnf⟩ := inst.exists_hypercharge
  refine ⟨Y, ?_⟩
  by_contra hall
  push_neg at hall
  exact hnf ((factors_through_iff Y w).mpr hall)

/-! ## Audit 2026-11-28: the class is satisfiable whenever two orbits share a writhe

`I₃` is not pinned to anything, so `I₃ := Q − Y/2` absorbs any choice of `Y`.
The only content left is that `Y` separates two states of equal writhe in
different gauge orbits, and any `Y` that is `2` on one orbit and `0` elsewhere
does that. So the class does not yet constrain `Y`: the intended content needs
`I₃` fixed (for example by the writhe-to-isospin map of the hypercharge audit)
and a hypercharge spectrum to match. -/

/-- In a groupoid, "there is an arrow from `X₀`" is constant along arrows. -/
theorem nonempty_hom_from_iff {S : Type u} [Groupoid.{v} S] (X₀ : S) {X X' : S}
    (f : X ⟶ X') : Nonempty (X₀ ⟶ X) ↔ Nonempty (X₀ ⟶ X') :=
  ⟨fun ⟨g⟩ => ⟨g ≫ f⟩, fun ⟨g⟩ => ⟨g ≫ Groupoid.inv f⟩⟩

/-- **The hypercharge class is trivially satisfiable.** If the charge `Q` is
constant along arrows and two states `X₀`, `X₁` have equal writhe but no arrow
between them, then `HyperchargeInvariant S Q w` holds, with `Y` the indicator
(times 2) of the orbit of `X₀` and `I₃ := Q − Y/2`. -/
theorem hyperchargeInvariant_of_two_orbits {S : Type u} [Groupoid.{v} S]
    (Q : S → ℚ) (w : S → ℤ)
    (hQ : ∀ {X X' : S}, (X ⟶ X') → Q X = Q X')
    (X₀ X₁ : S) (hw : w X₀ = w X₁) (hsep : IsEmpty (X₀ ⟶ X₁))
    [∀ X, Decidable (Nonempty (X₀ ⟶ X))] :
    HyperchargeInvariant S Q w := by
  let Y : S → ℚ := fun X => if Nonempty (X₀ ⟶ X) then 2 else 0
  have hY : ∀ {X X' : S}, (X ⟶ X') → Y X = Y X' := by
    intro X X' f
    simp only [Y, (nonempty_hom_from_iff X₀ f)]
  refine ⟨⟨fun X => Q X - Y X / 2, Y, ?_, hY, ?_, ?_⟩⟩
  · intro X X' f
    simp only [hQ f, hY f]
  · intro X; exact (sub_add_cancel (Q X) (Y X / 2)).symm
  · rintro ⟨g, hg⟩
    have h0 : Y X₀ = 2 := by simp [Y, show Nonempty (X₀ ⟶ X₀) from ⟨𝟙 _⟩]
    have h1 : Y X₁ = 0 := by
      simp [Y, not_nonempty_iff.mpr hsep]
    have := (hg X₀).trans ((congrArg g hw).trans (hg X₁).symm)
    rw [h0, h1] at this
    exact absurd this (by decide)

end QOU.StandardModel
