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
    obtain ⟨-, h1, -⟩ := h
    exact lt_irrefl _ h1
  · refine ⟨fun i j => if i = j then 1 else 0, ?_, ?_⟩
    · show _ ∧ _ ∧ _
      refine ⟨?_, ?_, ?_⟩ <;> norm_num
    · show _ ∧ _ ∧ _ ∧ _ ∧ _
      refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · rintro Φ ⟨_, _, _, hdet, htr⟩
    have hsq : 0 ≤ (Φ 0 0 - Φ 1 1) ^ 2 := sq_nonneg _
    have hle1 : Φ 0 1 ≤ 1 := by nlinarith
    linarith
  · show _ ∧ _ ∧ _ ∧ _ ∧ _
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num
  · show (3 : ℝ) * 1 + 3 * 1 - 2 * 1 = 2 * 2
    norm_num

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

/-! ## The statement of `prop:confinement-sdp`, proved, basis-free

`confinement_sdp_optimal_pair` is the declaration the block names. It is stated over
`Module.End ℝ E` with the trace pairing `⟨A, Φ⟩ = tr(A Φ)` (`LinearMap.trace`), not over
coordinate matrices (strangler `matrix-to-end`, owner 2026-12-12), and it proves the whole
statement from the data alone: no field of `ConfinementSDPData` is used. The proof is direct and
spectral. Let `v` be a unit eigenvector of `T` for its least eigenvalue `y₀`. Then
`Φs = n_target · (x ↦ ⟪v, x⟫ v)` is feasible with value `n_target y₀`; every feasible `Φ` has
`tr(T Φ) = ∑ μ_i ⟪b_i, Φ b_i⟫ ≥ y₀ tr Φ` in an orthonormal eigenbasis `b`; `T - y₀` is positive
semi-definite; and any dual-feasible `y` satisfies `y ≤ ⟪T v, v⟫ = y₀` after pairing the dual
slack with `v`. -/

section EndForm

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- The trace pairing `⟨A, Φ⟩ = tr(A Φ)` of two endomorphisms. -/
noncomputable def endPair (A Φ : Module.End ℝ E) : ℝ := LinearMap.trace ℝ E (A * Φ)

/-- The rank-one operator `x ↦ ⟪v, x⟫ v`. -/
noncomputable def rankOneEnd (v : E) : Module.End ℝ E := (innerₗ E v).smulRight v

omit [FiniteDimensional ℝ E] in
theorem rankOneEnd_apply (v x : E) : rankOneEnd v x = inner ℝ v x • v := by
  simp [rankOneEnd]

/-- `tr(A (x ↦ ⟪v, x⟫ v)) = ⟪v, A v⟫`: the composite is again rank one, `x ↦ ⟪v, x⟫ A v`. -/
theorem endPair_rankOneEnd (A : Module.End ℝ E) (v : E) :
    endPair A (rankOneEnd v) = inner ℝ v (A v) := by
  have h : A * rankOneEnd v = (innerₗ E v).smulRight (A v) := by
    ext x; simp [rankOneEnd_apply, map_smul]
  rw [endPair, h, LinearMap.trace_smulRight, innerₗ_apply_apply]

/-- The trace as a sum over an orthonormal basis, `tr F = ∑ ⟪b_i, F b_i⟫`: the rank-one
projections `x ↦ ⟪b_i, x⟫ b_i` sum to the identity. -/
theorem trace_eq_sum_inner' {ι : Type} [Fintype ι] (b : OrthonormalBasis ι ℝ E)
    (F : Module.End ℝ E) : LinearMap.trace ℝ E F = ∑ i, inner ℝ (b i) (F (b i)) := by
  have h1 : (∑ i, rankOneEnd (b i)) = 1 := by
    ext x
    rw [LinearMap.sum_apply]
    simp only [rankOneEnd_apply, Module.End.one_apply]
    exact b.sum_repr' x
  calc LinearMap.trace ℝ E F = LinearMap.trace ℝ E (F * ∑ i, rankOneEnd (b i)) := by
        rw [h1, mul_one]
    _ = ∑ i, endPair F (rankOneEnd (b i)) := by
        rw [Finset.mul_sum, map_sum]; rfl
    _ = ∑ i, inner ℝ (b i) (F (b i)) := by
        simp only [endPair_rankOneEnd]

/-- A **positive semi-definite** operator: symmetric, with `⟪Φ x, x⟫ ≥ 0` for every `x`
(Mathlib's `LinearMap.IsPositive` over `ℝ`, stated here so that this file needs no further
imports). -/
def EndPSD (Φ : Module.End ℝ E) : Prop := Φ.IsSymmetric ∧ ∀ x, 0 ≤ inner ℝ (Φ x) x

