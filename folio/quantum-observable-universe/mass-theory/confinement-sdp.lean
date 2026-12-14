import QOU.Core.Basic
import QOU.Transcendental.CompactQuantumMetrics.SDPStrongDuality
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU.ParticleInteractions.ConfinementSDP

Confinement as a semidefinite program with matrix Frobenius
positivity. Primal: `min ⟨T, Φ⟩` s.t. `Φ ⪰ 0`, per-block Frobenius
positivity, 2×2 pair PSD. Dual matrix inequality
`y₀ I + Σ y_λ π_λ − T ⪯ 0`. The scalar LP
(`prop:confinement-lp`) is the diagonal rank-1 projection.

LaTeX: `\label{prop:confinement-sdp}`
-/

set_option autoImplicit false

namespace QOU.ParticleInteractions

class ConfinementSDPData where
  /-- The ambient space of the primal variable `Φ`.  A field because this
      class held three real optima and no primal variable at all, so there
      was nothing for Slater's condition to quantify over. -/
  Primal : Type
  /-- Strict positive-definiteness `Φ ≻ 0`. -/
  PosDef : Primal → Prop
  /-- The primal feasible set. -/
  Feasible : Primal → Prop
  primalOpt : ℝ
  nTarget : ℝ
  y0Star : ℝ
  /-- Strong duality, hypothesised on **Slater's condition itself** rather
      than on a proposition the instance picks.

      `slaterStrictFeasible : Prop` was a field typed with the universe
      `Prop`, so `strong_duality` read as Slater-conditional while its
      antecedent was whatever the instance chose — `True` included, which
      makes the implication unconditional.

      (Needs abstract LP/SDP duality infrastructure that does not exist in
      Mathlib; kept as an honest assumption for models without
      certificates.) -/
  strong_duality : (∃ Φ : Primal, PosDef Φ ∧ Feasible Φ) →
    primalOpt = nTarget * y0Star

/-- **Slater's condition** for a given SDP context: a strictly feasible
    point exists.  Restores the name `slaterStrictFeasible` as a definition
    over the carried cone, so call sites read as before while the
    proposition is now fixed rather than chosen. -/
def ConfinementSDPData.slaterStrictFeasible (ctx : ConfinementSDPData) : Prop :=
  ∃ Φ : ctx.Primal, ctx.PosDef Φ ∧ ctx.Feasible Φ

/-- **Confinement SDP primal–dual**.
    At any `(P, q)` with Slater-strict feasibility, strong duality holds
    between the primal matrix-Frobenius SDP and the dual matrix shadow prices. -/
-- Ref: [leitner2026] prop:confinement-sdp
theorem confinement_sdp [ctx : ConfinementSDPData] (h : ctx.slaterStrictFeasible) :
    ctx.primalOpt = ctx.nTarget * ctx.y0Star := by
  exact ctx.strong_duality h

/-- Concrete $2 \times 2$ Sylvester-PSD matrix SDP model (`T = !![3, -1; -1, 3]`,
`nTarget = 2`, `y0Star = 2`, `primalOpt = 4`), with genuine positive-definiteness and
spectrahedral feasibility (`¬ PosDef 0`, `¬ Feasible 0`). -/
def twoByTwoSylvesterSDP : ConfinementSDPData where
  Primal := Fin 2 → Fin 2 → ℝ
  PosDef Φ := Φ 0 1 = Φ 1 0 ∧ 0 < Φ 0 0 ∧ 0 < Φ 0 0 * Φ 1 1 - Φ 0 1 * Φ 1 0
  Feasible Φ :=
    Φ 0 1 = Φ 1 0 ∧ 0 ≤ Φ 0 0 ∧ 0 ≤ Φ 1 1 ∧
      Φ 0 1 ^ 2 ≤ Φ 0 0 * Φ 1 1 ∧ Φ 0 0 + Φ 1 1 = 2
  primalOpt := 4
  nTarget := 2
  y0Star := 2
  strong_duality _ := by norm_num

