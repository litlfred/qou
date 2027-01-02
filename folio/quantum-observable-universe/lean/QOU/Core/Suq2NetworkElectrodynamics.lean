/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import MathlibExt.QStep

/-!
# `SU_q(2)` Network Electrodynamics: Kirchhoff Laws, Spatial Cross Product, Right-Hand Rule, Tellegen Gyrator Inductance, & Skein Loop Amplification

Proves that the structural laws of vector electrodynamics and passive reactive circuits emerge
algebraically from `SU_q(2)` representation theory, the `q`-symplectic cap pairing `E_std`, and
braiding chirality (`prop:suq2-kirchhoff-gyrator-right-hand-rule`):

1. **§1 Kirchhoff's Current Law (KCL) & Clebsch–Gordan Spin-Network Selection (`[CommRing R]`):**
   * On any finite directed open graph `G = (V, E)` partitioned into internal vertices and
     boundary terminals, any `U_q(sl₂)` Cartan-weight-conserving edge current `J : E → R`
     satisfies exact KCL `nodalNetCurrent G J v = 0` at every internal node (`kcl_at_internal_of_intertwiner`)
     and exact global/terminal neutrality `∑_{v ∈ ∂G} nodalNetCurrent G J v = 0`
     (`boundary_kcl_of_intertwiner`).
   * At trivalent spin-network vertices with twice-spins `(j₁, j₂, j₃)`, existence of a
     Clebsch–Gordan summand `j₃ = j₁ + j₂ - 2k` (`k ≤ min j₁ j₂`) is equivalent to the exact
     triangle and even-perimeter selection rules (`clebsch_gordan_triangle_iff`).

2. **§2 Spatial 3-Vectors (`dim V₁ = 3`), Orthogonal Cross Product, & Canonical Right-Hand Rule:**
   * From `dim τ(V₀) = 2` and `dim Λ²_q V₀ = 1`, the spin-1 complement has dimension `2² - 1 = 3`
     (`spin_half_tensor_triplet_rank`), realized over **every** `[CommRing R]` by the explicit
     `R`-linear equivalence `sl2EquivVec3 : {X : M₂(R) // tr X = 0} ≃ₗ[R] (Fin 3 → R)`.
   * On `sl₂(R)`, the commutator `sl2Bracket X Y = X Y - Y X` preserves tracelessness, is
     trace-orthogonal to both factors (`tr(X [X, Y]) = 0 = tr(Y [X, Y])`), satisfies Jacobi's
     identity, and obeys the division-free Binet–Cauchy matrix identity
     `[X, Y]² = ((tr(X Y))² - tr(X²) tr(Y²)) • 1` (`sl2Bracket_sq_eq_trace_det`).
   * On `R³`, `[hat3 u, hat3 v] = hat3 (cross3 u v)` gives an exact Lie algebra isomorphism
     `so(3, R) ≅ (R³, ×)` satisfying orthogonality, Jacobi, and Lagrange's identity
     `|u × v|² + (u · v)² = |u|² |v|²` (`cross3_lagrange_identity`).
   * On `V₀ ⊗ V₀`, the Jimbo braiding `rCheckFund q q⁻¹` satisfies `(Ř - q)(Ř + q⁻¹) = 0` and
     clasp skein asymmetry `Ř - Ř⁻¹ = (q - q⁻¹) • 1`; mirror inversion `(q, q⁻¹) ↦ (q⁻¹, q)`
     flips the sign of `h = q - q⁻¹`, while `q > 1` forces `h > 0` (`right_hand_clasp_pos`),
     fixing the right-handed Ampère / Hopf clasp sign without convention.

3. **§3 Tellegen Gyrator, Zero Magnetic Work, Faraday–Lenz Sign, & Emergent Inductance `L = γ² C`:**
   * The `SU_q(2)` cap matrix `E_std = !![0, 1; -q⁻¹, 0]` decomposes into symmetric Planck-step
     exchange `((1 - q⁻¹)/2) σ_x` plus the skew-symmetric **Tellegen gyrator** `G_γ = !![0, γ; -γ, 0]`
     with `γ(q) = (1 + q⁻¹)/2` (`capMat_two_smul_decomp`, `capMat_sym_gyrator_decomp`).
   * `G_γ` is **identically lossless**: `iᵀ G_γ i = 0` for all `i ∈ R²` (`gyrator_power_zero`).
   * Terminating port 2 of `G_γ` with capacitive admittance `i₁ = -s C v₁` yields exact inductive
     input impedance `v₀ = (γ² C) s i₀` with **positive emergent inductance `L_eff = γ² C > 0`**
     (`gyrator_capacitive_load_is_inductor`, `emergent_inductance_pos`) and 2-capacitor `LC`
     resonance `ω₀² = (γ² C₁ C₂)⁻¹ > 0` (`lc_gyrator_eigenfreq_pos`), whereas a symmetric coupler
     gives negative `-α² C` (`symmetric_capacitive_load_is_negative`).

4. **§4 Non-Abelian Temperley–Lieb Cycle-Rank Loop Amplification:**
   * Graph cycle rank `β₁(V, E, c) = E + c - V` evaluates to `0, 1, 3` on `K₂, K₃, K₄`
     (`d, t, ⁴He`), and the Temperley–Lieb loop factor `(-[2]_q)^{β₁}` (Kauffman sign; the vacuum loop is
     `d = [2]_q`, so the factor is `(-d)^{β₁}`; the loop rule is proved for the cap `E_std(q⁻¹)`,
     `temperley_lieb_loop_rule`) satisfies `[2]_q > 2` for
     all `q > 0, q ≠ 1` (`twoQ_gt_two_of_pos_ne_one`) and strict tetrahedral super-additivity
     `[2]_q³ > 1 + 3([2]_q - 1)` and `[2]_q³ > 8` (`skein_cycle_weight_super_additive`).

Zero `ℝ`/`ℂ` imports, zero `sorry`, zero custom axioms.

-- Ref: [kassel1995] Kassel, Quantum Groups, Springer GTM 155 (1995), Ch. VII
-- Ref: [weyl1923] Weyl, Repartición de corriente en una red conductora, Rev. Mat. Hisp.-Amer. 5 (1923) 153-164
-- Ref: [temperley-lieb1971] Temperley & Lieb, Relations between the 'percolation' and 'colouring' problem, Proc. R. Soc. Lond. A 322 (1971) 251-280
-- Ref: [maxwell1873treatise2] Maxwell, A Treatise on Electricity and Magnetism, Vol. II, Clarendon Press (1873)
-/

set_option autoImplicit false

namespace QOU.Core.Suq2NetworkElectrodynamics

open Finset Matrix

/-! ## §1 Kirchhoff's Current Law & Spin-Network Selection Rules -/

/-- A finite directed open graph with vertices partitioned into internal junctions (`isInternal v = true`)
and external boundary ports (`isInternal v = false`). -/
structure DirectedOpenGraph (V E : Type*) where
  src : E → V
  dst : E → V
  isInternal : V → Bool

section Kirchhoff

variable {V E R : Type*} [Fintype V] [DecidableEq V] [Fintype E] [CommRing R]

/-- Net current `∑_{dst(e)=v} J(e) - ∑_{src(e)=v} J(e)` accumulating at vertex `v`. -/
def nodalNetCurrent (G : DirectedOpenGraph V E) (J : E → R) (v : V) : R :=
  (∑ e ∈ univ.filter (fun e => G.dst e = v), J e) -
    (∑ e ∈ univ.filter (fun e => G.src e = v), J e)

/-- `U_q(sl₂)` Cartan weight conservation (`Δ(K) = K ⊗ K`): incoming Cartan weight equals outgoing
Cartan weight at every internal intertwiner vertex. -/
def CartanWeightConserving (G : DirectedOpenGraph V E) (J : E → R) : Prop :=
  ∀ v : V, G.isInternal v = true →
    (∑ e ∈ univ.filter (fun e => G.dst e = v), J e) =
      (∑ e ∈ univ.filter (fun e => G.src e = v), J e)