omit [FiniteDimensional ℝ E] in
theorem rankOneEnd_psd (v : E) : EndPSD (rankOneEnd v) := by
  refine ⟨fun x y => ?_, fun x => ?_⟩
  · simp only [rankOneEnd_apply, inner_smul_left, inner_smul_right, RCLike.conj_to_real]
    rw [real_inner_comm x v]; ring
  · simp only [rankOneEnd_apply, inner_smul_left, RCLike.conj_to_real]
    rw [real_inner_comm x v]; exact mul_self_nonneg _

/-- Spectral expansion of the trace pairing: in an orthonormal eigenbasis `b` of a symmetric
`T` with eigenvalues `μ`, `tr(T Φ) = ∑ μ_i ⟪b_i, Φ b_i⟫`. -/
theorem endPair_eq_sum {n : ℕ} {T : Module.End ℝ E} (hT : T.IsSymmetric)
    (hn : Module.finrank ℝ E = n) (Φ : Module.End ℝ E) :
    endPair T Φ = ∑ i, hT.eigenvalues hn i *
      inner ℝ (hT.eigenvectorBasis hn i) (Φ (hT.eigenvectorBasis hn i)) := by
  rw [endPair, trace_eq_sum_inner' (hT.eigenvectorBasis hn)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Module.End.mul_apply, ← hT, hT.apply_eigenvectorBasis, inner_smul_left,
    RCLike.conj_to_real]
  rfl

/-- The quadratic form of a symmetric `T`, expanded in an orthonormal eigenbasis. -/
theorem inner_apply_eq_sum {n : ℕ} {T : Module.End ℝ E} (hT : T.IsSymmetric)
    (hn : Module.finrank ℝ E = n) (x : E) :
    inner ℝ (T x) x = ∑ i, hT.eigenvalues hn i *
      (inner ℝ (hT.eigenvectorBasis hn i) x * inner ℝ (hT.eigenvectorBasis hn i) x) := by
  rw [← (hT.eigenvectorBasis hn).sum_inner_mul_inner (T x) x]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hT, hT.apply_eigenvectorBasis, inner_smul_right,
    real_inner_comm x (hT.eigenvectorBasis hn i), RCLike.ofReal_real_eq_id, id, mul_assoc]


omit [FiniteDimensional ℝ E] in
theorem endPSD_smul {Φ : Module.End ℝ E} (hΦ : EndPSD Φ) {c : ℝ} (hc : 0 ≤ c) :
    EndPSD (c • Φ) := by
  refine ⟨fun x y => ?_, fun x => ?_⟩
  · simp only [LinearMap.smul_apply, inner_smul_left, inner_smul_right, RCLike.conj_to_real,
      hΦ.1 x y]
  · simp only [LinearMap.smul_apply, inner_smul_left, RCLike.conj_to_real]
    exact mul_nonneg hc (hΦ.2 x)

/-- Compressions of positive semi-definite operators are positive semi-definite:
`⟪P† Φ P x, x⟫ = ⟪Φ (P x), P x⟫ ≥ 0`. -/
theorem endPSD_adjoint_conj {F : Type} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    [FiniteDimensional ℝ F] {Φ : Module.End ℝ E} (hΦ : EndPSD Φ) (P : F →ₗ[ℝ] E) :
    EndPSD (P.adjoint ∘ₗ Φ ∘ₗ P) := by
  refine ⟨fun x y => ?_, fun x => ?_⟩
  · simp only [LinearMap.comp_apply, LinearMap.adjoint_inner_left, LinearMap.adjoint_inner_right,
      hΦ.1 (P x) (P y)]
  · simp only [LinearMap.comp_apply, LinearMap.adjoint_inner_left]
    exact hΦ.2 (P x)

omit [FiniteDimensional ℝ E] in
theorem endPair_smul_right (A Φ : Module.End ℝ E) (c : ℝ) :
    endPair A (c • Φ) = c * endPair A Φ := by
  rw [endPair, endPair, mul_smul_comm, map_smul, smul_eq_mul]

