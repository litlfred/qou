/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.OcneanuTrace
import QOU.Nuclear.ContactDependentBudgetConjecture
import Mathlib.Tactic

/-!
# The bond-share conjecture: what the trace proves, what it refutes, and the budget clash

Bean `qou-iqgk`, target `conj:bond-share-is-contact-count`. Probe, preregistered first:
`computations/probes/bond_share_tree_vs_cycle/` (exact, generic `q, z`).

The conjecture says every bond carries one share, whatever the degrees of its two nucleons.
Its carrier `BondShareIsContactCount share s` only asks that a function be constant; it never
says what `share` is in the model. The one reading the corpus defines is the factor a bond
letter puts on the Markov (vacuum-ring) trace. On that reading this file proves three things.

* **Tree bonds (proved).** `tr_bond_fresh` — a bond from a fresh strand to *any* old strand,
  written `v⁻¹ · g n · v` with `v` in the old algebra `H n`, multiplies the trace by `z`, for
  every `x ∈ H n`. The factor does not depend on `v`, so not on which nucleon the bond lands
  on, nor on that nucleon's degree (`tr_bond_fresh_indep`). Same for the negative crossing with
  `zinv`. Proof: the trace property moves `v` round, and the Markov rule applies.
* **Cycle bonds (refuted).** `tr_close_cycle` — on the path `g 0 · g 1` (bonds 1–2, 2–3), the
  letter `g 0` closes a cycle, and
  `tr (g0 g1 g0) − z · tr (g0 g1) = −z · (z − q)(z + q⁻¹)`. So the closing bond's factor is not
  `z` unless the trace is one of the degenerate values `z = q`, `z = −q⁻¹`. At the corpus value
  `(q² + 1) z = q³` the defect is nonzero (`close_cycle_defect_ne_zero_corpus`).
* **The carrier is a definition (proved).** `bondShareIsContactCount_const` — the class is
  inhabited by the constant function for every `s`, so it says nothing about binding until
  `share` is tied to a model quantity.

The port-budget clash of the scored row (share `1/2` needs budget `6`; P1 + P2 force `3`) is
proved in `QOU.Nuclear.PortBudgetClash`.

Division-free throughout; `qi` is a two-sided inverse of `q` given as data (§7c). No measured
value enters.
-/

namespace QOU.Nuclear.BondShareTreeVsCycle

open QOU.MathlibExt.OcneanuTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-! ## Tree bonds: a bond to a fresh strand has factor `z`, wherever it lands -/

/-- **A bond to a fresh strand multiplies the trace by `z`, whichever old strand it joins.**
`v⁻¹ g_n v` is the bond letter `g_n` moved by any old braid `v ∈ H n`; `x ∈ H n` is the
network already built. -/
theorem tr_bond_fresh (n : ℕ) {x v vinv : A} (hx : x ∈ T.H n) (hv : v ∈ T.H n)
    (hvi : vinv ∈ T.H n) (hvv : vinv * v = 1) :
    T.tr (x * (vinv * T.g n * v)) = T.z * T.tr x := by
  have hmem : v * x * vinv ∈ T.H n := mul_mem (mul_mem hv hx) hvi
  have e1 : x * (vinv * T.g n * v) = (x * vinv * T.g n) * v := by simp only [mul_assoc]
  have e2 : v * (x * vinv * T.g n) = (v * x * vinv) * T.g n := by simp only [mul_assoc]
  rw [e1, T.tr_mul_comm, e2, T.markov n _ hmem, T.tr_mul_comm (v * x) vinv, ← mul_assoc, hvv,
    one_mul]

/-- The same for a negative crossing: factor `zinv`. -/
theorem tr_bond_fresh_inv (n : ℕ) {x v vinv : A} (hx : x ∈ T.H n) (hv : v ∈ T.H n)
    (hvi : vinv ∈ T.H n) (hvv : vinv * v = 1) :
    T.tr (x * (vinv * T.ginv n * v)) = T.zinv * T.tr x := by
  have hmem : v * x * vinv ∈ T.H n := mul_mem (mul_mem hv hx) hvi
  have e1 : x * (vinv * T.ginv n * v) = (x * vinv * T.ginv n) * v := by simp only [mul_assoc]
  have e2 : v * (x * vinv * T.ginv n) = (v * x * vinv) * T.ginv n := by simp only [mul_assoc]
  rw [e1, T.tr_mul_comm, e2, T.markov_inv n _ hmem, T.tr_mul_comm (v * x) vinv, ← mul_assoc, hvv,
    one_mul]

