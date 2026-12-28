/-
Copyright (c) 2026 litlfred. All rights reserved.

# q-Bessel contiguity ⟹ the `c_k` coefficient recurrence; C-finite as a degeneration

The algebraic skeleton of the "derive the `c_k` recurrence from q-Bessel
contiguity" result (compute:
`computations/qbeta/qbeta_qbessel_contiguity_cfinite.py`;
audit: `docs/audits/2026-06-13-reeb-phase-qbessel-identification.md`).

The Hahn–Exton q-Bessel function `J_ν(x;q)` (the matrix coefficient of `E_q(2)`,
Vaksman–Korogodsky 1989 / Koelink 1994) has power-series coefficients

    c_k = (−1)^k q^{k(k−1)/2} / [(q;q)_k (q^{ν+1};q)_k]

satisfying the **exact first-order q-recurrence** (verified to `<1e-40` in the
compute), with `a := q^{ν+1}`:

    c_{k+1} · (1 − q^{k+1})(1 − a q^k) = −q^k · c_k.                    (★)

(★) is **first-order with `q^k`-dependent coefficients** — i.e. the `c_k` are
**q-holonomic**, NOT C-finite. A constant-coefficient (C-finite) recurrence is
the special **degeneration** that occurs only when the ratio is `k`-independent
(the rational / `q → 1` limit). This is exactly why PR #1839 found **no
low-order constant-coefficient recurrence** for the canonical `c_2..c_10`, while
the pole/dominant-root structure survives — the kernel `R` of `F(qξ)=R·F(ξ)`
(`QOU/QBeta/RationalCoeffRecurrence.lean`) is the q-Bessel q-difference
operator, not a rational degeneration.

This file proves: (1) (★) ⟹ the closed product form of the coefficients
(first-order q-holonomic); (2) the C-finite degeneration (constant ratio ⟹
geometric). The order-2 C-finite pole structure is in
`RationalCoeffRecurrence.pole_reciprocal_is_char_root`.

Generic base ring `[CommRing K]` (no archimedean structure — `q`, `a` are formal
fibre parameters; cf. AGENTS.md §7c). Division is `Ring.inverse`, and each
non-degeneracy hypothesis is `IsUnit` (over a field: `≠ 0`). Sorry-free.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

open scoped BigOperators

namespace QBesselContiguityRecurrence

variable {K : Type*} [CommRing K]

/-- **First-order linear recurrence ⟹ product solution.** If `c_{k+1} = r_k · c_k`
for all `k`, then `c_k = c_0 · ∏_{j<k} r_j`. -/
theorem first_order_solution (r c : ℕ → K)
    (h : ∀ k, c (k + 1) = r k * c k) (k : ℕ) :
    c k = c 0 * ∏ j ∈ Finset.range k, r j := by
  induction k with
  | zero => simp
  | succ n ih => rw [h, ih, Finset.prod_range_succ]; ring

/-- The Hahn–Exton q-Bessel coefficient ratio `r_k = −q^k / [(1−q^{k+1})(1−a q^k)]`
(with `a = q^{ν+1}`). The `q^k`-dependence is what makes the `c_k` q-holonomic
rather than C-finite. -/
noncomputable def qbesselRatio (q a : K) (k : ℕ) : K :=
  -q ^ k * Ring.inverse ((1 - q ^ (k + 1)) * (1 - a * q ^ k))

/-- **q-Bessel contiguity ⟹ closed-form coefficients (q-holonomic).** From the
first-order q-recurrence (★) and the non-degeneracy of its denominators, the
coefficients are the q-hypergeometric product `c_k = c_0 · ∏_{j<k} r_j`. -/
theorem qbessel_coeff_closed_form (q a : K) (c : ℕ → K)
    (hD : ∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ k)))
    (hrec : ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ k)) = -q ^ k * c k)
    (k : ℕ) :
    c k = c 0 * ∏ j ∈ Finset.range k, qbesselRatio q a j := by
  refine first_order_solution (qbesselRatio q a) c (fun n => ?_) k
  have hi := Ring.mul_inverse_cancel _ (hD n)
  rw [qbesselRatio]
  linear_combination (Ring.inverse ((1 - q ^ (n + 1)) * (1 - a * q ^ n))) * hrec n
    - c (n + 1) * hi