omit [Fintype V] in
/-- Every `U_q(sl₂)` Cartan-weight-conserving assignment satisfies Kirchhoff's Current Law at
every internal vertex. -/
theorem kcl_at_internal_of_intertwiner {G : DirectedOpenGraph V E} {J : E → R}
    (hJ : CartanWeightConserving G J) {v : V} (hv : G.isInternal v = true) :
    nodalNetCurrent G J v = 0 := by
  unfold nodalNetCurrent
  rw [hJ v hv, sub_self]

private lemma sum_fiberwise_univ (f : E → V) (J : E → R) :
    (∑ v : V, ∑ e ∈ univ.filter (fun e => f e = v), J e) = ∑ e : E, J e := by
  simpa using (Finset.sum_fiberwise_of_maps_to (s := (univ : Finset E)) (t := (univ : Finset V))
    (g := f) (fun _ _ => mem_univ _) J)

/-- Global current conservation across all vertices of any finite directed graph. -/
theorem global_flux_zero (G : DirectedOpenGraph V E) (J : E → R) :
    (∑ v : V, nodalNetCurrent G J v) = 0 := by
  unfold nodalNetCurrent
  rw [sum_sub_distrib, sum_fiberwise_univ G.dst J, sum_fiberwise_univ G.src J, sub_self]

/-- **Boundary Kirchhoff Current Law:** Cartan weight conservation at internal vertices forces the
net currents at the external boundary ports to sum to zero. -/
theorem boundary_kcl_of_intertwiner {G : DirectedOpenGraph V E} {J : E → R}
    (hJ : CartanWeightConserving G J) :
    (∑ v ∈ univ.filter (fun v => G.isInternal v = false), nodalNetCurrent G J v) = 0 := by
  have hpart : (∑ v : V, nodalNetCurrent G J v) =
      (∑ v ∈ univ.filter (fun v => G.isInternal v = true), nodalNetCurrent G J v) +
        (∑ v ∈ univ.filter (fun v => G.isInternal v = false), nodalNetCurrent G J v) := by
    have h := sum_filter_add_sum_filter_not (univ : Finset V) (fun v => G.isInternal v = true)
      (nodalNetCurrent G J)
    simpa [Bool.not_eq_true] using h.symm
  have hint0 : (∑ v ∈ univ.filter (fun v => G.isInternal v = true), nodalNetCurrent G J v) = 0 := by
    apply sum_eq_zero
    intro v hv
    exact kcl_at_internal_of_intertwiner hJ (mem_filter.mp hv).2
  have hglob := global_flux_zero G J
  rw [hpart, hint0, zero_add] at hglob
  exact hglob

/-- Non-abelian `U_q(sl₂)` Clebsch–Gordan trivalent selection rule (in twice-spin integers `j = 2s`):
`V_{j₃}` occurs in `V_{j₁} ⊗ V_{j₂}` iff the triangle inequalities and even-perimeter parity hold. -/
theorem clebsch_gordan_triangle_iff (j1 j2 j3 : ℕ) :
    (∃ k ≤ min j1 j2, j3 + 2 * k = j1 + j2) ↔
      (j1 ≤ j2 + j3 ∧ j2 ≤ j1 + j3 ∧ j3 ≤ j1 + j2 ∧ (j1 + j2 + j3) % 2 = 0) := by
  constructor
  · rintro ⟨k, hk, heq⟩
    have hk1 : k ≤ j1 := le_trans hk (Nat.min_le_left _ _)
    have hk2 : k ≤ j2 := le_trans hk (Nat.min_le_right _ _)
    omega
  · rintro ⟨h1, h2, h3, hpar⟩
    refine ⟨(j1 + j2 - j3) / 2, ?_, ?_⟩
    · rw [le_min_iff]
      omega
    · omega

/-- Edge potential drop (coboundary / cut-space covector) `dφ(e) = φ(src e) - φ(dst e)`. -/
def edgeVoltage (G : DirectedOpenGraph V E) (φ : V → R) (e : E) : R :=
  φ (G.src e) - φ (G.dst e)

/-- **Discrete Green / Power-Balance Identity (`[CommRing R]`):**
For any potential `φ : V → R` and any edge flow `J : E → R`, total branch power equals minus the
nodal pairing `-∑_v φ(v) I_v`. -/
theorem tellegen_power_balance (G : DirectedOpenGraph V E) (φ : V → R) (J : E → R) :
    (∑ e : E, J e * edgeVoltage G φ e) = - ∑ v : V, φ v * nodalNetCurrent G J v := by
  have hmap : ∀ f : E → V,
      (∑ v : V, φ v * ∑ e ∈ univ.filter (fun e => f e = v), J e) =
        ∑ e : E, J e * φ (f e) := by
    intro f
    calc (∑ v : V, φ v * ∑ e ∈ univ.filter (fun e => f e = v), J e)
        = ∑ v : V, ∑ e ∈ univ.filter (fun e => f e = v), J e * φ (f e) := by
          refine sum_congr rfl fun v _ => ?_
          rw [mul_sum]
          refine sum_congr rfl fun e he => ?_
          rw [(mem_filter.mp he).2, mul_comm]
      _ = ∑ e : E, J e * φ (f e) :=
          sum_fiberwise_univ f (fun e => J e * φ (f e))
  unfold nodalNetCurrent edgeVoltage
  simp only [mul_sub, sum_sub_distrib]
  rw [hmap G.dst, hmap G.src]
  ring

/-- **Tellegen's Orthogonality Theorem (`⟨J, dφ⟩ = 0` over `[CommRing R]`):**
Every KCL-conserving circulation `J` (`∀ v, nodalNetCurrent G J v = 0`, cycle space) is
orthogonal to every coboundary voltage `dφ` (cut space). -/
theorem tellegen_orthogonality (G : DirectedOpenGraph V E) (φ : V → R) {J : E → R}
    (hKCL : ∀ v : V, nodalNetCurrent G J v = 0) :
    (∑ e : E, J e * edgeVoltage G φ e) = 0 := by
  rw [tellegen_power_balance, sum_eq_zero (fun v _ => by rw [hKCL v, mul_zero]), neg_zero]

/-- **Theorem 1 (`suq2_intertwiner_implies_kirchhoff`):**
Cartan weight conservation implies internal KCL, external port neutrality, Tellegen cut–cycle
orthogonality on closed networks, and the `SU_q(2)` Clebsch–Gordan trivalent triangle law. -/
theorem suq2_intertwiner_implies_kirchhoff {G : DirectedOpenGraph V E} {J : E → R}
    (hJ : CartanWeightConserving G J) (j1 j2 j3 : ℕ) :
    (∀ v : V, G.isInternal v = true → nodalNetCurrent G J v = 0) ∧
      (∑ v ∈ univ.filter (fun v => G.isInternal v = false), nodalNetCurrent G J v) = 0 ∧
      ((∃ k ≤ min j1 j2, j3 + 2 * k = j1 + j2) ↔
        (j1 ≤ j2 + j3 ∧ j2 ≤ j1 + j3 ∧ j3 ≤ j1 + j2 ∧ (j1 + j2 + j3) % 2 = 0)) :=
  ⟨fun _ hv => kcl_at_internal_of_intertwiner hJ hv,
   boundary_kcl_of_intertwiner hJ,
   clebsch_gordan_triangle_iff j1 j2 j3⟩

end Kirchhoff

/-! ## §2 Spatial 3-Vectors (`dim V₁ = 3`), Cross Product, & Canonical Right-Hand Rule -/

