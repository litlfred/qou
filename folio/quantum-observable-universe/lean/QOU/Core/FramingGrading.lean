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
  `z_D = q³/(q²+1) = q^{1/2}·θ_{1/2}/[2]`, `z_D(q)/z_D(q⁻¹) = q⁴`, `tr(σ⁻¹) = z_D(q⁻¹)`, each
  with the denominators `q²+1`, `q⁻²+1`, `[2]` cleared.
* `qint_bar` : the quantum integer `[n]` (Laurent form `Σ_{i<n} qⁱq⁻⁽ⁿ⁻¹⁻ⁱ⁾`) is bar-even.
* `jackson_ratio` : the Jackson ball moment `(1−p³)/(1−p⁵)` at `p = q²` equals `q⁻²·[3]/[5]`
  (cleared: `(1−p³)·q²·[5] = (1−p⁵)·[3]`).

No numerical value of `q` enters.  The base ring is a generic commutative ring with `q` a unit
(§7c); the rational identities are stated with their denominators cleared, so no division and no
ordering is used.  The twist identity holds in any commutative group (the units of the ring).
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

/-- Full twist `s^{4C}` = `s^{n(n−1)} · s^{m(m+2)} / s^{3n}`: twist = framing up to a scalar in `n`.
Stated in any commutative group (for instance the units `Rˣ` of the ring, `s` invertible). -/
theorem twist_eq_framing {G : Type*} [CommGroup G] (s : G) (a b : ℕ) :
    s ^ (4 * contentSum a b) =
      s ^ (((a : ℤ) + b) * (((a : ℤ) + b) - 1)) * s ^(((a : ℤ) - b) * (((a : ℤ) - b) + 2))
        / s ^ (3 * ((a : ℤ) + b)) := by
  rw [contentSum_four, zpow_sub, zpow_add, div_eq_mul_inv]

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

section Ring
variable {R : Type*} [CommRing R]

local notation "ι" q => ((q⁻¹ : Rˣ) : R)

/-- `z_D = q^{1/2} θ_{1/2} / [2]` with `q = s²`, `θ_{1/2} = s³`, `[2] = q + q⁻¹`, where
`z_D(q) = q³/(q²+1)`; cleared: `q³·[2] = s·s³·(q²+1)`. -/
theorem zD_framing (s : Rˣ) :
    ((s : R) ^ 2) ^ 3 * ((s : R) ^ 2 + (ι s) ^ 2) = (s : R) * (s : R) ^ 3 * (((s : R) ^ 2) ^ 2 + 1) := by
  have h : (s : R) * (ι s) = 1 := s.mul_inv
  linear_combination ((s : R) ^ 5 * (ι s) + (s : R) ^ 4) * h

/-- `z_D(q) = q⁴·z_D(q⁻¹)`, cleared: `q³(q⁻²+1) = q⁴·q⁻³·(q²+1)`. -/
theorem zD_ratio (q : Rˣ) :
    (q : R) ^ 3 * ((ι q) ^ 2 + 1) = (q : R) ^ 4 * ((ι q) ^ 3 * ((q : R) ^ 2 + 1)) := by
  have h : (q : R) * (ι q) = 1 := q.mul_inv
  linear_combination (-(q : R) ^ 5 * (ι q) ^ 2 - (q : R) ^ 4 * (ι q) - (q : R) ^ 3 * (ι q) ^ 2
    - (q : R) ^ 3) * h

/-- `tr(σ⁻¹) = tr(σ) − h = z_D(q⁻¹)` with `h = q − q⁻¹`, cleared by `(q²+1)(q⁻²+1)`. -/
theorem trace_inv (q : Rˣ) :
    (q : R) ^ 3 * ((ι q) ^ 2 + 1) - ((q : R) - ι q) * (((q : R) ^ 2 + 1) * ((ι q) ^ 2 + 1)) =
      (ι q) ^ 3 * ((q : R) ^ 2 + 1) := by
  have h : (q : R) * (ι q) = 1 := q.mul_inv
  linear_combination ((q : R) - ι q) * h

/-- Quantum integer `[n] = Σ_{i<n} qⁱ (q⁻¹)^(n-1-i)`, the Laurent form of `(qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
def qint (q : Rˣ) (n : ℕ) : R := ∑ i ∈ Finset.range n, (q : R) ^ i * (ι q) ^ (n - 1 - i)

/-- the cleared-denominator definition: `[n]·(q − q⁻¹) = qⁿ − q⁻ⁿ`. -/
theorem qint_mul_sub (q : Rˣ) (n : ℕ) : qint q n * ((q : R) - ι q) = (q : R) ^ n - (ι q) ^ n := by
  unfold qint; exact geom_sum₂_mul _ _ n

/-- `[n]` is bar-even. -/
theorem qint_bar (q : Rˣ) (n : ℕ) : qint q⁻¹ n = qint q n := by
  unfold qint
  rw [inv_inv, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi : i < n := Finset.mem_range.mp hi
  rw [show n - 1 - (n - 1 - i) = i by omega, mul_comm]

/-- Jackson ball moment at `p = q²`: `(1−p³)/(1−p⁵) = q⁻²·[3]/[5]`, cleared:
`(1−p³)·[5]·q² = (1−p⁵)·[3]`. -/
theorem jackson_ratio (q : Rˣ) :
    (1 - ((q : R) ^ 2) ^ 3) * qint q 5 * (q : R) ^ 2 = (1 - ((q : R) ^ 2) ^ 5) * qint q 3 := by
  have h : (q : R) * (ι q) = 1 := q.mul_inv
  unfold qint
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  linear_combination (-(q : R) ^ 8 * (ι q) ^ 2 - (q : R) ^ 7 * (ι q) ^ 3 - (q : R) ^ 7 * (ι q)
    - (q : R) ^ 6 * (ι q) ^ 2 - (q : R) ^ 6 - (q : R) ^ 5 * (ι q) + (q : R) ^ 3 * (ι q)
    + (q : R) ^ 2 * (ι q) ^ 2 + (q : R) ^ 2 + (q : R) * (ι q) ^ 3 + (q : R) * (ι q) + (ι q) ^ 2
    + 1 - (q : R) ^ 10) * h

end Ring

end QOU.Core.FramingGrading
