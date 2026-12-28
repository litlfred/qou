import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Invertible.Defs
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic.LinearCombination

/-!
# QOU.FluidDynamics.q_ns_skew_advection — the skew-symmetrised q-NS advection `B̃`
(q-NS Part A, qou-q3dc / qou-pa7n)

**Owner ruling (Carl, card tap 2026-12-05 08:41 UTC, decision
`cmsg_01CLiYvjTLE97k3bqmy2GDQMXjBQcQJrJoT1VgmehzErSi`, option "D: skew form B̃").**
Part A studies the cascade of Temam's skew-symmetrised advection `B̃`, defined *beside*
the corpus advection `B(v) = μ ∘ (v ⊗ ∇_q v)` of `def:q-navier-stokes`. The core
definition is unchanged. The remainder `B − B̃` is kept as a separate term, so the
equation `∂ₜv + B̃(v) + (B − B̃)(v) = ν_q Δ_q v` is the corpus equation, unchanged.
Comparison of candidates: `docs/audits/2026-12-05-qns-advection-options.md`.

## Why

On `O_q(SU(2))` the corpus vector fields are twisted (`q_ns_twisted_transport`), and a
one-sided twisted transport dissipates energy. The untwisted reading conserves energy
(`q_ns_triad_derivation`) but ignores the twist. `B̃` conserves energy for every `q` by
construction, and it equals `B` exactly when `B` already conserves energy.

## Results

Form level, for any trilinear `t` (`t u v w` = the `w`-component of the advection of `v`
by `u`), over any commutative ring in which `2` is invertible:
* `skewForm_diag`: `t̃(u, v, v) = 0`. `B̃` does no work.
* `skew_add_sym`: `t = t̃ + t^sym`, where the symmetric remainder carries the whole
  energy budget: `t^sym(u, v, v) = t(u, v, v)` (`symForm_diag`).
* `skewForm_eq_of_skew`: if `t` is already skew in its last two slots, `t̃ = t`.

Modal level (unit weights `w_n ∈ Kˣ`, energy `Σ w_n a_n²`, couplings `C n p r` = output `n`,
advector `p`, advected `r`):
* `skewC`: `C̃ n p r = ⅟2 · (C n p r − w_r w_n⁻¹ C r p n)`.
* `skewC_pairwise`: `w_n C̃_{npr} + w_r C̃_{rpn} = 0`. This is the hypothesis `hskew`
  of `ModalTriad.ofTransportSkew`, so `B̃` enters the existing Kraichnan triad machinery
  with no further hypothesis.
* `skewC_energy`: on any finite mode set, `Σ_n w_n a_n Σ_{p,r} C̃_{npr} a_p a_r = 0`.
* `skewC_eq_of_pairwise`: if `C` is already pairwise skew, `C̃ = C`.
* `skewC_sel`: `C̃` keeps the selection rule of `C` when that rule is symmetric in the
  output and advected slots, as the Clebsch–Gordan rule is.

## Not established

* The values of `C̃` on the Peter–Weyl modes of `O_q(SU(2))`; next step.
* That `B̃` drives a non-infinitesimal flux into the dissipation window. Part A stays open.

Ring-first: everything is stated over a commutative ring `K` with `⅟2`, and the
weights are units, so no field structure and no `field_simp` is used. Over a field
of characteristic `≠ 2` this is the usual statement with `w_n ≠ 0`.
Everything is algebraic; no empirical value enters any proof.

## References
- [leitner2026] fluid-dynamics/q-navier-stokes (`def:q-navier-stokes`),
  regularity-breakdown (Part A).
- R. Temam, *Navier–Stokes Equations*, North-Holland (1977), Ch. II §1 (the
  skew-symmetrised trilinear form).
- QOU/FluidDynamics/q_ns_twisted_transport, q_ns_triad_derivation.
-/

namespace QOU.FluidDynamics.SkewAdvection

open Finset

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- `⅟2 · 2 = 1`. -/
theorem invOf_two_mul_two : (⅟2 : K) * 2 = 1 := invOf_mul_self _

section Form

variable {V : Type*}

/-- Temam's skew-symmetrisation of a trilinear form in its last two slots. -/
def skewForm (t : V → V → V → K) (u v w : V) : K := ⅟2 * (t u v w - t u w v)