/-- Non-degeneracy of `twoByTwoSylvesterSDP`: `0` is excluded, `I_2` is strictly Slater-feasible,
every feasible `Φ` has Frobenius objective `3 Φ₀₀ + 3 Φ₁₁ - 2 Φ₀₁ ≥ 4`, and the rank-1 PSD
projector `Φ* = !![1, 1; 1, 1]` attains `primalOpt = 4 = nTarget * y0Star`. -/
theorem twoByTwoSylvesterSDP_certified :
    ¬ twoByTwoSylvesterSDP.PosDef (fun _ _ => 0) ∧
      twoByTwoSylvesterSDP.slaterStrictFeasible ∧
      (∀ Φ : twoByTwoSylvesterSDP.Primal,
        twoByTwoSylvesterSDP.Feasible Φ → 4 ≤ 3 * Φ 0 0 + 3 * Φ 1 1 - 2 * Φ 0 1) ∧
      twoByTwoSylvesterSDP.Feasible (fun _ _ => 1) ∧
      (3 * (1 : ℝ) + 3 * 1 - 2 * 1 =
        twoByTwoSylvesterSDP.nTarget * twoByTwoSylvesterSDP.y0Star) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h
    simp [twoByTwoSylvesterSDP] at h
  · refine ⟨fun i j => if i = j then 1 else 0, ?_, ?_⟩
    · simp [twoByTwoSylvesterSDP]
    · simp [twoByTwoSylvesterSDP]; norm_num
  · rintro Φ ⟨_, _, _, hdet, htr⟩
    have hsq : 0 ≤ (Φ 0 0 - Φ 1 1) ^ 2 := sq_nonneg _
    have hle1 : Φ 0 1 ≤ 1 := by nlinarith
    linarith
  · simp [twoByTwoSylvesterSDP]; norm_num
  · simp [twoByTwoSylvesterSDP]; norm_num

/-- **The confinement SDP over `ℝ`, with `strong_duality` proved** (not supplied).
For symmetric `T`, PSD `π_λ` (`λ : Λ`), `n_target > 0` and `N > 0`: `Primal` is the real
`N × N` matrices, `Feasible Φ` is `Φ ⪰ 0 ∧ ⟨π_λ, Φ⟩ ≥ 0 ∧ tr Φ = n_target`, `primalOpt` is
`⟨T, Φs⟩` at a primal optimum and `y0Star` an optimal dual `y₀`, both from
`QOU.Mathlib.SDPStrongDuality.confinement_strong_duality`, which also gives
`strong_duality`. -/
-- Ref: [boyd-vandenberghe-2004] §5.2.3, §5.3; [leitner2026] prop:confinement-sdp
noncomputable def realConfinementSDP {N : ℕ} {Λ : Type} [Fintype Λ]
    (T : Matrix (Fin N) (Fin N) ℝ) (hT : T.IsHermitian)
    (π : Λ → Matrix (Fin N) (Fin N) ℝ) (hπ : ∀ l, (π l).PosSemidef)
    (nT : ℝ) (hn : 0 < nT) (hN : 0 < N) : ConfinementSDPData :=
  let h := QOU.Mathlib.SDPStrongDuality.confinement_strong_duality T hT π hπ nT hn hN
  { Primal := Matrix (Fin N) (Fin N) ℝ
    PosDef := fun Φ => Φ.PosDef
    Feasible := fun Φ => Φ.PosSemidef ∧
      (∀ l, 0 ≤ QOU.Mathlib.SDPDuality.traceInner (π l) Φ) ∧ Φ.trace = nT
    primalOpt := QOU.Mathlib.SDPDuality.traceInner T h.choose
    nTarget := nT
    y0Star := h.choose_spec.choose
    strong_duality := fun _ => h.choose_spec.choose_spec.2.2.2.2.2.2 }