/-- **Confinement SDP, basis-free.** For a symmetric operator `T` on a real inner-product space
`E` of dimension `n > 0`, positive semi-definite `π_λ`, any maps `P_i : F → E` and
`n_target > 0`: `Φs = n_target · (x ↦ ⟪v, x⟫ v)`, with `v` a unit eigenvector of `T` for its
least eigenvalue `y₀`, is primal optimal; `(y₀, y_λ = 0, Z_i = 0)` is dual optimal; the values
agree; and `Φs (T - y₀) = 0`. -/
theorem confinement_sdp_optimal_pair_of_finrank {n : ℕ} {F Λ ι : Type}
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F] [Fintype Λ] [Fintype ι]
    (T : Module.End ℝ E) (hT : T.IsSymmetric)
    (π : Λ → Module.End ℝ E) (hπ : ∀ l, EndPSD (π l))
    (P : ι → F →ₗ[ℝ] E) (nT : ℝ) (hn : 0 < nT) (hE : Module.finrank ℝ E = n) (hN : 0 < n) :
    ∃ (Φs : Module.End ℝ E) (y₀ : ℝ),
      (EndPSD Φs ∧ (∀ l, 0 ≤ endPair (π l) Φs) ∧
        (∀ i, EndPSD ((P i).adjoint ∘ₗ Φs ∘ₗ P i)) ∧ LinearMap.trace ℝ E Φs = nT) ∧
      (∀ Φ : Module.End ℝ E, EndPSD Φ → (∀ l, 0 ≤ endPair (π l) Φ) →
        (∀ i, EndPSD ((P i).adjoint ∘ₗ Φ ∘ₗ P i)) → LinearMap.trace ℝ E Φ = nT →
        endPair T Φs ≤ endPair T Φ) ∧
      EndPSD (T - y₀ • (1 : Module.End ℝ E)) ∧
      (∀ (y : ℝ) (yl : Λ → ℝ) (Z : ι → Module.End ℝ F),
        (∀ l, 0 ≤ yl l) → (∀ i, EndPSD (Z i)) →
        EndPSD (T - y • (1 : Module.End ℝ E) - ∑ l, yl l • π l -
          ∑ i, P i ∘ₗ Z i ∘ₗ (P i).adjoint) →
        nT * y ≤ nT * y₀) ∧
      endPair T Φs = nT * y₀ ∧
      Φs * (T - y₀ • (1 : Module.End ℝ E)) = 0 := by
  set b := hT.eigenvectorBasis hE
  set μ := hT.eigenvalues hE
  set k : Fin n := ⟨n - 1, Nat.sub_lt hN Nat.one_pos⟩
  set v := b k
  have hmin : ∀ i, μ k ≤ μ i := fun i =>
    hT.eigenvalues_antitone hE (Fin.le_iff_val_le_val.mpr (Nat.le_sub_one_of_lt i.isLt))
  have hv1 : inner ℝ v v = 1 := by
    rw [real_inner_self_eq_norm_sq, b.norm_eq_one, one_pow]
  have hTv : T v = μ k • v := by
    have := hT.apply_eigenvectorBasis hE k
    rwa [RCLike.ofReal_real_eq_id, id] at this
  have hPair : ∀ A : Module.End ℝ E, endPair A (nT • rankOneEnd v) = nT * inner ℝ v (A v) :=
    fun A => by rw [endPair_smul_right, endPair_rankOneEnd]
  have hΦs : EndPSD (nT • rankOneEnd v) := endPSD_smul (rankOneEnd_psd v) hn.le
  have hval : endPair T (nT • rankOneEnd v) = nT * μ k := by
    rw [hPair, hTv, inner_smul_right, hv1, mul_one]
  have hquad : ∀ x : E, μ k * inner ℝ x x ≤ inner ℝ (T x) x := by
    intro x
    rw [inner_apply_eq_sum hT hE, ← b.sum_inner_mul_inner x x, Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [real_inner_comm x (b i)]
    exact mul_le_mul_of_nonneg_right (hmin i) (mul_self_nonneg _)
  refine ⟨nT • rankOneEnd v, μ k, ⟨hΦs, fun l => ?_, fun i => endPSD_adjoint_conj hΦs (P i), ?_⟩,
    fun Φ hΦ _ _ htr => ?_, ⟨fun x y => ?_, fun x => ?_⟩, ?_, hval, ?_⟩
  · rw [hPair, real_inner_comm]
    exact mul_nonneg hn.le ((hπ l).2 v)
  · rw [← one_mul (nT • rankOneEnd v), ← endPair, hPair, Module.End.one_apply, hv1, mul_one]
  · rw [hval, endPair_eq_sum hT hE, ← htr, trace_eq_sum_inner' b, Finset.sum_mul]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [mul_comm]
    have h0 : 0 ≤ inner ℝ (b i) (Φ (b i)) := by rw [real_inner_comm]; exact hΦ.2 (b i)
    exact mul_le_mul_of_nonneg_right (hmin i) h0
  · simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, inner_sub_left,
      inner_sub_right, inner_smul_left, inner_smul_right, RCLike.conj_to_real, hT x y]
  · simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply, inner_sub_left,
      inner_smul_left, RCLike.conj_to_real]
    linarith [hquad x]
  · intro y yl Z hyl hZ hS
    have h := hS.2 v
    simp only [LinearMap.sub_apply, LinearMap.smul_apply, Module.End.one_apply,
      LinearMap.coe_sum, Finset.sum_apply, LinearMap.comp_apply, inner_sub_left, sum_inner,
      inner_smul_left, RCLike.conj_to_real, hTv, hv1] at h
    have h1 : 0 ≤ ∑ l, yl l * inner ℝ (π l v) v :=
      Finset.sum_nonneg fun l _ => mul_nonneg (hyl l) ((hπ l).2 v)
    have h2 : 0 ≤ ∑ i, inner ℝ (P i (Z i ((P i).adjoint v))) v :=
      Finset.sum_nonneg fun i _ => by
        rw [← LinearMap.adjoint_inner_right]; exact (hZ i).2 _
    exact mul_le_mul_of_nonneg_left (by linarith) hn.le
  · ext x
    simp only [Module.End.mul_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.one_apply, rankOneEnd_apply, LinearMap.zero_apply, inner_sub_right,
      inner_smul_right, ← hT v x, hTv, inner_smul_left, RCLike.conj_to_real, sub_self, zero_smul,
      smul_zero]