/-- **C-finite degeneration.** When the ratio is a *constant* `ρ` (the rational /
`q → 1` limit), the sequence is geometric `c_k = c_0 · ρ^k` — C-finite of order 1
with characteristic root `ρ`. The genuine q-Bessel case has the `q^k`-dependent
ratio `qbesselRatio` above and is therefore NOT of this form: it is q-holonomic,
which is why the canonical `c_k` admit no low-order constant-coefficient
recurrence (#1839). -/
theorem geometric_of_constant_ratio (r c : ℕ → K) (ρ : K)
    (hconst : ∀ k, r k = ρ) (hrec : ∀ k, c (k + 1) = r k * c k) (k : ℕ) :
    c k = c 0 * ρ ^ k := by
  rw [first_order_solution r c hrec k]
  simp [hconst, Finset.prod_const, Finset.card_range]

/-- **Factorisation behind the second-order q-difference equation `☆`.** The
middle coefficient of the q-Bessel q-difference equation factors into the `★`
denominator: with `a = q^{ν+1}` (so `q^ν · q = a`),
`a·q^{2k+1} − q^{k+1} − a·q^k + 1 = (1 − q^{k+1})(1 − a·q^k)`. This is the purely
algebraic reason the *second-order* operator reduces to the *first-order* (★). -/
theorem qbessel_second_order_factor (q a : K) (k : ℕ) :
    a * q ^ (2 * k + 1) - q ^ (k + 1) - a * q ^ k + 1
      = (1 - q ^ (k + 1)) * (1 - a * q ^ k) := by
  ring

/-- **Second-order q-difference equation `☆`, coefficient form.** The Hahn–Exton
q-Bessel generating function `g(w) = Σ c_k w^k` satisfies
`q^ν·g(q²w) − (1+q^ν−w)·g(qw) + g(w) = 0` (the function-level q-Bessel equation;
verified to 60 dps in
`computations/qbeta/qbessel_second_order_qdifference_equation.py`).
Its `w^{k+1}` coefficient is the relation below, which follows from the
first-order `★` via `qbessel_second_order_factor`. The "second order" is the
q-difference order (three q-shifts `w, qw, q²w`); on the coefficients it collapses
to the consecutive-`c_k` relation, so this and `★` are equivalent. -/
theorem qbessel_second_order_recurrence (q a : K) (c : ℕ → K)
    (hrec : ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ k)) = -q ^ k * c k)
    (k : ℕ) :
    (a * q ^ (2 * k + 1) - q ^ (k + 1) - a * q ^ k + 1) * c (k + 1)
      + q ^ k * c k = 0 := by
  rw [qbessel_second_order_factor]
  linear_combination hrec k

/-- **Finite `q`-Pochhammer symbol** `(x; q)_k = ∏_{j<k} (1 - x q^j)`. -/
def qPochhammer (x q : K) (k : ℕ) : K :=
  ∏ j ∈ Finset.range k, (1 - x * q ^ j)

@[simp] theorem qPochhammer_zero (x q : K) : qPochhammer x q 0 = 1 := by
  simp [qPochhammer]

theorem qPochhammer_succ (x q : K) (k : ℕ) :
    qPochhammer x q (k + 1) = qPochhammer x q k * (1 - x * q ^ k) := by
  simp [qPochhammer, Finset.prod_range_succ]

/-- Explicit power-series coefficient of Jackson's first-kind `q`-Bessel function
`J_ν^{(1)}(x; q)` (with `a = q^ν`): `A_k = (-1)^k / ((q; q)_k (a q; q)_k)`. -/
noncomputable def jacksonFirstCoeff (q a : K) (k : ℕ) : K :=
  (-1 : K) ^ k * Ring.inverse (qPochhammer q q k * qPochhammer (a * q) q k)

/-- **Forward first-kind Jackson `q`-Bessel contiguity in index `k`.**
The explicit `q`-Pochhammer power-series coefficients `jacksonFirstCoeff q a k` satisfy the
first-order `q`-holonomic recurrence `A_{k+1} (1 - q^{k+1})(1 - a q^{k+1}) = -A_k`. -/
theorem jacksonFirstCoeff_recurrence (q a : K) (k : ℕ)
    (hD : IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))) :
    jacksonFirstCoeff q a (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))
      = -jacksonFirstCoeff q a k := by
  unfold jacksonFirstCoeff
  rw [qPochhammer_succ, qPochhammer_succ]
  have hden :
      (qPochhammer q q k * (1 - q * q ^ k)) * (qPochhammer (a * q) q k * (1 - a * q * q ^ k))
        = (qPochhammer q q k * qPochhammer (a * q) q k)
          * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) := by
    rw [show q * q ^ k = q ^ (k + 1) by rw [← pow_succ'],
      show a * q * q ^ k = a * q ^ (k + 1) by rw [mul_assoc, ← pow_succ']]
    ring
  have hi := Ring.inverse_mul_cancel _ hD
  rw [hden, Ring.mul_inverse_rev]
  linear_combination (-(-1 : K) ^ k * Ring.inverse (qPochhammer q q k * qPochhammer (a * q) q k))
    * hi

/-- **Jackson's First Kind q-Bessel coefficient ratio.**
Associated with the quantum hyperbolic plane `SU_q(1,1)`, its ratio is
`r_k = -1 / [(1-q^{k+1})(1-a q^{k+1})]` (with `a = q^ν`).
-/
noncomputable def qbesselFirstKindRatio (q a : K) (k : ℕ) : K :=
  -1 * Ring.inverse ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))

/-- **Jackson's First Kind q-Bessel contiguity.** -/
theorem qbessel_first_kind_coeff_closed_form (q a : K) (c : ℕ → K)
    (hD : ∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))))
    (hrec : ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) = -c k)
    (k : ℕ) :
    c k = c 0 * ∏ j ∈ Finset.range k, qbesselFirstKindRatio q a j := by
  refine first_order_solution (qbesselFirstKindRatio q a) c (fun n => ?_) k
  have hi := Ring.mul_inverse_cancel _ (hD n)
  rw [qbesselFirstKindRatio]
  linear_combination (Ring.inverse ((1 - q ^ (n + 1)) * (1 - a * q ^ (n + 1)))) * hrec n
    - c (n + 1) * hi