/-- The symmetric remainder. -/
def symForm (t : V → V → V → K) (u v w : V) : K := ⅟2 * (t u v w + t u w v)

/-- **`B̃` does no work.** -/
theorem skewForm_diag (t : V → V → V → K) (u v : V) : skewForm t u v v = 0 := by
  simp [skewForm]

/-- **Decomposition.** `t = t̃ + t^sym`. -/
theorem skew_add_sym (t : V → V → V → K) (u v w : V) :
    t u v w = skewForm t u v w + symForm t u v w := by
  unfold skewForm symForm
  linear_combination (-(t u v w)) * (invOf_two_mul_two (K := K))

/-- **The remainder carries the whole energy budget.** -/
theorem symForm_diag (t : V → V → V → K) (u v : V) :
    symForm t u v v = t u v v := by
  unfold symForm
  linear_combination (t u v v) * (invOf_two_mul_two (K := K))

/-- **Agreement.** If `t` is already skew, `t̃ = t`. -/
theorem skewForm_eq_of_skew (t : V → V → V → K)
    (h : ∀ u v w, t u v w + t u w v = 0) (u v w : V) : skewForm t u v w = t u v w := by
  unfold skewForm
  linear_combination (t u v w) * (invOf_two_mul_two (K := K)) - (⅟2 : K) * h u v w

end Form

section Modal

variable (w : ℕ → Kˣ) (C : ℕ → ℕ → ℕ → K)

/-- **Skew-symmetrised modal couplings.** -/
def skewC (n p r : ℕ) : K := ⅟2 * (C n p r - ((w r : K) * ((w n)⁻¹ : Kˣ)) * C r p n)

variable {w}

/-- **Pairwise skewness** (the `hskew` of `ModalTriad.ofTransportSkew`). -/
theorem skewC_pairwise (n p r : ℕ) :
    (w n : K) * skewC w C n p r + (w r : K) * skewC w C r p n = 0 := by
  have hn : (w n : K) * ((w n)⁻¹ : Kˣ) = 1 := Units.mul_inv (w n)
  have hr : (w r : K) * ((w r)⁻¹ : Kˣ) = 1 := Units.mul_inv (w r)
  unfold skewC
  linear_combination (-(⅟2 : K) * (w n : K) * C n p r) * hr
    + (-(⅟2 : K) * (w r : K) * C r p n) * hn

/-- `w_n C̃_{npr} = ⅟2 · (w_n C_{npr} − w_r C_{rpn})`. -/
theorem w_mul_skewC (n p r : ℕ) :
    (w n : K) * skewC w C n p r = ⅟2 * ((w n : K) * C n p r - (w r : K) * C r p n) := by
  have hn : (w n : K) * ((w n)⁻¹ : Kˣ) = 1 := Units.mul_inv (w n)
  unfold skewC
  linear_combination (-(⅟2 : K) * (w r : K) * C r p n) * hn

/-- **Energy conservation of `B̃`** on every finite mode set. -/
theorem skewC_energy (S : Finset ℕ) (a : ℕ → K) :
    ∑ n ∈ S, (w n : K) * a n * ∑ p ∈ S, ∑ r ∈ S, skewC w C n p r * a p * a r = 0 := by
  have key : ∀ p, ∑ n ∈ S, ∑ r ∈ S, (w n : K) * skewC w C n p r * a n * a r = 0 := by
    intro p
    have e1 : ∀ n r, (w n : K) * skewC w C n p r * a n * a r =
        ⅟2 * (((w n : K) * C n p r) * a n * a r - ((w r : K) * C r p n) * a r * a n) := by
      intro n r; rw [w_mul_skewC C n p r]; ring
    simp_rw [e1, ← mul_sum, sum_sub_distrib]
    rw [Finset.sum_comm (s := S) (t := S)
      (f := fun n r => ((w r : K) * C r p n) * a r * a n), sub_self, mul_zero]
  calc ∑ n ∈ S, (w n : K) * a n * ∑ p ∈ S, ∑ r ∈ S, skewC w C n p r * a p * a r
      = ∑ n ∈ S, ∑ p ∈ S, ∑ r ∈ S, (w n : K) * skewC w C n p r * a n * a p * a r := by
        refine sum_congr rfl fun n _ => ?_
        rw [mul_sum]
        refine sum_congr rfl fun p _ => ?_
        rw [mul_sum]
        refine sum_congr rfl fun r _ => ?_
        ring
    _ = ∑ p ∈ S, ∑ n ∈ S, ∑ r ∈ S, (w n : K) * skewC w C n p r * a n * a r * a p := by
        rw [Finset.sum_comm]
        refine sum_congr rfl fun p _ => sum_congr rfl fun n _ => sum_congr rfl fun r _ => ?_
        ring
    _ = 0 := by
        refine sum_eq_zero fun p _ => ?_
        calc ∑ n ∈ S, ∑ r ∈ S, (w n : K) * skewC w C n p r * a n * a r * a p
            = (∑ n ∈ S, ∑ r ∈ S, (w n : K) * skewC w C n p r * a n * a r) * a p := by
              rw [sum_mul]
              refine sum_congr rfl fun n _ => ?_
              rw [sum_mul]
          _ = 0 := by rw [key p, zero_mul]

