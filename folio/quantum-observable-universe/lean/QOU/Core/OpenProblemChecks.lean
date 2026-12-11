import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.Algebra.IsPrimePow
import Mathlib.Computability.TuringMachine.Computable
/-!
# QOU.Core.OpenProblemChecks — finitely checkable forms of RH and P = NP

Owner, 2026-12-04 (Carl): "if P=NP then some # is algebraic, if != then
transcendental"; card "Also do RH the same way". These are the arithmetic
inputs of the digit-tower dichotomies
(`QOU/Transcendental/Bridges/Liouville/OpenProblemDichotomies.lean`). Nothing
here is analytic: rationals, naturals, lists and Mathlib's Turing machines.

## Human-readable statements

* **Davis–Matiyasevich–Robinson check (RH, Π₁).** Following
  M. Davis, Yu. Matiyasevich, J. Robinson, *Hilbert's tenth problem.
  Diophantine equations: positive aspects of a negative solution*,
  Proc. Sympos. Pure Math. 28 (1976), 323–378, Theorem 2 (p. 334):
  `η(j) = p` if `j = p^k` is a prime power and `η(j) = 1` otherwise (`dmrEta`);
  `δ(x) = ∏_{n < x} ∏_{j ≤ n} η(j)` (`dmrDelta`); and for `n ≥ 1` the check is
  `(H_{δ(n)} − n²/2)² < 36 n³`, with `H_m = Σ_{k ≤ m} 1/k` (Mathlib `harmonic`)
  (`DMRInequality`, `dmrCheck`). DMR prove that RH is equivalent to the check
  holding for every `n ≥ 1`; that equivalence is not in Mathlib and is carried
  in the bridge file as the named hypothesis `DMRCriterion`, never as an axiom.
  Every quantity in the check is a natural number or a rational number.
* **SAT and P = NP.** A CNF formula is a list of clauses, a clause a list of
  literals `(v, b)` ("variable `v` has value `b`") (`CNF`). `φ` is satisfiable
  when some assignment `σ : ℕ → Bool` makes every clause contain a true literal
  (`CNF.Satisfiable`). For a finite encoding `e` of CNF formulas, `PEqNP e`
  says SAT is decided by a polynomial-time Mathlib `TM2` machine
  (`TM2ComputableInPolyTime e.encode finEncodingBoolBool.encode satFun`); by Cook–Levin this is
  P = NP whenever `e` is a standard (polynomially equivalent) encoding.
* **Clocked Σ₂ form.** `ClockedSATForm e` packages a check
  `R : ℕ → ℕ → Bool` ("the `j`-th machine, clocked at `n^j + j` steps, decides
  SAT correctly on every formula of encoded length `≤ n`") with the statement
  `PEqNP e ↔ ∃ j, ∀ n, R j n`. The intended `R` is the clocked enumeration of
  TM2 machines; building it in Lean is open (it needs an enumeration of finite
  TM2 machines). **Caveat:** classically *some* `R` satisfying the `iff` always
  exists (a constant one), so the content of a `ClockedSATForm` is that its `R`
  is the explicit clocked checker, which must be checked by reading its
  definition, not by its type.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.OpenProblemChecks

/-! ## RH: the Davis–Matiyasevich–Robinson check -/

/-- `η(j) = p` if `j = p^k` (`k ≥ 1`) is a prime power, else `1`. -/
def dmrEta (j : ℕ) : ℕ := if IsPrimePow j then j.minFac else 1

/-- For a prime power `p^k`, `η(p^k) = p`. -/
theorem dmrEta_prime_pow {p k : ℕ} (hp : p.Prime) (hk : 0 < k) : dmrEta (p ^ k) = p := by
  have h : IsPrimePow (p ^ k) := (hp.isPrimePow).pow hk.ne'
  simp only [dmrEta, if_pos h]
  exact hp.pow_minFac hk.ne'

/-- `δ(x) = ∏_{n < x} ∏_{j ≤ n} η(j)`. -/
def dmrDelta (x : ℕ) : ℕ := ∏ n ∈ Finset.range x, ∏ j ∈ Finset.range (n + 1), dmrEta j

/-- The DMR inequality at `n`: `(H_{δ(n)} − n²/2)² < 36 n³`. -/
def DMRInequality (n : ℕ) : Prop :=
  (harmonic (dmrDelta n) - (n : ℚ) ^ 2 / 2) ^ 2 < 36 * (n : ℚ) ^ 3

instance (n : ℕ) : Decidable (DMRInequality n) := by
  unfold DMRInequality; infer_instance

/-- The Π₁ check, indexed from `0`: check `m` is the DMR inequality at
`n = m + 1`. -/
def dmrCheck (m : ℕ) : Bool := decide (DMRInequality (m + 1))

/-- The checks all pass iff the DMR inequality holds for every `n ≥ 1`. -/
theorem forall_dmrCheck_iff :
    (∀ m, dmrCheck m = true) ↔ ∀ n, 1 ≤ n → DMRInequality n := by
  constructor
  · intro h n hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    simpa [dmrCheck] using h m
  · intro h m
    simpa [dmrCheck] using h (m + 1) (by omega)

/-! ## SAT and P = NP -/

/-- A literal `(v, b)`: variable `v` takes value `b`. -/
abbrev Literal := ℕ × Bool

/-- A CNF formula: a list of clauses, each a list of literals. -/
abbrev CNF := List (List Literal)

/-- Evaluate a CNF formula under an assignment. -/
def CNF.eval (σ : ℕ → Bool) (φ : CNF) : Bool :=
  φ.all fun c => c.any fun l => σ l.1 == l.2

/-- `φ` is satisfiable. -/
def CNF.Satisfiable (φ : CNF) : Prop := ∃ σ : ℕ → Bool, φ.eval σ = true

/-- The SAT function. -/
noncomputable def satFun (φ : CNF) : Bool := by
  classical exact decide φ.Satisfiable

open Turing Computability

/-- **P = NP, for the encoding `e` of CNF formulas**: SAT is computed by a
polynomial-time TM2 machine. -/
def PEqNP {Γ : Type} [Fintype Γ] (e : Encoding CNF Γ) : Prop :=
  Nonempty (TM2ComputableInPolyTime e.encode finEncodingBoolBool.encode satFun)

/-- A clocked Σ₂ form of P = NP for the encoding `e` (see the module caveat:
its content is the explicit definition of `R`). -/
structure ClockedSATForm {Γ : Type} [Fintype Γ] (e : Encoding CNF Γ) where
  /-- `R j n`: machine `j`, clocked at `n^j + j`, is correct on all formulas of
  encoded length `≤ n`. -/
  R : ℕ → ℕ → Bool
  /-- P = NP iff some clocked machine is correct at every length. -/
  iff : PEqNP e ↔ ∃ j, ∀ n, R j n = true

end QOU.Core.OpenProblemChecks
