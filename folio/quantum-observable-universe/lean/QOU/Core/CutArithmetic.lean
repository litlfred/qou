import QOU.Core.LawvereCut
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# QOU.Core.CutArithmetic — sums, products and monotone images of located cuts over `ℚ`

Bean `qou-tnz2` (conjectures on cuts, owner's tap 2026-12-04 21:01Z). The volume
conjecture compares `(2π/N)·log J_N` with `Vol`, so on cuts it needs sums,
products and the image of a cut under a monotone function (`log`). This file
gives them, by interval arithmetic on rational probes, with no `ℝ`:

* `Cut.add c d`: probes are sums of probes; located when `c` and `d` are.
* `Cut.mulPos c d`: for cuts with a positive lower probe; probes are products of
  positive probes; located when `c` and `d` are.
* `Cut.map f c`: for a monotone family of cuts `f : ℚ → Cut ℚ`
  (`MonoCutFamily`), the lower probes are those of `f a` for a lower probe `a`
  of `c`, and likewise above; located when `f` has a modulus of continuity on
  the probes of `c` (`MonoCutFamily.Modulus`).

The realisation lemmas (the real point of each is the sum, product, image) are
in `QOU/Transcendental/Realisation/CutArithmeticRealisation.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutArithmetic

open QOU.Core.LawvereCut

namespace Cut

/-! ## Sum -/

/-- The sum of two cuts. -/
def add (c d : Cut ℚ) : Cut ℚ where
  lower r := ∃ a b, c.lower a ∧ d.lower b ∧ r ≤ a + b
  upper r := ∃ a b, c.upper a ∧ d.upper b ∧ a + b ≤ r
  lower_down r r' h := fun ⟨a, b, ha, hb, hr⟩ => ⟨a, b, ha, hb, h.trans hr⟩
  upper_up r r' h := fun ⟨a, b, ha, hb, hr⟩ => ⟨a, b, ha, hb, hr.trans h⟩
  ev r s := fun ⟨a, b, ha, hb, hr⟩ ⟨a', b', ha', hb', hs⟩ => by
    have := c.ev a a' ha ha'
    have := d.ev b b' hb hb'
    linarith

theorem add_located {c d : Cut ℚ} (hc : c.Located) (hd : d.Located) : (add c d).Located := by
  intro ε hε
  obtain ⟨a, a', ha, ha', h1⟩ := hc (ε / 2) (half_pos hε)
  obtain ⟨b, b', hb, hb', h2⟩ := hd (ε / 2) (half_pos hε)
  exact ⟨a + b, a' + b', ⟨a, b, ha, hb, le_rfl⟩, ⟨a', b', ha', hb', le_rfl⟩, by linarith⟩

/-! ## Product of positive cuts -/

/-- A cut is positive when it has a positive lower probe. -/
def Pos (c : Cut ℚ) : Prop := ∃ a, c.lower a ∧ 0 < a

/-- The product of two cuts, read through positive probes. -/
def mulPos (c d : Cut ℚ) : Cut ℚ where
  lower r := ∃ a b, c.lower a ∧ d.lower b ∧ 0 < a ∧ 0 < b ∧ r ≤ a * b
  upper r := ∃ a b, c.upper a ∧ d.upper b ∧ 0 < a ∧ 0 < b ∧ a * b ≤ r
  lower_down r r' h := fun ⟨a, b, ha, hb, h0, h1, hr⟩ => ⟨a, b, ha, hb, h0, h1, h.trans hr⟩
  upper_up r r' h := fun ⟨a, b, ha, hb, h0, h1, hr⟩ => ⟨a, b, ha, hb, h0, h1, hr.trans h⟩
  ev r s := fun ⟨a, b, ha, hb, h0, h1, hr⟩ ⟨a', b', ha', hb', _, _, hs⟩ => by
    have h2 := c.ev a a' ha ha'
    have h3 := d.ev b b' hb hb'
    have : a * b ≤ a' * b' := mul_le_mul h2 h3 h1.le (h0.le.trans h2)
    linarith

/-- The larger of two lower probes is a lower probe. -/
theorem lower_max (c : Cut ℚ) {a b : ℚ} (ha : c.lower a) (hb : c.lower b) : c.lower (max a b) := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]; exact hb
  · rw [max_eq_left h]; exact ha

/-- The smaller of two upper probes is an upper probe. -/
theorem upper_min (c : Cut ℚ) {a b : ℚ} (ha : c.upper a) (hb : c.upper b) : c.upper (min a b) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h]; exact ha
  · rw [min_eq_right h]; exact hb

/-- A located positive cut has probes of any width `δ` with a positive lower end
and an upper end at most `B`, for one fixed `B`. -/
theorem located_pos_probes {c : Cut ℚ} (hc : c.Located) (hp : Pos c) :
    ∃ B : ℚ, 0 < B ∧ ∀ δ : ℚ, 0 < δ → ∃ a b, c.lower a ∧ c.upper b ∧ 0 < a ∧ b ≤ B ∧ b - a ≤ δ := by
  obtain ⟨p, hp, hp0⟩ := hp
  obtain ⟨_, B, _, hB, _⟩ := hc 1 one_pos
  have hpB := c.ev p B hp hB
  refine ⟨B, by linarith, fun δ hδ => ?_⟩
  obtain ⟨a, b, ha, hb, hab⟩ := hc δ hδ
  refine ⟨max a p, min b B, lower_max c ha hp, upper_min c hb hB,
    lt_of_lt_of_le hp0 (le_max_right _ _), min_le_right _ _, ?_⟩
  have h1 : a ≤ max a p := le_max_left _ _
  have h2 : min b B ≤ b := min_le_left _ _
  linarith

theorem mulPos_located {c d : Cut ℚ} (hc : c.Located) (hd : d.Located) (hcp : Pos c)
    (hdp : Pos d) : (mulPos c d).Located := by
  obtain ⟨B, hB, hcB⟩ := located_pos_probes hc hcp
  obtain ⟨D, hD, hdD⟩ := located_pos_probes hd hdp
  intro ε hε
  set δ := ε / (B + D) with hδ
  have hδ0 : 0 < δ := div_pos hε (by linarith)
  obtain ⟨a, a', ha, ha', h0, hB', h1⟩ := hcB δ hδ0
  obtain ⟨b, b', hb, hb', h0', hD', h2⟩ := hdD δ hδ0
  have haa' := c.ev a a' ha ha'
  have hbb' := d.ev b b' hb hb'
  refine ⟨a * b, a' * b', ⟨a, b, ha, hb, h0, h0', le_rfl⟩,
    ⟨a', b', ha', hb', by linarith, by linarith, le_rfl⟩, ?_⟩
  have key : a' * b' - a * b = (a' - a) * b' + a * (b' - b) := by ring
  have e1 : (a' - a) * b' ≤ δ * D := mul_le_mul h1 hD' (by linarith) hδ0.le
  have e2 : a * (b' - b) ≤ B * δ := mul_le_mul (by linarith) h2 (by linarith) hB.le
  have : δ * D + B * δ = ε := by
    have hBD : B + D ≠ 0 := by linarith
    rw [hδ, show ε / (B + D) * D + B * (ε / (B + D)) = ε / (B + D) * (B + D) by ring,
      div_mul_cancel₀ _ hBD]
  linarith

/-! ## Image under a monotone family -/

/-- A monotone family of cuts: `x ≤ y` moves lower probes up and upper probes
down the right way. -/
structure MonoCutFamily where
  f : ℚ → Cut ℚ
  mono_lower : ∀ x y r, x ≤ y → (f x).lower r → (f y).lower r
  mono_upper : ∀ x y r, x ≤ y → (f y).upper r → (f x).upper r

/-- The image of a cut under a monotone family. -/
def map (F : MonoCutFamily) (c : Cut ℚ) : Cut ℚ where
  lower r := ∃ a, c.lower a ∧ (F.f a).lower r
  upper r := ∃ b, c.upper b ∧ (F.f b).upper r
  lower_down r r' h := fun ⟨a, ha, hr⟩ => ⟨a, ha, (F.f a).lower_down r r' h hr⟩
  upper_up r r' h := fun ⟨b, hb, hr⟩ => ⟨b, hb, (F.f b).upper_up r r' h hr⟩
  ev r s := fun ⟨a, ha, hr⟩ ⟨b, hb, hs⟩ =>
    (F.f b).ev r s (F.mono_lower a b r (c.ev a b ha hb) hr) hs

/-- A modulus for `F` on the probes of `c`: for each `ε` some probe interval
`[a, b]` of `c` is mapped into an interval of width `ε`. -/
def MonoCutFamily.Modulus (F : MonoCutFamily) (c : Cut ℚ) : Prop :=
  ∀ ε : ℚ, 0 < ε → ∃ a b r s, c.lower a ∧ c.upper b ∧ (F.f a).lower r ∧ (F.f b).upper s ∧
    s - r ≤ ε

theorem map_located (F : MonoCutFamily) (c : Cut ℚ) (h : F.Modulus c) : (map F c).Located := by
  intro ε hε
  obtain ⟨a, b, r, s, ha, hb, hr, hs, hrs⟩ := h ε hε
  exact ⟨r, s, ⟨a, ha, hr⟩, ⟨b, hb, hs⟩, hrs⟩

end Cut

end QOU.Core.CutArithmetic
