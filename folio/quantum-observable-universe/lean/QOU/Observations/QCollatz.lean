import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Laurent

/-!
# QOU.AppendixSurreals.QCollatz — ring-level Skein-Collatz lemmas

The Skein-Collatz map on `ℤ[q^{±1}]` has an even branch $P \mapsto P/[2]_q$
and an odd branch $P \mapsto ([3]_q P + 1)/[2]_q$, with `[2]_q = q + 1` and
`[3]_q = q^2 + q + 1` (combinatorial convention).  This file proves, over a
generic commutative ring (§7c, ring-first), the branch equations of the
fundamental 2-cycle `{q⁻¹, 1 + q⁻¹}`, the fixed-point and short-cycle
classifications, domain non-invariance, generic termination from a descent
measure, the `[2]_q`-adic valuation bookkeeping on `ℤ[q]`, and the arithmetic
bundle `SkeinCollatzArith` induced by the substrate parameter `q`.

The conjecture class `QCollatz` that this file used to carry was retired to the
Recycle Bin on 2026-12-07 (see the note below); no declaration here assumes
the conjecture.
-/

universe u

namespace QOU.AppendixSurreals

/-! ### Retired: the `QCollatz` conjecture class (owner card, 2026-12-07)

The class `QCollatz` and every declaration that existed only to use it
(`qi3_sub_q_qi2`, `reaches_cycle_of_descent`, `qcollatz_attractor_orbit_bounded`,
`QCollatz.inDomain`, `QCollatz.domainStable`, `QCollatz.domainStable_forward`,
`reaches_cycle_of_descent_domainStable`, `reaches_cycle_observed`,
`reaches_cycle_observed_unknot`) were moved to the Recycle Bin, at
`fsh-guts/retired-decls/2026-12-07-owner-proposals/` on the branch
`cat/cat-harness/fsh-guts`.  The class did not state the conjecture: its cone
`pos` was a free field, so `pos := fun _ => False` inhabited it (audit bean
`qou-dx7g`), and its narrative block `conj:q-collatz` had already been removed
(bean `qou-tm3c`).  Owner, 2026-12-07, on the card "Which owner proposals from
the Lean residual PRs should I apply?": "Do all of these".  The ring-level
lemmas below do not use the class and are kept. -/

/-! ### The fundamental attractor cycle `{q⁻¹, 1 + q⁻¹}` (proved)

The two lemmas below discharge, sorry-free over any commutative ring in
which `q` is invertible (as in the Skein module `ℤ[q^{±1}]`), the
branch-defining equations of the fundamental 2-cycle — the `q`-lift of the
classical `{1, 2}`. Writing `[2]_q = q + 1`, `[3]_q = q² + q + 1`:

* the **odd** branch sends `q⁻¹ ↦ 1 + q⁻¹`
  (`(1 + q⁻¹)·[2]_q = [3]_q·q⁻¹ + 1`);
* the **even** branch sends `1 + q⁻¹ ↦ q⁻¹` (`q⁻¹·[2]_q = 1 + q⁻¹`).

Together they show `{q⁻¹, 1 + q⁻¹}` is a genuine period-2 orbit of the
Skein-Collatz map — the concrete realisation of the `attractor` field. -/

/-- Odd-branch step of the fundamental cycle: `(1 + q⁻¹)·[2]_q = [3]_q·q⁻¹ + 1`. -/
theorem qcollatz_fundamental_odd_step {R : Type u} [CommRing R]
    (q qinv : R) (hq : q * qinv = 1) :
    (1 + qinv) * (q + 1) = (q ^ 2 + q + 1) * qinv + 1 := by
  linear_combination (-q) * hq

/-- Even-branch step of the fundamental cycle: `q⁻¹·[2]_q = 1 + q⁻¹`. -/
theorem qcollatz_fundamental_even_step {R : Type u} [CommRing R]
    (q qinv : R) (hq : q * qinv = 1) :
    qinv * (q + 1) = 1 + qinv := by
  linear_combination hq

