/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.CutArithmetic

/-!
# QOU.Core.CutArithmeticSigned — negation, rational multiples and inverses of cuts over `ℚ`

Strangler shards restating real-parameter readings on cuts (S1, `SpectatorEnergyMap`)
need, beyond `Cut.add` and `Cut.mulPos` (`QOU.Core.CutArithmetic`):

* `Cut.neg c` — probes reflected; located when `c` is.
* `Cut.smul k c` for a rational `k ≥ 0` — probes scaled; located when `c` is. With `neg`,
  every rational multiple (integer multiples `(i+j)·log q` included).
* `Cut.invPos c` for a cut with a positive lower probe — probes inverted; located when `c`
  is. With `mulPos`, quotients such as `e₀(q) = 1/(q(q−1))` at a real cut `q > 1`.

All by interval arithmetic on rational probes; no `ℝ`, no limit, no `Coev`. The
realisation lemmas are in
`QOU/Transcendental/Realisation/CutArithmeticSignedRealisation.lean`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.CutArithmeticSigned

open QOU.Core.LawvereCut

namespace Cut

/-! ## Negation -/

/-- The negation of a cut: lower probes are negated upper probes. -/
def neg (c : Cut ℚ) : Cut ℚ where
  lower a := c.upper (-a)
  upper b := c.lower (-b)
  lower_down a a' h ha := c.upper_up _ _ (by linarith) ha
  upper_up b b' h hb := c.lower_down _ _ (by linarith) hb
  ev a b ha hb := by have := c.ev _ _ hb ha; linarith

theorem neg_located {c : Cut ℚ} (hc : c.Located) : (neg c).Located := by
  intro ε hε
  obtain ⟨a, b, ha, hb, hab⟩ := hc ε hε
  refine ⟨-b, -a, ?_, ?_, by linarith⟩
  · show c.upper (-(-b)); rwa [neg_neg]
  · show c.lower (-(-a)); rwa [neg_neg]

/-! ## Non-negative rational multiples -/

/-- `k · c` for a rational `k ≥ 0`. -/
def smul (k : ℚ) (hk : 0 ≤ k) (c : Cut ℚ) : Cut ℚ where
  lower a := ∃ a', c.lower a' ∧ a ≤ k * a'
  upper b := ∃ b', c.upper b' ∧ k * b' ≤ b
  lower_down _ _ h := fun ⟨a', ha', h'⟩ => ⟨a', ha', h.trans h'⟩
  upper_up _ _ h := fun ⟨b', hb', h'⟩ => ⟨b', hb', h'.trans h⟩
  ev a b := fun ⟨a', ha', h1⟩ ⟨b', hb', h2⟩ => by
    have := mul_le_mul_of_nonneg_left (c.ev a' b' ha' hb') hk
    linarith

theorem smul_located (k : ℚ) (hk : 0 ≤ k) {c : Cut ℚ} (hc : c.Located) :
    (smul k hk c).Located := by
  intro ε hε
  have hk1 : 0 < k + 1 := by linarith
  obtain ⟨a, b, ha, hb, hab⟩ := hc (ε / (k + 1)) (div_pos hε hk1)
  refine ⟨k * a, k * b, ⟨a, ha, le_rfl⟩, ⟨b, hb, le_rfl⟩, ?_⟩
  have hba : 0 ≤ b - a := by have := c.ev a b ha hb; linarith
  have h1 : k * (b - a) ≤ (k + 1) * (b - a) := by nlinarith
  have h2 : (k + 1) * (b - a) ≤ (k + 1) * (ε / (k + 1)) :=
    mul_le_mul_of_nonneg_left hab hk1.le
  rw [mul_div_cancel₀ ε hk1.ne'] at h2
  nlinarith

/-! ## Inverse of a positive cut -/

/-- `1 / c` for a cut with a positive lower probe. -/
def invPos (c : Cut ℚ) : Cut ℚ where
  lower a := ∃ b, c.upper b ∧ 0 < b ∧ a ≤ 1 / b
  upper b := ∃ a, c.lower a ∧ 0 < a ∧ 1 / a ≤ b
  lower_down _ _ h := fun ⟨b, hb, h0, h'⟩ => ⟨b, hb, h0, h.trans h'⟩
  upper_up _ _ h := fun ⟨a, ha, h0, h'⟩ => ⟨a, ha, h0, h'.trans h⟩
  ev x y := fun ⟨b, hb, hb0, hx⟩ ⟨a, ha, ha0, hy⟩ => by
    have hab : a ≤ b := c.ev a b ha hb
    have : 1 / b ≤ 1 / a := one_div_le_one_div_of_le ha0 hab
    linarith

theorem invPos_located {c : Cut ℚ} (hc : c.Located) (hp : CutArithmetic.Cut.Pos c) :
    (invPos c).Located := by
  intro ε hε
  obtain ⟨p, hp, hp0⟩ := hp
  obtain ⟨a, b, ha, hb, hab⟩ := hc (ε * p ^ 2) (by positivity)
  set a' := max a p with ha'
  have hA : c.lower a' := CutArithmetic.Cut.lower_max c ha hp
  have ha'0 : 0 < a' := lt_of_lt_of_le hp0 (le_max_right _ _)
  have hpa' : p ≤ a' := le_max_right _ _
  have hab' : a' ≤ b := c.ev _ _ hA hb
  have hb0 : 0 < b := lt_of_lt_of_le ha'0 hab'
  refine ⟨1 / b, 1 / a', ⟨b, hb, hb0, le_rfl⟩, ⟨a', hA, ha'0, le_rfl⟩, ?_⟩
  have hw : b - a' ≤ ε * p ^ 2 := by have := le_max_left a p; linarith
  have key : 1 / a' - 1 / b = (b - a') / (a' * b) := by
    rw [div_sub_div _ _ ha'0.ne' hb0.ne']; ring
  rw [key, div_le_iff₀ (by positivity)]
  have hpp : p ^ 2 ≤ a' * b := by nlinarith
  nlinarith

end Cut

end QOU.Core.CutArithmeticSigned