/-- **Agreement.** If `C` is already pairwise skew, `C̃ = C`. -/
theorem skewC_eq_of_pairwise
    (hskew : ∀ n p r, (w n : K) * C n p r + (w r : K) * C r p n = 0) (n p r : ℕ) :
    skewC w C n p r = C n p r := by
  have hn : (w n : K) * ((w n)⁻¹ : Kˣ) = 1 := Units.mul_inv (w n)
  unfold skewC
  linear_combination (-(⅟2 : K) * ((w n)⁻¹ : Kˣ)) * hskew n p r
    + ((⅟2 : K) * C n p r) * hn + (C n p r) * (invOf_two_mul_two (K := K))

/-- **Selection rule kept.** If the support condition of `C` is symmetric in the output
    and advected slots, `C̃` has the same support. -/
theorem skewC_sel (sel : ℕ → ℕ → ℕ → Prop) (hsym : ∀ n p r, sel n p r → sel r p n)
    (hC : ∀ n p r, ¬ sel n p r → C n p r = 0) (n p r : ℕ) (h : ¬ sel n p r) :
    skewC w C n p r = 0 := by
  have h' : ¬ sel r p n := fun h' => h (hsym r p n h')
  unfold skewC
  rw [hC n p r h, hC r p n h']
  ring

end Modal

/-- **The skew-symmetrised advection.**
1. A trilinear coupling `t` is the sum of its skew part and its symmetric remainder. The skew part
   vanishes on equal last arguments, the remainder carries `t u v v`, and a skew `t` is its own
   skew part.
2. The skew modal couplings are pairwise skew for the weights `w`, conserve the energy of every
   finite set of modes, agree with `C` when `C` is pairwise skew, and vanish where `C` does on a
   support that is symmetric in the output and the advected mode. -/
theorem skew_symmetrised_advection {V : Type*} (t : V → V → V → K) (w : ℕ → Kˣ)
    (C : ℕ → ℕ → ℕ → K) :
    ((∀ u v z, t u v z = skewForm t u v z + symForm t u v z) ∧
      (∀ u v, skewForm t u v v = 0) ∧ (∀ u v, symForm t u v v = t u v v) ∧
      ((∀ u v z, t u v z = -t u z v) → ∀ u v z, skewForm t u v z = t u v z)) ∧
    ((∀ n p r, (w n : K) * skewC w C n p r + (w r : K) * skewC w C r p n = 0) ∧
      (∀ (S : Finset ℕ) (a : ℕ → K),
        ∑ n ∈ S, (w n : K) * a n * ∑ p ∈ S, ∑ r ∈ S, skewC w C n p r * a p * a r = 0) ∧
      ((∀ n p r, (w n : K) * C n p r + (w r : K) * C r p n = 0) →
        ∀ n p r, skewC w C n p r = C n p r) ∧
      ∀ sel : ℕ → ℕ → ℕ → Prop, (∀ n p r, sel n p r → sel r p n) →
        (∀ n p r, ¬ sel n p r → C n p r = 0) → ∀ n p r, ¬ sel n p r → skewC w C n p r = 0) :=
  ⟨⟨skew_add_sym t, skewForm_diag t, symForm_diag t, fun h => skewForm_eq_of_skew t fun u v z =>
      by rw [h u v z, neg_add_cancel]⟩,
    skewC_pairwise C, skewC_energy C, skewC_eq_of_pairwise C, skewC_sel C⟩

end QOU.FluidDynamics.SkewAdvection
