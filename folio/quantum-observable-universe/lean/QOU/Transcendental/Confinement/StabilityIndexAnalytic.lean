import QOU.Transcendental.Analysis.AnalyticImplicit
import QOU.Transcendental.Confinement.KKTKernel
import Mathlib.Analysis.Matrix
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# The optimal value of an analytic family of semidefinite programs

The stability index is the optimal value of a semidefinite program whose data `A q, b q, C q` depend
analytically on `q`. This file proves that the value is analytic wherever the optimal pair is
non-degenerate.

* `𝒮` is a space of symmetric matrices closed under `M N + N M`. All symmetric matrices and the
  block-diagonal ones are examples, so sector-wise programs are covered.
* `IsOptimalPair` is a primal and dual feasible pair with `X Z = 0`. `IsSDPValue` says that `v` is
  attained as the primal minimum and as the dual maximum.
* `exists_analyticAt_isSDPValue`: if the optimal pair at `q₀` is strictly complementary, and primal
  and dual non-degenerate, then the value is analytic near `q₀`. Uniqueness and continuity of
  the optimal pair are conclusions of the argument, not hypotheses.
* `analyticOnNhd_of_nondegenerate`: on an open set where every point has such a pair, the
  value function is analytic.

The proof solves the optimality system `X Z + Z X = 0`, `tr (A i X) = b i`, `∑ y i A i + Z = C` with
the analytic implicit function theorem. `KKTKernel` shows that its linearisation is injective.
Strict complementarity is an open condition, so the solution stays an optimal pair.
-/

namespace QOU.Confinement
open Matrix Filter Topology

variable {n ι : Type*} [Fintype n] [DecidableEq n] [Fintype ι]

/-- `(X, y, Z)` is a primal and dual feasible pair with complementary slackness. -/
structure IsOptimalPair (𝒮 : Submodule ℝ (Matrix n n ℝ)) (A : ι → Matrix n n ℝ) (b : ι → ℝ)
    (C X : Matrix n n ℝ) (y : ι → ℝ) (Z : Matrix n n ℝ) : Prop where
  X_mem : X ∈ 𝒮
  Z_mem : Z ∈ 𝒮
  X_psd : X.PosSemidef
  Z_psd : Z.PosSemidef
  primal : ∀ i, (A i * X).trace = b i
  dual : ∑ i, y i • A i + Z = C
  compl : X * Z = 0

/-- `v` is the attained primal minimum and the attained dual maximum. -/
def IsSDPValue (𝒮 : Submodule ℝ (Matrix n n ℝ)) (A : ι → Matrix n n ℝ) (b : ι → ℝ)
    (C : Matrix n n ℝ) (v : ℝ) : Prop :=
  IsLeast {t | ∃ X ∈ 𝒮, X.PosSemidef ∧ (∀ i, (A i * X).trace = b i) ∧ t = (C * X).trace} v ∧
  IsGreatest {t | ∃ y : ι → ℝ, (C - ∑ i, y i • A i).PosSemidef ∧ t = ∑ i, y i * b i} v

/-- The trace pairing of two positive semidefinite matrices is non-negative. -/
theorem trace_mul_nonneg {X Z : Matrix n n ℝ} (hX : X.PosSemidef) (hZ : Z.PosSemidef) :
    0 ≤ (Z * X).trace := by
  have h1 := hX.1.spectral_theorem
  set V : Matrix n n ℝ := (hX.1.eigenvectorUnitary : Matrix n n ℝ)
  have hW := hZ.conjTranspose_mul_mul_same V
  have h2 : (Z * X).trace = (Vᴴ * Z * V * diagonal hX.1.eigenvalues).trace := by
    conv_lhs => rw [h1]
    rw [star_eq_conjTranspose, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_assoc, trace_mul_comm,
      Matrix.mul_assoc, trace_mul_comm]
    simp only [Matrix.mul_assoc]
    rfl
  rw [h2, trace]
  refine Finset.sum_nonneg fun i _ => ?_
  rw [diag_apply, mul_diagonal]
  refine mul_nonneg ?_ (hX.eigenvalues_nonneg i)
  have := hW.2 (Pi.single i 1)
  simpa using this

