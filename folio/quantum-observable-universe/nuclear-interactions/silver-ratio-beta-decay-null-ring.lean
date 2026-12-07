import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Sqrt

/-!
# Silver-ratio β-decay null: the nets, their difference and its roots

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/silver-ratio-beta-decay-null.md

Ring-first formalisation of `prop:silver-ratio-beta-decay-null`, following its proof.
The single-wrap nets are `net(p) = 1 - h/2` and `net(n) = 1 - 3h/2 + h²/2`
(`prop:neutron-qvalue-symbolic`), with `h = q - q⁻¹` and crossing energy `E = h/2`.

* `delta_net_forms` — `net(n) - net(p) = h(h-2)/2 = (q²-1)(q²-2q-1)/(2q²) = 2E(E-1)`
  (any commutative ring with `2` invertible, `q` a unit);
* `delta_net_eq_zero_iff` — over a domain, `Δ = 0 ↔ h = 0 ∨ h = 2 ↔ E = 0 ∨ E = 1`,
  and `E ∈ {0,1}` iff `E² = E`;
* `h_eq_two_iff`, `neg_inv_eq_conj_iff` — `h = 2 ↔ q² - 2q - 1 = 0 ↔ -q⁻¹ = 2 - q`;
* `hecke_eigen` — `q` and `-q⁻¹` are roots of `x² - h x - 1`;
* `nets_vanish_at_two` — at `h = 2`, `net(p) = net(n) = 0`;
* `hbar_at_silver` — if `q² = 2q + 1` then `ħ_q = 1 - q⁻¹ = 3 - q` and `ħ_q² = 10 - 4q`;
* archimedean step (`ℝ`, square root): `aether_roots` — for `q > 0`,
  `Δ = 0 ↔ q = 1 ∨ q = 1 + √2`, and `hbar_sq_silver_real` — `ħ_q² = 6 - 4√2 ∈ (0,1)`.

The volume-conjecture remark (`q → ∞`, roots of unity) is not formalised.
The existing `QOU.ParticleInteractions.beta_decay_null_iff_h_zero_or_two`
(sibling `silver-ratio-beta-decay-null.lean`) defines `Δ(net)` as `h(h-2)/2`
directly and leaves its `q > 0` hypothesis unused; this file derives `Δ` from
the two nets instead.
-/

namespace QOU.Nuclear.SilverRatioBetaDecayNull

section Ring

variable {R : Type*} [CommRing R] [Invertible (2 : R)]

/-- Single-wrap net of the proton, `1 - h/2`. -/
def netP (h : R) : R := 1 - h * ⅟(2 : R)

/-- Single-wrap net of the neutron, `1 - 3h/2 + h²/2`. -/
def netN (h : R) : R := 1 - 3 * h * ⅟(2 : R) + h ^ 2 * ⅟(2 : R)

