import Mathlib.Data.ZMod.Basic
import MathlibExt.StrandsMeet
import QOU.StandardModel.StandardModelComplete

/-!
# What the axioms of the Standard Model say about the line going around the strands

* `line_around_strands`: by S0 the line goes around `V` by a scalar `r` with `r ^ 2 = 1` on `V`, and around `W` by a scalar `s` with
  `s ^ 3 = 1` on `W`.
* `axioms_of_self_crossings`: the formal axioms `Axioms` speak only of the crossings of `V`, `W` and `L` with themselves. Two braidings of one
  monoidal category that agree there satisfy the same axioms. So `Axioms` does not decide `r` and `s` by itself.
* `matter_turn`, `matter_self`: on the matter states these roots are the same as another crossing of the line with itself. The state with `i`
  strands `W`, `j` strands `V` and line charge `k (3 j - 2 i)` gets from `r` and `s` the factors that come from replacing `u` by `u * (r * s) ^ k`.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open MathlibExt.StrandsSplit StrandGrid

universe v u w

section Around

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The line around the two strands**: a square root of `1` for `V` and a cube root of `1` for `W`. -/
theorem line_around_strands {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    (h : SplitStrands a b L L' V V' W W') :
    (∃ r : R, doubleBraiding L V = r • 𝟙 _ ∧ r ^ 2 • 𝟙 L = 𝟙 L) ∧
      ∃ s : R, doubleBraiding L W = s • 𝟙 _ ∧ s ^ 3 • 𝟙 L = 𝟙 L := by
  obtain ⟨l, v, w, lv⟩ := h.closed
  obtain ⟨r, hr⟩ := h.split_line_two.meets_by_scalar R l v (.gen (.inl rfl)) (.gen (.inl rfl)) h.elementary.1.1 h.elementary.2.1.1
  obtain ⟨s, hs⟩ := h.split_three.meets_by_scalar R lv w (.gen (.inl (.inl rfl))) (.gen (.inl rfl)) h.elementary.1.1
    h.elementary.2.2.1
  obtain ⟨π, _⟩ := h.two.volume (W := L) (D := L')
  obtain ⟨ρ, _⟩ := h.three.volume (W := L) (D := L')
  exact ⟨⟨r, hr, scalar_of_volume (meet_copies hr 2) π⟩, s, hs, scalar_of_volume (meet_copies hs 3) ρ⟩

end Around

section Transfer

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C]
variable {R : Type w} [CommRing R] [Linear R C] {b₁ b₂ : BraidedCategory C}

omit [Preadditive C] in
theorem crossing_mono {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) {k : ℕ} {g : copies Y k ⟶ copies Y k}
    (hg : @Crossing C _ _ b₁ Y k g) : @Crossing C _ _ b₂ Y k g := by
  induction hg with
  | first k => rw [h]; exact @Crossing.first C _ _ b₂ Y k
  | later _ ih => exact @Crossing.later C _ _ b₂ Y _ _ ih

theorem antisymm_mono {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) {c : R} {k : ℕ} {Z : C} {f : copies Y k ⟶ Z}
    (hf : @Antisymm C _ _ b₁ _ R _ _ c Y k Z f) : @Antisymm C _ _ b₂ _ R _ _ c Y k Z f :=
  fun g hg => hf g (crossing_mono h.symm hg)

/-- An exterior power for one braiding is one for the other. -/
def exteriorPower_of {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) {c : R} {k : ℕ}
    (E : @ExteriorPower C _ _ b₁ _ R _ _ c Y k) : @ExteriorPower C _ _ b₂ _ R _ _ c Y k :=
  @ExteriorPower.mk C _ _ b₂ _ R _ _ c Y k (@ExteriorPower.obj C _ _ b₁ _ R _ _ c Y k E) (@ExteriorPower.π C _ _ b₁ _ R _ _ c Y k E)
    (antisymm_mono h (@ExteriorPower.anti C _ _ b₁ _ R _ _ c Y k E))
    (fun f hf => @ExteriorPower.desc C _ _ b₁ _ R _ _ c Y k E _ f (antisymm_mono h.symm hf))
    (fun f hf => @ExteriorPower.fac C _ _ b₁ _ R _ _ c Y k E _ f (antisymm_mono h.symm hf))
    (@ExteriorPower.uniq C _ _ b₁ _ R _ _ c Y k E)

theorem exteriorPower_of_obj {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) {c : R} {k : ℕ}
    (E : @ExteriorPower C _ _ b₁ _ R _ _ c Y k) :
    @ExteriorPower.obj C _ _ b₂ _ R _ _ c Y k (exteriorPower_of h E) = @ExteriorPower.obj C _ _ b₁ _ R _ _ c Y k E := rfl

theorem trivialDet_of {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) {c : R} {k : ℕ}
    (H : @HasTrivialDet C _ _ b₁ _ R _ _ c Y k) : @HasTrivialDet C _ _ b₂ _ R _ _ c Y k := by
  obtain ⟨⟨⟨E, hE⟩, ab⟩, F, hF⟩ := H
  exact @HasTrivialDet.mk C _ _ b₂ _ R _ _ c Y k
    (@HasDegree.mk C _ _ b₂ _ R _ _ c Y k ⟨exteriorPower_of h E, by rw [exteriorPower_of_obj]; exact hE⟩ fun f hf => ab f (antisymm_mono h.symm hf))
    ⟨exteriorPower_of h F, by rw [exteriorPower_of_obj]; exact hF⟩

theorem elementary_of {Y : C} (h : (b₁.braiding Y Y).hom = (b₂.braiding Y Y).hom) (H : @Elementary C _ _ b₁ _ R _ _ Y) :
    @Elementary C _ _ b₂ _ R _ _ Y := by
  have t : ∀ n, @turns C _ _ b₁ Y n = @turns C _ _ b₂ Y n := fun n => by
    induction n with
    | zero => rfl
    | succ n ih =>
      have e : @doubleBraiding C _ _ b₁ Y Y = @doubleBraiding C _ _ b₂ Y Y := by
        unfold doubleBraiding; rw [h]
      rw [@turns.eq_2 C _ _ b₁, @turns.eq_2 C _ _ b₂, ih, e]
  exact ⟨H.1, fun n hn e => H.2 n hn ((t n).trans e)⟩

/-- **The formal axioms see only the crossings of each strand with itself.** -/
theorem axioms_of_self_crossings {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V'] [ExactPairing W W']
    {x y : ℤ} {n : ℕ} {M : Fin n → Position → C} (hL : (b₁.braiding L L).hom = (b₂.braiding L L).hom)
    (hV : (b₁.braiding V V).hom = (b₂.braiding V V).hom) (hW : (b₁.braiding W W).hom = (b₂.braiding W W).hom)
    (H : letI := b₁; Axioms a b L L' V V' W W' x y n M) : letI := b₂; Axioms a b L L' V V' W W' x y n M := by
  obtain ⟨⟨h1, h2, h3, ⟨e1, e2, e3⟩, s1, s2⟩, ⟨q, ⟨r, t, i, c⟩, ⟨r', t', i', c'⟩⟩, h5, h6, h7, h8⟩ := H
  let _ := b₂
  refine ⟨⟨h1, trivialDet_of hV h2, trivialDet_of hW h3, ⟨elementary_of hL e1, elementary_of hV e2, elementary_of hW e3⟩, s1, s2⟩,
    ⟨q, ⟨r, ?_, i, c⟩, ⟨r', ?_, i', c'⟩⟩, h5, h6, fun g p => ?_, h8⟩
  · unfold TwoEigenvalues at t ⊢; rw [hV] at t; exact t
  · unfold TwoEigenvalues at t' ⊢; rw [hW] at t'; exact t'
  · obtain ⟨EW, DW, EV, DV, d1, d2, d3⟩ := h7 g p
    exact ⟨exteriorPower_of hW EW, DW, exteriorPower_of hV EV, DV, by rw [exteriorPower_of_obj]; exact d1,
      by rw [exteriorPower_of_obj]; exact d2, by rw [exteriorPower_of_obj, exteriorPower_of_obj]; exact d3⟩

end Transfer

section Matter

variable {G : Type*} [CommGroup G] {r s : G}

theorem zpow_eq_one_of_dvd {g : G} {n m : ℤ} (h : g ^ n = 1) (d : n ∣ m) : g ^ m = 1 := by
  obtain ⟨c, rfl⟩ := d
  rw [zpow_mul, h, one_zpow]

/-- **The roots are not seen in the turn of one matter state around another.** State `(i, j)` has `i` strands `W`, `j` strands `V` and the line
charge `k (3 j - 2 i)`. The factors of `V` with `L` and of `W` with `L` are those of a line whose crossing with itself is multiplied by
`(r * s) ^ k`. -/
theorem matter_turn (hr : r ^ (2 : ℤ) = 1) (hs : s ^ (3 : ℤ) = 1) (k i j i' j' : ℤ) :
    r ^ (j * (k * (3 * j' - 2 * i')) + j' * (k * (3 * j - 2 * i))) * s ^ (i * (k * (3 * j' - 2 * i')) + i' * (k * (3 * j - 2 * i))) =
      ((r * s) ^ k) ^ (2 * ((k * (3 * j - 2 * i)) * (k * (3 * j' - 2 * i')))) := by
  rw [← zpow_mul, mul_zpow]
  congr 1
  · rw [← mul_inv_eq_one, ← zpow_neg, ← zpow_add]
    refine zpow_eq_one_of_dvd hr ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 ?_)
    push_cast
    generalize (k : ZMod 2) = k, (i : ZMod 2) = i, (j : ZMod 2) = j, (i' : ZMod 2) = i', (j' : ZMod 2) = j'
    revert k i j i' j'; decide
  · rw [← mul_inv_eq_one, ← zpow_neg, ← zpow_add]
    refine zpow_eq_one_of_dvd hs ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).1 ?_)
    push_cast
    generalize (k : ZMod 3) = k, (i : ZMod 3) = i, (j : ZMod 3) = j, (i' : ZMod 3) = i', (j' : ZMod 3) = j'
    revert k i j i' j'; decide

/-- **Nor in the crossing of a matter state with itself.** -/
theorem matter_self (hr : r ^ (2 : ℤ) = 1) (hs : s ^ (3 : ℤ) = 1) (k i j : ℤ) :
    r ^ (j * (k * (3 * j - 2 * i))) * s ^ (i * (k * (3 * j - 2 * i))) = ((r * s) ^ k) ^ ((k * (3 * j - 2 * i)) ^ 2) := by
  rw [← zpow_mul, mul_zpow]
  congr 1
  · rw [← mul_inv_eq_one, ← zpow_neg, ← zpow_add]
    refine zpow_eq_one_of_dvd hr ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 ?_)
    push_cast
    generalize (k : ZMod 2) = k, (i : ZMod 2) = i, (j : ZMod 2) = j
    revert k i j; decide
  · rw [← mul_inv_eq_one, ← zpow_neg, ← zpow_add]
    refine zpow_eq_one_of_dvd hs ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).1 ?_)
    push_cast
    generalize (k : ZMod 3) = k, (i : ZMod 3) = i, (j : ZMod 3) = j
    revert k i j; decide

end Matter

end QOU.StandardModel