/-- `realConfinementSDP` is Slater-strictly feasible (at `(n_target / N) I`), so
`confinement_sdp` applies to it with a genuine hypothesis. -/
theorem realConfinementSDP_slater {N : ℕ} {Λ : Type} [Fintype Λ]
    (T : Matrix (Fin N) (Fin N) ℝ) (hT : T.IsHermitian)
    (π : Λ → Matrix (Fin N) (Fin N) ℝ) (hπ : ∀ l, (π l).PosSemidef)
    (nT : ℝ) (hn : 0 < nT) (hN : 0 < N) :
    (realConfinementSDP T hT π hπ nT hn hN).slaterStrictFeasible := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hPD : ((nT / N) • (1 : Matrix (Fin N) (Fin N) ℝ)).PosDef :=
    Matrix.PosDef.one.smul (div_pos hn hNpos)
  refine ⟨(nT / N) • (1 : Matrix (Fin N) (Fin N) ℝ), hPD, hPD.posSemidef,
    fun l => QOU.Mathlib.SDPDuality.traceInner_nonneg_of_posSemidef _ _ (hπ l) hPD.posSemidef,
    ?_⟩
  rw [Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul,
    div_mul_cancel₀ _ hNpos.ne']

/-! ## The statement of `prop:confinement-sdp`, proved

`confinement_sdp_optimal_pair` is the declaration the block names. It proves the whole statement
over `ℝ` from the data alone: no field of `ConfinementSDPData` is used. The general strong-duality
theorem it rests on is `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality` (two-sided
Slater, proved in `QOU.Core.SDPStrongDuality` with the real separation step
`slaterSeparation_real`). Added here: the adjacent-pair constraints (item 2) on the primal side,
the multipliers `Z_i` on the dual side, and complementary slackness as a matrix equation. -/

open Matrix

/-- A real positive semidefinite matrix is a Gram matrix `Bᴴ B`: take `B = D^{1/2} Uᴴ` from the
spectral decomposition `X = U D Uᴴ`, the eigenvalues in `D` being non-negative. -/
theorem exists_eq_conjTranspose_mul_self_of_posSemidef {N : ℕ} {X : Matrix (Fin N) (Fin N) ℝ}
    (hX : X.PosSemidef) : ∃ B : Matrix (Fin N) (Fin N) ℝ, X = Bᴴ * B := by
  set U : Matrix (Fin N) (Fin N) ℝ := (hX.1.eigenvectorUnitary : Matrix (Fin N) (Fin N) ℝ)
  set d : Fin N → ℝ := fun i => Real.sqrt (hX.1.eigenvalues i)
  refine ⟨Matrix.diagonal d * star U, ?_⟩
  have hdd : Matrix.diagonal d * Matrix.diagonal d =
      Matrix.diagonal (RCLike.ofReal ∘ hX.1.eigenvalues) := by
    rw [Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    simp only [d, Function.comp_apply, RCLike.ofReal_real_eq_id, id]
    exact Real.mul_self_sqrt (hX.eigenvalues_nonneg i)
  have hdT : (Matrix.diagonal d)ᴴ = Matrix.diagonal d := by simp
  conv_lhs => rw [hX.1.spectral_theorem]
  rw [Matrix.conjTranspose_mul, hdT, star_eq_conjTranspose, Matrix.conjTranspose_conjTranspose,
    ← hdd]
  simp only [Matrix.mul_assoc]

/-- **Zero trace pairing of two PSD matrices forces a zero product.** With `X = Bᴴ B` and
`S = Cᴴ C`, `tr(S X) = tr((C Bᴴ)ᴴ (C Bᴴ))` is the squared Frobenius norm of `C Bᴴ`; it vanishes
only if `C Bᴴ = 0`, and then `X S = Bᴴ (C Bᴴ)ᴴ C = 0`. -/
theorem mul_eq_zero_of_trace_mul_eq_zero {N : ℕ} {S X : Matrix (Fin N) (Fin N) ℝ}
    (hS : S.PosSemidef) (hX : X.PosSemidef) (h : (S * X).trace = 0) : X * S = 0 := by
  obtain ⟨B, rfl⟩ := exists_eq_conjTranspose_mul_self_of_posSemidef hX
  obtain ⟨C, rfl⟩ := exists_eq_conjTranspose_mul_self_of_posSemidef hS
  have h2 : ((C * Bᴴ)ᴴ * (C * Bᴴ)).trace = 0 := by
    rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose, ← h]
    rw [show B * Cᴴ * (C * Bᴴ) = B * (Cᴴ * C * Bᴴ) by noncomm_ring, Matrix.trace_mul_comm]
    noncomm_ring
  have hCB : C * Bᴴ = 0 := Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp h2
  have hBC : B * Cᴴ = 0 := by
    have := congrArg Matrix.conjTranspose hCB
    simpa [Matrix.conjTranspose_mul] using this
  calc Bᴴ * B * (Cᴴ * C) = Bᴴ * (B * Cᴴ) * C := by noncomm_ring
    _ = 0 := by rw [hBC]; simp

/-- **`prop:confinement-sdp` over `ℝ`.** For a symmetric cost `T`, positive semidefinite block
projections `π_λ`, any family of `N × 2` matrices `P_i` (the adjacent-pair selections),
`n_target > 0` and `N > 0`, there are `Φs` and `y₀` such that

* `Φs` is primal feasible (items 1–3 of the statement) and minimises `⟨T, Φ⟩` over the primal
  feasible set;
* `(y₀, y_λ = 0, Z_i = 0)` is dual feasible and maximises `n_target · y` over every dual-feasible
  `(y, y_λ ≥ 0, Z_i ⪰ 0)`;
* the optimal values agree, `⟨T, Φs⟩ = n_target · y₀`;
* complementary slackness holds as the matrix equation `Φs (T - y₀ I) = 0`. -/
-- Ref: [boyd-vandenberghe-2004] §5.2, §5.9; [leitner2026] prop:confinement-sdp
theorem confinement_sdp_optimal_pair {N : ℕ} {Λ ι : Type} [Fintype Λ] [Fintype ι]
    (T : Matrix (Fin N) (Fin N) ℝ) (hT : T.IsHermitian)
    (π : Λ → Matrix (Fin N) (Fin N) ℝ) (hπ : ∀ l, (π l).PosSemidef)
    (P : ι → Matrix (Fin N) (Fin 2) ℝ)
    (nT : ℝ) (hn : 0 < nT) (hN : 0 < N) :
    ∃ (Φs : Matrix (Fin N) (Fin N) ℝ) (y₀ : ℝ),
      (Φs.PosSemidef ∧ (∀ l, 0 ≤ QOU.Mathlib.SDPDuality.traceInner (π l) Φs) ∧
        (∀ i, ((P i)ᴴ * Φs * P i).PosSemidef) ∧ Φs.trace = nT) ∧
      (∀ Φ : Matrix (Fin N) (Fin N) ℝ, Φ.PosSemidef →
        (∀ l, 0 ≤ QOU.Mathlib.SDPDuality.traceInner (π l) Φ) →
        (∀ i, ((P i)ᴴ * Φ * P i).PosSemidef) → Φ.trace = nT →
        QOU.Mathlib.SDPDuality.traceInner T Φs ≤ QOU.Mathlib.SDPDuality.traceInner T Φ) ∧
      (T - y₀ • (1 : Matrix (Fin N) (Fin N) ℝ)).PosSemidef ∧
      (∀ (y : ℝ) (yl : Λ → ℝ) (Z : ι → Matrix (Fin 2) (Fin 2) ℝ),
        (∀ l, 0 ≤ yl l) → (∀ i, (Z i).PosSemidef) →
        (T - y • (1 : Matrix (Fin N) (Fin N) ℝ) - ∑ l, yl l • π l -
          ∑ i, P i * Z i * (P i)ᴴ).PosSemidef →
        nT * y ≤ nT * y₀) ∧
      QOU.Mathlib.SDPDuality.traceInner T Φs = nT * y₀ ∧
      Φs * (T - y₀ • (1 : Matrix (Fin N) (Fin N) ℝ)) = 0 := by
  obtain ⟨Φs, y₀, hΦ, hπΦ, htr, hopt, hdual, hdopt, heq⟩ :=
    QOU.Mathlib.SDPStrongDuality.confinement_strong_duality T hT π hπ nT hn hN
  refine ⟨Φs, y₀, ⟨hΦ, hπΦ, fun i => hΦ.conjTranspose_mul_mul_same (P i), htr⟩,
    fun Φ hΦ' hl _ htr' => hopt Φ hΦ' hl htr', hdual, ?_, heq, ?_⟩
  · intro y yl Z hyl hZ hS
    have hR : (∑ i, P i * Z i * (P i)ᴴ).PosSemidef := by
      classical
      refine Finset.sum_induction _ (fun M : Matrix (Fin N) (Fin N) ℝ => M.PosSemidef)
        (fun _ _ ha hb => ha.add hb) Matrix.PosSemidef.zero fun i _ => ?_
      exact (hZ i).mul_mul_conjTranspose_same (P i)
    have hsum := hS.add hR
    rw [sub_add_cancel] at hsum
    exact hdopt y yl hyl hsum
  · apply mul_eq_zero_of_trace_mul_eq_zero hdual hΦ
    have h1 : QOU.Mathlib.SDPDuality.traceInner (T - y₀ • (1 : Matrix (Fin N) (Fin N) ℝ)) Φs =
        QOU.Mathlib.SDPDuality.traceInner T Φs - y₀ * Φs.trace := by
      rw [QOU.Mathlib.SDPDuality.traceInner_sub_left,
        QOU.Mathlib.SDPDuality.traceInner_smul_left]
      simp [QOU.Mathlib.SDPDuality.traceInner]
    have h2 := h1
    rw [heq, htr] at h2
    have : QOU.Mathlib.SDPDuality.traceInner (T - y₀ • (1 : Matrix (Fin N) (Fin N) ℝ)) Φs = 0 := by
      rw [h2]; ring
    exact this

end QOU.ParticleInteractions