/-- **The three forms agree**: `net(n) - net(p) = h(h-2)/2 = (q²-1)(q²-2q-1)/(2q²) = 2E(E-1)`
with `h = q - q⁻¹`, `E = h/2`. -/
theorem delta_net_forms (q : Rˣ) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    netN h - netP h = h * (h - 2) * ⅟(2 : R) ∧
    h * (h - 2) * ⅟(2 : R)
      = ((q : R) ^ 2 - 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 2 ∧
    h * (h - 2) * ⅟(2 : R) = 2 * (h * ⅟(2 : R)) * (h * ⅟(2 : R) - 1) := by
  intro h
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  refine ⟨?_, ?_, ?_⟩
  · unfold netN netP; ring
  · have e1 : ((q : R) ^ 2 - 1) * (↑q⁻¹ : R) = h := by
      show _ = (q : R) - (↑q⁻¹ : R); linear_combination (q : R) * hqi
    have e2 : ((q : R) ^ 2 - 2 * (q : R) - 1) * (↑q⁻¹ : R) = h - 2 := by
      show _ = (q : R) - (↑q⁻¹ : R) - 2; linear_combination ((q : R) - 2) * hqi
    calc h * (h - 2) * ⅟(2 : R)
        = (((q : R) ^ 2 - 1) * (↑q⁻¹ : R)) * (((q : R) ^ 2 - 2 * (q : R) - 1) * (↑q⁻¹ : R))
            * ⅟(2 : R) := by rw [e1, e2]
      _ = _ := by ring
  · linear_combination (-(h ^ 2 * ⅟(2 : R))) * h2

omit [Invertible (2 : R)] in
/-- `h = q - q⁻¹ = 2` iff `q² - 2q - 1 = 0`. -/
theorem h_eq_two_iff (q : Rˣ) :
    (q : R) - (↑q⁻¹ : R) = 2 ↔ (q : R) ^ 2 - 2 * (q : R) - 1 = 0 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  constructor
  · intro h; linear_combination (q : R) * h + hqi
  · intro h; linear_combination (↑q⁻¹ : R) * h - ((q : R) - 2) * hqi

omit [Invertible (2 : R)] in
/-- The second Hecke eigenvalue `-q⁻¹` equals the conjugate `2 - q` iff `h = 2`. -/
theorem neg_inv_eq_conj_iff (q : Rˣ) :
    -(↑q⁻¹ : R) = 2 - (q : R) ↔ (q : R) - (↑q⁻¹ : R) = 2 := by
  constructor <;> intro h <;> linear_combination h

omit [Invertible (2 : R)] in
/-- `q` and `-q⁻¹` are roots of the Hecke quadratic `x² - h x - 1`, `h = q - q⁻¹`. -/
theorem hecke_eigen (q : Rˣ) :
    (q : R) ^ 2 - ((q : R) - (↑q⁻¹ : R)) * (q : R) - 1 = 0 ∧
    (-(↑q⁻¹ : R)) ^ 2 - ((q : R) - (↑q⁻¹ : R)) * (-(↑q⁻¹ : R)) - 1 = 0 := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  exact ⟨by linear_combination hqi, by linear_combination hqi⟩

/-- **Item 2**: at `h = 2` both nets vanish. -/
theorem nets_vanish_at_two : netP (2 : R) = 0 ∧ netN (2 : R) = 0 := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  unfold netP netN
  exact ⟨by linear_combination -h2, by linear_combination -h2⟩

omit [Invertible (2 : R)] in
/-- At a root of `q² = 2q + 1`: `q⁻¹ = q - 2`, `ħ_q = 1 - q⁻¹ = 3 - q`, `ħ_q² = 10 - 4q`. -/
theorem hbar_at_silver (q : Rˣ) (hs : (q : R) ^ 2 = 2 * (q : R) + 1) :
    1 - (↑q⁻¹ : R) = 3 - (q : R) ∧ (1 - (↑q⁻¹ : R)) ^ 2 = 10 - 4 * (q : R) := by
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hinv : (↑q⁻¹ : R) = (q : R) - 2 := by
    linear_combination (-(↑q⁻¹ : R)) * hs + ((q : R) - 2) * hqi
  rw [hinv]
  exact ⟨by ring, by linear_combination hs⟩

section Domain

variable [IsDomain R]

/-- **The null condition**: `h(h-2)/2 = 0 ↔ h = 0 ∨ h = 2`. -/
theorem delta_zero_iff_h (h : R) : h * (h - 2) * ⅟(2 : R) = 0 ↔ h = 0 ∨ h = 2 := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  have ht : ⅟(2 : R) ≠ 0 := by
    intro h0; rw [h0, mul_zero] at h2; exact zero_ne_one h2
  rw [mul_eq_zero, mul_eq_zero, sub_eq_zero]
  constructor
  · rintro ((h0 | h0) | h0)
    · exact Or.inl h0
    · exact Or.inr h0
    · exact absurd h0 ht
  · rintro (h0 | h0)
    · exact Or.inl (Or.inl h0)
    · exact Or.inl (Or.inr h0)

/-- **Crossing-energy form**: `h ∈ {0, 2} ↔ E = h/2 ∈ {0, 1}`, the fixed points of `x ↦ x²`. -/
theorem h_iff_E (h : R) :
    (h = 0 ∨ h = 2) ↔ (h * ⅟(2 : R) = 0 ∨ h * ⅟(2 : R) = 1) ∧
      ((h * ⅟(2 : R) = 0 ∨ h * ⅟(2 : R) = 1) ↔ (h * ⅟(2 : R)) ^ 2 = h * ⅟(2 : R)) := by
  have h2 : (2 : R) * ⅟(2 : R) = 1 := mul_invOf_self 2
  have fix : ∀ E : R, (E = 0 ∨ E = 1) ↔ E ^ 2 = E := by
    intro E
    constructor
    · rintro (rfl | rfl) <;> ring
    · intro hE
      have : E * (E - 1) = 0 := by linear_combination hE
      rcases mul_eq_zero.mp this with h0 | h0
      · exact Or.inl h0
      · exact Or.inr (sub_eq_zero.mp h0)
  refine ⟨fun hh => ⟨?_, fix _⟩, fun hh => ?_⟩
  · rcases hh with rfl | rfl
    · exact Or.inl (zero_mul _)
    · exact Or.inr h2
  · rcases hh.1 with h0 | h0
    · left; linear_combination (-h) * h2 + 2 * h0
    · right; linear_combination (-h) * h2 + 2 * h0

/-- **`prop:silver-ratio-beta-decay-null`, ring core.** With `h = q - q⁻¹` and `E = h/2`:
`net(n) - net(p) = h(h-2)/2 = (q²-1)(q²-2q-1)/(2q²) = 2E(E-1)`; it vanishes iff
`h ∈ {0,2}` iff `E ∈ {0,1}`; `h = 2` iff `q² - 2q - 1 = 0`; and at `h = 2` both nets
are zero. -/
theorem silver_ratio_beta_decay_null (q : Rˣ) :
    let h : R := (q : R) - (↑q⁻¹ : R)
    (netN h - netP h = h * (h - 2) * ⅟(2 : R) ∧
      h * (h - 2) * ⅟(2 : R)
        = ((q : R) ^ 2 - 1) * ((q : R) ^ 2 - 2 * (q : R) - 1) * ⅟(2 : R) * (↑q⁻¹ : R) ^ 2 ∧
      h * (h - 2) * ⅟(2 : R) = 2 * (h * ⅟(2 : R)) * (h * ⅟(2 : R) - 1)) ∧
    (netN h - netP h = 0 ↔ h = 0 ∨ h = 2) ∧
    (netN h - netP h = 0 ↔ h * ⅟(2 : R) = 0 ∨ h * ⅟(2 : R) = 1) ∧
    (h = 2 ↔ (q : R) ^ 2 - 2 * (q : R) - 1 = 0) ∧
    (h = 2 → netP h = 0 ∧ netN h = 0) := by
  intro h
  have forms := delta_net_forms q
  refine ⟨forms, ?_, ?_, h_eq_two_iff q, fun h2 => ?_⟩
  · rw [forms.1]; exact delta_zero_iff_h h
  · rw [forms.1, delta_zero_iff_h h]
    constructor
    · intro hh; exact ((h_iff_E h).1 hh).1
    · intro hE
      rcases hE with h0 | h0
      · exact (h_iff_E h).2 ⟨Or.inl h0, ⟨fun _ => by rw [h0]; ring, fun _ => Or.inl h0⟩⟩
      · exact (h_iff_E h).2 ⟨Or.inr h0, ⟨fun _ => by rw [h0]; ring, fun _ => Or.inr h0⟩⟩
  · rw [h2]; exact nets_vanish_at_two

end Domain

end Ring

section Archimedean

/-- **The roots on the aether range** (`ℝ`, square root): for `q > 0`,
`h(h-2) = 0 ↔ q = 1 ∨ q = 1 + √2`, where `h = q - q⁻¹`. -/
theorem aether_roots (q : ℝ) (hq : 0 < q) :
    (q - q⁻¹) * (q - q⁻¹ - 2) = 0 ↔ q = 1 ∨ q = 1 + Real.sqrt 2 := by
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have s0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  have s1 : 1 < Real.sqrt 2 := by nlinarith
  rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]
  constructor
  · rintro (h0 | h0)
    · left
      have : (q - 1) * (q + 1) = 0 := by linear_combination q * h0 + hqi
      rcases mul_eq_zero.mp this with h1 | h1
      · linarith
      · linarith
    · right
      have : (q - 1 - Real.sqrt 2) * (q - 1 + Real.sqrt 2) = 0 := by
        linear_combination q * h0 + hqi - s2
      rcases mul_eq_zero.mp this with h1 | h1
      · linarith
      · nlinarith
  · rintro (rfl | rfl)
    · left; norm_num
    · right
      have hpos : 0 < 1 + Real.sqrt 2 := by linarith
      have key : (1 + Real.sqrt 2) * ((1 + Real.sqrt 2) - (1 + Real.sqrt 2)⁻¹ - 2) = 0 := by
        have hi : (1 + Real.sqrt 2) * (1 + Real.sqrt 2)⁻¹ = 1 := mul_inv_cancel₀ hpos.ne'
        linear_combination s2 - hi
      rcases mul_eq_zero.mp key with h1 | h1
      · linarith
      · linarith

/-- **`ħ_q` at the silver mean**: `(1 - (1+√2)⁻¹)² = 6 - 4√2`, a number in `(0, 1)`. -/
theorem hbar_sq_silver_real :
    (1 - (1 + Real.sqrt 2)⁻¹) ^ 2 = 6 - 4 * Real.sqrt 2 ∧
    0 < 6 - 4 * Real.sqrt 2 ∧ 6 - 4 * Real.sqrt 2 < 1 := by
  have s2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have s0 : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  have hinv : (1 + Real.sqrt 2)⁻¹ = Real.sqrt 2 - 1 := by
    apply inv_eq_of_mul_eq_one_right
    linear_combination s2
  refine ⟨?_, by nlinarith, by nlinarith⟩
  rw [hinv]
  linear_combination s2

end Archimedean

end QOU.Nuclear.SilverRatioBetaDecayNull
