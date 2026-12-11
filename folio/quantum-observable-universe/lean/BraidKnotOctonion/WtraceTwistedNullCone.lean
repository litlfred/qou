import BraidKnotOctonion.WtraceTwistedPositivity

/-!
# The hypotheses of the T_β collapse at convention D, and its null cone

Serves `prop:t-beta-markov-frobenius-collapse-convention-d` (bean `qou-ifuw`).

`prop:t-beta-markov-frobenius-collapse` (Lean `t_beta_collapse_mod_radical`) assumes, for the
Markov trace `tr_M` and the anti-involution `†` fixing each `σᵢ`,

* (I) `tr_M(X†) = tr_M(X)`, and
* (P) `0 ≤ tr_M(Y Y†)`,

and concludes `S² ≤ tr_M(X X†)` when `tr_M X = S`, with equality exactly when `X − S·1` lies in
the null cone `{Y : tr_M(Y Y†) = 0}`. At convention D, `z = q³/(q²+1)`, with `tr_M = wtrace` on
`H_{n+1}(q) = Hecke K q q⁻¹ n`, (I) and (P) are `wtrace_dag` and `wtrace_mul_dag_nonneg`
(`WtraceTwistedPositivity`, ordered field, `1 < q`). This file adds the null cone:

* `trace_rep_mul_dag_eq_zero_iff` — on one seminormal block `V_ν`,
  `tr(ρ_ν(Y) ρ_ν(Y†)) = 0 ↔ ρ_ν(Y) = 0`: the trace is `Σ_{T,T'} ρ(Y)_{T T'}² · D_T / D_{T'}` with
  every `D_T > 0`;
* `wtrace_mul_dag_eq_zero_iff` — `tr_M(Y Y†) = 0` iff `ρ_ν(Y) = 0` for every shape `ν` with at most
  two rows. The weights are positive exactly on those shapes and vanish on the shapes with three or
  more rows, so the null cone is the joint kernel of the two-row blocks: the elements living in the
  three-row Wedderburn blocks.
* `t_beta_hypotheses_conventionD` — (I), (P) and the null-cone identification, bundled.

