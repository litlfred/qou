import QOU.Core.QLiouville
import QOU.Core.DigitTower
import QOU.Core.OpenProblemChecks
import QOU.FluidDynamics.ns_obstruction_tower

/-!
# QOU.Core.OpenProblemQSeries — RH, P vs NP and NS as q-series, over any commutative ring

Owner, 2026-12-04 (Carl): "just formalize in lean over any comm ring R"; "can we
use speculation QOU stuff to make this precise?". This is the q-side of the
open-problem dichotomies. It uses no real place at all: the deformation parameter
`q` replaces `1/10`, and Liouville's theorem is replaced by the function-field
Liouville theorem of `QOU.Core.QLiouville` (a lacunary q-series is not a ratio of
polynomials).

## Human-readable statements

Over any nontrivial commutative ring `R`, for a digit sequence `d` put
`X_d(q) = Σ_{d n} q^{(n+1)!} ∈ R[[q]]`. Call a power series *rational* if
`Q · X = P` for polynomials `P, Q` with `Q ≠ 0`.

* `isRational_iff_eventuallyZero`: `X_d` is rational iff the digits are
  eventually zero (then it is a polynomial).
* **RH (DMR form).** The Davis–Matiyasevich–Robinson inequality holds for every
  `n ≥ 1` iff `X_RH(q)` is **not** rational (`dmr_iff_not_isRational`).
  Combined with the cited DMR theorem: RH iff `X_RH` is not rational.
* **P vs NP.** For a clocked Σ₂ form, P = NP iff `X_PNP(q)` is rational
  (`pEqNP_iff_isRational`).
* **NS (QOU-internal).** Given the obstruction-tower context with decidable
  equality, the QOU is NS-singular iff `X_NS(q)` is rational
  (`singular_iff_isRational`).

At the real place `q ↦ 1/10` these become the Liouville dichotomies in
`QOU/Transcendental/Bridges/Liouville/`. The encoding moves the difficulty of
each problem into the support of a q-series; it does not remove it.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.OpenProblemQSeries

open Polynomial PowerSeries QOU.Core.QLiouville QOU.Core.DigitTower QOU.Core.OpenProblemChecks

variable {R : Type*} [CommRing R]

/-- The exponents `(n+1)!`. -/
def factExp (n : ℕ) : ℕ := (n + 1).factorial

theorem factExp_strictMono : StrictMono factExp := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  simp only [factExp]
  rw [Nat.factorial_succ (n + 1)]
  have : 0 < (n + 1).factorial := Nat.factorial_pos _
  nlinarith

theorem factExp_gap (d : ℕ) : ∃ N, ∀ n, N ≤ n → factExp n + d < factExp (n + 1) := by
  refine ⟨d, fun n hn => ?_⟩
  simp only [factExp]
  rw [Nat.factorial_succ (n + 1)]
  have h1 : 1 ≤ (n + 1).factorial := Nat.factorial_pos _
  have h2 : (n + 1) * 1 ≤ (n + 1) * (n + 1).factorial := Nat.mul_le_mul_left _ h1
  nlinarith

/-- The q-series of a digit sequence: `Σ_{d n} q^{(n+1)!}`. -/
noncomputable def digitSeries (d : ℕ → Bool) : PowerSeries R :=
  exponentSeries factExp (fun n => d n = true)

/-- A power series is a ratio of polynomials. -/
def IsRational (X : PowerSeries R) : Prop :=
  ∃ P Q : R[X], Q ≠ 0 ∧ (Q : PowerSeries R) * X = (P : PowerSeries R)

/-- **The q-dichotomy for digit sequences**, over any nontrivial ring. -/
theorem isRational_iff_eventuallyZero [Nontrivial R] (d : ℕ → Bool) :
    IsRational (digitSeries (R := R) d) ↔ EventuallyZero d := by
  constructor
  · rintro ⟨P, Q, hQ, h⟩
    by_contra hz
    have hf : ∀ N, ∃ n, N ≤ n ∧ d n = true := by
      intro N
      by_contra hc
      push_neg at hc
      exact hz ⟨N, fun n hn => by simpa using hc n hn⟩
    exact exponentSeries_not_rational factExp_strictMono factExp_gap hf P Q hQ h
  · rintro ⟨N, hN⟩
    obtain ⟨P, hP⟩ := exponentSeries_polynomial (R := R) factExp_strictMono
      (f := fun n => d n = true) ⟨N, fun n hn => by simp [hN n hn]⟩
    exact ⟨P, 1, one_ne_zero, by simp [digitSeries, hP]⟩

/-! ## RH, P vs NP, NS -/

/-- The RH q-series. -/
noncomputable def rhSeries : PowerSeries R := digitSeries (piOneDigit dmrCheck)

/-- **RH side (DMR form):** the DMR inequality holds for all `n ≥ 1` iff the RH
q-series is not rational. -/
theorem dmr_iff_not_isRational [Nontrivial R] :
    (∀ n, 1 ≤ n → DMRInequality n) ↔ ¬ IsRational (rhSeries (R := R)) := by
  rw [← forall_dmrCheck_iff, piOne_iff_not_eventuallyZero, rhSeries,
    isRational_iff_eventuallyZero]

variable {Γ : Type} [Fintype Γ] {e : Computability.Encoding CNF Γ}

/-- The P vs NP q-series of a clocked Σ₂ form. -/
noncomputable def pnpSeries (F : ClockedSATForm e) : PowerSeries R :=
  digitSeries (sigmaTwoDigit F.R)

/-- **P = NP iff the P vs NP q-series is rational.** -/
theorem pEqNP_iff_isRational [Nontrivial R] (F : ClockedSATForm e) :
    PEqNP e ↔ IsRational (pnpSeries (R := R) F) := by
  rw [F.iff, sigmaTwo_iff_eventuallyZero, pnpSeries, isRational_iff_eventuallyZero]

/-- The NS q-series of the QOU obstruction tower. -/
noncomputable def nsSeries (S : Type*) [CommRing S] [DecidableEq S]
    [ctx : QOU.FluidDynamics.NsObstructionTowerContext S] : PowerSeries R :=
  digitSeries (piOneDigit fun n => decide (ctx.res_sigma n = 0))

/-- **QOU-internal NS blow-up iff the NS q-series is rational.** -/
theorem singular_iff_isRational [Nontrivial R] (S : Type*) [CommRing S] [DecidableEq S]
    [ctx : QOU.FluidDynamics.NsObstructionTowerContext S] :
    ctx.is_NS_singular ↔ IsRational (nsSeries (R := R) S) := by
  rw [nsSeries, isRational_iff_eventuallyZero, ← not_not (a := EventuallyZero _),
    ← piOne_iff_not_eventuallyZero, QOU.FluidDynamics.ns_obstruction_tower]
  simp

end QOU.Core.OpenProblemQSeries
