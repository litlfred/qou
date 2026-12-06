import Mathlib.Tactic

/-!
# Framing, twist and the chiral step as one grading (generic ring, no order, no numerics)

Human statement. For the two-row Young diagram with rows `a ≥ b`, put `n = a + b` strands and
`m = a − b` (twice the total spin).  Let `C(a, b)` be its content sum.  Then

* `contentSum_four`  : `4·C = n(n−1) + m(m+2) − 3n`.  In the variable `s` with `q = s²`
  (so `θ_m = s^{m(m+2)}` is the ribbon element on the spin `m/2` irreducible and `θ₁ = s³`),
  the full twist `Δ² = q^{2C} = s^{4C}` equals `s^{n(n−1)}·θ_m / θ₁ⁿ`  (`twist_eq_framing`):
  twist and framing differ by one scalar that depends only on the strand count `n`.
* `inv_hecke` : if a unit `u` satisfies the Hecke relation `u² = h·u + 1` with `h` commuting
  with `u`, then `u⁻¹` satisfies it with `h ↦ −h`.  With `h = q − q⁻¹` this is the bar
  involution (the chiral step `σ ↦ σ⁻¹`, `q ↦ q⁻¹`): an automorphism, not a step of the grading.
* `zD_framing`, `zD_ratio`, `trace_inv` : the convention-D edge share
  `z_D = q³/(q²+1) = q^{1/2}·θ_{1/2}/[2]`, `z_D(q)/z_D(q⁻¹) = q⁴`, `tr(σ⁻¹) = z_D(q⁻¹)`.
* `qint_bar` : the quantum integer `[n]` is bar-even.
* `jackson_ratio` : the Jackson ball moment `(1−p³)/(1−p⁵)` at `p = q²` equals `q⁻²·[3]/[5]`.

No numerical value of `q` enters.  The base ring is a generic field (§7c): only division is
used, no ordering.
-/

namespace QOU.Core.FramingGrading

/-- Content sum of the two-row diagram with rows `a` and `b`. -/
def contentSum (a b : ℕ) : ℤ :=
  (∑ j ∈ Finset.range a, (j : ℤ)) + ∑ j ∈ Finset.range b, ((j : ℤ) - 1)

lemma sum_range_id_two (a : ℕ) :
    (∑ j ∈ Finset.range a, (j : ℤ)) * 2 = a * (a - 1) := by
  induction a with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, add_mul, ih]; push_cast; ring

lemma sum_range_pred_two (b : ℕ) :
    (∑ j ∈ Finset.range b, ((j : ℤ) - 1)) * 2 = b * (b - 3) := by
  induction b with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, add_mul, ih]; push_cast; ring

/-- `4·C = n(n−1) + m(m+2) − 3n`, `n = a + b`, `m = a − b`. -/
theorem contentSum_four (a b : ℕ) :
    4 * contentSum a b =
      ((a : ℤ) + b) * (((a : ℤ) + b) - 1) + ((a : ℤ) - b) * (((a : ℤ) - b) + 2)
        - 3 * ((a : ℤ) + b) := by
  have h1 := sum_range_id_two a
  have h2 := sum_range_pred_two b
  unfold contentSum
  nlinarith [h1, h2]

/-- Full twist `s^{4C}` = `s^{n(n−1)} · s^{m(m+2)} / s^{3n}`: twist = framing up to a scalar in `n`. -/
theorem twist_eq_framing {R : Type*} [Field R] (s : R) (hs : s ≠ 0) (a b : ℕ) :
    s ^ (4 * contentSum a b) =
      s ^ (((a : ℤ) + b) * (((a : ℤ) + b) - 1)) * s ^(((a : ℤ) - b) * (((a : ℤ) - b) + 2))
        / s ^ (3 * ((a : ℤ) + b)) := by
  rw [contentSum_four, zpow_sub₀ hs, zpow_add₀ hs]

