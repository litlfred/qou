import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import QOU.Core.ArchimedeanEval

/-!
# QOU.Information.reeb_operations_per_planck — discrete iterations per Reeb circuit

**Proposition** ([`prop:reeb-operations-per-planck`](../../../quantum-observable-universe/information-theory/reeb-operations-per-planck.md)).

Let `q ∈ k^× ∖ {1}` and `t_P(q) = q/(q − 1)` the Planck time (a pure number, the
steps in one circuit, not a duration). The number
of discrete `f_q`-iterations composing one Reeb circuit is

`n_R(q) = t_P(q) = q/(q − 1) = 1/ℏ_q`,  with  `ℏ_q = (q − 1)/q`.

Each iteration is one braiding evaluation (one `R`-matrix application) and
one jet-prolongation step, advancing the phase by `ℏ_q` of a full circuit.

## Formalisation notes

- **Derived arithmetic, not assumed.** The headline chain
  `n_R = t_P = q/(q−1) = 1/ℏ_q` is *derived* from the definitions
  `ℏ_q = (q − 1)/q`, `t_P = q/(q − 1)`, and `n_R = t_P` (the iteration
  count equals the Planck time, from the phase
  `s = ℏ_q · 𝒯`). The non-trivial step `t_P = 1/ℏ_q` is `field_simp`
  + `ring`. The phase-increment bound `0 < ℏ_q < 1` is likewise
  *derived* from `ℏ_q = (q − 1)/q` with `q > 1`.
- The per-iteration counts (`n_connection_apps = 1`, `n_R_matrix_evals
  = 1`) are structural *definitions* of the discrete dynamics (one `∇_q`
  application, one `R`-matrix evaluation per `f_q`-iteration), carried as
  honest data fields — not self-assumed conclusions.
- **Base ring (§7c) — `ℝ` here is correct.** The class inherits a generic
  coefficient ring `R` from `MarkovTraceContext`, but the substrate parameter
  is deliberately specialised: the whole
  proposition rests on the ordering hypothesis `1 < q_real`, and the proof runs
  through `lt_trans`, `div_pos`, `div_lt_one` and `linarith`.  Ordering and
  `linarith` are archimedean, so this block sits after the
  substrate→archimedean wall.  Reviewed under bean `qou-mtcx`; do not "port" it
  to `R` to reduce an `ℝ` count.
- **`q_real` is now tied to the inherited `q : R`** (bean `qou-mt7r`). The class
  extends `QOU.Shared.ArchimedeanEval`, which carries an assumed evaluation
  `eval : R →+* ℝ` and *derives* `q_real := eval q`. It used to be an
  independent field, so a context could set `q_real := 37` alongside an
  unrelated `q` and this proposition still held — it was a statement about *a*
  real number, not about this universe's substrate parameter. The evaluation is
  assumed, not constructed: it is **not** the archimedean τ-functor, and
  `ArchimedeanEval.ofRingHom` machine-checks how little it takes to inhabit.

-- Ref: [leitner2026] quantum-observable-universe/information-theory/reeb-operations-per-planck.md
-/

namespace QOU.Information

/-- Inputs for the Reeb-operations-per-Planck identity.

    The substrate definitions (`ℏ_q = (q−1)/q`, `t_P = q/(q−1)`,
    `n_R = t_P`) are carried as fields; the arithmetic identities
    `t_P = 1/ℏ_q` and `0 < ℏ_q < 1` are *derived* in the theorem, not
    assumed. The per-iteration operation counts are modelling data. -/
class ReebOperationsPerPlanckContext extends QOU.Shared.ArchimedeanEval where
  /-- `q > 1` (QOU regime).

      `q_real` is no longer a field here: it is `ArchimedeanEval.q_real`, i.e.
      `eval q`, so this bound now constrains the image of the inherited
      substrate parameter rather than a free real (bean `qou-mt7r`). -/
  q_gt_one : 1 < toArchimedeanEval.q_real
  /-- Substrate q-Planck constant `ℏ_q`. -/
  hbar_q : ℝ
  /-- **Definition:** `ℏ_q = (q − 1)/q`. -/
  hbar_q_eq : hbar_q = (toArchimedeanEval.q_real - 1) / toArchimedeanEval.q_real
  /-- Planck time `t_P(q)`. -/
  t_P : ℝ
  /-- **Definition:** `t_P = q/(q − 1)`. -/
  t_P_eq : t_P = toArchimedeanEval.q_real / (toArchimedeanEval.q_real - 1)
  /-- Number of iterations per Reeb circuit `n_R(q)`. -/
  n_R : ℝ
  /-- **Definition (phase `s = ℏ_q · 𝒯`):** the iteration
      count composing one circuit equals the Planck time. -/
  n_R_eq_t_P : n_R = t_P
  /-- Number of `∇_q` connection applications per iteration. -/
  n_connection_apps : ℕ
  /-- Modelling datum (ii): each iteration applies `∇_q` exactly once. -/
  n_connection_apps_eq : n_connection_apps = 1
  /-- Number of `R`-matrix evaluations per iteration. -/
  n_R_matrix_evals : ℕ
  /-- Modelling datum (iii): each iteration evaluates exactly one
      `R`-matrix. -/
  n_R_matrix_evals_eq : n_R_matrix_evals = 1