Base ring (§7c): `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, `1 < q`. The field is the
seminormal form's (its entries are fractions in `q`); the order is used for `D_T > 0` and for the
signs of the weights. No `ℝ`.

-- Ref: [wenzl1988] Hecke algebras of type A_n and subfactors
-- Ref: [leitner2026] bean qou-ifuw
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal

namespace SeminormalRep

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] (q : K) {μ : YoungDiagram}
  (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (hN : μ.cells.card = n + 1)

/-- **One block of the null cone.** `tr(ρ(Y) ρ(Y†)) = 0` exactly when `ρ(Y) = 0`. -/
theorem trace_rep_mul_dag_eq_zero_iff (hq : 1 < q) (x : Hecke K q q⁻¹ n) :
    (seminormalRep q hq0 hq2 n hN x
        * seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)).trace = 0
      ↔ seminormalRep q hq0 hq2 n hN x = 0 := by
  set A := seminormalRep q hq0 hq2 n hN x
  set B := seminormalRep q hq0 hq2 n hN (Hecke.dag K q q⁻¹ n x)
  -- each term `A_{T T'} B_{T' T}` is `A_{T T'}² D_T / D_{T'}`, so it is `≥ 0`
  have hterm : ∀ T T' : StandardYoungTableau μ,
      A T T' * B T' T * pairW q T' = A T T' * A T T' * pairW q T := by
    intro T T'
    have h := pairW_mul_rep_dag_apply q hq0 hq2 n hN x T' T
    rw [mul_assoc, mul_comm (B T' T), h, ← mul_assoc]
  have hnn : ∀ T T' : StandardYoungTableau μ, 0 ≤ A T T' * B T' T := by
    intro T T'
    have hp' := pairW_pos q hq T'
    have : 0 ≤ A T T' * B T' T * pairW q T' := by
      rw [hterm]; exact mul_nonneg (mul_self_nonneg _) (pairW_pos q hq T).le
    exact (mul_nonneg_iff_of_pos_right hp').mp this
  constructor
  · intro h0
    unfold Matrix.trace at h0
    simp only [Matrix.diag_apply, Matrix.mul_apply] at h0
    have hrow := (Finset.sum_eq_zero_iff_of_nonneg fun T _ =>
      Finset.sum_nonneg fun T' _ => hnn T T').mp h0
    funext T T'
    have hTT := (Finset.sum_eq_zero_iff_of_nonneg fun T' _ => hnn T T').mp
      (hrow T (Finset.mem_univ T)) T' (Finset.mem_univ T')
    have hsq : A T T' * A T T' * pairW q T = 0 := by rw [← hterm, hTT, zero_mul]
    have hA : A T T' * A T T' = 0 :=
      (mul_eq_zero.mp hsq).resolve_right (pairW_pos q hq T).ne'
    exact mul_self_eq_zero.mp hA
  · intro h0
    rw [h0, Matrix.zero_mul, Matrix.trace_zero]

/-- **The null cone of the twisted form at `z_D`.** `tr_M(Y Y†) = 0` iff `Y` acts by zero on every
seminormal block of a shape with at most two rows. -/
theorem wtrace_mul_dag_eq_zero_iff (hq : 1 < q) (n : ℕ) (x : Hecke K q q⁻¹ n) :
    wtrace q hq0 hq2 n (x * Hecke.dag K q q⁻¹ n x) = 0
      ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
          seminormalRep q hq0 hq2 n ν.2 x = 0 := by
  rw [wtrace_apply]
  have hnn : ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      0 ≤ ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1
        * (seminormalRep q hq0 hq2 n ν.2 (x * Hecke.dag K q q⁻¹ n x)).trace := by
    intro ν
    rw [map_mul]
    exact mul_nonneg (ocneanuWeight_conventionD_nonneg q hq ν.1)
      (trace_rep_mul_dag_nonneg q hq0 hq2 n ν.2 hq x)
  rw [Finset.sum_eq_zero_iff_of_nonneg fun ν _ => hnn ν]
  constructor
  · intro h ν hν
    have hw := ocneanuWeight_conventionD_pos_of_two_rows q (by linarith) (ne_of_gt hq) ν.1 hν
    have h1 := h ν (Finset.mem_univ ν)
    rw [map_mul] at h1
    exact (trace_rep_mul_dag_eq_zero_iff q hq0 hq2 n ν.2 hq x).mp
      ((mul_eq_zero.mp h1).resolve_left hw.ne')
  · intro h ν _
    rcases Nat.eq_zero_or_pos (ν.1.rowLen 2) with h2 | h3
    · rw [map_mul, (trace_rep_mul_dag_eq_zero_iff q hq0 hq2 n ν.2 hq x).mpr (h ν h2), mul_zero]
    · rw [ocneanuWeight_conventionD_eq_zero_of_three_rows q (by positivity) ν.1 h3, zero_mul]

/-- **The two hypotheses of the T_β collapse hold at convention D, and its null cone is the joint
kernel of the two-row blocks** (`prop:t-beta-markov-frobenius-collapse-convention-d`). Over an
ordered field with `1 < q`, for `tr_M = wtrace` on `H_{n+1}(q)` and `†` the anti-involution fixing
each generator:

* (I) `tr_M(X†) = tr_M(X)`;
* (P) `0 ≤ tr_M(Y Y†)`;
* `tr_M(Y Y†) = 0` iff `ρ_ν(Y) = 0` for every shape `ν ⊢ n+1` with at most two rows. -/
theorem t_beta_hypotheses_conventionD (hq : 1 < q) (n : ℕ) :
    (∀ X : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Hecke.dag K q q⁻¹ n X) = wtrace q hq0 hq2 n X) ∧
      (∀ Y : Hecke K q q⁻¹ n, 0 ≤ wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y)) ∧
      (∀ Y : Hecke K q q⁻¹ n,
        wtrace q hq0 hq2 n (Y * Hecke.dag K q q⁻¹ n Y) = 0
          ↔ ∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1}, ν.1.rowLen 2 = 0 →
              seminormalRep q hq0 hq2 n ν.2 Y = 0) :=
  ⟨wtrace_dag q hq hq0 hq2 n, wtrace_mul_dag_nonneg q hq hq0 hq2 n,
    wtrace_mul_dag_eq_zero_iff q hq0 hq2 hq n⟩

end SeminormalRep

end QOU.SchurWeyl