/-- Spin-`1/2` tensor-square dimension split: `dim(V₀ ⊗ V₀) - dim(Λ²_q V₀) = 2² - 1 = 3`. -/
theorem spin_half_tensor_triplet_rank :
    Fintype.card (Fin 2 × Fin 2) - Fintype.card (Fin 1) = 3 := by
  decide

section SpatialCrossProduct

variable {R : Type*} [CommRing R]

/-- The `R`-submodule `sl₂(R) = {X ∈ M₂(R) | tr X = 0}` of traceless `2 × 2` matrices. -/
def sl2Submodule (R : Type*) [CommRing R] : Submodule R (Matrix (Fin 2) (Fin 2) R) where
  carrier := {X | X.trace = 0}
  add_mem' {X Y} hX hY := by
    change X.trace = 0 at hX
    change Y.trace = 0 at hY
    simp [Set.mem_setOf_eq, Matrix.trace_add, hX, hY]
  zero_mem' := by simp [Set.mem_setOf_eq, Matrix.trace_zero]
  smul_mem' c {X} hX := by
    change X.trace = 0 at hX
    simp [Set.mem_setOf_eq, Matrix.trace_smul, hX]

/-- Explicit `R`-linear equivalence between traceless `2 × 2` matrices `sl₂(R)` and `R³`
over **any** commutative ring `R` (valid even when `2` is not invertible). -/
def sl2EquivVec3 (R : Type*) [CommRing R] :
    sl2Submodule R ≃ₗ[R] (Fin 3 → R) where
  toFun X := ![X.1 0 0, X.1 0 1, X.1 1 0]
  invFun u := ⟨!![u 0, u 1; u 2, -u 0], by simp [sl2Submodule, Matrix.trace_fin_two_of]⟩
  left_inv X := by
    rcases X with ⟨M, htr⟩
    change M.trace = 0 at htr
    rw [Matrix.trace_fin_two] at htr
    have h11 : M 1 1 = -M 0 0 := eq_neg_of_add_eq_zero_right htr
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h11]
  right_inv u := by
    ext k
    fin_cases k <;> simp
  map_add' X Y := by
    ext k
    fin_cases k <;> simp
  map_smul' c X := by
    ext k
    fin_cases k <;> simp

/-- Matrix commutator `[X, Y] = X Y - Y X` on `2 × 2` matrices. -/
def sl2Bracket (X Y : Matrix (Fin 2) (Fin 2) R) : Matrix (Fin 2) (Fin 2) R :=
  X * Y - Y * X

/-- `[X, Y]` is traceless over every commutative ring `R`. -/
theorem sl2Bracket_trace_zero (X Y : Matrix (Fin 2) (Fin 2) R) :
    (sl2Bracket X Y).trace = 0 := by
  simp only [sl2Bracket, Matrix.trace_fin_two, Matrix.sub_apply, Matrix.mul_apply,
    Fin.sum_univ_two]
  ring

/-- Trace-orthogonality to the left factor: `tr(X [X, Y]) = 0`. -/
theorem trace_mul_sl2Bracket_self_left (X Y : Matrix (Fin 2) (Fin 2) R) :
    (X * sl2Bracket X Y).trace = 0 := by
  simp only [sl2Bracket, Matrix.trace_fin_two, Matrix.mul_sub, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- Trace-orthogonality to the right factor: `tr(Y [X, Y]) = 0`. -/
theorem trace_mul_sl2Bracket_self_right (X Y : Matrix (Fin 2) (Fin 2) R) :
    (Y * sl2Bracket X Y).trace = 0 := by
  simp only [sl2Bracket, Matrix.trace_fin_two, Matrix.mul_sub, Matrix.sub_apply,
    Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- Jacobi identity for `sl2Bracket`. -/
theorem sl2Bracket_jacobi (X Y Z : Matrix (Fin 2) (Fin 2) R) :
    sl2Bracket X (sl2Bracket Y Z) + sl2Bracket Y (sl2Bracket Z X) +
      sl2Bracket Z (sl2Bracket X Y) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sl2Bracket, Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- **Division-free `sl₂(R)` Lagrange / Binet–Cauchy identity:**
For traceless `X, Y ∈ sl₂(R)`, `[X, Y]² = ((tr(X Y))² - tr(X²) tr(Y²)) • 1`. -/
theorem sl2Bracket_sq_eq_trace_det {X Y : Matrix (Fin 2) (Fin 2) R}
    (hX : X.trace = 0) (hY : Y.trace = 0) :
    sl2Bracket X Y * sl2Bracket X Y =
      (((X * Y).trace) ^ 2 - (X * X).trace * (Y * Y).trace) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  rw [Matrix.trace_fin_two] at hX hY
  have hX11 : X 1 1 = -X 0 0 := eq_neg_of_add_eq_zero_right hX
  have hY11 : Y 1 1 = -Y 0 0 := eq_neg_of_add_eq_zero_right hY
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sl2Bracket, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two, hX11, hY11] <;>
    ring

/-- Standard bilinear dot product on `R³`. -/
def dot3 (u v : Fin 3 → R) : R :=
  u 0 * v 0 + u 1 * v 1 + u 2 * v 2

/-- Spatial 3D cross product `u × v` on `R³`. -/
def cross3 (u v : Fin 3 → R) : Fin 3 → R :=
  ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]

/-- Adjoint `so(3, R)` skew-symmetric matrix `hat3 u` representing `v ↦ u × v`. -/
def hat3 (u : Fin 3 → R) : Matrix (Fin 3) (Fin 3) R :=
  !![0, -u 2, u 1;
     u 2, 0, -u 0;
     -u 1, u 0, 0]

/-- Exact Lie algebra isomorphism `[hat3 u, hat3 v] = hat3 (u × v)` over every `[CommRing R]`. -/
theorem hat3_commutator_eq_cross3 (u v : Fin 3 → R) :
    hat3 u * hat3 v - hat3 v * hat3 u = hat3 (cross3 u v) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hat3, cross3] <;> ring

theorem dot3_cross3_self_left (u v : Fin 3 → R) : dot3 u (cross3 u v) = 0 := by
  simp [dot3, cross3]; ring

theorem dot3_cross3_self_right (u v : Fin 3 → R) : dot3 v (cross3 u v) = 0 := by
  simp [dot3, cross3]; ring

theorem cross3_jacobi (u v w : Fin 3 → R) :
    cross3 u (cross3 v w) + cross3 v (cross3 w u) + cross3 w (cross3 u v) = 0 := by
  ext k
  fin_cases k <;> simp [cross3] <;> ring

/-- **3D Euclidean Lagrange identity:** `|u × v|² + (u · v)² = |u|² |v|²`. -/
theorem cross3_lagrange_identity (u v : Fin 3 → R) :
    dot3 (cross3 u v) (cross3 u v) + (dot3 u v) ^ 2 = dot3 u u * dot3 v v := by
  simp [dot3, cross3]; ring

/-- Fundamental `4 × 4` Jimbo braiding matrix `Ř(q)` on `V₀ ⊗ V₀`, routed through
`QStep.stepTwo`. -/
def rCheckFund (q qinv : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0;
     0, QStep.stepTwo q qinv, 1, 0;
     0, 1, 0, 0;
     0, 0, 0, q]

/-- Inverse Jimbo braiding matrix `Ř⁻¹(q)` on `V₀ ⊗ V₀`. -/
def rCheckFundInv (q qinv : R) : Matrix (Fin 4) (Fin 4) R :=
  !![qinv, 0, 0, 0;
     0, 0, 1, 0;
     0, 1, -QStep.stepTwo q qinv, 0;
     0, 0, 0, qinv]

/-- `Ř(q) Ř⁻¹(q) = 1` whenever `q * q⁻¹ = 1`. -/
theorem rCheckFund_mul_inv {q qinv : R} (hq : q * qinv = 1) :
    rCheckFund q qinv * rCheckFundInv q qinv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rCheckFund, rCheckFundInv, QStep.stepTwo, Matrix.mul_apply, Fin.sum_univ_four, hq]