/-- The bar involution: `u⁻¹` satisfies the Hecke relation with `h ↦ −h`. -/
theorem inv_hecke {A : Type*} [Ring A] (u : Aˣ) (h : A) (hc : Commute h (u : A))
    (hu : (u : A) ^ 2 = h * u + 1) :
    ((u⁻¹ : Aˣ) : A) ^ 2 = (-h) * ((u⁻¹ : Aˣ) : A) + 1 := by
  set v : A := ((u⁻¹ : Aˣ) : A) with hv
  have e2 : v * (u : A) = 1 := u.inv_mul
  have hvh : v * h = h * v := (hc.units_inv_right).eq.symm
  have hu' : (u : A) * u = h * u + 1 := by rw [← pow_two]; exact hu
  have e : v * v * ((u : A) * u) = v * v * (h * u + 1) := by rw [hu']
  have l : v * v * ((u : A) * u) = 1 := by
    calc v * v * ((u : A) * u) = v * (v * u) * u := by noncomm_ring
      _ = 1 := by rw [e2, mul_one, e2]
  have r : v * v * (h * u + 1) = h * v + v * v := by
    have c1 : v * v * h = h * v * v := by rw [mul_assoc, hvh, ← mul_assoc, hvh]
    calc v * v * (h * u + 1) = v * v * h * u + v * v := by noncomm_ring
      _ = h * v * v * u + v * v := by rw [c1]
      _ = h * v + v * v := by rw [mul_assoc (h * v) v u, e2, mul_one]
  have key : v * v = 1 - h * v := by
    have := l.symm.trans (e.trans r)
    exact eq_sub_of_add_eq (by rw [add_comm]; exact this.symm)
  rw [pow_two, key]; noncomm_ring

section Field
variable {R : Type*} [Field R]

/-- The convention-D Markov parameter `z_D = q³/(q²+1)`. -/
def zD (q : R) : R := q ^ 3 / (q ^ 2 + 1)

/-- `z_D = q^{1/2} θ_{1/2} / [2]` with `q = s²`, `θ_{1/2} = s³`, `[2] = q + q⁻¹`. -/
theorem zD_framing (s : R) (hs : s ≠ 0) (h4 : s ^ 4 + 1 ≠ 0) :
    zD (s ^ 2) = s * s ^ 3 / (s ^ 2 + (s ^ 2)⁻¹) := by
  have hne : s ^ 2 + (s ^ 2)⁻¹ ≠ 0 := by
    have : s ^ 2 + (s ^ 2)⁻¹ = (s ^ 4 + 1) / s ^ 2 := by field_simp; try ring
    rw [this]; exact div_ne_zero h4 (pow_ne_zero 2 hs)
  have h2 : (s ^ 2) ^ 2 + 1 ≠ 0 := by
    have : (s ^ 2) ^ 2 + 1 = s ^ 4 + 1 := by ring
    rw [this]; exact h4
  unfold zD
  rw [div_eq_div_iff h2 hne]
  field_simp
  try ring

theorem zD_ratio (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    zD q / zD q⁻¹ = q ^ 4 := by
  have h' : (q ⁻¹) ^ 2 + 1 ≠ 0 := by
    have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
    have : (q⁻¹) ^ 2 + 1 = (1 + q ^ 2) / q ^ 2 := by field_simp
    rw [this]; exact div_ne_zero h1 (pow_ne_zero 2 hq)
  have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  unfold zD
  field_simp
  try ring

/-- `tr(σ⁻¹) = tr(σ) − h = z_D(q⁻¹)` with `h = q − q⁻¹`. -/
theorem trace_inv (q : R) (hq : q ≠ 0) (h : q ^ 2 + 1 ≠ 0) :
    zD q - (q - q⁻¹) = zD q⁻¹ := by
  have h' : (q ⁻¹) ^ 2 + 1 ≠ 0 := by
    have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
    have : (q⁻¹) ^ 2 + 1 = (1 + q ^ 2) / q ^ 2 := by field_simp
    rw [this]; exact div_ne_zero h1 (pow_ne_zero 2 hq)
  have h1 : 1 + q ^ 2 ≠ 0 := by rwa [add_comm]
  unfold zD
  field_simp
  try ring

/-- Quantum integer `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
def qint (q : R) (n : ℕ) : R := (q ^ n - (q⁻¹) ^ n) / (q - q⁻¹)

/-- `[n]` is bar-even. -/
theorem qint_bar (q : R) (n : ℕ) : qint q⁻¹ n = qint q n := by
  unfold qint
  rw [inv_inv, show q ^ n - (q⁻¹) ^ n = -((q⁻¹) ^ n - q ^ n) by ring,
    show q - q⁻¹ = -(q⁻¹ - q) by ring, neg_div_neg_eq]

/-- Jackson ball moment at `p = q²`: `(1−p³)/(1−p⁵) = q⁻²·[3]/[5]`. -/
theorem jackson_ratio (q : R) (hq : q ≠ 0) (h2 : q ^ 2 ≠ 1) (h10 : q ^ 10 ≠ 1) :
    (1 - (q ^ 2) ^ 3) / (1 - (q ^ 2) ^ 5) = (q⁻¹) ^ 2 * (qint q 3 / qint q 5) := by
  have a : q ^ 2 - 1 ≠ 0 := fun h => h2 (by linear_combination h)
  have b : q ^ 10 - 1 ≠ 0 := fun h => h10 (by linear_combination h)
  have c : 1 - (q ^ 2) ^ 5 ≠ 0 := by
    intro h; apply b; linear_combination (-1 : R) * h
  have e1 : q - q⁻¹ = (q ^ 2 - 1) / q := by field_simp
  have e3 : q ^ 3 - (q⁻¹) ^ 3 = (q ^ 6 - 1) / q ^ 3 := by field_simp
  have e5 : q ^ 5 - (q⁻¹) ^ 5 = (q ^ 10 - 1) / q ^ 5 := by field_simp
  unfold qint
  rw [e1, e3, e5]
  have c' : 1 - q ^ 10 ≠ 0 := by intro h; apply b; linear_combination (-1 : R) * h
  field_simp
  ring

end Field

end QOU.Core.FramingGrading
