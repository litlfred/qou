import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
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
by `u`), over any field with `2 ≠ 0`:
* `skewForm_diag`: `t̃(u, v, v) = 0`. `B̃` does no work.
* `skew_add_sym`: `t = t̃ + t^sym`, where the symmetric remainder carries the whole
  energy budget: `t^sym(u, v, v) = t(u, v, v)` (`symForm_diag`).
* `skewForm_eq_of_skew`: if `t` is already skew in its last two slots, `t̃ = t`.

Modal level (weights `w_n ≠ 0`, energy `Σ w_n a_n²`, couplings `C n p r` = output `n`,
advector `p`, advected `r`):
* `skewC`: `C̃ n p r = (C n p r − (w_r / w_n) C r p n)/2`.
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

variable {K : Type*} [Field K]

section Form

variable {V : Type*}

/-- Temam's skew-symmetrisation of a trilinear form in its last two slots. -/
def skewForm (t : V → V → V → K) (u v w : V) : K := (t u v w - t u w v) / 2

/-- The symmetric remainder. -/
def symForm (t : V → V → V → K) (u v w : V) : K := (t u v w + t u w v) / 2

/-- **`B̃` does no work.** -/
theorem skewForm_diag (t : V → V → V → K) (u v : V) : skewForm t u v v = 0 := by
  simp [skewForm]

/-- **Decomposition.** `t = t̃ + t^sym`. -/
theorem skew_add_sym (h2 : (2 : K) ≠ 0) (t : V → V → V → K) (u v w : V) :
    t u v w = skewForm t u v w + symForm t u v w := by
  unfold skewForm symForm; field_simp; ring

/-- **The remainder carries the whole energy budget.** -/
theorem symForm_diag (h2 : (2 : K) ≠ 0) (t : V → V → V → K) (u v : V) :
    symForm t u v v = t u v v := by
  unfold symForm; field_simp; ring

/-- **Agreement.** If `t` is already skew, `t̃ = t`. -/
theorem skewForm_eq_of_skew (h2 : (2 : K) ≠ 0) (t : V → V → V → K)
    (h : ∀ u v w, t u v w + t u w v = 0) (u v w : V) : skewForm t u v w = t u v w := by
  unfold skewForm
  have := h u v w
  field_simp
  linear_combination -this

end Form

section Modal

variable (w : ℕ → K) (C : ℕ → ℕ → ℕ → K)

/-- **Skew-symmetrised modal couplings.** -/
noncomputable def skewC (n p r : ℕ) : K := (C n p r - (w r / w n) * C r p n) / 2

variable {w}

/-- **Pairwise skewness** (the `hskew` of `ModalTriad.ofTransportSkew`). -/
theorem skewC_pairwise (hw : ∀ n, w n ≠ 0) (n p r : ℕ) :
    w n * skewC w C n p r + w r * skewC w C r p n = 0 := by
  have hn := hw n
  have hr := hw r
  unfold skewC
  field_simp
  ring

/-- `w_n C̃_{npr} = (w_n C_{npr} − w_r C_{rpn})/2`. -/
theorem w_mul_skewC (hw : ∀ n, w n ≠ 0) (n p r : ℕ) :
    w n * skewC w C n p r = (w n * C n p r - w r * C r p n) / 2 := by
  have hn := hw n
  unfold skewC
  rw [mul_div_assoc', mul_sub, ← mul_assoc, mul_div_cancel₀ _ hn]

/-- **Energy conservation of `B̃`** on every finite mode set. -/
theorem skewC_energy (hw : ∀ n, w n ≠ 0) (S : Finset ℕ) (a : ℕ → K) :
    ∑ n ∈ S, w n * a n * ∑ p ∈ S, ∑ r ∈ S, skewC w C n p r * a p * a r = 0 := by
  have key : ∀ p, ∑ n ∈ S, ∑ r ∈ S, w n * skewC w C n p r * a n * a r = 0 := by
    intro p
    have e1 : ∀ n r, w n * skewC w C n p r * a n * a r =
        ((w n * C n p r) * a n * a r - (w r * C r p n) * a r * a n) / 2 := by
      intro n r; rw [w_mul_skewC C hw]; ring
    simp_rw [e1, ← sum_div, sum_sub_distrib]
    rw [Finset.sum_comm (s := S) (t := S)
      (f := fun n r => (w r * C r p n) * a r * a n), sub_self, zero_div]
  calc ∑ n ∈ S, w n * a n * ∑ p ∈ S, ∑ r ∈ S, skewC w C n p r * a p * a r
      = ∑ n ∈ S, ∑ p ∈ S, ∑ r ∈ S, w n * skewC w C n p r * a n * a p * a r := by
        refine sum_congr rfl fun n _ => ?_
        rw [mul_sum]
        refine sum_congr rfl fun p _ => ?_
        rw [mul_sum]
        refine sum_congr rfl fun r _ => ?_
        ring
    _ = ∑ p ∈ S, ∑ n ∈ S, ∑ r ∈ S, w n * skewC w C n p r * a n * a r * a p := by
        rw [Finset.sum_comm]
        refine sum_congr rfl fun p _ => sum_congr rfl fun n _ => sum_congr rfl fun r _ => ?_
        ring
    _ = 0 := by
        refine sum_eq_zero fun p _ => ?_
        calc ∑ n ∈ S, ∑ r ∈ S, w n * skewC w C n p r * a n * a r * a p
            = (∑ n ∈ S, ∑ r ∈ S, w n * skewC w C n p r * a n * a r) * a p := by
              rw [sum_mul]
              refine sum_congr rfl fun n _ => ?_
              rw [sum_mul]
          _ = 0 := by rw [key p, zero_mul]

/-- **Agreement.** If `C` is already pairwise skew, `C̃ = C`. -/
theorem skewC_eq_of_pairwise (h2 : (2 : K) ≠ 0) (hw : ∀ n, w n ≠ 0)
    (hskew : ∀ n p r, w n * C n p r + w r * C r p n = 0) (n p r : ℕ) :
    skewC w C n p r = C n p r := by
  have hn := hw n
  have h := hskew n p r
  unfold skewC
  have e : w r / w n * C r p n = - C n p r := by
    field_simp
    linear_combination h
  rw [e]; field_simp; ring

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

end QOU.FluidDynamics.SkewAdvection