/-- **Discrete iterations per Reeb circuit** ([`prop:reeb-operations-per-planck`]).

    `n_R = t_P = q/(q − 1) = 1/ℏ_q`, the phase increment satisfies
    `0 < ℏ_q < 1`, and each iteration performs one `∇_q` application and
    one `R`-matrix evaluation — all *derived* from the substrate
    definitions and `q > 1`. -/
-- Ref: [leitner2026] quantum-observable-universe/information-theory/reeb-operations-per-planck.md
theorem reeb_operations_per_planck [ctx : ReebOperationsPerPlanckContext] :
    (ctx.n_R = ctx.t_P ∧ ctx.t_P = ctx.q_real / (ctx.q_real - 1) ∧
     ctx.t_P = 1 / ctx.hbar_q) ∧
    (0 < ctx.hbar_q ∧ ctx.hbar_q < 1) ∧
    ctx.n_connection_apps = 1 ∧
    ctx.n_R_matrix_evals = 1 := by
  have hq0 : (0 : ℝ) < ctx.q_real := lt_trans one_pos ctx.q_gt_one
  have hq1 : (0 : ℝ) < ctx.q_real - 1 := by linarith [ctx.q_gt_one]
  refine ⟨⟨ctx.n_R_eq_t_P, ctx.t_P_eq, ?_⟩, ⟨?_, ?_⟩,
          ctx.n_connection_apps_eq, ctx.n_R_matrix_evals_eq⟩
  · -- t_P = 1 / ℏ_q
    rw [ctx.t_P_eq, ctx.hbar_q_eq]
    rw [one_div, inv_div]
  · -- 0 < ℏ_q
    rw [ctx.hbar_q_eq]
    exact div_pos hq1 hq0
  · -- ℏ_q < 1
    rw [ctx.hbar_q_eq, div_lt_one hq0]
    linarith

/-- **Discrete iterations per Reeb circuit, over any commutative ring** ([`prop:reeb-operations-per-planck`]).

    This is the statement as the narrative proof argues it, with no context class: in a commutative
    ring `R` with `q` a unit (inverse `qinv`) and `q − 1` a unit, put `ℏ_q = (q − 1)·q⁻¹`. One
    `f_q`-iteration advances the Reeb phase by `ℏ_q` of a circuit, so the iteration count `n` of one
    circuit is the solution of `n · ℏ_q = 1`. Then `ℏ_q` is a unit, `n · (q − 1) = q`, and
    `n = q · (q − 1)⁻¹ = ℏ_q⁻¹`, the Planck time `t_P(q) = q/(q − 1)`. Only the units `q` and `q − 1`
    are used (over a field: `q ≠ 0, 1`). The equation `n · ℏ_q = 1` is the definition of the count
    (one iteration per step `ℏ_q`); nothing else is assumed. -/
theorem reeb_operations_per_planck_count {R : Type*} [CommRing R] (q qinv : R)
    (hqinv : q * qinv = 1) (hq1 : IsUnit (q - 1)) (n : R) (hn : n * ((q - 1) * qinv) = 1) :
    IsUnit ((q - 1) * qinv) ∧ n * (q - 1) = q ∧ n = q * Ring.inverse (q - 1) ∧
      n = Ring.inverse ((q - 1) * qinv) := by
  have hh : IsUnit ((q - 1) * qinv) := IsUnit.of_mul_eq_one_right _ hn
  have h1 : n * (q - 1) = q := by
    calc n * (q - 1) = n * ((q - 1) * qinv) * q := by
          rw [mul_assoc n, mul_assoc, mul_comm qinv q, hqinv, mul_one]
      _ = q := by rw [hn, one_mul]
  refine ⟨hh, h1, ?_, ?_⟩
  · calc n = n * ((q - 1) * Ring.inverse (q - 1)) := by rw [Ring.mul_inverse_cancel _ hq1, mul_one]
      _ = q * Ring.inverse (q - 1) := by rw [← mul_assoc, h1]
  · calc n = n * (((q - 1) * qinv) * Ring.inverse ((q - 1) * qinv)) := by
          rw [Ring.mul_inverse_cancel _ hh, mul_one]
      _ = Ring.inverse ((q - 1) * qinv) := by rw [← mul_assoc, hn, one_mul]