/-- **Odd-branch fixed points are pinned by `q²·P = -1`.** A fixed point of
    the odd branch (`[3]_q·P + 1 = [2]_q·P`) forces `q²·P = -1`, hence
    `P = -q⁻²` once `q` is invertible — the `q`-lift of the classical
    negative fixed point `-1`. In particular the fixed point is unique and
    *negative*: there is **no positive fixed point**, so the fundamental
    `{q⁻¹, 1+q⁻¹}` is genuinely 2-periodic. This discharges the period-1
    case of nontrivial-cycle exclusion. -/
theorem qcollatz_odd_fixed_point {R : Type u} [CommRing R] (q P : R)
    (h : (q ^ 2 + q + 1) * P + 1 = (q + 1) * P) : q ^ 2 * P = -1 := by
  linear_combination h

/-- The negative element `-q⁻²` is an odd-branch fixed point (given `q`
    invertible): `[3]_q·(-q⁻²) + 1 = [2]_q·(-q⁻²)`. With
    `qcollatz_odd_fixed_point` this identifies `-q⁻²` as *the* odd fixed
    point. -/
theorem qcollatz_neg_qinv_sq_is_odd_fixed {R : Type u} [CommRing R]
    (q qinv : R) (hq : q * qinv = 1) :
    (q ^ 2 + q + 1) * (-qinv ^ 2) + 1 = (q + 1) * (-qinv ^ 2) := by
  linear_combination (-(q * qinv) - 1) * hq

/-- **Even-branch fixed points force `q·P = 0`.** A fixed point of the even
    branch (`[2]_q·P = P`) forces `q·P = 0`, hence `P = 0` when `q` is a
    non-zero-divisor (as in `ℤ[q^{±1}]`). Together with
    `qcollatz_odd_fixed_point`, the only fixed points of the Skein-Collatz
    map are `0` (even) and `-q⁻²` (odd) — **neither positive** — completing
    the period-1 case of nontrivial-cycle exclusion. -/
theorem qcollatz_even_fixed_point {R : Type u} [CommRing R] (q P : R)
    (h : (q + 1) * P = P) : q * P = 0 := by
  linear_combination h

/-! #### Period-2 cycle exclusion

Extends the period-1 result to period 2: the only positive 2-cycle is the
fundamental `{q⁻¹, 1+q⁻¹}`. A period-2 orbit `P ↦ P₁ ↦ P` has one of the
parity words `EE`, `OO`, `EO`/`OE`; each is pinned below (`h_even`/`h_odd`
encode the branch-defining equations `C P · [2]_q = P` resp.
`C P · [2]_q = [3]_q·P + 1`). -/

/-- **Period-2, word EE.** An even→even 2-cycle forces `q·(q+2)·P = 0`,
    hence `P = 0` in a domain (`q ≠ 0`, `q ≠ -2`): no positive EE 2-cycle. -/
theorem qcollatz_period2_eveneven {R : Type u} [CommRing R] (q P P1 : R)
    (h1 : P1 * (q + 1) = P) (h2 : P * (q + 1) = P1) :
    q * (q + 2) * P = 0 := by
  linear_combination h1 + (q + 1) * h2

/-- **Period-2, word OO.** An odd→odd 2-cycle forces
    `(q²+2q+2)·(P − P₁) = 0`, hence `P = P₁` in a domain — it degenerates to
    the odd fixed point `-q⁻²`, not a genuine 2-cycle. -/
theorem qcollatz_period2_oddodd {R : Type u} [CommRing R] (q P P1 : R)
    (h1 : P1 * (q + 1) = (q ^ 2 + q + 1) * P + 1)
    (h2 : P * (q + 1) = (q ^ 2 + q + 1) * P1 + 1) :
    (q ^ 2 + 2 * q + 2) * (P - P1) = 0 := by
  linear_combination h2 - h1

