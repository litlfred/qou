/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.CategoricalTime
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# One clock for all strands

In a balanced category `n` turns of a pair are `n` meetings together with `n` turns of each part.
Here `t` is an automorphism of the identity functor.

* `product_rule_iff`: `t` has the product rule of `n` turns on a pair exactly when `t` divided by
  `n` turns is multiplicative on that pair.
* `separate_clocks_commute`: let `t` take `j` meetings on the pair `X, X'` and `k` meetings on the
  pair `X ⊗ X', Y`. Then the meeting of `X` and `X'` to the power `j - k` commutes with the meeting
  of `X'` and `Y`.
* `force_one_clock`: so `j = k` when no other number of meetings commutes with it.
* `force_one_number`: the same for two strands `V` and `W` that act on each other by a force.
* `OnClock`: the weight of a face is `f` turns backwards; `OnClock.pair`: it counts `-f` meetings on every pair.
* `bound_clocks`: three strands bound by their crossing scales stay bound under `a`, `b`, `l` turns
  only if `v ^ (2 (a - l)) = 1` and `w ^ (2 (b - l)) = 1`.
* `bound_one_clock`: so `a = b = l` when neither scale has finite order.
* `one_clock`: all items of `prop:one-clock` in one statement.
-/

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt MathlibExt.CategoricalTime

universe v u

namespace QOU.Foundations.OneClock

section Category

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- Meetings commute with automorphisms of the two parts. -/
theorem commute_meeting_sideBySide (n : ℤ) (X Y : C) (p : Aut X × Aut Y) :
    Commute (meetingAut X Y ^ n) (sideBySide X Y p) := by
  refine Commute.zpow_left ?_ n
  ext
  exact meeting_naturality p.1.asIso.hom p.2.asIso.hom

omit [MonoidalCategory C] [BraidedCategory C] in
/-- An automorphism of the identity functor commutes with every automorphism of an object. -/
theorem evalAt_commute (t : Aut (𝟭 C)) {X : C} (g : Aut X) : Commute (evalAt X t) g := by
  ext
  exact t.asIso.hom.naturality g.asIso.hom

variable [BalancedCategory C]

/-- **The clock is unique up to a symmetry of charges.** -/
theorem product_rule_iff (t : Aut (𝟭 C)) (n : ℤ) (X Y : C) :
    evalAt (X ⊗ Y) t = meetingAut X Y ^ n * sideBySide X Y (evalAt X t, evalAt Y t) ↔
      evalAt (X ⊗ Y) t * (turns n (X ⊗ Y))⁻¹ =
        sideBySide X Y (evalAt X t * (turns n X)⁻¹, evalAt Y t * (turns n Y)⁻¹) := by
  have hs : sideBySide X Y (evalAt X t * (turns n X)⁻¹, evalAt Y t * (turns n Y)⁻¹) =
      sideBySide X Y (evalAt X t, evalAt Y t) * (sideBySide X Y (turns n X, turns n Y))⁻¹ := by
    rw [← map_inv, ← map_mul]; rfl
  have hc := (commute_meeting_sideBySide n X Y (turns n X, turns n Y)).eq
  have hd := (commute_meeting_sideBySide n X Y (evalAt X t, evalAt Y t)).eq
  rw [hs, turns_pair, hd, mul_inv_eq_iff_eq_mul, hc]
  simp only [mul_assoc, inv_mul_cancel_left]