/-- **Degree independence on trees.** Two placements `v`, `w` of the same fresh bond give the
same trace: the factor does not see which old nucleon the bond joins, nor its degree. -/
theorem tr_bond_fresh_indep (n : ℕ) {x v vinv w winv : A} (hx : x ∈ T.H n)
    (hv : v ∈ T.H n) (hvi : vinv ∈ T.H n) (hvv : vinv * v = 1)
    (hw : w ∈ T.H n) (hwi : winv ∈ T.H n) (hww : winv * w = 1) :
    T.tr (x * (vinv * T.g n * v)) = T.tr (x * (winv * T.g n * w)) := by
  rw [tr_bond_fresh T n hx hv hvi hvv, tr_bond_fresh T n hx hw hwi hww]

/-! ## Cycle bonds: the closing bond's factor is not `z` -/

/-- **A bond that closes a cycle.** On the path `g 0 · g 1`, the letter `g 0` joins two strands
that are already connected. Under the quadratic relation `g 0 ^ 2 = (q − qi) g 0 + 1` its
defect from the tree factor `z` is `−z (z − q)(z + qi)`. -/
theorem tr_close_cycle {q qi : R} (hqqi : q * qi = 1)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 1 * T.g 0) - T.z * T.tr (T.g 0 * T.g 1)
      = -(T.z * ((T.z - q) * (T.z + qi))) := by
  have h01 : T.tr (T.g 0 * T.g 1) = T.z * T.z := by
    rw [T.markov 1 _ (T.g_mem 0), T.tr_gen, mul_comm]
  have h010 : T.tr (T.g 0 * T.g 1 * T.g 0) = (q - qi) * (T.z * T.z) + T.z := by
    rw [T.tr_mul_comm, ← mul_assoc, hquad, add_mul, one_mul, smul_mul_assoc, map_add, map_smul,
      h01, T.tr_gen, smul_eq_mul]
  rw [h010, h01]
  linear_combination (-(T.z)) * hqqi

/-- The double bond: `g 0` again on `g 0`. Same defect without the leading `z`. -/
theorem tr_double_bond {q qi : R} (hqqi : q * qi = 1)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 0) - T.z * T.tr (T.g 0) = -((T.z - q) * (T.z + qi)) := by
  rw [hquad, map_add, map_smul, T.tr_gen, T.tr_one, smul_eq_mul]
  linear_combination (-1 : R) * hqqi

/-- At the corpus Markov parameter `(q² + 1) z = q³` the cycle defect is a unit multiple of
`q (q⁴ + q² + 1)`: `(q² + 1)² · q · (z − q)(z + qi) = −q (q⁴ + q² + 1)`. -/
theorem close_cycle_defect_corpus {q qi z : R} (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * q * ((z - q) * (z + qi)) = -(q * (q ^ 4 + q ^ 2 + 1)) := by
  linear_combination (q ^ 3 * qi + q ^ 3 * z - q ^ 2 + q * qi + q * z) * hz
    + (-(q ^ 3) - q) * hqqi

/-- **The closing bond is not a tree bond at the corpus trace.** Over a domain, with `q ≠ 0`,
`q⁴ + q² + 1 ≠ 0` and `(q² + 1) z = q³`, the defect `(z − q)(z + qi)` is nonzero. -/
theorem close_cycle_defect_ne_zero_corpus [IsDomain R] {q qi z : R} (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) (hq : q ≠ 0) (hcyc : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (z - q) * (z + qi) ≠ 0 := by
  intro h0
  have := close_cycle_defect_corpus hqqi hz
  rw [h0, mul_zero, eq_comm, neg_eq_zero] at this
  exact mul_ne_zero hq hcyc this

end QOU.Nuclear.BondShareTreeVsCycle

/-! ## The carrier -/

namespace QOU.Nuclear.BondShareTreeVsCycle

open QOU.Nuclear.ContactDependentBudgetConjecture

variable {K : Type*}

/-- **The carrier constrains only a function, not the model.** `BondShareIsContactCount` is
inhabited by the constant function, for every `s`: as written it is a definition of `share`, not
a statement about binding. A restatement has to say which model quantity `share` is. -/
theorem bondShareIsContactCount_const (s : K) :
    BondShareIsContactCount (fun _ : K => s) s :=
  ⟨fun _ => rfl⟩

end QOU.Nuclear.BondShareTreeVsCycle