/-- **Period-2, word EO/OE.** An even→odd 2-cycle (`P₁·[2]_q = P`,
    `P·[2]_q = [3]_q·P₁ + 1`) forces `q·P₁ = 1`, i.e. `P₁ = q⁻¹` — the
    fundamental cycle `{q⁻¹, 1+q⁻¹}`, uniquely. Together with the EE and OO
    cases, the only positive period-2 cycle is the fundamental one. -/
theorem qcollatz_period2_evenodd {R : Type u} [CommRing R] (q P P1 : R)
    (h_even : P1 * (q + 1) = P)
    (h_odd : P * (q + 1) = (q ^ 2 + q + 1) * P1 + 1) :
    q * P1 = 1 := by
  linear_combination h_odd + (q + 1) * h_even

/-! #### Period-3 cycle exclusion

The two primitive length-3 parity words (`EEO`, `EOO`, up to rotation) each pin
the cycle value to a *non-unit* multiple, with no solution in `ℤ[q^{±1}]` (whose
only units are `±q^n`). So there is no nontrivial period-3 cycle — extending the
period-1 and period-2 results. -/

/-- **Period-3, word EEO.** An even→even→odd 3-cycle forces
    `q·(q²+2q+2)·P₂ = 1`. Since `q(q²+2q+2)` is a non-unit in `ℤ[q^{±1}]`, no
    such `P₂` exists — no EEO 3-cycle. -/
theorem qcollatz_period3_EEO {R : Type u} [CommRing R] (q P0 P1 P2 : R)
    (h1 : P1 * (q + 1) = P0) (h2 : P2 * (q + 1) = P1)
    (h3 : P0 * (q + 1) = (q ^ 2 + q + 1) * P2 + 1) :
    q * (q ^ 2 + 2 * q + 2) * P2 = 1 := by
  linear_combination h3 + (q + 1) * h1 + (q + 1) ^ 2 * h2

/-- **Period-3, word EOO.** An even→odd→odd 3-cycle forces
    `q·(q³+q²−1)·P₁ = −(q²+2q+2)`. The coefficient `q(q³+q²−1)` is a non-unit in
    `ℤ[q^{±1}]`, so no such `P₁` exists — no EOO 3-cycle. With EEO (and their
    rotations) this excludes every nontrivial period-3 cycle. -/
theorem qcollatz_period3_EOO {R : Type u} [CommRing R] (q P0 P1 P2 : R)
    (h1 : P1 * (q + 1) = P0)
    (h2 : P2 * (q + 1) = (q ^ 2 + q + 1) * P1 + 1)
    (h3 : P0 * (q + 1) = (q ^ 2 + q + 1) * P2 + 1) :
    q * (q ^ 3 + q ^ 2 - 1) * P1 = -(q ^ 2 + 2 * q + 2) := by
  linear_combination -(q + 1) * h3 - (q ^ 2 + q + 1) * h2 - (q + 1) ^ 2 * h1

/-! #### All-even cycle exclusion at every period (uniform)

Generalises the `EE` period-2 case to arbitrary period: an orbit that is
even at every step and returns satisfies `P = [2]_q^k · P`, forcing `P = 0`
in any integral domain where `[2]_q^k ≠ 1`. So there is **no** nontrivial
all-even cycle, at any period `k`. -/

/-- All-even `k`-cycle exclusion: `P = [2]_q^k · P` and `[2]_q^k ≠ 1` in a
    domain force `P = 0`. -/
theorem qcollatz_alleven_forces_zero {R : Type u} [CommRing R] [IsDomain R]
    (q P : R) (k : ℕ) (hq : (q + 1) ^ k ≠ 1) (h : P = (q + 1) ^ k * P) :
    P = 0 := by
  have h0 : ((q + 1) ^ k - 1) * P = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h0 with h1 | h1
  · exact absurd (sub_eq_zero.mp h1) hq
  · exact h1

