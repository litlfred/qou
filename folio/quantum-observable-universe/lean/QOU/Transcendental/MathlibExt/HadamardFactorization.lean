/-
  Hadamard factorization for entire functions of finite order — the Mathlib
  v4.24.0 gap (grep-confirmed absent).

  ⚠ MOTIVATION RETRACTED 2026-08-08 — THIS CHAIN IS NOT THE ROUTE TO
  `uniqueUpToScalar`. See `docs/audits/2026-08-08-hadamard-vs-liouville-route.md`.

  Two things are wrong with the motivation as stated below.

  (1) `phiBProd` is NOT ENTIRE, so `IsEntireOfOrderLE (phiBProd b) ρ` — whose
      first conjunct is `Differentiable ℂ` — is unavailable at every `ρ`. It is a
      RATIO of two products whose denominator factor vanishes at an explicit
      point for every `b ≠ 0` (`QOU.Mathlib.HadamardApplicability.denFactor_eq_zero`,
      sorry-free). Its two HALVES are entire and Hadamard applies to those
      (`differentiable_numProd`, `differentiable_denProd`), but that is a
      different statement from the one below.

  (2) More decisively, the target does not need this chain at all.
      `DoublyPeriodicLiouville` is SORRY-FREE and already reduces
      `uniqueUpToScalar` to two smaller named inputs — `hratio` (bean qou-cons:
      the ratio of two FaddeevPhi solutions is entire, their divisors coinciding)
      and `hibinv` (bean qou-rp5f) — with the doubly-periodic ⇒ constant step
      PROVED. Bean qou-lv34 calls that "the only honest route". Neither remaining
      input is Hadamard factorization, and neither is made easier by it.

      That file also states, correctly and in prose, that `Φ_b` "is meromorphic
      with a genuine zero/pole lattice" — a sibling file in this repository
      contradicted the motivation below before it was written.

  WHAT IS NOT RETRACTED: the bricks. PI-2 (`WeierstrassFactorEstimate`), PI-3
  (`multipliable_canonicalProduct`), `BorelCaratheodory`, and the entirety
  results are correct, sorry-free and reusable Mathlib-gap infrastructure. They
  simply have no current consumer. Do not finish PI-4/PI-5 on the justification
  below; name a target that actually needs canonical products first.

  ORIGINAL MOTIVATION, kept for history (epic qou-lbth, brick PI-1;
  pentagon-infra blocker). The residual
  leg of `PentagonRigidity.uniqueUpToScalar` reduces (PR #4120 +
  `MeromorphicSameOrder.lean`) to the analytic fact that the canonical minimal
  Faddeev solution `phiBProd` is selected among all `phiBProd·(elliptic)`
  multiples by a growth/minimality principle. That principle was claimed to be a
  special case of the **Hadamard factorization theorem**: an entire function of finite order
  `ρ` equals `exp(g)·∏ₙ Eₚ(z/aₙ)`, a product of Weierstrass primary factors over
  its zeros `aₙ` times the exponential of a polynomial `g` of degree `≤ ρ`, with
  genus `p ≤ ρ`. Mathlib has Jensen's formula, the Nevanlinna value-distribution
  cone (`Analysis/Complex/ValueDistribution/`), Liouville, analytic/meromorphic
  order and isolated zeros — but **not** the Weierstrass primary factor `Eₚ`, the
  order-of-growth `ρ`, the genus, the canonical product, or the factorization
  theorem itself. (`Analysis/Complex/Hadamard.lean` is the *three-lines* theorem,
  a different result.)

  SCOPE (honest — this is a multi-week build; PI-1 scaffolds it, does not fake
  it). Proved sorry-free here (the tractable first bricks):

    * `weierstrassFactor p z = (1 - z)·exp(∑_{k<p} z^{k+1}/(k+1))` — the definition.
    * `weierstrassFactor_apply_zero` : `Eₚ(0) = 1`.
    * `weierstrassFactor_genus_zero`  : `E₀(z) = 1 - z`.
    * `weierstrassFactor_eq_zero_iff` : `Eₚ(z) = 0 ↔ z = 1` (exp is nonvanishing).
    * `differentiable_weierstrassFactor` : each `Eₚ` is entire.
    * `norm_one_sub_weierstrassFactor_le` — the Weierstrass estimate
      `‖1 - Eₚ(z)‖ ≤ ‖z‖^{p+1}` for `‖z‖ ≤ 1`, the convergence-critical lemma.
      PI-2, closed 2026-08-07 in `WeierstrassFactorEstimate`.
    * `multipliable_canonicalProduct` — convergence of the canonical product
      `∏ₙ Eₚ(z/aₙ)` when `∑ₙ ‖aₙ‖^{-(p+1)} < ∞`. PI-3, closed 2026-08-08.

  Stated precisely with a cited `sorry` (the genuinely-hard analytic core — NOT
  vacuous `True`, NOT axiomatized as-if-proved):

    * `hadamard_factorization` — **the factorization theorem** (the stated-open
      core, PI-5, the ONLY remaining `sorry` in this file). It is the fact that
      pins `phiBProd` among its elliptic multiples.

  DEFINITIONS also introduced: `IsEntireOfOrderLE f ρ` (finite order of growth,
  via the standard exponential-type bound `‖f z‖ ≤ A·exp(C·‖z‖^ρ)`) and
  `IsGenus a p` (the genus of a zero sequence: minimal `p` with `∑ ‖aₙ‖^{-(p+1)}`
  summable). §7c: the growth is archimedean (`Real.exp`, `Real.rpow`, norms), so
  `ℝ`/`ℂ` here are genuine, not gratuitous.

  ROADMAP (tractable-brick order; see docs/audits/2026-07-20-pi1-hadamard-scaffold.md):
    PI-2  DONE (2026-08-07). `norm_one_sub_weierstrassFactor_le` — but NOT from
          the nonneg-coefficient series this roadmap proposed; that route needs
          real power-series machinery. See `WeierstrassFactorEstimate`.
    PI-3  DONE (2026-08-08). `multipliable_canonicalProduct` from PI-2 plus
          `Complex.multipliable_one_add_of_summable`. The roadmap's
          "`Summable.multipliable`" does not exist under that name; the working
          criterion is `Summable f → Multipliable (1 + f)`, and the `‖z‖ ≤ 1`
          side condition of PI-2 holds only EVENTUALLY, which is exactly what
          `Summable.of_norm_bounded_eventually_nat` accepts.
    PI-4  order/genus lemmas (`p ≤ ρ`, exponent of convergence ≤ order).
          Exponent of convergence ≤ order is PROVED (2026-11-20) in
          `ExponentOfConvergence.summable_divisor_mul_rpow_neg`, via Jensen
          (`JensenZeroCounting`); genus corollary `summable_divisor_floor_genus`.
    PI-5  progress (2026-11-20). PROVED: the canonical product is entire and of order
          ≤ σ when ∑‖aₙ‖^{-σ} < ∞ (`QOU.Mathlib.CanonicalProductGrowth`); a zero-free
          entire function of order ≤ ρ is exp of a polynomial of degree ≤ ρ
          (`HadamardZeroFree.exists_polynomial_of_zeroFree`). STILL OPEN:
          enumerating the zeros (divisor → sequence with multiplicity), showing f/P is
          entire and zero-free, and the lower bound on |P| off small discs that gives
          f/P order ≤ ρ (minimum-modulus estimate).
          UPDATE (same day): all three are PROVED (`HadamardQuotient`,
          `HadamardMinimumModulus`), and `HasHadamardFactorization` is instantiated,
          sorry-free, by `QOU.Mathlib.HadamardAssembly.hadamard_factorization_unconditional`.
          The class stays declared here only because this module cannot import the proof.
    PI-5  Jensen ⇒ zero-counting ⇒ the factorization (deepest; needs Nevanlinna).

  -- Ref: [leitner2026] standard complex analysis: Ahlfors, *Complex Analysis*,
     3rd ed., §5.3 (Weierstrass products) + §5.3.2 (Hadamard's theorem);
     Conway, *Functions of One Complex Variable I*, XI.§2–3.

Archimedean step: T3 `weierstrassFactor_apply_zero`. The remaining 10 statement(s) of this file are one per module in the `HadamardFactorization/` chain; import `QOU.Transcendental.MathlibExt.HadamardFactorization.HadamardFactorization` for all of them.
-/

import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Summable
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.Definitions
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate
import QOU.Transcendental.MathlibExt.WeierstrassFactorEstimate.NormOneSubWeierstrassFactorLe

namespace HadamardFactorization

open scoped BigOperators

/-! ## Weierstrass primary factor -/

/-- The **Weierstrass primary factor** (elementary factor) of genus `p`:
    `Eₚ(z) = (1 - z)·exp(∑_{k=1}^{p} z^k / k)`.
    Reindexed with `k = 0 … p-1` so the summand is `z^{k+1}/(k+1)`.
    `E₀(z) = 1 - z`; higher `p` add the exponential convergence-accelerating
    factor that makes the canonical product converge. -/
noncomputable def weierstrassFactor (p : ℕ) (z : ℂ) : ℂ :=
  (1 - z) * Complex.exp (∑ k ∈ Finset.range p, z ^ (k + 1) / ((k : ℂ) + 1))

@[simp]
theorem weierstrassFactor_apply_zero (p : ℕ) : weierstrassFactor p 0 = 1 := by
  have hsum : (∑ k ∈ Finset.range p, (0 : ℂ) ^ (k + 1) / ((k : ℂ) + 1)) = 0 :=
    Finset.sum_eq_zero fun k _ => by simp [pow_succ]
  simp [weierstrassFactor, hsum]

/-- Genus-zero primary factor is the bare linear factor `E₀(z) = 1 - z`. -/
@[simp]
theorem weierstrassFactor_genus_zero (z : ℂ) : weierstrassFactor 0 z = 1 - z := by
  simp [weierstrassFactor]

/-! ## Order of growth and genus -/

/-- `f` is entire of **order of growth `≤ ρ`**: it is differentiable on all of
    `ℂ` and satisfies an exponential-type bound `‖f z‖ ≤ A · exp(C · ‖z‖^ρ)`.
    The order of `f` is the infimum of such `ρ`; this predicate records the
    upper leg used by Hadamard's theorem (degree of `g` and genus `≤ ρ`). -/
def IsEntireOfOrderLE (f : ℂ → ℂ) (ρ : ℝ) : Prop :=
  Differentiable ℂ f ∧
    ∃ A C : ℝ, 0 < C ∧ ∀ z : ℂ, ‖f z‖ ≤ A * Real.exp (C * ‖z‖ ^ ρ)

/-- `p` is the **genus** of the zero sequence `a`: the least natural number for
    which `∑ₙ ‖aₙ‖^{-(p+1)}` converges. Encoded as: the `(p+1)`-sum converges,
    and either `p = 0` or the `p`-sum diverges (minimality). -/
def IsGenus (a : ℕ → ℂ) (p : ℕ) : Prop :=
  Summable (fun n => 1 / ‖a n‖ ^ (p + 1)) ∧
    (p = 0 ∨ ¬ Summable (fun n => 1 / ‖a n‖ ^ p))

/-! ## The hard analytic core (stated-open, cited `sorry`) -/

/-! ### The `ℕ`-indexed statement was FALSE — refuted, then repaired

An earlier version of `hadamard_factorization` enumerated the zeros as
`a : ℕ → ℂ` with `∀ n, f (a n) = 0`. That is not merely hard to prove; it is
**false**, and the two theorems below are a sorry-free refutation.

`Complex.exp` has order `1` and `exp 0 = 1 ≠ 0`, so it satisfies every
hypothesis — but it has NO zeros at all, so no `a : ℕ → ℂ` can satisfy
`∀ n, f (a n) = 0`. A `ℕ`-indexed enumeration cannot express "finitely many
zeros", let alone none. The sorry on that statement could never have been
closed; it could only ever have been used to derive anything at all.

The repair existentially quantifies the index type, so `ι = Empty` covers the
zero-free case. `hadamard_factorization_statement_satisfiable_for_exp` checks
that the repaired statement really is satisfiable in exactly the case that
refuted the old one — a regression test, not a restatement. -/

end HadamardFactorization