/-- The duality gap is the trace pairing with the slack matrix. -/
theorem trace_dual {A : ι → Matrix n n ℝ} {b : ι → ℝ} {C X : Matrix n n ℝ} {y : ι → ℝ}
    (h : ∀ i, (A i * X).trace = b i) :
    (C * X).trace = ∑ i, y i * b i + ((C - ∑ i, y i • A i) * X).trace := by
  rw [Matrix.sub_mul, trace_sub, Matrix.sum_mul, trace_sum]
  simp [h]

/-- An optimal pair attains the optimal value on both sides. -/
theorem IsOptimalPair.isSDPValue {𝒮 : Submodule ℝ (Matrix n n ℝ)} {A : ι → Matrix n n ℝ} {b : ι → ℝ}
    {C X Z : Matrix n n ℝ} {y : ι → ℝ} (h : IsOptimalPair 𝒮 A b C X y Z) :
    IsSDPValue 𝒮 A b C (∑ i, y i * b i) := by
  have hZ : C - ∑ i, y i • A i = Z := by rw [← h.dual]; abel
  have hv : (C * X).trace = ∑ i, y i * b i := by
    rw [trace_dual (y := y) h.primal, hZ, trace_mul_comm, h.compl, trace_zero, add_zero]
  refine ⟨⟨⟨X, h.X_mem, h.X_psd, h.primal, hv.symm⟩, ?_⟩, ⟨⟨y, hZ ▸ h.Z_psd, rfl⟩, ?_⟩⟩
  · rintro _ ⟨X', -, hX', hp, rfl⟩
    rw [trace_dual (y := y) hp, hZ]
    exact le_add_of_nonneg_right (trace_mul_nonneg hX' h.Z_psd)
  · rintro _ ⟨y', hy', rfl⟩
    rw [← hv, trace_dual (y := y') h.primal]
    exact le_add_of_nonneg_right (trace_mul_nonneg h.X_psd hy')

omit [DecidableEq n] in
/-- The optimal value is unique. -/
theorem IsSDPValue.unique {𝒮 : Submodule ℝ (Matrix n n ℝ)} {A : ι → Matrix n n ℝ} {b : ι → ℝ}
    {C : Matrix n n ℝ} {v w : ℝ} (hv : IsSDPValue 𝒮 A b C v) (hw : IsSDPValue 𝒮 A b C w) : v = w :=
  hv.1.unique hw.1

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace

omit [DecidableEq n] in
/-- Positive definiteness is an open condition. -/
theorem eventually_posDef {T : Type*} [TopologicalSpace T] {M : T → Matrix n n ℝ} {t₀ : T}
    (hM : ContinuousAt M t₀) (hh : ∀ t, (M t).IsHermitian) (h₀ : (M t₀).PosDef) :
    ∀ᶠ t in 𝓝 t₀, (M t).PosDef := by
  have hK : IsCompact (Metric.sphere (0 : n → ℝ) 1) := isCompact_sphere _ _
  have key : ∀ᶠ t in 𝓝 t₀, ∀ x ∈ Metric.sphere (0 : n → ℝ) 1, 0 < x ⬝ᵥ (M t *ᵥ x) := by
    refine hK.eventually_forall_of_forall_eventually fun x hx => ?_
    have hc : ContinuousAt (fun p : T × (n → ℝ) => p.2 ⬝ᵥ (M p.1 *ᵥ p.2)) (t₀, x) := by
      have h1 : ContinuousAt (fun p : T × (n → ℝ) => M p.1) (t₀, x) :=
        ContinuousAt.comp (f := Prod.fst) (x := (t₀, x)) hM continuousAt_fst
      have h2 : Continuous fun p : Matrix n n ℝ × (n → ℝ) => p.2 ⬝ᵥ (p.1 *ᵥ p.2) :=
        continuous_snd.dotProduct (continuous_fst.matrix_mulVec continuous_snd)
      exact h2.continuousAt.comp (f := fun p : T × (n → ℝ) => (M p.1, p.2))
        (h1.prodMk continuousAt_snd)
    refine hc.eventually (lt_mem_nhds ?_)
    have := h₀.2 x (by rintro rfl; simp at hx)
    simpa using this
  filter_upwards [key] with t ht
  refine ⟨hh t, fun x hx => ?_⟩
  have hn : 0 < ‖x‖ := norm_pos_iff.2 hx
  have := ht (‖x‖⁻¹ • x) (by simp [norm_smul, hn.ne'])
  rw [mulVec_smul, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc] at this
  have h2 := (mul_pos_iff_of_pos_left (mul_pos (inv_pos.2 hn) (inv_pos.2 hn))).1 this
  simpa using h2

section Main
variable (𝒮 : Submodule ℝ (Matrix n n ℝ)) (A : ι → ℝ → Matrix n n ℝ) (b : ι → ℝ → ℝ)
  (C : ℝ → Matrix n n ℝ)

/-- The optimality system, projected to `𝒮` by `P`. -/
def kktMap (P : Matrix n n ℝ →L[ℝ] 𝒮) (p : ℝ × (𝒮 × (ι → ℝ) × 𝒮)) : 𝒮 × (ι → ℝ) × 𝒮 :=
  (P (p.2.1.1 * p.2.2.2.1 + p.2.2.2.1 * p.2.1.1),
    fun i => (A i p.1 * p.2.1.1).trace - b i p.1,
    P (∑ i, p.2.2.1 i • A i p.1 + p.2.2.2.1 - C p.1))

/-- The derivative of the optimality system in the unknowns. -/
def kktLin (P : Matrix n n ℝ →L[ℝ] 𝒮) (A₀ : ι → Matrix n n ℝ) (X Z : Matrix n n ℝ) :
    (𝒮 × (ι → ℝ) × 𝒮) →ₗ[ℝ] (𝒮 × (ι → ℝ) × 𝒮) where
  toFun e := (P (X * e.2.2.1 + e.1.1 * Z + e.2.2.1 * X + Z * e.1.1),
    fun i => (A₀ i * e.1.1).trace, P (∑ i, e.2.1 i • A₀ i + e.2.2.1))
  map_add' e e' := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, ← map_add]
      congr 1; noncomm_ring
    · funext i
      simp [Matrix.mul_add]
    · simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, ← map_add, Pi.add_apply, add_smul,
        Finset.sum_add_distrib]
      congr 1; abel
  map_smul' c e := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply, ← map_smul,
        smul_add, Matrix.mul_smul, Matrix.smul_mul]
    · funext i
      simp
    · simp only [Prod.smul_fst, Prod.smul_snd, Submodule.coe_smul, RingHom.id_apply, ← map_smul,
        smul_add, Finset.smul_sum, Pi.smul_apply, smul_smul, smul_eq_mul]

variable {𝒮 A b C}

/-- Strict complementarity and non-degeneracy make the linearised system injective. -/
theorem kktLin_injective (hS : ∀ M ∈ 𝒮, Mᵀ = M) (hJ : ∀ M ∈ 𝒮, ∀ N ∈ 𝒮, M * N + N * M ∈ 𝒮)
    {P : Matrix n n ℝ →L[ℝ] 𝒮} (hP : ∀ M : 𝒮, P M = M) {A₀ : ι → Matrix n n ℝ}
    (hA : ∀ i, A₀ i ∈ 𝒮) {X Z : Matrix n n ℝ} (hX : X ∈ 𝒮) (hZ : Z ∈ 𝒮) (hc : X * Z = 0)
    (hs : (X + Z).PosDef)
    (hpn : ∀ y : ι → ℝ, (∑ i, y i • A₀ i) * X = 0 → y = 0)
    (hdn : ∀ D ∈ 𝒮, D * Z = 0 → (∀ i, (A₀ i * D).trace = 0) → D = 0) :
    Function.Injective (kktLin 𝒮 P A₀ X Z) := by
  have hP0 : ∀ M ∈ 𝒮, P M = 0 → M = 0 := fun M hM h => by
    have := hP ⟨M, hM⟩
    rw [h] at this
    exact congrArg Subtype.val this.symm
  have hZX : Z * X = 0 := by
    have := congrArg transpose hc
    rwa [transpose_mul, hS X hX, hS Z hZ, transpose_zero] at this
  rw [injective_iff_map_eq_zero]
  rintro ⟨D, η, E⟩ h
  have h1 : X * E.1 + D.1 * Z + E.1 * X + Z * D.1 = 0 := by
    refine hP0 _ ?_ (congrArg Prod.fst h)
    have := 𝒮.add_mem (hJ X hX E.1 E.2) (hJ D.1 D.2 Z hZ)
    convert this using 1; abel
  have h2 : ∀ i, (A₀ i * D.1).trace = 0 := fun i => congrFun (congrArg (fun e => e.2.1) h) i
  have h3 : ∑ i, η i • A₀ i + E.1 = 0 :=
    hP0 _ (𝒮.add_mem (𝒮.sum_mem fun i _ => 𝒮.smul_mem _ (hA i)) E.2) (congrArg (fun e => e.2.2) h)
  have hE : E.1 = -∑ i, η i • A₀ i := eq_neg_of_add_eq_zero_right h3
  have ht : (D.1 * E.1).trace = 0 := by
    rw [trace_mul_comm, hE, Matrix.neg_mul, trace_neg, Matrix.sum_mul, trace_sum]
    simp [h2]
  have hh : ∀ M ∈ 𝒮, M.IsHermitian := fun M hM => by
    rw [IsHermitian, conjTranspose_eq_transpose_of_trivial, hS M hM]
  obtain ⟨hDZ, hEX⟩ := kkt_kernel (hh X hX) (hh Z hZ) (by rw [hc, hZX, add_zero]) hs
    (hS _ D.2) h1 ht
  have hD0 : D.1 = 0 := hdn _ D.2 hDZ h2
  have hη : η = 0 := hpn η (by
    rw [hE, Matrix.neg_mul, neg_eq_zero] at hEX; exact hEX)
  have hE0 : E.1 = 0 := by rw [hE, hη]; simp
  exact Prod.ext (Subtype.ext hD0) (Prod.ext hη (Subtype.ext hE0))

omit [DecidableEq n] in
/-- A matrix-valued map is analytic when its entries are. -/
theorem analyticAt_matrix {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    {M : V → Matrix n n ℝ} {v : V} (h : ∀ i j, AnalyticAt ℝ (fun w => M w i j) v) :
    AnalyticAt ℝ M v :=
  analyticAt_pi_iff.2 fun i => analyticAt_pi_iff.2 fun j => h i j

omit [DecidableEq n] in
/-- The optimality system is analytic in the parameter and the unknowns. -/
theorem analyticAt_kktMap (P : Matrix n n ℝ →L[ℝ] 𝒮) {q₀ : ℝ} (e₀ : 𝒮 × (ι → ℝ) × 𝒮)
    (hA : ∀ k i j, AnalyticAt ℝ (fun q => A k q i j) q₀) (hb : ∀ k, AnalyticAt ℝ (b k) q₀)
    (hC : ∀ i j, AnalyticAt ℝ (fun q => C q i j) q₀) :
    AnalyticAt ℝ (kktMap 𝒮 A b C P) (q₀, e₀) := by
  have hq : AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.1) (q₀, e₀) := analyticAt_fst
  have hX : ∀ i j, AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.2.1.1 i j) (q₀, e₀) := fun i j =>
    (((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : n => ℝ) j).comp
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : n => n → ℝ) i)).comp
      (𝒮.subtypeL.comp ((ContinuousLinearMap.fst ℝ 𝒮 _).comp
        (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮))))).analyticAt _
  have hZ : ∀ i j, AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.2.2.2.1 i j) (q₀, e₀) :=
    fun i j =>
    (((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : n => ℝ) j).comp
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : n => n → ℝ) i)).comp
      (𝒮.subtypeL.comp ((ContinuousLinearMap.snd ℝ (ι → ℝ) 𝒮).comp
        ((ContinuousLinearMap.snd ℝ 𝒮 _).comp
        (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮)))))).analyticAt _
  have hy : ∀ k, AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => p.2.2.1 k) (q₀, e₀) := fun k =>
    ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι => ℝ) k).comp
      ((ContinuousLinearMap.fst ℝ (ι → ℝ) 𝒮).comp ((ContinuousLinearMap.snd ℝ 𝒮 _).comp
        (ContinuousLinearMap.snd ℝ ℝ (𝒮 × (ι → ℝ) × 𝒮))))).analyticAt _
  have hA' : ∀ k i j, AnalyticAt ℝ (fun p : ℝ × (𝒮 × (ι → ℝ) × 𝒮) => A k p.1 i j) (q₀, e₀) :=
    fun k i j => (hA k i j).comp_of_eq hq rfl
  refine AnalyticAt.prod ?_ (AnalyticAt.prod ?_ ?_)
  · refine (P.analyticAt _).comp (analyticAt_matrix fun i j => ?_)
    simp only [add_apply, mul_apply]
    exact (Finset.univ.analyticAt_fun_sum fun k _ => (hX i k).mul (hZ k j)).add
      (Finset.univ.analyticAt_fun_sum fun k _ => (hZ i k).mul (hX k j))
  · refine analyticAt_pi_iff.2 fun k => ?_
    simp only [trace, diag_apply, mul_apply]
    exact (Finset.univ.analyticAt_fun_sum fun i _ => Finset.univ.analyticAt_fun_sum fun j _ =>
      (hA' k i j).mul (hX j i)).sub ((hb k).comp_of_eq hq rfl)
  · refine (P.analyticAt _).comp (analyticAt_matrix fun i j => ?_)
    simp only [sub_apply, add_apply, sum_apply, smul_apply, smul_eq_mul]
    exact ((Finset.univ.analyticAt_fun_sum fun k _ => (hy k).mul (hA' k i j)).add (hZ i j)).sub
      ((hC i j).comp_of_eq hq rfl)

/-- `kktLin` is the partial derivative of the optimality system. -/
theorem fderiv_kktMap (P : Matrix n n ℝ →L[ℝ] 𝒮) {q₀ : ℝ} (e₀ e : 𝒮 × (ι → ℝ) × 𝒮)
    (h : DifferentiableAt ℝ (kktMap 𝒮 A b C P) (q₀, e₀)) :
    fderiv ℝ (kktMap 𝒮 A b C P) (q₀, e₀) (0, e) =
      kktLin 𝒮 P (fun i => A i q₀) e₀.1 e₀.2.2 e := by
  have h1 : HasDerivAt (fun t : ℝ => ((q₀, e₀) : ℝ × (𝒮 × (ι → ℝ) × 𝒮)) + t • (0, e)) (0, e) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const ((0, e) : ℝ × (𝒮 × (ι → ℝ) × 𝒮))).const_add
      (q₀, e₀)
  have h2 : HasDerivAt (fun t : ℝ => kktMap 𝒮 A b C P ((q₀, e₀) + t • (0, e)))
      (fderiv ℝ (kktMap 𝒮 A b C P) (q₀, e₀) (0, e)) 0 := by
    have hf : HasFDerivAt (kktMap 𝒮 A b C P) (fderiv ℝ (kktMap 𝒮 A b C P) (q₀, e₀))
        ((q₀, e₀) + (0 : ℝ) • ((0, e) : ℝ × (𝒮 × (ι → ℝ) × 𝒮))) := by simpa using h.hasFDerivAt
    exact hf.comp_hasDerivAt 0 h1
  let Q : 𝒮 × (ι → ℝ) × 𝒮 := (P (e.1.1 * e.2.2.1 + e.2.2.1 * e.1.1), 0, 0)
  have h3 : (fun t : ℝ => kktMap 𝒮 A b C P ((q₀, e₀) + t • (0, e))) = fun t =>
      kktMap 𝒮 A b C P (q₀, e₀) + (t • kktLin 𝒮 P (fun i => A i q₀) e₀.1 e₀.2.2 e + (t * t) • Q) := by
    funext t
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp only [kktMap, kktLin, Q, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        LinearMap.coe_mk, AddHom.coe_mk, ← map_smul, ← map_add, Submodule.coe_add, Submodule.coe_smul]
      congr 1
      simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, smul_add, smul_smul]
      abel
    · funext i
      simp [kktMap, kktLin, Q, Matrix.mul_add]
      ring
    · simp only [kktMap, kktLin, Q, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
        LinearMap.coe_mk, AddHom.coe_mk, ← map_smul, ← map_add, Submodule.coe_add, Submodule.coe_smul,
        smul_zero, add_zero, Pi.add_apply, Pi.smul_apply, add_smul, Finset.sum_add_distrib, smul_add,
        Finset.smul_sum, smul_smul, smul_eq_mul, mul_zero]
      congr 1
      abel
  rw [h3] at h2
  have h4 : HasDerivAt (fun t : ℝ => kktMap 𝒮 A b C P (q₀, e₀) +
      (t • kktLin 𝒮 P (fun i => A i q₀) e₀.1 e₀.2.2 e + (t * t) • Q))
      (kktLin 𝒮 P (fun i => A i q₀) e₀.1 e₀.2.2 e) 0 := by
    have a := (hasDerivAt_id (0 : ℝ)).smul_const (kktLin 𝒮 P (fun i => A i q₀) e₀.1 e₀.2.2 e)
    have b' := ((hasDerivAt_id (0 : ℝ)).mul (hasDerivAt_id (0 : ℝ))).smul_const Q
    simpa using (a.add b').const_add (kktMap 𝒮 A b C P (q₀, e₀))
  exact h2.unique h4

/-- **The optimal value is analytic at a non-degenerate optimum.** -/
theorem exists_analyticAt_isSDPValue (hS : ∀ M ∈ 𝒮, Mᵀ = M)
    (hJ : ∀ M ∈ 𝒮, ∀ N ∈ 𝒮, M * N + N * M ∈ 𝒮) {q₀ : ℝ}
    (hAm : ∀ k q, A k q ∈ 𝒮) (hCm : ∀ q, C q ∈ 𝒮)
    (hA : ∀ k i j, AnalyticAt ℝ (fun q => A k q i j) q₀) (hb : ∀ k, AnalyticAt ℝ (b k) q₀)
    (hC : ∀ i j, AnalyticAt ℝ (fun q => C q i j) q₀)
    {X Z : Matrix n n ℝ} {y : ι → ℝ}
    (ho : IsOptimalPair 𝒮 (fun k => A k q₀) (fun k => b k q₀) (C q₀) X y Z)
    (hs : (X + Z).PosDef)
    (hpn : ∀ y' : ι → ℝ, (∑ i, y' i • A i q₀) * X = 0 → y' = 0)
    (hdn : ∀ D ∈ 𝒮, D * Z = 0 → (∀ i, (A i q₀ * D).trace = 0) → D = 0) :
    ∃ v : ℝ → ℝ, AnalyticAt ℝ v q₀ ∧
      ∀ᶠ q in 𝓝 q₀, IsSDPValue 𝒮 (fun k => A k q) (fun k => b k q) (C q) (v q) := by
  obtain ⟨P₀, hP₀⟩ := LinearMap.exists_leftInverse_of_injective 𝒮.subtype
    (LinearMap.ker_eq_bot.2 𝒮.injective_subtype)
  let P : Matrix n n ℝ →L[ℝ] 𝒮 := LinearMap.toContinuousLinearMap P₀
  have hP : ∀ M : 𝒮, P M = M := fun M => LinearMap.congr_fun hP₀ M
  have hP0 : ∀ M ∈ 𝒮, P M = 0 → M = 0 := fun M hM h => by
    have := hP ⟨M, hM⟩
    rw [h] at this
    exact congrArg Subtype.val this.symm
  have hh : ∀ M ∈ 𝒮, M.IsHermitian := fun M hM => by
    rw [IsHermitian, conjTranspose_eq_transpose_of_trivial, hS M hM]
  let e₀ : 𝒮 × (ι → ℝ) × 𝒮 := (⟨X, ho.X_mem⟩, y, ⟨Z, ho.Z_mem⟩)
  have hZX : Z * X = 0 := by
    have := congrArg transpose ho.compl
    rwa [transpose_mul, hS X ho.X_mem, hS Z ho.Z_mem, transpose_zero] at this
  have hF := analyticAt_kktMap (𝒮 := 𝒮) (A := A) (b := b) (C := C) P e₀ hA hb hC
  have hF0 : kktMap 𝒮 A b C P (q₀, e₀) = 0 := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_)
    · simp [kktMap, e₀, ho.compl, hZX]
    · funext i; simp [kktMap, e₀, ho.primal i]
    · simp only [kktMap, e₀, ho.dual, sub_self, map_zero]; rfl
  let L := (LinearEquiv.ofInjectiveEndo _ (kktLin_injective hS hJ hP (hAm · q₀) ho.X_mem ho.Z_mem
    ho.compl hs hpn hdn)).toContinuousLinearEquiv
  obtain ⟨φ, hφ0, hφ, hev⟩ := QOU.Transcendental.Analysis.exists_analyticAt_implicit hF hF0 L
    (fun e => fderiv_kktMap P e₀ e hF.differentiableAt)
  have hy : ∀ k, AnalyticAt ℝ (fun q => (φ q).2.1 k) q₀ := fun k =>
    (((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : ι => ℝ) k).comp
      ((ContinuousLinearMap.fst ℝ (ι → ℝ) 𝒮).comp (ContinuousLinearMap.snd ℝ 𝒮 _))).analyticAt _).comp
      hφ
  refine ⟨fun q => ∑ k, (φ q).2.1 k * b k q,
    Finset.univ.analyticAt_fun_sum fun k _ => (hy k).mul (hb k), ?_⟩
  have hpos : ∀ᶠ q in 𝓝 q₀, ((φ q).1.1 + (φ q).2.2.1).PosDef := by
    refine eventually_posDef ?_ (fun q => hh _ (𝒮.add_mem (φ q).1.2 (φ q).2.2.2)) ?_
    · have hc := hφ.continuousAt
      exact (continuous_subtype_val.continuousAt.comp (continuousAt_fst.comp hc)).add
        (continuous_subtype_val.continuousAt.comp
          (continuousAt_snd.comp (continuousAt_snd.comp hc)))
    · rw [hφ0]; exact hs
  filter_upwards [hev, hpos] with q hq hp
  have h1 : (φ q).1.1 * (φ q).2.2.1 + (φ q).2.2.1 * (φ q).1.1 = 0 :=
    hP0 _ (hJ _ (φ q).1.2 _ (φ q).2.2.2) (congrArg Prod.fst hq)
  have h2 : ∀ i, (A i q * (φ q).1.1).trace - b i q = 0 := fun i =>
    congrFun (congrArg (fun e => e.2.1) hq) i
  have h3 : ∑ i, (φ q).2.1 i • A i q + (φ q).2.2.1 - C q = 0 :=
    hP0 _ (𝒮.sub_mem (𝒮.add_mem (𝒮.sum_mem fun i _ => 𝒮.smul_mem _ (hAm i q)) (φ q).2.2.2) (hCm q))
      (congrArg (fun e => e.2.2) hq)
  obtain ⟨U, x, z, hU1, hU2, hx, hz, -, hxz, hXe, hZe⟩ := exists_frame (hh _ (φ q).1.2)
    (hh _ (φ q).2.2.2) h1 hp
  have psd : ∀ d : n → ℝ, (∀ i, 0 ≤ d i) → (U * diagonal d * Uᵀ).PosSemidef := fun d hd => by
    have := (PosSemidef.diagonal (n := n) (d := d) hd).mul_mul_conjTranspose_same U
    rwa [conjTranspose_eq_transpose_of_trivial] at this
  exact (IsOptimalPair.isSDPValue
    { X_mem := (φ q).1.2, Z_mem := (φ q).2.2.2
      X_psd := hXe ▸ psd x hx, Z_psd := hZe ▸ psd z hz
      primal := fun i => sub_eq_zero.1 (h2 i), dual := sub_eq_zero.1 h3
      compl := by
        rw [hXe, hZe]
        calc _ = U * diagonal x * (Uᵀ * U) * diagonal z * Uᵀ := by simp only [Matrix.mul_assoc]
          _ = U * (diagonal x * diagonal z) * Uᵀ := by
            rw [hU1, Matrix.mul_one]; simp only [Matrix.mul_assoc]
          _ = 0 := by simp [diagonal_mul_diagonal, hxz] })

/-- **The stability index is analytic on a phase.** If every point of an open set `U` has a strictly
complementary, primal and dual non-degenerate optimal pair, the value function is analytic on `U`. -/
theorem analyticOnNhd_of_nondegenerate (hS : ∀ M ∈ 𝒮, Mᵀ = M)
    (hJ : ∀ M ∈ 𝒮, ∀ N ∈ 𝒮, M * N + N * M ∈ 𝒮) {U : Set ℝ} (hU : IsOpen U)
    (hAm : ∀ k q, A k q ∈ 𝒮) (hCm : ∀ q, C q ∈ 𝒮)
    (hA : ∀ q ∈ U, ∀ k i j, AnalyticAt ℝ (fun q => A k q i j) q)
    (hb : ∀ q ∈ U, ∀ k, AnalyticAt ℝ (b k) q)
    (hC : ∀ q ∈ U, ∀ i j, AnalyticAt ℝ (fun q => C q i j) q)
    (hnd : ∀ q ∈ U, ∃ (X Z : Matrix n n ℝ) (y : ι → ℝ),
      IsOptimalPair 𝒮 (fun k => A k q) (fun k => b k q) (C q) X y Z ∧ (X + Z).PosDef ∧
      (∀ y' : ι → ℝ, (∑ i, y' i • A i q) * X = 0 → y' = 0) ∧
      ∀ D ∈ 𝒮, D * Z = 0 → (∀ i, (A i q * D).trace = 0) → D = 0)
    {v : ℝ → ℝ} (hv : ∀ q ∈ U, IsSDPValue 𝒮 (fun k => A k q) (fun k => b k q) (C q) (v q)) :
    AnalyticOnNhd ℝ v U := by
  intro q hq
  obtain ⟨X, Z, y, ho, hs, hpn, hdn⟩ := hnd q hq
  obtain ⟨w, hw, hev⟩ := exists_analyticAt_isSDPValue hS hJ hAm hCm (hA q hq) (hb q hq) (hC q hq)
    ho hs hpn hdn
  refine hw.congr ?_
  filter_upwards [hev, hU.mem_nhds hq] with t ht htU
  exact ht.unique (hv t htU)

end Main
end QOU.Confinement
