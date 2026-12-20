import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Field.Basic


/-!
# QOU.Archimedean.bar_t_duality_substrate — Substrate-level bar T-duality

The bar involution q ↦ q⁻¹ on the substrate parameter induces an
involution on the Descartes-family elliptic curves: 𝓔_q ↔ 𝓔_{q⁻¹}.
This is distinct from the X ↔ z target-space T-duality of a single
curve; it acts on the moduli parameter q.

This file abstracts the bar T-duality at the level of (q, x, y)-tuples:
the involution is just q ↦ q⁻¹ on the parameter axis. We prove the
involution is its own inverse and that its fixed locus on ℝ_{>0} is
{1}.

LaTeX label: `prop:bar-t-duality-aether`

## References

- [leitner2026] §6/bar-t-duality-substrate
- [leitner2026] §6/golden-skew-dual-node
- [leitner2026] §6/bar-self-dual-confinement-band
-/

namespace QOU.Archimedean.BarTDualitySubstrate

/-- The bar involution on the multiplicative group ℝˣ. -/
noncomputable def bar (q : ℝ) : ℝ := q⁻¹

/-- The bar involution is an involution on nonzero reals. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_involutive (q : ℝ) (_ : q ≠ 0) : bar (bar q) = q := by
  unfold bar
  exact inv_inv q

/-- Bar fixes 1: bar 1 = 1. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_one : bar (1 : ℝ) = 1 := by
  unfold bar
  exact inv_one

/-- Bar maps positives to positives. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_pos {q : ℝ} (hq : 0 < q) : 0 < bar q := by
  unfold bar
  exact inv_pos.mpr hq

/-- The unique positive fixed point of bar is 1. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_fixed_point_pos {q : ℝ} (hq : 0 < q) :
    bar q = q ↔ q = 1 := by
  unfold bar
  constructor
  · intro h
    have h1 : q * q = 1 := by
      have hne : q ≠ 0 := ne_of_gt hq
      -- From h : q⁻¹ = q, multiply both sides by q: q * q⁻¹ = q * q, then q*q⁻¹ = 1.
      have : q * q⁻¹ = q * q := by rw [h]
      rw [mul_inv_cancel₀ hne] at this
      linarith
    nlinarith [sq_nonneg (q - 1), sq_nonneg (q + 1)]
  · intro h
    rw [h]
    exact inv_one