open Polynomial in
/-- `[2]_q^k = (q+1)^k ≠ 1` in the Skein ring `ℤ[q]` for `k ≥ 1` (its
    `natDegree` is `k > 0`), discharging the hypothesis of
    `qcollatz_alleven_forces_zero`. -/
theorem qcollatz_qplus1_pow_ne_one (k : ℕ) (hk : 0 < k) :
    ((X + 1 : Polynomial ℤ)) ^ k ≠ 1 := by
  intro h
  have hnd : (X + 1 : Polynomial ℤ).natDegree = 1 := by
    rw [show (X + 1 : Polynomial ℤ) = X + C 1 by rw [C_1], natDegree_X_add_C]
  have h1 : ((X + 1 : Polynomial ℤ) ^ k).natDegree = k := by
    rw [natDegree_pow, hnd, mul_one]
  rw [h] at h1
  simp at h1
  omega

/-- **Domain non-invariance (concrete counterexample, proved).**

    The Skein-Collatz map is partial: `P` is in its domain iff `P` is
    `q`-even (`φ P = 0`) or `q`-odd (`φ P = -1`), where `φ : R →+* ℤ` is
    the parity evaluation sending `q ↦ -1` (so `φ [2]_q = 0`). The domain
    is **not** forward-invariant: `[2]_q = q + 1` is `q`-even, its
    even-branch image is `1` (since `1·[2]_q = [2]_q`), yet `φ 1 = 1`, which
    is neither `0` nor `-1` — so `1` has left the domain. This is the
    structural obstruction with no classical analog (over `ℤ` every element
    is even or odd); it is why the conjecture is posed on the domain-stable cone. -/
theorem qcollatz_domain_not_forward_invariant {R : Type u} [CommRing R]
    (q : R) (φ : R →+* ℤ) (hq : φ q = -1) :
    φ (q + 1) = 0 ∧ (1 : R) * (q + 1) = q + 1 ∧ φ (1 : R) ≠ 0 ∧ φ (1 : R) ≠ -1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [map_add, hq, map_one]; ring
  · ring
  · rw [map_one]; decide
  · rw [map_one]; decide

/-- A period-2 point's forward orbit is exactly `{P, f P}`: every iterate is
    `P` or `f P`. -/