/-- Explicit power-series coefficient of Jackson's second-kind `q`-Bessel function
`J_ν^{(2)}(x; q)` (with `a = q^ν`, so `a^k q^{k²} = q^{k(k+ν)}`):
`B_k = (-1)^k a^k q^{k²} / ((q; q)_k (a q; q)_k)`. -/
noncomputable def jacksonSecondCoeff (q a : K) (k : ℕ) : K :=
  ((-1 : K) ^ k * a ^ k * q ^ (k ^ 2)) * Ring.inverse (qPochhammer q q k * qPochhammer (a * q) q k)

/-- **Forward second-kind Jackson `q`-Bessel contiguity in index `k`.**
The explicit `q`-Pochhammer power-series coefficients `jacksonSecondCoeff q a k` satisfy the
first-order `q`-holonomic recurrence `B_{k+1} (1 - q^{k+1})(1 - a q^{k+1}) = -(a q^{2k+1}) B_k`. -/
theorem jacksonSecondCoeff_recurrence (q a : K) (k : ℕ)
    (hD : IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))) :
    jacksonSecondCoeff q a (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))
      = -(a * q ^ (2 * k + 1)) * jacksonSecondCoeff q a k := by
  unfold jacksonSecondCoeff
  rw [qPochhammer_succ, qPochhammer_succ]
  have hden :
      (qPochhammer q q k * (1 - q * q ^ k)) * (qPochhammer (a * q) q k * (1 - a * q * q ^ k))
        = (qPochhammer q q k * qPochhammer (a * q) q k)
          * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) := by
    rw [show q * q ^ k = q ^ (k + 1) by rw [← pow_succ'],
      show a * q * q ^ k = a * q ^ (k + 1) by rw [mul_assoc, ← pow_succ']]
    ring
  have hnum :
      (-1 : K) ^ (k + 1) * a ^ (k + 1) * q ^ ((k + 1) ^ 2)
        = -(a * q ^ (2 * k + 1)) * ((-1 : K) ^ k * a ^ k * q ^ (k ^ 2)) := by
    rw [show (k + 1) ^ 2 = k ^ 2 + (2 * k + 1) by ring, pow_add, pow_succ, pow_succ]
    ring
  have hi := Ring.inverse_mul_cancel _ hD
  rw [hden, hnum, Ring.mul_inverse_rev]
  linear_combination (-(a * q ^ (2 * k + 1)) * ((-1 : K) ^ k * a ^ k * q ^ (k ^ 2))
    * Ring.inverse (qPochhammer q q k * qPochhammer (a * q) q k)) * hi

/-- **Jackson's Second Kind q-Bessel coefficient ratio.**
Also associated with `SU_q(1,1)`, its ratio is
`r_k = -a q^{2k+1} / [(1-q^{k+1})(1-a q^{k+1})]` (with `a = q^ν`).
-/
noncomputable def qbesselSecondKindRatio (q a : K) (k : ℕ) : K :=
  -(a * q ^ (2 * k + 1)) * Ring.inverse ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)))

/-- **Jackson's Second Kind q-Bessel contiguity.** -/
theorem qbessel_second_kind_coeff_closed_form (q a : K) (c : ℕ → K)
    (hD : ∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))))
    (hrec : ∀ k, c (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) = -(a * q ^ (2 * k + 1)) * c k)
    (k : ℕ) :
    c k = c 0 * ∏ j ∈ Finset.range k, qbesselSecondKindRatio q a j := by
  refine first_order_solution (qbesselSecondKindRatio q a) c (fun n => ?_) k
  have hi := Ring.mul_inverse_cancel _ (hD n)
  rw [qbesselSecondKindRatio]
  linear_combination (Ring.inverse ((1 - q ^ (n + 1)) * (1 - a * q ^ (n + 1)))) * hrec n
    - c (n + 1) * hi