/-- **Two counts of meetings.** If `t` takes `j` meetings on `X, X'` and `k` on `X ⊗ X', Y`, then
`j - k` meetings of `X` and `X'` commute with the meeting of `X'` and `Y`. -/
theorem separate_clocks_commute (t : Aut (𝟭 C)) (j k : ℤ) (X X' Y : C)
    (h₁ : evalAt (X ⊗ X') t = meetingAut X X' ^ j * sideBySide X X' (evalAt X t, evalAt X' t))
    (h₂ : evalAt ((X ⊗ X') ⊗ Y) t =
      meetingAut (X ⊗ X') Y ^ k * sideBySide (X ⊗ X') Y (evalAt (X ⊗ X') t, evalAt Y t))
    (g : Aut ((X ⊗ X') ⊗ Y))
    (hg : ∀ (a : Aut X) (b : Aut X') (c : Aut Y),
      Commute (sideBySide (X ⊗ X') Y (sideBySide X X' (a, b), c)) g) :
    Commute (sideBySide (X ⊗ X') Y (meetingAut X X' ^ (j - k), 1)) g := by
  have h₃ := (product_rule_iff t k (X ⊗ X') Y).1 h₂
  have hpair : evalAt (X ⊗ X') t * (turns k (X ⊗ X'))⁻¹ = meetingAut X X' ^ (j - k) *
      sideBySide X X' (evalAt X t * (turns k X)⁻¹, evalAt X' t * (turns k X')⁻¹) := by
    have hs : sideBySide X X' (evalAt X t * (turns k X)⁻¹, evalAt X' t * (turns k X')⁻¹) =
        sideBySide X X' (evalAt X t, evalAt X' t) * (sideBySide X X' (turns k X, turns k X'))⁻¹ := by
      rw [← map_inv, ← map_mul]; rfl
    have hd := (commute_meeting_sideBySide (-k) X X' (evalAt X t, evalAt X' t)).eq
    have hc := (commute_meeting_sideBySide (-k) X X' (turns k X, turns k X')⁻¹).eq
    rw [map_inv] at hc
    rw [h₁, hs, turns_pair, mul_inv_rev, ← zpow_neg, ← hc, sub_eq_add_neg, zpow_add]
    simp only [mul_assoc]
    rw [← mul_assoc (sideBySide X X' (evalAt X t, evalAt X' t)), ← hd]
    simp only [mul_assoc]
  have hsplit : sideBySide (X ⊗ X') Y (evalAt (X ⊗ X') t * (turns k (X ⊗ X'))⁻¹,
        evalAt Y t * (turns k Y)⁻¹) = sideBySide (X ⊗ X') Y (meetingAut X X' ^ (j - k), 1) *
      sideBySide (X ⊗ X') Y (sideBySide X X' (evalAt X t * (turns k X)⁻¹,
        evalAt X' t * (turns k X')⁻¹), evalAt Y t * (turns k Y)⁻¹) := by
    rw [← map_mul, hpair]; simp
  have hnat : Commute (evalAt ((X ⊗ X') ⊗ Y) t * (turns k ((X ⊗ X') ⊗ Y))⁻¹) g :=
    (evalAt_commute t g).mul_left (evalAt_commute _ g).inv_left
  rw [h₃, hsplit] at hnat
  have := hnat.mul_left (hg (evalAt X t * (turns k X)⁻¹) (evalAt X' t * (turns k X')⁻¹)
    (evalAt Y t * (turns k Y)⁻¹)).inv_left
  rwa [mul_inv_cancel_right] at this

/-- The meeting of the second and the third of three strands. -/
def meetingLast (X X' Y : C) : Aut ((X ⊗ X') ⊗ Y) :=
  Aut.of (α_ X X' Y ≪≫ whiskerLeftIso X (meetingAut X' Y).asIso ≪≫ (α_ X X' Y).symm)

omit [BalancedCategory C] in
/-- Turns of the single strands commute with the meeting of the last two. -/
theorem sideBySide_commute_meetingLast (X X' Y : C) (a : Aut X) (b : Aut X') (c : Aut Y) :
    Commute (sideBySide (X ⊗ X') Y (sideBySide X X' (a, b), c)) (meetingLast X X' Y) := by
  ext
  show ((α_ X X' Y).hom ≫ X ◁ meeting X' Y ≫ (α_ X X' Y).inv) ≫
      ((a.asIso.hom ⊗ₘ b.asIso.hom) ⊗ₘ c.asIso.hom) =
    ((a.asIso.hom ⊗ₘ b.asIso.hom) ⊗ₘ c.asIso.hom) ≫
      (α_ X X' Y).hom ≫ X ◁ meeting X' Y ≫ (α_ X X' Y).inv
  have h : X ◁ meeting X' Y ≫ (a.asIso.hom ⊗ₘ b.asIso.hom ⊗ₘ c.asIso.hom) =
      (a.asIso.hom ⊗ₘ b.asIso.hom ⊗ₘ c.asIso.hom) ≫ X ◁ meeting X' Y := by
    rw [← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom, meeting_naturality]
    simp
  simp only [Category.assoc, associator_naturality_assoc, ← associator_inv_naturality]
  rw [reassoc_of% h]

/-- **A force ties the clocks.** With the two counts `j` and `k` above, `j - k` meetings of the
first two strands commute with a meeting of the last two. So `j = k` if only the trivial number of
meetings does. -/
theorem force_one_clock (t : Aut (𝟭 C)) (j k : ℤ) (X X' Y : C)
    (h₁ : evalAt (X ⊗ X') t = meetingAut X X' ^ j * sideBySide X X' (evalAt X t, evalAt X' t))
    (h₂ : evalAt ((X ⊗ X') ⊗ Y) t =
      meetingAut (X ⊗ X') Y ^ k * sideBySide (X ⊗ X') Y (evalAt (X ⊗ X') t, evalAt Y t))
    (hf : ∀ n : ℤ, Commute (sideBySide (X ⊗ X') Y (meetingAut X X' ^ n, 1)) (meetingLast X X' Y) →
      n = 0) : j = k :=
  sub_eq_zero.1 (hf _ (separate_clocks_commute t j k X X' Y h₁ h₂ _
    (sideBySide_commute_meetingLast X X' Y)))

/-- **Two strands that act by a force share one number.** Let `t` count `a` meetings of `V` with
`V`, `b` of `W` with `W`, and `k` between a pair of equal strands and the other strand. If no
number of meetings of equal strands but zero commutes with a meeting of `V` and `W`, then
`a = k` and `b = k`. -/
theorem force_one_number (t : Aut (𝟭 C)) (a b k : ℤ) (V W : C)
    (ha : evalAt (V ⊗ V) t = meetingAut V V ^ a * sideBySide V V (evalAt V t, evalAt V t))
    (hb : evalAt (W ⊗ W) t = meetingAut W W ^ b * sideBySide W W (evalAt W t, evalAt W t))
    (hv : evalAt ((V ⊗ V) ⊗ W) t =
      meetingAut (V ⊗ V) W ^ k * sideBySide (V ⊗ V) W (evalAt (V ⊗ V) t, evalAt W t))
    (hw : evalAt ((W ⊗ W) ⊗ V) t =
      meetingAut (W ⊗ W) V ^ k * sideBySide (W ⊗ W) V (evalAt (W ⊗ W) t, evalAt V t))
    (fv : ∀ n : ℤ, Commute (sideBySide (V ⊗ V) W (meetingAut V V ^ n, 1)) (meetingLast V V W) →
      n = 0)
    (fw : ∀ n : ℤ, Commute (sideBySide (W ⊗ W) V (meetingAut W W ^ n, 1)) (meetingLast W W V) →
      n = 0) : a = k ∧ b = k :=
  ⟨force_one_clock t a k V V W ha hv fv, force_one_clock t b k W W V hb hw fw⟩

/-- A weight `w` for faces is on the clock with the number `f` if it is `f` turns backwards on
every object. -/
def OnClock (w : Aut (𝟭 C)) (f : ℤ) : Prop := ∀ X : C, evalAt X w = turns (-f) X

/-- A weight on the clock counts `-f` meetings on every pair. -/
theorem OnClock.pair {w : Aut (𝟭 C)} {f : ℤ} (h : OnClock w f) (X Y : C) :
    evalAt (X ⊗ Y) w = meetingAut X Y ^ (-f) * sideBySide X Y (evalAt X w, evalAt Y w) := by
  rw [h, h, h, turns_pair]

end Category

section Bound

variable {G : Type*} [CommGroup G]

/-- **Bound strands share one clock.** `v`, `w`, `μ` are the scales with which the strands `V`, `W`
and the line cross themselves, and `s` is the scale of the charged strands. If after `a`, `b`, `l`
turns the scales still agree with the meeting of the unlike strands, then `v` to the power
`2 (a - l)` and `w` to the power `2 (b - l)` are one. -/
theorem bound_clocks {v w μ s : G} {x y : ℤ} (hv : v * μ ^ (y * y) = s) (hw : w * μ ^ (x * x) = s)
    (hm : μ ^ (2 * (x * y)) = s ^ (2 : ℤ)) {a b l : ℤ}
    (ha : v ^ (2 * a) * μ ^ (2 * (y * y) * l) = μ ^ (2 * (x * y) * l))
    (hb : w ^ (2 * b) * μ ^ (2 * (x * x) * l) = μ ^ (2 * (x * y) * l)) :
    v ^ (2 * (a - l)) = 1 ∧ w ^ (2 * (b - l)) = 1 := by
  have key : ∀ {c : G} {z n : ℤ}, c * μ ^ (z * z) = s →
      c ^ (2 * n) * μ ^ (2 * (z * z) * l) = μ ^ (2 * (x * y) * l) → c ^ (2 * (n - l)) = 1 := by
    intro c z n hc hn
    have e : c ^ (2 * l) * μ ^ (2 * (z * z) * l) = μ ^ (2 * (x * y) * l) := by
      rw [zpow_mul μ (2 * (x * y)), hm, ← hc, ← zpow_mul, mul_zpow, ← zpow_mul]
      congr 2; ring
    rw [mul_sub, zpow_sub, mul_inv_eq_one]
    exact mul_right_cancel (hn.trans e.symm)
  exact ⟨key hv ha, key hw hb⟩

/-- If no power of `v` or `w` but the trivial one is one, the three numbers of turns are equal. -/
theorem bound_one_clock {v w μ s : G} {x y : ℤ} (hv : v * μ ^ (y * y) = s)
    (hw : w * μ ^ (x * x) = s) (hm : μ ^ (2 * (x * y)) = s ^ (2 : ℤ)) {a b l : ℤ}
    (ha : v ^ (2 * a) * μ ^ (2 * (y * y) * l) = μ ^ (2 * (x * y) * l))
    (hb : w ^ (2 * b) * μ ^ (2 * (x * x) * l) = μ ^ (2 * (x * y) * l))
    (iv : ∀ n : ℤ, v ^ n = 1 → n = 0) (iw : ∀ n : ℤ, w ^ n = 1 → n = 0) : a = l ∧ b = l := by
  obtain ⟨h₁, h₂⟩ := bound_clocks hv hw hm ha hb
  have := iv _ h₁
  have := iw _ h₂
  omega

end Bound

/-- Every item of `prop:one-clock`, for one category `C` with an automorphism `t` of its identity
functor, and one commutative group `G` of units. -/
theorem one_clock {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    [BalancedCategory C] (t : Aut (𝟭 C)) {G : Type*} [CommGroup G] :
    (∀ (n : ℤ) (X Y : C),
      evalAt (X ⊗ Y) t = meetingAut X Y ^ n * sideBySide X Y (evalAt X t, evalAt Y t) ↔
        evalAt (X ⊗ Y) t * (turns n (X ⊗ Y))⁻¹ =
          sideBySide X Y (evalAt X t * (turns n X)⁻¹, evalAt Y t * (turns n Y)⁻¹)) ∧
    (∀ (a b k : ℤ) (V W : C),
      evalAt (V ⊗ V) t = meetingAut V V ^ a * sideBySide V V (evalAt V t, evalAt V t) →
      evalAt (W ⊗ W) t = meetingAut W W ^ b * sideBySide W W (evalAt W t, evalAt W t) →
      evalAt ((V ⊗ V) ⊗ W) t =
        meetingAut (V ⊗ V) W ^ k * sideBySide (V ⊗ V) W (evalAt (V ⊗ V) t, evalAt W t) →
      evalAt ((W ⊗ W) ⊗ V) t =
        meetingAut (W ⊗ W) V ^ k * sideBySide (W ⊗ W) V (evalAt (W ⊗ W) t, evalAt V t) →
      (∀ n : ℤ, Commute (sideBySide (V ⊗ V) W (meetingAut V V ^ n, 1)) (meetingLast V V W) →
        n = 0) →
      (∀ n : ℤ, Commute (sideBySide (W ⊗ W) V (meetingAut W W ^ n, 1)) (meetingLast W W V) →
        n = 0) → a = k ∧ b = k) ∧
    (∀ (v w μ s : G) (x y a b l : ℤ), v * μ ^ (y * y) = s → w * μ ^ (x * x) = s →
      μ ^ (2 * (x * y)) = s ^ (2 : ℤ) →
      v ^ (2 * a) * μ ^ (2 * (y * y) * l) = μ ^ (2 * (x * y) * l) →
      w ^ (2 * b) * μ ^ (2 * (x * x) * l) = μ ^ (2 * (x * y) * l) →
      (v ^ (2 * (a - l)) = 1 ∧ w ^ (2 * (b - l)) = 1) ∧
        ((∀ n : ℤ, v ^ n = 1 → n = 0) → (∀ n : ℤ, w ^ n = 1 → n = 0) → a = l ∧ b = l)) :=
  ⟨product_rule_iff t, fun a b k V W ha hb hv hw fv fw =>
      force_one_number t a b k V W ha hb hv hw fv fw,
    fun _ _ _ _ _ _ _ _ _ hv hw hm ha hb =>
      ⟨bound_clocks hv hw hm ha hb, bound_one_clock hv hw hm ha hb⟩⟩

end QOU.Foundations.OneClock