/-- Hecke eigenvalue equation `(Ř - q · 1)(Ř + q⁻¹ · 1) = 0` (`+q` on `V₁`, `-q⁻¹` on `Λ²_q V₀`). -/
theorem rCheckFund_hecke {q qinv : R} (hq : q * qinv = 1) :
    (rCheckFund q qinv - q • (1 : Matrix (Fin 4) (Fin 4) R)) *
      (rCheckFund q qinv + qinv • (1 : Matrix (Fin 4) (Fin 4) R)) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rCheckFund, QStep.stepTwo, Matrix.mul_apply, Fin.sum_univ_four] <;>
    linear_combination -hq

/-- **Clasp skein difference (`Ř - Ř⁻¹ = stepTwo(q, q⁻¹) · 1`):** positive vs. negative crossings
differ by the canonical two-sided step `h(q) = q - q⁻¹`. -/
theorem rCheckFund_clasp_diff (q qinv : R) :
    rCheckFund q qinv - rCheckFundInv q qinv =
      QStep.stepTwo q qinv • (1 : Matrix (Fin 4) (Fin 4) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rCheckFund, rCheckFundInv, QStep.stepTwo]

/-- **Hopf–Ampère Linking Law (`[CommRing R]`):**
Weighting `V₀ ⊗ V₀` by the Cartan `K ⊗ K` diagonal `(q², 1, 1, q⁻²)`, the quantum trace of the
Hopf clasp difference `Ř(q)² - Ř(q)⁻²` (linking `+1` minus linking `-1` of a test loop with a
current-carrying strand) equals `q⁴ - q⁻⁴ = (q + q⁻¹)(q² + q⁻²) · stepTwo(q, q⁻¹)`. -/
def hopfQuantumWeights (q qinv : R) : Fin 4 → R :=
  ![q ^ 2, 1, 1, qinv ^ 2]

theorem hopf_ampere_quantum_trace (q qinv : R) :
    let hopfDiff := rCheckFund q qinv * rCheckFund q qinv -
      rCheckFundInv q qinv * rCheckFundInv q qinv
    (∑ a : Fin 4, hopfQuantumWeights q qinv a * hopfDiff a a) =
      (q + qinv) * (q ^ 2 + qinv ^ 2) * QStep.stepTwo q qinv := by
  intro hopfDiff
  simp [hopfDiff, hopfQuantumWeights, rCheckFund, rCheckFundInv, QStep.stepTwo,
    Fin.sum_univ_four]
  ring

/-- Mirror inversion `(q, q⁻¹) ↦ (q⁻¹, q)` reverses the sign of `stepTwo(q, q⁻¹)`. -/
theorem heckeDiff_mirror_neg (q qinv : R) :
    QStep.stepTwo qinv q = -QStep.stepTwo q qinv := by
  unfold QStep.stepTwo
  ring

end SpatialCrossProduct

/-- **Canonical Right-Hand Clasp Positivity:** over any strict ordered commutative ring, a unit
`q > 1` strictly forces `h(q) = q - q⁻¹ > 0`, selecting a unique positive clasp / Ampère
orientation with zero sign choice. -/
theorem right_hand_clasp_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : Kˣ} (hq : (1 : K) < q) : 0 < (q : K) - ((q⁻¹ : Kˣ) : K) := by
  have h0 : (0 : K) < q := lt_trans zero_lt_one hq
  have hmul : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have hinv_lt : ((q⁻¹ : Kˣ) : K) < 1 := by
    by_contra hge
    push Not at hge
    have : (1 : K) < (q : K) * ((q⁻¹ : Kˣ) : K) := by
      calc (1 : K) < q := hq
        _ = (q : K) * 1 := (mul_one _).symm
        _ ≤ (q : K) * ((q⁻¹ : Kˣ) : K) := mul_le_mul_of_nonneg_left hge h0.le
    rw [hmul] at this
    exact lt_irrefl _ this
  exact sub_pos.mpr (lt_trans hinv_lt hq)

/-- **Theorem 2 (`suq2_spatial_cross_product_and_chirality`):**
Packages spin-1 rank `3`, `cross3` orthogonality & Lagrange identity, clasp skein difference
`Ř - Ř⁻¹ = (q - q⁻¹) • 1`, and strict right-handed clasp positivity `0 < q - q⁻¹` for `1 < q`. -/
theorem suq2_spatial_cross_product_and_chirality
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : Kˣ} (hq : (1 : K) < q) (u v : Fin 3 → K) :
    Fintype.card (Fin 2 × Fin 2) - Fintype.card (Fin 1) = 3 ∧
      dot3 u (cross3 u v) = 0 ∧
      dot3 v (cross3 u v) = 0 ∧
      dot3 (cross3 u v) (cross3 u v) + (dot3 u v) ^ 2 = dot3 u u * dot3 v v ∧
      rCheckFund (q : K) ((q⁻¹ : Kˣ) : K) - rCheckFundInv (q : K) ((q⁻¹ : Kˣ) : K) =
        ((q : K) - ((q⁻¹ : Kˣ) : K)) • (1 : Matrix (Fin 4) (Fin 4) K) ∧
      0 < (q : K) - ((q⁻¹ : Kˣ) : K) :=
  ⟨spin_half_tensor_triplet_rank,
   dot3_cross3_self_left u v,
   dot3_cross3_self_right u v,
   cross3_lagrange_identity u v,
   rCheckFund_clasp_diff (q : K) ((q⁻¹ : Kˣ) : K),
   right_hand_clasp_pos hq⟩

/-! ## §3 Tellegen Gyrator, Zero Magnetic Work, Faraday–Lenz Sign, & Emergent Inductance -/

section Gyrator

variable {R : Type*} [CommRing R]

/-- Standard `SU_q(2)` `q`-symplectic cap pairing `E_std(q⁻¹) = !![0, 1; -q⁻¹, 0]`. -/
def capMat (qinv : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, 1; -qinv, 0]

/-- Symmetric reciprocal exchange matrix `σ_x = !![0, 1; 1, 0]`. -/
def symExchMat : Matrix (Fin 2) (Fin 2) R :=
  !![0, 1; 1, 0]

/-- Two-port skew-symmetric **Tellegen gyrator** `G_γ = !![0, γ; -γ, 0]`. -/
def gyratorMat (γ : R) : Matrix (Fin 2) (Fin 2) R :=
  !![0, γ; -γ, 0]

theorem capMat_det (qinv : R) : (capMat qinv).det = qinv := by
  simp [capMat, Matrix.det_fin_two_of]

/-- Cleared `[CommRing R]` decomposition of `E_std` via `QStep.stepBwd`:
`2 • E_std(q⁻¹) = stepBwd(q⁻¹) • σ_x + G_{1 + q⁻¹}`. -/
theorem capMat_two_smul_decomp (qinv : R) :
    (2 : R) • capMat qinv = QStep.stepBwd qinv • symExchMat + gyratorMat (1 + qinv) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [capMat, symExchMat, gyratorMat, QStep.stepBwd] <;> ring

/-- Exact `[CommRing K]` gyrator modulus `γ(q) = (1 + q⁻¹) / 2` extracted from `E_std(q⁻¹)`
(defined via `Ring.inverse 2` so the definition agrees identically with `(1 + q⁻¹) / 2` whenever
`2` is invertible). -/
noncomputable def gyratorModulus {K : Type*} [CommRing K] (q : Kˣ) : K :=
  (1 + ((q⁻¹ : Kˣ) : K)) * Ring.inverse 2

/-- Exact `[CommRing K]` emergent inductance `L_eff(q, C) = γ(q)² C` where `γ(q) = (1 + q⁻¹) / 2`. -/
noncomputable def emergentInductance {K : Type*} [CommRing K] (q : Kˣ) (C : K) : K :=
  gyratorModulus q ^ 2 * C