/--
**Lever-1 Fibre Kernel — Hahn-Exton contiguity ratio (shared Habiro-ring class).**
The correction to the binding period `S(m)` relative to the order-2 q-involution
skeleton is the cyclotomic Habiro sequence `D(m)`. This alias names the Hahn-Exton
q-Bessel ratio `qbesselRatio` for use in the conditional product form below.

SCOPE (per `docs/audits/2026-06-28-lever1-binding-correction-not-single-qhypergeometric.md`):
`D(m)` shares the *Hahn-Exton / Habiro-ring class* with the Q_β `c_k` ladder — both
are cyclotomic-completion objects with `ζ₄` residues — but this is a shared-CLASS
analogy, NOT a literal contiguity identity. `D(m)` does **not** satisfy the
single-parameter Hahn-Exton recurrence: the literal contiguity template was tested
with held-out-`m` falsification and FAILS (no single `a` fit on `m=4,5` predicts
`m=6,7,8`), and `D(m)` factors as a product of pairwise-coprime irreducible
bar-symmetric cores of growing degree (Stages 7-9), not a single q-hypergeometric
element. The bare Hahn-Exton ratio is likewise structurally excluded for the parallel
`c_k` (2026-06-20 audit, `r₂ = +2` in the forbidden gap). So `lever1HabiroRatio` is
the q-Bessel ratio re-exported as the class representative, not a claim that `D(m)` is
governed by it.
-/
noncomputable def lever1HabiroRatio (q a : K) (k : ℕ) : K :=
  qbesselRatio q a k

/--
**Lever-1 Kernel Product Form (CONDITIONAL).**
*If* a sequence `D` satisfies the Hahn-Exton q-Bessel recurrence `hrec` for some `(q, a)`,
*then* it has the q-Bessel product form. This is a sound conditional alias of
`qbessel_coeff_closed_form`; it does NOT assert that the binding correction `D(m)`
satisfies `hrec` (it does not — held-out falsified, see `lever1HabiroRatio` scope note).
-/
theorem lever1_habiro_closed_form (q a : K) (D : ℕ → K)
    (hD : ∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ k)))
    (hrec : ∀ k, D (k + 1) * ((1 - q ^ (k + 1)) * (1 - a * q ^ k)) = -q ^ k * D k)
    (k : ℕ) :
    D k = D 0 * ∏ j ∈ Finset.range k, lever1HabiroRatio q a j := by
  -- Follows identically since lever1HabiroRatio is qbesselRatio
  exact qbessel_coeff_closed_form q a D hD hrec k

/-- **Every item of the Jackson `q`-Bessel page.** With
`A_k = (−1)^k / ((q; q)_k (a q; q)_k)` and `B_k = (−1)^k a^k q^{k²} / ((q; q)_k (a q; q)_k)`:
1. whenever `(1 − q^{k+1})(1 − a q^{k+1})` is a unit,
   `A_{k+1}(1 − q^{k+1})(1 − a q^{k+1}) = −A_k` and
   `B_{k+1}(1 − q^{k+1})(1 − a q^{k+1}) = −a q^{2k+1} B_k`;
2. if all these factors are units, every sequence that satisfies either recurrence is
   `c_k = c_0 ∏_{j<k} r_j` with the ratio of the page. -/
theorem jackson_every_item (q a : K) :
    (∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) →
      jacksonFirstCoeff q a (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
        = -jacksonFirstCoeff q a k ∧
      jacksonSecondCoeff q a (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
        = -(a * q ^ (2 * k + 1)) * jacksonSecondCoeff q a k) ∧
    ((∀ j, IsUnit ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1)))) → ∀ c : ℕ → K,
      ((∀ k, c (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)) = -c k) →
        ∀ k, c k = c 0 * ∏ j ∈ Finset.range k,
          -Ring.inverse ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1)))) ∧
      ((∀ k, c (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
          = -(a * q ^ (2 * k + 1)) * c k) →
        ∀ k, c k = c 0 * ∏ j ∈ Finset.range k,
          -(a * q ^ (2 * j + 1)) * Ring.inverse ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1))))) := by
  refine ⟨fun k h => ⟨by rw [mul_assoc]; exact jacksonFirstCoeff_recurrence q a k h,
    by rw [mul_assoc]; exact jacksonSecondCoeff_recurrence q a k h⟩, fun h c => ⟨fun r k => ?_,
    fun r k => qbessel_second_kind_coeff_closed_form q a c h (fun n => by rw [← mul_assoc]; exact r n) k⟩⟩
  rw [qbessel_first_kind_coeff_closed_form q a c h (fun n => by rw [← mul_assoc]; exact r n) k]
  simp only [qbesselFirstKindRatio, neg_one_mul]

end QBesselContiguityRecurrence