end EndForm

/-- **`prop:confinement-sdp` in the real model of dimension `N`**, `E = ℝᴺ` with its standard
inner product (where `Φ`, `T`, `π_λ` are the real `N × N` matrices of the statement and the
adjoint is the transpose). -/
-- Ref: [boyd-vandenberghe-2004] §5.2, §5.9; [leitner2026] prop:confinement-sdp
theorem confinement_sdp_optimal_pair {N : ℕ} {Λ ι : Type} [Fintype Λ] [Fintype ι]
    (T : Module.End ℝ (EuclideanSpace ℝ (Fin N))) (hT : T.IsSymmetric)
    (π : Λ → Module.End ℝ (EuclideanSpace ℝ (Fin N))) (hπ : ∀ l, EndPSD (π l))
    (P : ι → EuclideanSpace ℝ (Fin 2) →ₗ[ℝ] EuclideanSpace ℝ (Fin N))
    (nT : ℝ) (hn : 0 < nT) (hN : 0 < N) :
    ∃ (Φs : Module.End ℝ (EuclideanSpace ℝ (Fin N))) (y₀ : ℝ),
      (EndPSD Φs ∧ (∀ l, 0 ≤ endPair (π l) Φs) ∧
        (∀ i, EndPSD ((P i).adjoint ∘ₗ Φs ∘ₗ P i)) ∧
        LinearMap.trace ℝ (EuclideanSpace ℝ (Fin N)) Φs = nT) ∧
      (∀ Φ : Module.End ℝ (EuclideanSpace ℝ (Fin N)), EndPSD Φ → (∀ l, 0 ≤ endPair (π l) Φ) →
        (∀ i, EndPSD ((P i).adjoint ∘ₗ Φ ∘ₗ P i)) →
        LinearMap.trace ℝ (EuclideanSpace ℝ (Fin N)) Φ = nT →
        endPair T Φs ≤ endPair T Φ) ∧
      EndPSD (T - y₀ • (1 : Module.End ℝ (EuclideanSpace ℝ (Fin N)))) ∧
      (∀ (y : ℝ) (yl : Λ → ℝ) (Z : ι → Module.End ℝ (EuclideanSpace ℝ (Fin 2))),
        (∀ l, 0 ≤ yl l) → (∀ i, EndPSD (Z i)) →
        EndPSD (T - y • (1 : Module.End ℝ (EuclideanSpace ℝ (Fin N))) - ∑ l, yl l • π l -
          ∑ i, P i ∘ₗ Z i ∘ₗ (P i).adjoint) →
        nT * y ≤ nT * y₀) ∧
      endPair T Φs = nT * y₀ ∧
      Φs * (T - y₀ • (1 : Module.End ℝ (EuclideanSpace ℝ (Fin N)))) = 0 :=
  confinement_sdp_optimal_pair_of_finrank T hT π hπ P nT hn finrank_euclideanSpace_fin hN

end QOU.ParticleInteractions