/-- Bar is order-reversing on positives. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_lt_iff {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    bar a < bar b ↔ b < a := by
  unfold bar
  exact inv_lt_inv₀ ha hb

/-- A discriminant function f : ℝ → ℝ has a "bar-paired zero locus":
    if f(a) = 0 then (f ∘ bar)(a⁻¹) = 0. This is the abstract content
    of the bar T-duality on discriminants. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_paired_zero_locus
    {f : ℝ → ℝ} {a : ℝ} (ha : 0 < a) (hf : f a = 0) :
    (f ∘ bar) (a⁻¹) = 0 := by
  simp only [Function.comp_apply, bar, inv_inv]
  exact hf

/-- **Substrate-level bar T-duality** (Proposition):

    The bar involution bar : ℝ → ℝ on the substrate parameter is
    self-inverse, fixes 1, and is order-reversing on positives.
    Any zero of a "discriminant" function f at q = a is bar-paired
    to a zero of f ∘ bar at q = a⁻¹. -/
-- Ref: [leitner2026] §6/bar-t-duality-substrate
theorem bar_t_duality_substrate :
    (∀ q : ℝ, q ≠ 0 → bar (bar q) = q) ∧
    bar 1 = 1 ∧
    (∀ a b : ℝ, 0 < a → 0 < b → (bar a < bar b ↔ b < a)) ∧
    (∀ {f : ℝ → ℝ} {a : ℝ}, 0 < a → f a = 0 → (f ∘ bar) (a⁻¹) = 0) :=
  ⟨bar_involutive, bar_one,
    fun _ _ ha hb => bar_lt_iff ha hb,
    fun ha hf => bar_paired_zero_locus ha hf⟩

/-! ## The Descartes family in the spacetime ratio `z`

The Weierstrass coefficients of the Descartes curve are polynomials in
`z = s - s⁻¹` (`s = √q`); the bar involution sends `s ↦ s⁻¹`, hence
`z ↦ -z`.  The statements below are the three claims of the proposition
in that variable, over any ordered field. -/

section DescartesZ

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Weierstrass coefficient `p(z) = (2z² + z + 2)/3`. -/
def weierP (z : K) : K := (2 * z ^ 2 + z + 2) / 3

/-- Weierstrass coefficient `r(z) = 5(4z³ + 3z² + 3z + 4)/27`. -/
def weierR (z : K) : K := 5 * (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) / 27

/-- The spacetime ratio `z = s - s⁻¹`. -/
def zOf (s : K) : K := s - s⁻¹

/-- The bar involution `s ↦ s⁻¹` reflects the spacetime ratio. -/
theorem zOf_inv (s : K) : zOf s⁻¹ = -zOf s := by
  unfold zOf; rw [inv_inv]; ring

/-- `r(z) = 5(z + 1)(4z² - z + 4)/27`. -/
theorem weierR_factor (z : K) :
    weierR z = 5 * (z + 1) * (4 * z ^ 2 - z + 4) / 27 := by
  unfold weierR; ring

/-- `p(z) > 0` for every `z`. -/
theorem weierP_pos (z : K) : 0 < weierP z := by
  unfold weierP
  have : 0 < 2 * z ^ 2 + z + 2 := by nlinarith [sq_nonneg (4 * z + 1)]
  positivity

/-- The only zero of `r` is `z = -1` (the golden node `s = 1/φ`). -/
theorem weierR_eq_zero_iff (z : K) : weierR z = 0 ↔ z = -1 := by
  rw [weierR_factor]
  have hq : 0 < 4 * z ^ 2 - z + 4 := by nlinarith [sq_nonneg (8 * z - 1)]
  constructor
  · intro h
    have h' : (z + 1) * (4 * z ^ 2 - z + 4) = 0 := by
      have : 5 * (z + 1) * (4 * z ^ 2 - z + 4) = 0 := by
        field_simp at h; linarith
      nlinarith
    rcases mul_eq_zero.mp h' with h1 | h1
    · linarith
    · linarith
  · intro h; subst h; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `z = -1` means `s² + s - 1 = 0` for `s ≠ 0`. -/
theorem zOf_eq_neg_one_iff {s : K} (hs : s ≠ 0) :
    zOf s = -1 ↔ s ^ 2 + s - 1 = 0 := by
  unfold zOf
  constructor
  · intro h
    have : s * (s - s⁻¹) = s * (-1) := by rw [h]
    field_simp at this; linear_combination this
  · intro h
    field_simp; linear_combination h

/-- The discriminant `Δ = -4p³ - 27r²` is negative for every `z`, so every
    fibre of the Descartes family over the real `z`-line is non-degenerate. -/
theorem descartes_disc_neg (z : K) :
    -4 * weierP z ^ 3 - 27 * weierR z ^ 2 < 0 := by
  have hp := weierP_pos z
  have h3 : 0 < weierP z ^ 3 := by positivity
  nlinarith [sq_nonneg (weierR z)]

/-- **Bar T-duality of the Descartes family in `z`** (the three claims of
    `prop:bar-t-duality-aether`):
    the bar involution reflects `z`; the coefficient `r` vanishes exactly at
    `z = -1`, so its reflection vanishes exactly at `z = 1` (the golden pair);
    `p > 0`; and the discriminant is negative on the whole `z`-line. -/
theorem bar_t_duality_descartes :
    (∀ s : K, zOf s⁻¹ = -zOf s) ∧
    (∀ z : K, weierR z = 0 ↔ z = -1) ∧
    (∀ z : K, weierR (-z) = 0 ↔ z = 1) ∧
    (∀ z : K, 0 < weierP z) ∧
    (∀ z : K, -4 * weierP z ^ 3 - 27 * weierR z ^ 2 < 0) := by
  refine ⟨zOf_inv, weierR_eq_zero_iff, fun z => ?_, weierP_pos, descartes_disc_neg⟩
  rw [weierR_eq_zero_iff]; constructor <;> intro h <;> linarith

end DescartesZ

end QOU.Archimedean.BarTDualitySubstrate