theorem iterate_period_two_mem {α : Type*} (f : α → α) (P : α)
    (h : f (f P) = P) : ∀ k : ℕ, f^[k] P = P ∨ f^[k] P = f P := by
  intro k
  induction k with
  | zero => exact Or.inl rfl
  | succ n ih =>
    rcases ih with h1 | h1
    · exact Or.inr (by rw [Function.iterate_succ_apply', h1])
    · exact Or.inl (by rw [Function.iterate_succ_apply', h1, h])

/-! ### Concrete grounding in the Skein module `ℤ[q^{±1}]` (non-vacuity)

The abstract fundamental-cycle and fixed-point lemmas realise in the actual
Skein module `LaurentPolynomial ℤ = ℤ[T;T⁻¹]`, with `q = T 1` (a unit,
inverse `T (-1)`, since `T 1 · T (-1) = T 0 = 1`). This exhibits the
fundamental 2-cycle `{T(-1), 1 + T(-1)}` (the `q`-lift of classical `{1,2}`)
and the negative odd-branch fixed point `-T(-2) = -(T(-1))²` (the `q`-lift of
`-1`) as genuine Skein elements — the cluster is non-vacuous. -/

open LaurentPolynomial in
/-- `T 1` is a unit in `ℤ[T;T⁻¹]` with inverse `T (-1)`. -/
theorem qcollatz_laurent_qunit :
    (T 1 : LaurentPolynomial ℤ) * T (-1) = 1 := by
  rw [← T_add]; norm_num

open LaurentPolynomial in
/-- **Fundamental 2-cycle in `ℤ[q^{±1}]`.** The odd branch sends
    `q⁻¹ = T(-1) ↦ 1 + T(-1)` and the even branch sends it back. -/
theorem qcollatz_laurent_fundamental_cycle :
    (1 + T (-1) : LaurentPolynomial ℤ) * (T 1 + 1)
      = ((T 1) ^ 2 + T 1 + 1) * T (-1) + 1
    ∧ (T (-1) : LaurentPolynomial ℤ) * (T 1 + 1) = 1 + T (-1) :=
  ⟨qcollatz_fundamental_odd_step (T 1) (T (-1)) qcollatz_laurent_qunit,
   qcollatz_fundamental_even_step (T 1) (T (-1)) qcollatz_laurent_qunit⟩

open LaurentPolynomial in
/-- **Negative odd-branch fixed point in `ℤ[q^{±1}]`**: `-T(-2) = -(T(-1))²`
    satisfies `[3]_q·P + 1 = [2]_q·P`. -/
theorem qcollatz_laurent_neg_fixed :
    ((T 1) ^ 2 + T 1 + 1 : LaurentPolynomial ℤ) * (-(T (-1)) ^ 2) + 1
      = (T 1 + 1) * (-(T (-1)) ^ 2) :=
  qcollatz_neg_qinv_sq_is_odd_fixed (T 1) (T (-1)) qcollatz_laurent_qunit

/-! ### `[2]_q`-adic valuation infrastructure (qcz12)

The `[2]_q`-adic valuation `v_[2](P) = max{k : [2]_q^k ∣ P}` on `ℤ[q]`, as
the multiplicity of the factor `[2]_q = q + 1` — i.e. of the root `q = -1`.
(On `ℤ[q^{±1}]` it agrees, since `q` is a unit and coprime to `q + 1`.) The
per-step bookkeeping below is honest reusable infrastructure; it does **not**
by itself furnish a globally-descending measure for convergence (the
even branch lowers `v_[2]` by exactly one, but the odd branch's effect is the
uncontrolled part — precisely the open content, per the 2026-07-18 audit). -/

open Polynomial in
/-- The `[2]_q`-adic valuation on `ℤ[q]`: multiplicity of the root `q = -1`
    (equivalently, of the factor `[2]_q = q + 1`). -/
noncomputable def qTwoValuation (P : Polynomial ℤ) : ℕ := P.rootMultiplicity (-1)

open Polynomial in
/-- **Even-branch valuation bookkeeping.** Multiplying by `[2]_q = q + 1`
    raises `v_[2]` by exactly one (for `P ≠ 0`); equivalently the even branch
    `P ↦ P/[2]_q` lowers it by one. -/
theorem qTwoValuation_mul_qplus_one (P : Polynomial ℤ) (hP : P ≠ 0) :
    qTwoValuation (P * (X + 1)) = qTwoValuation P + 1 := by
  have hXC : (X + 1 : Polynomial ℤ) = X - C (-1) := by
    rw [map_neg, map_one]; ring
  unfold qTwoValuation
  rw [hXC, rootMultiplicity_mul (mul_ne_zero hP (X_sub_C_ne_zero (-1))),
    rootMultiplicity_X_sub_C_self]

open Polynomial in
/-- **Odd-branch well-definedness.** When `P` is `q`-odd (`[2]_q ∣ P + 1`), the
    odd-branch numerator `[3]_q·P + 1` is divisible by `[2]_q`, so the odd
    branch `([3]_q·P + 1)/[2]_q` stays in the Skein ring `ℤ[q]`. Proof: the
    Skein divisibility identity gives `[3]_q·P + 1 = q·[2]_q·P + (P + 1)`, and
    `[2]_q` divides both summands. -/
theorem qTwoDvd_oddBranch (P : Polynomial ℤ) (h : (X + 1) ∣ (P + 1)) :
    (X + 1) ∣ ((X ^ 2 + X + 1) * P + 1) := by
  have key : (X ^ 2 + X + 1) * P + 1 = X * (X + 1) * P + (P + 1) := by ring
  rw [key]
  exact dvd_add ((dvd_mul_left (X + 1) X).mul_right P) h

/-! ### Generic termination from a descent measure -/

/-- **Generic termination-from-descent.** Over any predicate `S` that is
    forward-invariant off `target` and carries a strictly-descending
    `ℕ`-measure, every `S`-element reaches `target`. This is
    termination from descent with the cone abstracted, so it also applies to
    the domain-stable cone (where forward-invariance is free). -/
theorem reaches_of_descent_of_forward {α : Type*} [DecidableEq α] (f : α → α) (target : α)
    (S : α → Prop) (μ : α → ℕ)
    (hfwd : ∀ x, S x → x ≠ target → S (f x))
    (hdesc : ∀ x, S x → x ≠ target → μ (f x) < μ x) :
    ∀ x, S x → ∃ k : ℕ, f^[k] x = target := by
  suffices H : ∀ n x, μ x = n → S x → ∃ k, f^[k] x = target from
    fun x hx => H (μ x) x rfl hx
  intro n
  induction n using Nat.strong_induction_on with
  | _ n IH =>
    intro x hμ hx
    by_cases hc : x = target
    · exact ⟨0, by simpa using hc⟩
    · have hlt : μ (f x) < n := hμ ▸ hdesc x hx hc
      obtain ⟨k, hk⟩ := IH (μ (f x)) hlt (f x) rfl (hfwd x hx hc)
      exact ⟨k + 1, by rw [Function.iterate_succ_apply]; exact hk⟩

/-! ### The map's arithmetic descends from the QOU substrate parameter (Tier C #8, brick 1)

A quantum observable universe furnishes a single substrate parameter `q`. The
bundle below shows that the **entire** Skein-Collatz `q`-arithmetic — the
`q`-integers `[2]_q`, `[3]_q`, the Skein divisibility identity, the contraction
gap, and the Bézout coprimality — is *determined by `q` alone*, with every
identity holding **by construction** (proved, not axiomatised). This makes
explicit that the categorical data descends from the substrate parameter rather
than being posited. Bricks 2–3 (see bean `qcz17`) link `q` to an actual
`QuantumObservableUniverse` and its Reeb-bundle Skein module `𝒮(q) ≅ ℤ[q^{±1}]`. -/

/-- The Skein-Collatz arithmetic induced by a substrate parameter `q`
    (a QOU's `q₀`, as an element of the Skein ring `R`). -/
structure SkeinCollatzArith (R : Type u) [CommRing R] where
  /-- The substrate parameter furnished by the QOU. -/
  q : R

namespace SkeinCollatzArith

variable {R : Type u} [CommRing R] (a : SkeinCollatzArith R)

/-- Induced `[2]_q = q + 1`. -/
def qi2 : R := a.q + 1

/-- Induced `[3]_q = q² + q + 1`. -/
def qi3 : R := a.q ^ 2 + a.q + 1

/-- **Skein divisibility** `[3]_q = q·[2]_q + 1` — holds by construction. -/
theorem skein_divisibility : a.qi3 = a.q * a.qi2 + 1 := by
  simp only [qi2, qi3]; ring

/-- **Contraction gap** `[2]_q² − [3]_q = q` — holds by construction. -/
theorem contraction_gap : a.qi2 ^ 2 - a.qi3 = a.q := by
  simp only [qi2, qi3]; ring

/-- **Bézout coprimality** `[3]_q − q·[2]_q = 1` — holds by construction. -/
theorem coprime : a.qi3 - a.q * a.qi2 = 1 := by
  simp only [qi2, qi3]; ring

/-- The odd-branch defining equation at `q⁻¹` (the fundamental cycle) follows
    from the induced arithmetic whenever `q` is invertible — so the fundamental
    2-cycle is likewise determined by the substrate parameter. -/
theorem fundamental_odd_step (qinv : R) (hq : a.q * qinv = 1) :
    (1 + qinv) * a.qi2 = a.qi3 * qinv + 1 := by
  simp only [qi2, qi3]; linear_combination (-a.q) * hq

end SkeinCollatzArith

end QOU.AppendixSurreals