/-- **Real regime `q > 1`** of [`prop:reeb-operations-per-planck`]: the phase step
    `ℏ_q = (q − 1)/q` lies strictly between `0` and `1`, so the iteration count `n = 1/ℏ_q` of a
    circuit is a real number strictly greater than `1`. -/
theorem reeb_operations_per_planck_real (q : ℝ) (hq : 1 < q) :
    0 < (q - 1) / q ∧ (q - 1) / q < 1 ∧ 1 < q / (q - 1) := by
  have hq0 : (0 : ℝ) < q := lt_trans one_pos hq
  have hq1 : (0 : ℝ) < q - 1 := by linarith
  refine ⟨div_pos hq1 hq0, (div_lt_one hq0).mpr (by linarith), ?_⟩
  rw [one_lt_div hq1]
  linarith

/-- **Complete package for [`prop:reeb-operations-per-planck`]** (`qou-96s3`): unites the
commutative-ring unit identities `IsUnit ℏ_q`, `n (q - 1) = q`, and
`n = q (q - 1)⁻¹ = ℏ_q⁻¹` (`reeb_operations_per_planck_count`) with the strict ordering
`0 < ℏ_q < 1 < n_R(q)` both for real `q > 1` (`reeb_operations_per_planck_real`) and over any
strictly ordered commutative ring. -/
theorem reeb_operations_per_planck_complete {R : Type*} [CommRing R] (q qinv : R)
    (hqinv : q * qinv = 1) (hq1 : IsUnit (q - 1)) (n : R) (hn : n * ((q - 1) * qinv) = 1) :
    (IsUnit ((q - 1) * qinv) ∧ n * (q - 1) = q ∧ n = q * Ring.inverse (q - 1) ∧
      n = Ring.inverse ((q - 1) * qinv)) ∧
    (∀ q_real : ℝ, 1 < q_real →
      0 < (q_real - 1) / q_real ∧ (q_real - 1) / q_real < 1 ∧ 1 < q_real / (q_real - 1)) ∧
    (∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (qs qsinv ns : S),
      1 < qs → qs * qsinv = 1 → ns * ((qs - 1) * qsinv) = 1 →
        0 < (qs - 1) * qsinv ∧ (qs - 1) * qsinv < 1 ∧ 1 < ns) := by
  refine ⟨reeb_operations_per_planck_count q qinv hqinv hq1 n hn, reeb_operations_per_planck_real,
    fun {S} _ _ _ qs qsinv ns hqs hqsinv hns => ?_⟩
  have hqs0 : (0 : S) < qs := lt_trans zero_lt_one hqs
  have hqs1 : (0 : S) < qs - 1 := sub_pos.mpr hqs
  have hqsinv0 : (0 : S) < qsinv := by
    by_contra h
    have : qs * qsinv ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hqs0.le (not_lt.mp h)
    linarith [hqsinv, @zero_lt_one S _ _ _]
  have hhbar0 : (0 : S) < (qs - 1) * qsinv := mul_pos hqs1 hqsinv0
  have hhbar1 : (qs - 1) * qsinv < 1 := by
    have : (qs - 1) * qsinv = 1 - qsinv := by
      rw [sub_mul, hqsinv, one_mul]
    linarith
  have hns0 : (0 : S) < ns := by
    by_contra h
    have : ns * ((qs - 1) * qsinv) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (not_lt.mp h) hhbar0.le
    linarith [hns, @zero_lt_one S _ _ _]
  have hns1 : 1 < ns := by
    have hlt : ns * ((qs - 1) * qsinv) < ns * 1 := mul_lt_mul_of_pos_left hhbar1 hns0
    rwa [hns, mul_one] at hlt
  exact ⟨hhbar0, hhbar1, hns1⟩

end QOU.Information