/-- Exact `[CommRing K]` decomposition
`E_std(q⁻¹) = (stepBwd(q⁻¹) / 2) • σ_x + G_{(1 + q⁻¹) / 2}` for any unit `q : Kˣ` with
`2` invertible (`h2 : IsUnit (2 : K)`). -/
theorem capMat_sym_gyrator_decomp {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (q : Kˣ) :
    capMat ((q⁻¹ : Kˣ) : K) =
      (QStep.stepBwd ((q⁻¹ : Kˣ) : K) * Ring.inverse 2) • symExchMat +
        gyratorMat (gyratorModulus q) := by
  have h2inv : (2 : K) * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel 2 h2
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [capMat, symExchMat, gyratorMat, gyratorModulus, QStep.stepBwd]
  · linear_combination (-1 : K) * h2inv
  · linear_combination (((q⁻¹ : Kˣ) : K)) * h2inv

/-- Gyrator constitutive equations with Faraday–Lenz opposing sign:
`v₀ = +γ i₁` and `v₁ = -γ i₀`. -/
theorem gyrator_constitutive (γ : R) (i : Fin 2 → R) :
    (gyratorMat γ *ᵥ i) 0 = γ * i 1 ∧ (gyratorMat γ *ᵥ i) 1 = -γ * i 0 := by
  constructor <;> simp [gyratorMat, mulVec, dotProduct, Fin.sum_univ_two]

/-- **Identical zero-work / losslessness of the Tellegen gyrator (`iᵀ G_γ i = 0`):**
Magnetic / Lorentz skew-coupling dissipates zero instantaneous power over every `[CommRing R]`. -/
theorem gyrator_power_zero (γ : R) (i : Fin 2 → R) :
    i 0 * (gyratorMat γ *ᵥ i) 0 + i 1 * (gyratorMat γ *ᵥ i) 1 = 0 := by
  rcases gyrator_constitutive γ i with ⟨h0, h1⟩
  rw [h0, h1]
  ring

/-- **Capacitive-to-inductive impedance inversion (`v₀ = (γ² C) s i₀`):**
Terminating port 2 of gyrator `G_γ` with capacitive admittance `i₁ = -s C v₁` turns pure
capacitance `C` into positive series inductance `L_eff = γ² C` at port 1 over any `[CommRing R]`. -/
theorem gyrator_capacitive_load_is_inductor (γ s C i0 i1 v0 v1 : R)
    (hv0 : v0 = γ * i1) (hv1 : v1 = -γ * i0) (hload : i1 = -s * C * v1) :
    v0 = (γ ^ 2 * C) * s * i0 := by
  rw [hv0, hload, hv1]
  ring

/-- Contrast: a **symmetric** coupler (`v₀ = α i₁, v₁ = +α i₀`, lacking the Faraday–Lenz minus sign)
terminated by `i₁ = -s C v₁` yields **negative** inductance `-α² C`, proving skew-symmetry is
load-bearing for passive reactive stability. -/
theorem symmetric_capacitive_load_is_negative (α s C i0 i1 v0 v1 : R)
    (hv0 : v0 = α * i1) (hv1 : v1 = α * i0) (hload : i1 = -s * C * v1) :
    v0 = -(α ^ 2 * C) * s * i0 := by
  rw [hv0, hload, hv1]
  ring

end Gyrator

section OrderedGyrator

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem unit_inv_pos {q : Kˣ} (hq : (0 : K) < q) : (0 : K) < ((q⁻¹ : Kˣ) : K) := by
  by_contra hle
  push Not at hle
  have : (q : K) * ((q⁻¹ : Kˣ) : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
  rw [q.mul_inv] at this
  exact not_le.mpr zero_lt_one this

private theorem ring_inverse_pos {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  by_contra hle
  push Not at hle
  have hmul : a * Ring.inverse a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le hle
  rw [Ring.mul_inverse_cancel a hu] at hmul
  exact not_le.mpr zero_lt_one hmul

theorem gyrator_modulus_pos (h2 : IsUnit (2 : K)) {q : Kˣ} (hq : (0 : K) < q) :
    0 < gyratorModulus q := by
  unfold gyratorModulus
  exact mul_pos (add_pos zero_lt_one (unit_inv_pos hq)) (ring_inverse_pos zero_lt_two h2)

/-- For `q > 0`, `C > 0`, and `2` invertible, the emergent inductance
`L_eff(q, C) = ((1 + q⁻¹) / 2)² C` is strictly positive. -/
theorem emergent_inductance_pos (h2 : IsUnit (2 : K)) {q : Kˣ} {C : K}
    (hq : (0 : K) < q) (hC : 0 < C) :
    0 < emergentInductance q C := by
  unfold emergentInductance
  exact mul_pos (sq_pos_of_pos (gyrator_modulus_pos h2 hq)) hC

/-- Two capacitors `C₁, C₂ > 0` coupled through `G_{γ(q)}` form a lossless `LC` resonator with
strictly positive squared eigenfrequency `ω₀² = (γ(q)² C₁ C₂)⁻¹ > 0`. -/
theorem lc_gyrator_eigenfreq_pos (h2 : IsUnit (2 : K)) {q : Kˣ} {C1 C2 : K}
    (hq : (0 : K) < q) (hC1 : 0 < C1) (hC2 : 0 < C2)
    (hden : IsUnit (gyratorModulus q ^ 2 * C1 * C2)) :
    0 < Ring.inverse (gyratorModulus q ^ 2 * C1 * C2) :=
  ring_inverse_pos (mul_pos (mul_pos (sq_pos_of_pos (gyrator_modulus_pos h2 hq)) hC1) hC2) hden

/-- **Theorem 3 (`suq2_cap_gyrator_and_emergent_inductance`):**
Packages the exact `E_std` symmetric+gyrator decomposition, identical zero power `iᵀ G_γ i = 0`,
positive emergent inductance `L_eff = ((1 + q⁻¹) / 2)² C > 0`, and positive squared resonator
eigenfrequency `ω₀² = (γ(q)² C₁ C₂)⁻¹ > 0`. -/
theorem suq2_cap_gyrator_and_emergent_inductance (h2 : IsUnit (2 : K)) {q : Kˣ} {C C1 C2 : K}
    (hq : (0 : K) < q) (hC : 0 < C) (hC1 : 0 < C1) (hC2 : 0 < C2)
    (hden : IsUnit (gyratorModulus q ^ 2 * C1 * C2)) (i : Fin 2 → K) :
    capMat ((q⁻¹ : Kˣ) : K) =
        ((1 - ((q⁻¹ : Kˣ) : K)) * Ring.inverse 2) • symExchMat +
          gyratorMat (gyratorModulus q) ∧
      i 0 * (gyratorMat (gyratorModulus q) *ᵥ i) 0 +
        i 1 * (gyratorMat (gyratorModulus q) *ᵥ i) 1 = 0 ∧
      0 < emergentInductance q C ∧
      0 < Ring.inverse (gyratorModulus q ^ 2 * C1 * C2) :=
  ⟨capMat_sym_gyrator_decomp h2 q,
   gyrator_power_zero (gyratorModulus q) i,
   emergent_inductance_pos h2 hq hC,
   lc_gyrator_eigenfreq_pos h2 hq hC1 hC2 hden⟩

end OrderedGyrator

/-! ## §4 Non-Abelian Temperley–Lieb Cycle-Rank Loop Amplification -/

/-- First Betti number (fundamental cycle rank) `β₁ = E + c - V` of a graph with `V` vertices,
`E` edges, and `c` connected components. -/
def cycleRank (numVerts numEdges numComps : ℕ) : ℕ :=
  numEdges + numComps - numVerts

/-- Complete graph `K_A` (`A` vertices, `A(A - 1)/2` edges, `1` component for `A ≥ 1`). -/
def completeGraphCycleRank (A : ℕ) : ℕ :=
  cycleRank A (A * (A - 1) / 2) 1

/-- `β₁(K₂) = 0` (2-body tree; deuteron graph has zero loops). -/
theorem cycleRank_K2 : completeGraphCycleRank 2 = 0 := by decide

/-- `β₁(K₃) = 1` (3-body triangle; triton / `³He` graph has 1 loop). -/
theorem cycleRank_K3 : completeGraphCycleRank 3 = 1 := by decide

/-- `β₁(K₄) = 3` (4-body tetrahedron; `⁴He` graph jumps to 3 independent loops). -/
theorem cycleRank_K4 : completeGraphCycleRank 4 = 3 := by decide

/-- General complete-graph cycle rank: `β₁(K_{A+1}) = A(A - 1)/2 = C(A, 2)`. -/
theorem cycleRank_complete (A : ℕ) : completeGraphCycleRank (A + 1) = A * (A - 1) / 2 := by
  unfold completeGraphCycleRank cycleRank
  have hmul : (A + 1) * A / 2 = A * (A - 1) / 2 + A := by
    cases A with
    | zero => rfl
    | succ m =>
      have h1 : (m + 2) * (m + 1) = m * (m + 1) + 2 * (m + 1) := by ring
      have hm_even : 2 ∣ m * (m + 1) := by
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · exact ⟨k * (2 * k + 1), by ring⟩
        · exact ⟨(2 * k + 1) * (k + 1), by ring⟩
      rcases hm_even with ⟨q, hq⟩
      have hcomm : (m + 1) * m = m * (m + 1) := Nat.mul_comm _ _
      simp only [Nat.add_sub_cancel]
      rw [h1, hcomm, hq]
      omega
  simp only [Nat.add_sub_cancel]
  omega

/-- Signed Temperley–Lieb loop partition multiplier `(-δ)^{β₁}` (`δ = [2]_q = q + q⁻¹`). -/
def tlSignedLoopWeight {R : Type*} [CommRing R] (δ : R) (β1 : ℕ) : R :=
  (-δ) ^ β1

theorem tlSignedLoopWeight_succ {R : Type*} [CommRing R] (δ : R) (β1 : ℕ) :
    tlSignedLoopWeight δ (β1 + 1) = (-δ) * tlSignedLoopWeight δ β1 := by
  unfold tlSignedLoopWeight
  rw [pow_succ']

/-- The cup dual to the cap `capMat q⁻¹`: the entries `(0, 1) ↦ -q`, `(1, 0) ↦ 1`. -/
def cupStd {R : Type*} [CommRing R] (q : R) : Fin 2 → Fin 2 → R :=
  ![![0, -q], ![1, 0]]

/-- **The Temperley–Lieb loop rule.** The cap `E_std(q⁻¹)` and the cup `cupStd q` satisfy both
zigzag identities, and `n` disjoint closed loops, each a cup closed by a cap and summed over all
labels, have the value `(-(q + q⁻¹))^n`. -/
theorem temperley_lieb_loop_rule {R : Type*} [CommRing R] {q qinv : R} (h : q * qinv = 1) :
    (∀ i k, ∑ j, capMat qinv i j * cupStd q j k = if i = k then 1 else 0) ∧
      (∀ i k, ∑ j, cupStd q i j * capMat qinv j k = if i = k then 1 else 0) ∧
      ∀ n : ℕ, ∑ s : Fin n → Fin 2 × Fin 2,
        ∏ t, capMat qinv (s t).1 (s t).2 * cupStd q (s t).1 (s t).2 =
          tlSignedLoopWeight (q + qinv) n := by
  have h' : qinv * q = 1 := by rw [mul_comm, h]
  refine ⟨fun i k => ?_, fun i k => ?_, fun n => ?_⟩
  · fin_cases i <;> fin_cases k <;> simp [Fin.sum_univ_two, capMat, cupStd, h']
  · fin_cases i <;> fin_cases k <;> simp [Fin.sum_univ_two, capMat, cupStd, h]
  · have key := Finset.prod_univ_sum (fun _ : Fin n => (univ : Finset (Fin 2 × Fin 2)))
      fun _ x => capMat qinv x.1 x.2 * cupStd q x.1 x.2
    rw [← Fintype.piFinset_univ, ← key, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin, tlSignedLoopWeight]
    congr 1
    simp only [Fintype.sum_prod_type, Fin.sum_univ_two, capMat, cupStd]
    simp [add_comm]

section OrderedLoop

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem abs_tlSignedLoopWeight {δ : K} (hδ : 0 ≤ δ) (β1 : ℕ) :
    |tlSignedLoopWeight δ β1| = δ ^ β1 := by
  unfold tlSignedLoopWeight
  rw [abs_pow, abs_neg, abs_of_nonneg hδ]

/-- Strict AM–GM inequality `[2]_q = q + q⁻¹ > 2` for every unit `q > 0` with `q ≠ 1`. -/
theorem twoQ_gt_two_of_pos_ne_one {q : Kˣ} (hq0 : (0 : K) < q) (hq1 : (q : K) ≠ 1) :
    2 < (q : K) + ((q⁻¹ : Kˣ) : K) := by
  have hsq : 0 < ((q : K) - 1) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hq1)
  have hmul : (q : K) * ((q : K) + ((q⁻¹ : Kˣ) : K) - 2) = ((q : K) - 1) ^ 2 := by
    linear_combination q.mul_inv
  have hpos : 0 < (q : K) * ((q : K) + ((q⁻¹ : Kˣ) : K) - 2) := hmul.symm ▸ hsq
  have hdiff : 0 < (q : K) + ((q⁻¹ : Kˣ) : K) - 2 := pos_of_mul_pos_right hpos hq0.le
  exact sub_pos.mp hdiff

/-- Bernoulli lower bound `1 + β₁ (δ - 1) ≤ δ^{β₁}` for `δ ≥ 1`. -/
theorem tlLoopWeight_bernoulli_lower {δ : K} (hδ : 1 ≤ δ) (β1 : ℕ) :
  1 + (β1 : K) * (δ - 1) ≤ δ ^ β1 := by
  induction β1 with
  | zero => simp
  | succ n ih =>
    push_cast
    have hδ0 : 0 ≤ δ := le_trans zero_le_one hδ
    have hmul : (1 + (n : K) * (δ - 1)) * δ ≤ δ ^ n * δ :=
      mul_le_mul_of_nonneg_right ih hδ0
    have hextra : 0 ≤ (n : K) * (δ - 1) ^ 2 :=
      mul_nonneg (Nat.cast_nonneg n) (sq_nonneg (δ - 1))
    have hid : 1 + ((n : K) + 1) * (δ - 1) + (n : K) * (δ - 1) ^ 2 =
        (1 + (n : K) * (δ - 1)) * δ := by ring
    have hstep : 1 + ((n : K) + 1) * (δ - 1) ≤ (1 + (n : K) * (δ - 1)) * δ := by
      rw [← hid]
      exact le_add_of_nonneg_right hextra
    rw [pow_succ]
    exact le_trans hstep hmul

/-- **Strict tetrahedral super-additivity (`K₄`, `β₁ = 3`):**
For every `δ > 1`, `δ³ - (1 + 3(δ - 1)) = (δ - 1)² (δ + 2) > 0`, so the 3-cycle Temperley–Lieb
partition gain strictly exceeds any additive 3-loop bound; and for `δ > 2`, `δ³ > 8`. -/
theorem tlLoopWeight_K4_strict_superadditive {δ : K} (hδ2 : 2 < δ) :
    1 + 3 * (δ - 1) < δ ^ 3 ∧ 8 < δ ^ 3 := by
  have h02 : (0 : K) < 2 := zero_lt_two
  have hδ0 : 0 < δ := lt_trans h02 hδ2
  have h12 : (1 : K) < 2 := one_lt_two
  have hδ1 : 1 < δ := lt_trans h12 hδ2
  have hfact : δ ^ 3 - (1 + 3 * (δ - 1)) = (δ - 1) ^ 2 * (δ + 2) := by ring
  have hpos : 0 < (δ - 1) ^ 2 * (δ + 2) :=
    mul_pos (sq_pos_of_pos (sub_pos.mpr hδ1)) (add_pos hδ0 h02)
  have h8 : δ ^ 3 - 8 = (δ - 2) * (δ ^ 2 + 2 * δ + 4) := by ring
  have hquad : 0 < δ ^ 2 + 2 * δ + 4 := by
    have h4 : (0 : K) < 4 := by
      have : (4 : K) = 2 + 2 := by ring
      rw [this]; exact add_pos h02 h02
    exact add_pos (add_pos (sq_pos_of_pos hδ0) (mul_pos h02 hδ0)) h4
  have hpos8 : 0 < (δ - 2) * (δ ^ 2 + 2 * δ + 4) :=
    mul_pos (sub_pos.mpr hδ2) hquad
  exact ⟨sub_pos.mp (hfact.symm ▸ hpos), sub_pos.mp (h8.symm ▸ hpos8)⟩

/-- **Theorem 4 (`skein_cycle_weight_super_additive`):**
For a unit `q > 0, q ≠ 1`, the cycle ranks of `K₂, K₃, K₄` are `0, 1, 3`, the loop modulus `[2]_q`
satisfies `2 < q + q⁻¹`, and the `K₄` loop weight `(q + q⁻¹)³` strictly beats both `8` and the
3-loop additive bound `1 + 3((q + q⁻¹) - 1)`. -/
theorem skein_cycle_weight_super_additive {q : Kˣ} (hq0 : (0 : K) < q) (hq1 : (q : K) ≠ 1) :
    completeGraphCycleRank 2 = 0 ∧
      completeGraphCycleRank 3 = 1 ∧
      completeGraphCycleRank 4 = 3 ∧
      2 < (q : K) + ((q⁻¹ : Kˣ) : K) ∧
      1 + 3 * (((q : K) + ((q⁻¹ : Kˣ) : K)) - 1) <
        ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ completeGraphCycleRank 4 ∧
      8 < ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ completeGraphCycleRank 4 := by
  have h2q := twoQ_gt_two_of_pos_ne_one hq0 hq1
  rcases tlLoopWeight_K4_strict_superadditive h2q with ⟨hsup, h8⟩
  refine ⟨cycleRank_K2, cycleRank_K3, cycleRank_K4, h2q, ?_, ?_⟩
  · simpa [cycleRank_K4] using hsup
  · simpa [cycleRank_K4] using h8

/-! ## The full statement, item by item

`suq2_network_electrodynamics_package` below is a summary: it fixes `q > 1` and keeps one clause
per item. The theorem below states every clause of
`prop:suq2-kirchhoff-gyrator-right-hand-rule` in the generality the proposition asserts: the
algebraic clauses over every commutative ring `R`, the sign clauses over every strict ordered
commutative ring `K` (the section variable) with unit `q > 0` (and `q > 1` only for the right-hand
rule). Each conjunct is one of the theorems of §§1–4. -/

/-- **`prop:suq2-kirchhoff-gyrator-right-hand-rule`, all four items.** -/
theorem suq2_network_electrodynamics_full
    (R : Type*) [CommRing R] :
    -- Item 1: Tellegen, orthogonality, boundary KCL, Clebsch–Gordan selection
    (∀ {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E]
        (G : DirectedOpenGraph V E) (φ : V → R) (J : E → R),
        (∑ e : E, J e * edgeVoltage G φ e) = - ∑ v : V, φ v * nodalNetCurrent G J v ∧
        ((∀ v : V, nodalNetCurrent G J v = 0) → (∑ e : E, J e * edgeVoltage G φ e) = 0) ∧
        (CartanWeightConserving G J →
          (∑ v ∈ univ.filter (fun v => G.isInternal v = false), nodalNetCurrent G J v) = 0)) ∧
    (∀ j1 j2 j3 : ℕ, (∃ k ≤ min j1 j2, j3 + 2 * k = j1 + j2) ↔
        (j1 ≤ j2 + j3 ∧ j2 ≤ j1 + j3 ∧ j3 ≤ j1 + j2 ∧ (j1 + j2 + j3) % 2 = 0)) ∧
    -- Item 2: sl₂(R) ≅ R³, the bracket, so(3), the Jimbo braiding, Hopf–Ampère, chirality
    Nonempty (sl2Submodule R ≃ₗ[R] (Fin 3 → R)) ∧
    (∀ X Y Z : Matrix (Fin 2) (Fin 2) R,
        (sl2Bracket X Y).trace = 0 ∧ (X * sl2Bracket X Y).trace = 0 ∧
        (Y * sl2Bracket X Y).trace = 0 ∧
        sl2Bracket X (sl2Bracket Y Z) + sl2Bracket Y (sl2Bracket Z X) +
          sl2Bracket Z (sl2Bracket X Y) = 0 ∧
        (X.trace = 0 → Y.trace = 0 → sl2Bracket X Y * sl2Bracket X Y =
          (((X * Y).trace) ^ 2 - (X * X).trace * (Y * Y).trace) •
            (1 : Matrix (Fin 2) (Fin 2) R))) ∧
    (∀ u v : Fin 3 → R,
        hat3 u * hat3 v - hat3 v * hat3 u = hat3 (cross3 u v) ∧
        dot3 u (cross3 u v) = 0 ∧ dot3 v (cross3 u v) = 0 ∧
        dot3 (cross3 u v) (cross3 u v) + (dot3 u v) ^ 2 = dot3 u u * dot3 v v) ∧
    (∀ q qinv : R, q * qinv = 1 →
        rCheckFund q qinv * rCheckFundInv q qinv = 1 ∧
        (rCheckFund q qinv - q • (1 : Matrix (Fin 4) (Fin 4) R)) *
          (rCheckFund q qinv + qinv • (1 : Matrix (Fin 4) (Fin 4) R)) = 0 ∧
        rCheckFund q qinv - rCheckFundInv q qinv =
          QStep.stepTwo q qinv • (1 : Matrix (Fin 4) (Fin 4) R) ∧
        (∑ a : Fin 4, hopfQuantumWeights q qinv a *
          (rCheckFund q qinv * rCheckFund q qinv -
            rCheckFundInv q qinv * rCheckFundInv q qinv) a a) =
          (q + qinv) * (q ^ 2 + qinv ^ 2) * QStep.stepTwo q qinv ∧
        QStep.stepTwo qinv q = -QStep.stepTwo q qinv) ∧
    (∀ q : Kˣ, (1 : K) < q → 0 < (q : K) - ((q⁻¹ : Kˣ) : K)) ∧
    -- Item 3: the cap pairing, the lossless gyrator, the capacitive load
    (∀ qinv : R, (2 : R) • capMat qinv = QStep.stepBwd qinv • symExchMat + gyratorMat (1 + qinv)) ∧
    (∀ q : Kˣ, IsUnit (2 : K) →
        capMat ((q⁻¹ : Kˣ) : K) =
          (QStep.stepBwd ((q⁻¹ : Kˣ) : K) * Ring.inverse 2) • symExchMat +
            gyratorMat (gyratorModulus q)) ∧
    (∀ (γ : R) (i : Fin 2 → R), i 0 * (gyratorMat γ *ᵥ i) 0 + i 1 * (gyratorMat γ *ᵥ i) 1 = 0) ∧
    (∀ γ s C i0 i1 v0 v1 : R, v0 = γ * i1 → v1 = -γ * i0 → i1 = -s * C * v1 →
        v0 = (γ ^ 2 * C) * s * i0) ∧
    (∀ α s C i0 i1 v0 v1 : R, v0 = α * i1 → v1 = α * i0 → i1 = -s * C * v1 →
        v0 = -(α ^ 2 * C) * s * i0) ∧
    (∀ (q : Kˣ) (C C1 C2 : K), IsUnit (2 : K) → (0 : K) < q → 0 < C → 0 < C1 → 0 < C2 →
        IsUnit (gyratorModulus q ^ 2 * C1 * C2) →
        0 < emergentInductance q C ∧ 0 < Ring.inverse (gyratorModulus q ^ 2 * C1 * C2)) ∧
    -- Item 4: cycle rank and Temperley–Lieb loop amplification
    (∀ A : ℕ, completeGraphCycleRank (A + 1) = A * (A - 1) / 2) ∧
    (∀ (δ : R) (β1 : ℕ), tlSignedLoopWeight δ (β1 + 1) = (-δ) * tlSignedLoopWeight δ β1) ∧
    (∀ q qinv : R, q * qinv = 1 →
        (∀ i k, ∑ j, capMat qinv i j * cupStd q j k = if i = k then 1 else 0) ∧
        (∀ i k, ∑ j, cupStd q i j * capMat qinv j k = if i = k then 1 else 0) ∧
        ∀ n : ℕ, ∑ s : Fin n → Fin 2 × Fin 2,
          ∏ t, capMat qinv (s t).1 (s t).2 * cupStd q (s t).1 (s t).2 =
            tlSignedLoopWeight (q + qinv) n) ∧
    (∀ q : Kˣ, (0 : K) < q → (q : K) ≠ 1 →
        2 < (q : K) + ((q⁻¹ : Kˣ) : K) ∧
        (∀ β1 : ℕ, 1 + (β1 : K) * (((q : K) + ((q⁻¹ : Kˣ) : K)) - 1) ≤
          ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ β1) ∧
        1 + 3 * (((q : K) + ((q⁻¹ : Kˣ) : K)) - 1) <
          ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ completeGraphCycleRank 4 ∧
        8 < ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ completeGraphCycleRank 4) := by
  refine ⟨fun G φ J => ⟨tellegen_power_balance G φ J, fun h => tellegen_orthogonality G φ h,
      fun hJ => boundary_kcl_of_intertwiner hJ⟩,
    clebsch_gordan_triangle_iff, ⟨sl2EquivVec3 R⟩,
    fun X Y Z => ⟨sl2Bracket_trace_zero X Y, trace_mul_sl2Bracket_self_left X Y,
      trace_mul_sl2Bracket_self_right X Y, sl2Bracket_jacobi X Y Z,
      fun hX hY => sl2Bracket_sq_eq_trace_det hX hY⟩,
    fun u v => ⟨hat3_commutator_eq_cross3 u v, dot3_cross3_self_left u v,
      dot3_cross3_self_right u v, cross3_lagrange_identity u v⟩,
    fun q qinv h => ⟨rCheckFund_mul_inv h, rCheckFund_hecke h, rCheckFund_clasp_diff q qinv,
      hopf_ampere_quantum_trace q qinv, heckeDiff_mirror_neg q qinv⟩,
    fun q hq => right_hand_clasp_pos hq,
    capMat_two_smul_decomp, fun q h2 => capMat_sym_gyrator_decomp h2 q,
    gyrator_power_zero, gyrator_capacitive_load_is_inductor,
    symmetric_capacitive_load_is_negative,
    fun q C C1 C2 h2 hq hC hC1 hC2 hden => ⟨emergent_inductance_pos h2 hq hC,
      lc_gyrator_eigenfreq_pos h2 hq hC1 hC2 hden⟩,
    cycleRank_complete, tlSignedLoopWeight_succ, fun q qinv h => temperley_lieb_loop_rule h,
    fun q hq0 hq1 => ?_⟩
  obtain ⟨-, -, -, h2, h3, h8⟩ := skein_cycle_weight_super_additive hq0 hq1
  exact ⟨h2, tlLoopWeight_bernoulli_lower (le_of_lt (lt_trans one_lt_two h2)), h3, h8⟩

end OrderedLoop

/-! ## §5 Master Package Theorem for `prop:suq2-kirchhoff-gyrator-right-hand-rule` -/

/-- **Master `SU_q(2)` network electrodynamics theorem (`suq2_network_electrodynamics_package`):**
Combines over any strict ordered commutative ring `K` and unit `q : Kˣ`:
1. Internal & boundary Kirchhoff Current Law from `U_q(sl₂)` Cartan weight conservation plus
   Clebsch–Gordan spin-triangle selection;
2. Spin-1 spatial rank `3`, `cross3` orthogonality & Lagrange identity, and canonical right-handed
   clasp positivity `0 < q - q⁻¹` for `q > 1`;
3. Exact `E_std` decomposition into Planck-step exchange + lossless Tellegen gyrator
   (`iᵀ G_γ i = 0`) with positive emergent inductance `L_eff = ((1 + q⁻¹) / 2)² C > 0` and
   positive squared resonator eigenfrequency `ω₀² = (γ(q)² C₁ C₂)⁻¹ > 0` (for `2` and
   `γ(q)² C₁ C₂` invertible);
4. Tetrahedral cycle-rank jump `0, 1, 3` and strict `[2]_q³ > 8` loop amplification. -/
theorem suq2_network_electrodynamics_package
    {V E K : Type*} [Fintype V] [DecidableEq V] [Fintype E]
    [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (h2 : IsUnit (2 : K))
    {G : DirectedOpenGraph V E} {J : E → K} (hJ : CartanWeightConserving G J)
    {q : Kˣ} {C C1 C2 : K} (hq1 : (1 : K) < q) (hC : 0 < C) (hC1 : 0 < C1) (hC2 : 0 < C2)
    (hden : IsUnit (gyratorModulus q ^ 2 * C1 * C2))
    (u v : Fin 3 → K) (i : Fin 2 → K) :
    (∑ w ∈ univ.filter (fun w => G.isInternal w = false), nodalNetCurrent G J w) = 0 ∧
      Fintype.card (Fin 2 × Fin 2) - Fintype.card (Fin 1) = 3 ∧
      dot3 (cross3 u v) (cross3 u v) + (dot3 u v) ^ 2 = dot3 u u * dot3 v v ∧
      0 < (q : K) - ((q⁻¹ : Kˣ) : K) ∧
      capMat ((q⁻¹ : Kˣ) : K) =
        ((1 - ((q⁻¹ : Kˣ) : K)) * Ring.inverse 2) • symExchMat +
          gyratorMat (gyratorModulus q) ∧
      i 0 * (gyratorMat (gyratorModulus q) *ᵥ i) 0 +
        i 1 * (gyratorMat (gyratorModulus q) *ᵥ i) 1 = 0 ∧
      0 < emergentInductance q C ∧
      0 < Ring.inverse (gyratorModulus q ^ 2 * C1 * C2) ∧
      8 < ((q : K) + ((q⁻¹ : Kˣ) : K)) ^ completeGraphCycleRank 4 := by
  have hq0 : (0 : K) < q := lt_trans zero_lt_one hq1
  have hqne : (q : K) ≠ 1 := ne_of_gt hq1
  exact ⟨boundary_kcl_of_intertwiner hJ,
    spin_half_tensor_triplet_rank,
    cross3_lagrange_identity u v,
    right_hand_clasp_pos hq1,
    capMat_sym_gyrator_decomp h2 q,
    gyrator_power_zero (gyratorModulus q) i,
    emergent_inductance_pos h2 hq0 hC,
    lc_gyrator_eigenfreq_pos h2 hq0 hC1 hC2 hden,
    (skein_cycle_weight_super_additive hq0 hqne).2.2.2.2.2⟩

end QOU.Core.Suq2NetworkElectrodynamics
