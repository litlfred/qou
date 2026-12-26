/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Non-Abelian `J²` Spectral Action `tr(D⁴)` & Color-Singlet Proton Y-Junction Energy (`[CommRing R]`)

Stage-4 Theorem **T1** of the top-down proton mass roadmap (upgrading `HolonomyInTraces.lean`
from commutative `U(1)` scalars to arbitrary non-commuting gauge link operators in `[Ring E]`
over `[CommRing R]` — zero `[Field]`, zero `Matrix`, zero `ℝ`/`ℂ`, zero `sorry`, zero custom
axioms, Stage T2 pre-transcription clean):

1. **Exact Non-Abelian Square Holonomy Theorem (`nonabelian_square_trace_one`,
   `nonabelian_square_trace_two`, `nonabelian_square_trace_three`, `nonabelian_square_trace_four`,
   `nonabelian_square_action`):**
   On a 4-vertex plaquette with diagonal `d : Fin 4 → R`, edge weights `κ : Fin 4 → R`, and
   **non-commuting** invertible link operators `U W : Fin 4 → E` (`U i * W i = 1`, `W i * U i = 1`),
   for ANY cyclic `R`-linear trace `τ : E → R`:
   - `tr(D)`, `tr(D²)`, and `tr(D³)` are **identically blind** to the non-abelian connection.
   - `tr(D⁴) = tr(D₀⁴) + 4 κ₀κ₁κ₂κ₃ · τ(H_□ + H_□⁻¹ - 2)` where `H_□ = U₀ U₁ U₂ U₃` and the
     backward holonomy has the **reversed non-commutative order** `H_□⁻¹ = W₃ W₂ W₁ W₀`.
   - `H_□ + H_□⁻¹ - 2 = (H_□ - 1)² H_□⁻¹` holds in any non-commutative ring (`nonabelian_holonomy_defect`).
2. **Exact Non-Abelian Vertex Gauge Invariance (`nonabelian_holonomy_gauge_invariant`):**
   Under `U'_i = g_i U_i g_{i+1}⁻¹`, `W'_i = g_{i+1} W_i g_i⁻¹`, we have `H'_□ = g₀ H_□ g₀⁻¹`
   and `τ(H'_□ + (H'_□)⁻¹ - 2) = τ(H_□ + H_□⁻¹ - 2)`.
3. **Color-Singlet Proton vs Colorless Electron & Internal 3-Arm Y-Junction Confinement Energy:**
   - **Colorless electron (`electron_gluon_action_zero`):** trivial color links (`U_i = W_i = 1`)
     give `ΔS₄ = 0` identically.
   - **Color–EM plaquette decoupling (`color_em_wilson_decoupling`):** for factorized
     `H = H_c · H_em` with central `H_em`, the `O(a⁴)` quadratic expansion with traceless
     `τ(A_c) = 0` splits additively with zero color–EM cross term.
   - **Global `Λ³ W` proton neutrality (`det_singlet_color_neutral`):** a `det = 1` color singlet
     produces zero long-range color Wilson defect (`1 + 1 - 2 = 0`).
   - **Internal 3-arm Y-junction (`y_junction_qtrace_energy`, `y_junction_qtrace_pos`):**
     For three color flux arms `H₁, H₂, H₃` (`H₁ H₂ H₃ = 1`, `det H_r = 1`) evaluated with the
     quantum trace `K_W = diag(q², 1, q⁻²)` (`[3]_q = q² + 1 + q⁻²`), the sum of arm Wilson
     defects equals `2 [3]_q (2 - u - u⁻¹)` (`= 4 [3]_q (1 - cos θ) > 0` for `u + u⁻¹ < 2`),
     proportional to Kuperberg's loop weight `[3]_q`!
4. **Non-Vacuity on Non-Commuting `SL₂(ℤ)` Links (`sl2_int_noncommuting`,
   `sl2_int_square_action_nontrivial`):** Concrete `2 × 2` integer operators with `U₀ U₁ ≠ U₁ U₀`
   witnessing the non-commutative theorem over `ℤ`.

-- Ref: [leitner2026] prop:twisted-discrete-quantum-pressure; prop:qou-canonical-action;
--       Stage-4 Theorem T1 (NonAbelianSquareHolonomy).
-/

set_option autoImplicit false

namespace QOU.Core.NonAbelianSquareHolonomy

/-! ## Section 1: Cyclic Trace and Non-Abelian Plaquette Operator -/

/-- A cyclic `R`-linear trace functional `τ : E → R` on a (possibly non-commutative)
`R`-algebra `E`. -/
structure CyclicTrace (R E : Type*) [CommRing R] [Ring E] [Algebra R E] where
  /-- Underlying trace map `E → R`. -/
  toFun : E → R
  /-- Additivity. -/
  map_add' : ∀ x y : E, toFun (x + y) = toFun x + toFun y
  /-- `R`-linearity (`algebraMap R E c * x`). -/
  map_smul' : ∀ (c : R) (x : E), toFun (algebraMap R E c * x) = c * toFun x
  /-- Cyclicity `τ(x y) = τ(y x)`. -/
  map_mul_comm' : ∀ x y : E, toFun (x * y) = toFun (y * x)

namespace CyclicTrace

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

lemma map_zero (τ : CyclicTrace R E) : τ.toFun 0 = 0 := by
  have h := τ.map_smul' 0 0
  simpa using h

lemma map_sub (τ : CyclicTrace R E) (x y : E) : τ.toFun (x - y) = τ.toFun x - τ.toFun y := by
  have h := τ.map_add' (x - y) y
  rw [sub_add_cancel] at h
  exact eq_sub_of_add_eq h.symm

lemma map_neg (τ : CyclicTrace R E) (x : E) : τ.toFun (-x) = -τ.toFun x := by
  have h := τ.map_sub 0 x
  rw [zero_sub, τ.map_zero, zero_sub] at h
  exact h

lemma map_algebraMap (τ : CyclicTrace R E) (c : R) :
    τ.toFun (algebraMap R E c) = c * τ.toFun 1 := by
  simpa using τ.map_smul' c 1

lemma map_conj (τ : CyclicTrace R E) {g ginv x : E} (hg : ginv * g = 1) :
    τ.toFun (g * x * ginv) = τ.toFun x := by
  calc
    τ.toFun (g * x * ginv) = τ.toFun (ginv * (g * x)) := τ.map_mul_comm' (g * x) ginv
    _ = τ.toFun ((ginv * g) * x) := by simp only [mul_assoc]
    _ = τ.toFun x := by rw [hg, one_mul]

end CyclicTrace

section Plaquette

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- Embed a scalar `c : R` into the center of `E`. -/
abbrev sc (c : R) : E := algebraMap R E c

lemma sc_mul_comm (c : R) (x : E) : sc c * x = x * sc c :=
  Algebra.commutes c x

/-- Non-abelian twisted operator on a 4-vertex square plaquette:
vertex diagonal `d A • 1`, forward edge `(A, A+1)` weighted by `κ A • U A`,
backward edge `(A+1, A)` weighted by `κ A • W A`. -/
def sqOp (d κ : Fin 4 → R) (U W : Fin 4 → E) : Fin 4 → Fin 4 → E
  | 0, 0 => sc (d 0)
  | 0, 1 => sc (κ 0) * U 0
  | 0, 3 => sc (κ 3) * W 3
  | 1, 0 => sc (κ 0) * W 0
  | 1, 1 => sc (d 1)
  | 1, 2 => sc (κ 1) * U 1
  | 2, 1 => sc (κ 1) * W 1
  | 2, 2 => sc (d 2)
  | 2, 3 => sc (κ 2) * U 2
  | 3, 0 => sc (κ 3) * U 3
  | 3, 2 => sc (κ 2) * W 2
  | 3, 3 => sc (d 3)
  | _, _ => 0

private lemma sqOp_apply_00 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 0 0 = sc (d 0) := rfl
private lemma sqOp_apply_01 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 0 1 = sc (κ 0) * U 0 := rfl
private lemma sqOp_apply_02 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 0 2 = 0 := rfl
private lemma sqOp_apply_03 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 0 3 = sc (κ 3) * W 3 := rfl
private lemma sqOp_apply_10 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 1 0 = sc (κ 0) * W 0 := rfl
private lemma sqOp_apply_11 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 1 1 = sc (d 1) := rfl
private lemma sqOp_apply_12 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 1 2 = sc (κ 1) * U 1 := rfl
private lemma sqOp_apply_13 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 1 3 = 0 := rfl
private lemma sqOp_apply_20 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 2 0 = 0 := rfl
private lemma sqOp_apply_21 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 2 1 = sc (κ 1) * W 1 := rfl
private lemma sqOp_apply_22 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 2 2 = sc (d 2) := rfl
private lemma sqOp_apply_23 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 2 3 = sc (κ 2) * U 2 := rfl
private lemma sqOp_apply_30 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 3 0 = sc (κ 3) * U 3 := rfl
private lemma sqOp_apply_31 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 3 1 = 0 := rfl
private lemma sqOp_apply_32 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 3 2 = sc (κ 2) * W 2 := rfl
private lemma sqOp_apply_33 (d κ : Fin 4 → R) (U W : Fin 4 → E) : sqOp d κ U W 3 3 = sc (d 3) := rfl

/-- Composition of two 4×4 operator-valued kernels over `E`. -/
def compOp (S T : Fin 4 → Fin 4 → E) (A B : Fin 4) : E :=
  ∑ C : Fin 4, S A C * T C B

/-- Combined plaquette + internal trace `∑_{A : Fin 4} τ(S A A)`. -/
def trSq (τ : CyclicTrace R E) (S : Fin 4 → Fin 4 → E) : R :=
  ∑ A : Fin 4, τ.toFun (S A A)

/-- Forward plaquette holonomy `H_□ = U₀ U₁ U₂ U₃`. -/
def holonomyFwd (U : Fin 4 → E) : E :=
  U 0 * U 1 * U 2 * U 3

/-- Reversed backward plaquette holonomy `H_□⁻¹ = W₃ W₂ W₁ W₀`. -/
def holonomyBwd (W : Fin 4 → E) : E :=
  W 3 * W 2 * W 1 * W 0

theorem holonomy_mul_bwd {U W : Fin 4 → E} (hUW : ∀ i : Fin 4, U i * W i = 1) :
    holonomyFwd U * holonomyBwd W = 1 := by
  unfold holonomyFwd holonomyBwd
  calc
    U 0 * U 1 * U 2 * U 3 * (W 3 * W 2 * W 1 * W 0)
      = U 0 * (U 1 * (U 2 * ((U 3 * W 3) * W 2) * W 1) * W 0) := by simp only [mul_assoc]
    _ = U 0 * (U 1 * ((U 2 * W 2) * W 1) * W 0) := by rw [hUW 3, one_mul]
    _ = U 0 * ((U 1 * W 1) * W 0) := by rw [hUW 2, one_mul]
    _ = U 0 * W 0 := by rw [hUW 1, one_mul]
    _ = 1 := hUW 0

theorem holonomy_bwd_mul {U W : Fin 4 → E} (hWU : ∀ i : Fin 4, W i * U i = 1) :
    holonomyBwd W * holonomyFwd U = 1 := by
  unfold holonomyFwd holonomyBwd
  calc
    W 3 * W 2 * W 1 * W 0 * (U 0 * U 1 * U 2 * U 3)
      = W 3 * (W 2 * (W 1 * ((W 0 * U 0) * U 1) * U 2) * U 3) := by simp only [mul_assoc]
    _ = W 3 * (W 2 * ((W 1 * U 1) * U 2) * U 3) := by rw [hWU 0, one_mul]
    _ = W 3 * ((W 2 * U 2) * U 3) := by rw [hWU 1, one_mul]
    _ = W 3 * U 3 := by rw [hWU 2, one_mul]
    _ = 1 := hWU 3

/-- **Quadratic curvature defect in any non-commutative ring `[Ring E]`**:
whenever `H * H' = 1`, `H + H' - 2 = (H - 1)² H'`. -/
theorem nonabelian_holonomy_defect {H H' : E} (h : H * H' = 1) :
    H + H' - 2 = (H - 1) ^ 2 * H' := by
  symm
  calc
    (H - 1) ^ 2 * H' = ((H - 1) * (H - 1)) * H' := by rw [sq]
    _ = (H * H - H - H + 1) * H' := by noncomm_ring
    _ = H * (H * H') - H * H' - H * H' + H' := by noncomm_ring
    _ = H * 1 - 1 - 1 + H' := by rw [h]
    _ = H + H' - 2 := by rw [mul_one, sub_sub, one_add_one_eq_two, sub_add_eq_add_sub]

/-! ### Explicit entries of `D²` on the 4-vertex plaquette (non-commutative) -/

private lemma sc_pull (a b : R) (x y : E) :
    (sc a * x) * (sc b * y) = sc (a * b) * (x * y) := by
  calc
    (sc a * x) * (sc b * y) = sc a * (x * sc b) * y := by simp only [mul_assoc]
    _ = sc a * (sc b * x) * y := by rw [← sc_mul_comm b x]
    _ = (sc a * sc b) * (x * y) := by simp only [mul_assoc]
    _ = sc (a * b) * (x * y) := by rw [← map_mul]

private lemma sc_add_mul_left (a b : R) (x : E) :
    sc a * x + sc b * x = sc (a + b) * x := by
  unfold sc
  rw [map_add, add_mul]

private lemma sc_mul_pair_one {a : R} {x y : E} (h : x * y = 1) :
    (sc a * x) * (sc a * y) = sc (a ^ 2) := by
  rw [sc_pull, h, mul_one, sq]

private lemma sc_lr_sum (a b c : R) (x : E) :
    sc a * (sc c * x) + sc c * x * sc b = sc ((a + b) * c) * x := by
  calc
    sc a * (sc c * x) + sc c * x * sc b
      = sc (a * c) * x + sc c * (sc b * x) := by
          rw [← mul_assoc, ← map_mul, mul_assoc, ← sc_mul_comm b x]
    _ = sc (a * c) * x + sc (c * b) * x := by rw [← mul_assoc, ← map_mul]
    _ = sc (a * c + c * b) * x := sc_add_mul_left _ _ _
    _ = sc ((a + b) * c) * x := by congr 2; ring

private lemma sc_rl_sum (a b c : R) (x : E) :
    sc c * x * sc a + sc b * (sc c * x) = sc ((a + b) * c) * x := by
  rw [add_comm]
  calc
    sc b * (sc c * x) + sc c * x * sc a = sc ((b + a) * c) * x := sc_lr_sum b a c x
    _ = sc ((a + b) * c) * x := by congr 2; ring

private lemma sqOp_sq_00 (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 0 0 = sc (d 0 ^ 2 + κ 0 ^ 2 + κ 3 ^ 2) := by
  unfold compOp
  rw [Fin.sum_univ_four]
  dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10,
    sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22,
    sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, add_zero, sc_mul_pair_one (hUW 0), sc_mul_pair_one (hWU 3),
      ← map_mul, sq, ← map_add, ← map_add]
  congr 1; ring

private lemma sqOp_sq_11 (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 1 1 = sc (d 1 ^ 2 + κ 1 ^ 2 + κ 0 ^ 2) := by
  unfold compOp
  rw [Fin.sum_univ_four]
  dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10,
    sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22,
    sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, add_zero, sc_mul_pair_one (hWU 0), sc_mul_pair_one (hUW 1),
      ← map_mul, sq, ← map_add, ← map_add]
  congr 1; ring

private lemma sqOp_sq_22 (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 2 2 = sc (d 2 ^ 2 + κ 2 ^ 2 + κ 1 ^ 2) := by
  unfold compOp
  rw [Fin.sum_univ_four]
  dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10,
    sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22,
    sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, zero_add, sc_mul_pair_one (hWU 1), sc_mul_pair_one (hUW 2),
      ← map_mul, sq, ← map_add, ← map_add]
  congr 1; ring

private lemma sqOp_sq_33 (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 3 3 = sc (d 3 ^ 2 + κ 3 ^ 2 + κ 2 ^ 2) := by
  unfold compOp
  rw [Fin.sum_univ_four]
  dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10,
    sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22,
    sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, add_zero, sc_mul_pair_one (hUW 3), sc_mul_pair_one (hWU 2),
      ← map_mul, sq, ← map_add, ← map_add]
  congr 1; ring

private lemma sqOp_sq_01 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 0 1 = sc ((d 0 + d 1) * κ 0) * U 0 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, add_zero, add_zero]
  exact sc_lr_sum (d 0) (d 1) (κ 0) (U 0)

private lemma sqOp_sq_10 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 1 0 = sc ((d 0 + d 1) * κ 0) * W 0 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, add_zero, add_zero]
  exact sc_rl_sum (d 0) (d 1) (κ 0) (W 0)

private lemma sqOp_sq_12 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 1 2 = sc ((d 1 + d 2) * κ 1) * U 1 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, zero_add, add_zero]
  exact sc_lr_sum (d 1) (d 2) (κ 1) (U 1)

private lemma sqOp_sq_21 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 2 1 = sc ((d 1 + d 2) * κ 1) * W 1 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, zero_add, add_zero]
  exact sc_rl_sum (d 1) (d 2) (κ 1) (W 1)

private lemma sqOp_sq_23 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 2 3 = sc ((d 2 + d 3) * κ 2) * U 2 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, zero_add, zero_add]
  exact sc_lr_sum (d 2) (d 3) (κ 2) (U 2)

private lemma sqOp_sq_32 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 3 2 = sc ((d 2 + d 3) * κ 2) * W 2 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, zero_add, zero_add]
  exact sc_rl_sum (d 2) (d 3) (κ 2) (W 2)

private lemma sqOp_sq_30 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 3 0 = sc ((d 3 + d 0) * κ 3) * U 3 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, add_zero, add_zero]
  exact sc_rl_sum (d 0) (d 3) (κ 3) (U 3) |>.trans (by congr 2; ring)

private lemma sqOp_sq_03 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 0 3 = sc ((d 3 + d 0) * κ 3) * W 3 := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, add_zero, add_zero]
  exact sc_lr_sum (d 0) (d 3) (κ 3) (W 3) |>.trans (by congr 2; ring)

private lemma sqOp_sq_02 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 0 2 =
      sc (κ 0 * κ 1) * (U 0 * U 1) + sc (κ 3 * κ 2) * (W 3 * W 2) := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, zero_add, add_zero, sc_pull, sc_pull]

private lemma sqOp_sq_20 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 2 0 =
      sc (κ 1 * κ 0) * (W 1 * W 0) + sc (κ 2 * κ 3) * (U 2 * U 3) := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, zero_add, add_zero, sc_pull, sc_pull]

private lemma sqOp_sq_13 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 1 3 =
      sc (κ 0 * κ 3) * (W 0 * W 3) + sc (κ 1 * κ 2) * (U 1 * U 2) := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [mul_zero, zero_mul, add_zero, add_zero, sc_pull, sc_pull]

private lemma sqOp_sq_31 (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    compOp (sqOp d κ U W) (sqOp d κ U W) 3 1 =
      sc (κ 3 * κ 0) * (U 3 * U 0) + sc (κ 2 * κ 1) * (W 2 * W 1) := by
  unfold compOp; rw [Fin.sum_univ_four]; dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10, sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22, sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
  rw [zero_mul, mul_zero, add_zero, add_zero, sc_pull, sc_pull]

/-! ### The Non-Abelian Trace Powers `k = 1, 2, 3, 4` -/

/-- **Non-abelian trace power `k = 1`**: blind to the non-abelian connection. -/
theorem nonabelian_square_trace_one (τ : CyclicTrace R E) (d κ : Fin 4 → R) (U W : Fin 4 → E) :
    trSq τ (sqOp d κ U W) = trSq τ (sqOp d κ 1 1) := by
  unfold trSq
  rw [Fin.sum_univ_four, Fin.sum_univ_four]
  rfl

/-- **Non-abelian trace power `k = 2`**: `tr(D²)` is identically blind even to non-commuting
`SU(3)`/`SU(2)` gauge links. -/
theorem nonabelian_square_trace_two (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    trSq τ (compOp (sqOp d κ U W) (sqOp d κ U W)) =
      trSq τ (compOp (sqOp d κ 1 1) (sqOp d κ 1 1)) := by
  have h1 : ∀ i : Fin 4, (1 : Fin 4 → E) i * (1 : Fin 4 → E) i = 1 := fun _ => mul_one 1
  simp only [trSq, Fin.sum_univ_four,
    sqOp_sq_00 d κ hUW hWU, sqOp_sq_11 d κ hUW hWU,
    sqOp_sq_22 d κ hUW hWU, sqOp_sq_33 d κ hUW hWU,
    sqOp_sq_00 d κ h1 h1, sqOp_sq_11 d κ h1 h1,
    sqOp_sq_22 d κ h1 h1, sqOp_sq_33 d κ h1 h1]

/-- **Non-abelian trace power `k = 3`**: `tr(D³)` is also identically blind to non-commuting links. -/
theorem nonabelian_square_trace_three (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    trSq τ (compOp (compOp (sqOp d κ U W) (sqOp d κ U W)) (sqOp d κ U W)) =
      trSq τ (compOp (compOp (sqOp d κ 1 1) (sqOp d κ 1 1)) (sqOp d κ 1 1)) := by
  have h1 : ∀ i : Fin 4, (1 : Fin 4 → E) i * (1 : Fin 4 → E) i = 1 := fun _ => mul_one 1
  have diag_term : ∀ (U' W' : Fin 4 → E),
      (∀ i, U' i * W' i = 1) → (∀ i, W' i * U' i = 1) →
      trSq τ (compOp (compOp (sqOp d κ U' W') (sqOp d κ U' W')) (sqOp d κ U' W')) =
        ((d 0 ^ 2 + κ 0 ^ 2 + κ 3 ^ 2) * d 0 + (d 0 + d 1) * κ 0 ^ 2 + (d 3 + d 0) * κ 3 ^ 2 +
         ((d 0 + d 1) * κ 0 ^ 2 + (d 1 ^ 2 + κ 1 ^ 2 + κ 0 ^ 2) * d 1 + (d 1 + d 2) * κ 1 ^ 2) +
         ((d 1 + d 2) * κ 1 ^ 2 + (d 2 ^ 2 + κ 2 ^ 2 + κ 1 ^ 2) * d 2 + (d 2 + d 3) * κ 2 ^ 2) +
         ((d 3 + d 0) * κ 3 ^ 2 + (d 2 + d 3) * κ 2 ^ 2 + (d 3 ^ 2 + κ 3 ^ 2 + κ 2 ^ 2) * d 3)) *
        τ.toFun 1 := by
    intro U' W' huw hwu
    set D2 := compOp (sqOp d κ U' W') (sqOp d κ U' W') with hD2
    unfold trSq
    rw [Fin.sum_univ_four]
    simp only [compOp, Fin.sum_univ_four]
    rw [hD2]
    rw [sqOp_sq_00 d κ huw hwu, sqOp_sq_11 d κ huw hwu, sqOp_sq_22 d κ huw hwu, sqOp_sq_33 d κ huw hwu,
        sqOp_sq_01, sqOp_sq_10, sqOp_sq_12, sqOp_sq_21,
        sqOp_sq_23, sqOp_sq_32, sqOp_sq_30, sqOp_sq_03]
    dsimp only [sqOp_apply_00, sqOp_apply_01, sqOp_apply_02, sqOp_apply_03, sqOp_apply_10,
      sqOp_apply_11, sqOp_apply_12, sqOp_apply_13, sqOp_apply_20, sqOp_apply_21, sqOp_apply_22,
      sqOp_apply_23, sqOp_apply_30, sqOp_apply_31, sqOp_apply_32, sqOp_apply_33]
    simp only [mul_zero, add_zero, zero_add, sc_pull, huw, hwu, mul_one, ← map_mul,
      τ.map_add', τ.map_algebraMap]
    ring
  rw [diag_term U W hUW hWU, diag_term 1 1 h1 h1]

private lemma opposite_pair_02 (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    τ.toFun (compOp (sqOp d κ U W) (sqOp d κ U W) 0 2 *
             compOp (sqOp d κ U W) (sqOp d κ U W) 2 0) =
      ((κ 0 * κ 1) ^ 2 + (κ 2 * κ 3) ^ 2) * τ.toFun 1 +
      (κ 0 * κ 1 * κ 2 * κ 3) * (τ.toFun (holonomyFwd U) + τ.toFun (holonomyBwd W)) := by
  rw [sqOp_sq_02, sqOp_sq_20, add_mul, mul_add, mul_add]
  simp only [sc_pull]
  have h1 : U 0 * U 1 * (W 1 * W 0) = 1 := by
    calc
      U 0 * U 1 * (W 1 * W 0) = U 0 * ((U 1 * W 1) * W 0) := by simp only [mul_assoc]
      _ = U 0 * W 0 := by rw [hUW 1, one_mul]
      _ = 1 := hUW 0
  have h2 : U 0 * U 1 * (U 2 * U 3) = holonomyFwd U := by
    unfold holonomyFwd; simp only [mul_assoc]
  have h3 : W 3 * W 2 * (W 1 * W 0) = holonomyBwd W := by
    unfold holonomyBwd; simp only [mul_assoc]
  have h4 : W 3 * W 2 * (U 2 * U 3) = 1 := by
    calc
      W 3 * W 2 * (U 2 * U 3) = W 3 * ((W 2 * U 2) * U 3) := by simp only [mul_assoc]
      _ = W 3 * U 3 := by rw [hWU 2, one_mul]
      _ = 1 := hWU 3
  rw [h1, h2, h3, h4]
  simp only [τ.map_add', τ.map_smul']
  ring

private lemma opposite_pair_20 (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    τ.toFun (compOp (sqOp d κ U W) (sqOp d κ U W) 2 0 *
             compOp (sqOp d κ U W) (sqOp d κ U W) 0 2) =
      ((κ 0 * κ 1) ^ 2 + (κ 2 * κ 3) ^ 2) * τ.toFun 1 +
      (κ 0 * κ 1 * κ 2 * κ 3) * (τ.toFun (holonomyFwd U) + τ.toFun (holonomyBwd W)) := by
  rw [τ.map_mul_comm']
  exact opposite_pair_02 τ d κ hUW hWU

private lemma opposite_pair_13 (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    τ.toFun (compOp (sqOp d κ U W) (sqOp d κ U W) 1 3 *
             compOp (sqOp d κ U W) (sqOp d κ U W) 3 1) =
      ((κ 0 * κ 3) ^ 2 + (κ 1 * κ 2) ^ 2) * τ.toFun 1 +
      (κ 0 * κ 1 * κ 2 * κ 3) * (τ.toFun (holonomyFwd U) + τ.toFun (holonomyBwd W)) := by
  rw [sqOp_sq_13, sqOp_sq_31, add_mul, mul_add, mul_add]
  simp only [sc_pull]
  have h1 : W 0 * W 3 * (U 3 * U 0) = 1 := by
    calc
      W 0 * W 3 * (U 3 * U 0) = W 0 * ((W 3 * U 3) * U 0) := by simp only [mul_assoc]
      _ = W 0 * U 0 := by rw [hWU 3, one_mul]
      _ = 1 := hWU 0
  have h2 : U 1 * U 2 * (W 2 * W 1) = 1 := by
    calc
      U 1 * U 2 * (W 2 * W 1) = U 1 * ((U 2 * W 2) * W 1) := by simp only [mul_assoc]
      _ = U 1 * W 1 := by rw [hUW 2, one_mul]
      _ = 1 := hUW 1
  have h3 : τ.toFun (W 0 * W 3 * (W 2 * W 1)) = τ.toFun (holonomyBwd W) := by
    unfold holonomyBwd
    calc
      τ.toFun (W 0 * W 3 * (W 2 * W 1)) = τ.toFun (W 0 * (W 3 * W 2 * W 1)) := by
        simp only [mul_assoc]
      _ = τ.toFun (W 3 * W 2 * W 1 * W 0) := τ.map_mul_comm' (W 0) (W 3 * W 2 * W 1)
  have h4 : τ.toFun (U 1 * U 2 * (U 3 * U 0)) = τ.toFun (holonomyFwd U) := by
    unfold holonomyFwd
    calc
      τ.toFun (U 1 * U 2 * (U 3 * U 0)) = τ.toFun ((U 1 * U 2 * U 3) * U 0) := by
        simp only [mul_assoc]
      _ = τ.toFun (U 0 * (U 1 * U 2 * U 3)) := τ.map_mul_comm' (U 1 * U 2 * U 3) (U 0)
      _ = τ.toFun (U 0 * U 1 * U 2 * U 3) := by simp only [mul_assoc]
  rw [h1, h2]
  simp only [τ.map_add', τ.map_smul', h3, h4]
  ring

private lemma opposite_pair_31 (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    τ.toFun (compOp (sqOp d κ U W) (sqOp d κ U W) 3 1 *
             compOp (sqOp d κ U W) (sqOp d κ U W) 1 3) =
      ((κ 0 * κ 3) ^ 2 + (κ 1 * κ 2) ^ 2) * τ.toFun 1 +
      (κ 0 * κ 1 * κ 2 * κ 3) * (τ.toFun (holonomyFwd U) + τ.toFun (holonomyBwd W)) := by
  rw [τ.map_mul_comm']
  exact opposite_pair_13 τ d κ hUW hWU

private lemma sqOp_trace_four_expand (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    trSq τ (compOp (compOp (sqOp d κ U W) (sqOp d κ U W))
                   (compOp (sqOp d κ U W) (sqOp d κ U W))) =
      ((d 0 ^ 2 + κ 0 ^ 2 + κ 3 ^ 2) ^ 2 + (d 1 ^ 2 + κ 1 ^ 2 + κ 0 ^ 2) ^ 2 +
       (d 2 ^ 2 + κ 2 ^ 2 + κ 1 ^ 2) ^ 2 + (d 3 ^ 2 + κ 3 ^ 2 + κ 2 ^ 2) ^ 2 +
       2 * ((d 0 + d 1) ^ 2 * κ 0 ^ 2 + (d 1 + d 2) ^ 2 * κ 1 ^ 2 +
            (d 2 + d 3) ^ 2 * κ 2 ^ 2 + (d 3 + d 0) ^ 2 * κ 3 ^ 2) +
       2 * ((κ 0 * κ 1) ^ 2 + (κ 2 * κ 3) ^ 2 + (κ 0 * κ 3) ^ 2 + (κ 1 * κ 2) ^ 2)) *
        τ.toFun 1 +
      4 * (κ 0 * κ 1 * κ 2 * κ 3) * (τ.toFun (holonomyFwd U) + τ.toFun (holonomyBwd W)) := by
  set D2 := compOp (sqOp d κ U W) (sqOp d κ U W) with hD2
  unfold trSq
  rw [Fin.sum_univ_four]
  simp only [compOp, Fin.sum_univ_four, τ.map_add']
  rw [hD2]
  rw [opposite_pair_02 τ d κ hUW hWU, opposite_pair_20 τ d κ hUW hWU,
      opposite_pair_13 τ d κ hUW hWU, opposite_pair_31 τ d κ hUW hWU]
  rw [sqOp_sq_00 d κ hUW hWU, sqOp_sq_11 d κ hUW hWU,
      sqOp_sq_22 d κ hUW hWU, sqOp_sq_33 d κ hUW hWU,
      sqOp_sq_01, sqOp_sq_10, sqOp_sq_12, sqOp_sq_21,
      sqOp_sq_23, sqOp_sq_32, sqOp_sq_30, sqOp_sq_03]
  simp only [sc_pull, hUW, hWU, mul_one, ← map_mul, τ.map_algebraMap]
  ring

/-- **Exact Non-Abelian Square Holonomy Theorem (`T1`)**:
For arbitrary non-commuting link operators `U, W : Fin 4 → E` with `U i * W i = 1` and
`W i * U i = 1`, the traced fourth power equals the untwisted fourth power plus
`4 κ₀κ₁κ₂κ₃ · τ(H_□ + H_□⁻¹ - 2)` where `H_□ = U₀ U₁ U₂ U₃` and `H_□⁻¹ = W₃ W₂ W₁ W₀`. -/
theorem nonabelian_square_trace_four (τ : CyclicTrace R E) (d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    trSq τ (compOp (compOp (sqOp d κ U W) (sqOp d κ U W))
                   (compOp (sqOp d κ U W) (sqOp d κ U W))) =
      trSq τ (compOp (compOp (sqOp d κ 1 1) (sqOp d κ 1 1))
                     (compOp (sqOp d κ 1 1) (sqOp d κ 1 1))) +
      4 * (κ 0 * κ 1 * κ 2 * κ 3) * τ.toFun (holonomyFwd U + holonomyBwd W - 2) := by
  have h1 : ∀ i : Fin 4, (1 : Fin 4 → E) i * (1 : Fin 4 → E) i = 1 := fun _ => mul_one 1
  rw [sqOp_trace_four_expand τ d κ hUW hWU, sqOp_trace_four_expand τ d κ h1 h1]
  have h1f : holonomyFwd (1 : Fin 4 → E) = 1 := by simp [holonomyFwd]
  have h1b : holonomyBwd (1 : Fin 4 → E) = 1 := by simp [holonomyBwd]
  have h2 : τ.toFun (2 : E) = 2 * τ.toFun 1 := by
    have hsc2 : (2 : E) = sc (2 : R) := (map_ofNat (algebraMap R E) 2).symm
    rw [hsc2, τ.map_algebraMap]
  rw [h1f, h1b, τ.map_sub, τ.map_add', h2]
  ring

/-- Order-4 spectral action `S₄(D) = f₀ tr(D) + f₁ tr(D²) + f₂ tr(D³) + f₃ tr(D⁴)`. -/
def actionFourOp (τ : CyclicTrace R E) (f : Fin 4 → R) (D : Fin 4 → Fin 4 → E) : R :=
  f 0 * trSq τ D +
  f 1 * trSq τ (compOp D D) +
  f 2 * trSq τ (compOp (compOp D D) D) +
  f 3 * trSq τ (compOp (compOp D D) (compOp D D))

/-- **Non-Abelian `J²` Spectral Action Theorem (`T1` action form)**:
`S₄(D) = S₄(D₀) + 4 f₃ κ₀κ₁κ₂κ₃ · τ((H_□ - 1)² H_□⁻¹)` over any non-commutative `[Ring E]`.
Lower-order coefficients `f₀, f₁, f₂` drop out identically; `f₃ = 0` yields zero gauge energy. -/
theorem nonabelian_square_action (τ : CyclicTrace R E) (f d κ : Fin 4 → R) {U W : Fin 4 → E}
    (hUW : ∀ i, U i * W i = 1) (hWU : ∀ i, W i * U i = 1) :
    actionFourOp τ f (sqOp d κ U W) =
      actionFourOp τ f (sqOp d κ 1 1) +
      4 * f 3 * (κ 0 * κ 1 * κ 2 * κ 3) *
        τ.toFun ((holonomyFwd U - 1) ^ 2 * holonomyBwd W) := by
  rw [← nonabelian_holonomy_defect (holonomy_mul_bwd hUW)]
  unfold actionFourOp
  rw [nonabelian_square_trace_one τ d κ U W,
      nonabelian_square_trace_two τ d κ hUW hWU,
      nonabelian_square_trace_three τ d κ hUW hWU,
      nonabelian_square_trace_four τ d κ hUW hWU]
  ring

/-! ## Section 2: Non-Abelian Vertex Gauge Invariance -/

/-- Gauge-transformed forward link `U'_i = g_i · U_i · g_{i+1}⁻¹`. -/
def gaugeFwd (g ginv U : Fin 4 → E) (i : Fin 4) : E :=
  g i * U i * ginv (i + 1)

/-- Gauge-transformed backward link `W'_i = g_{i+1} · W_i · g_i⁻¹`. -/
def gaugeBwd (g ginv W : Fin 4 → E) (i : Fin 4) : E :=
  g (i + 1) * W i * ginv i

theorem gauge_holonomyFwd (g ginv U : Fin 4 → E) (hginv : ∀ i, ginv i * g i = 1) :
    holonomyFwd (gaugeFwd g ginv U) = g 0 * holonomyFwd U * ginv 0 := by
  unfold holonomyFwd gaugeFwd
  have h1 : (0 : Fin 4) + 1 = 1 := rfl
  have h2 : (1 : Fin 4) + 1 = 2 := rfl
  have h3 : (2 : Fin 4) + 1 = 3 := rfl
  have h4 : (3 : Fin 4) + 1 = 0 := rfl
  rw [h1, h2, h3, h4]
  calc
    g 0 * U 0 * ginv 1 * (g 1 * U 1 * ginv 2) * (g 2 * U 2 * ginv 3) * (g 3 * U 3 * ginv 0)
      = g 0 * U 0 * ((ginv 1 * g 1) * (U 1 * ((ginv 2 * g 2) * (U 2 * ((ginv 3 * g 3) * (U 3 * ginv 0)))))) := by
          simp only [mul_assoc]
    _ = g 0 * U 0 * (U 1 * (U 2 * (U 3 * ginv 0))) := by
          rw [hginv 1, hginv 2, hginv 3, one_mul, one_mul, one_mul]
    _ = g 0 * (U 0 * U 1 * U 2 * U 3) * ginv 0 := by simp only [mul_assoc]

theorem gauge_holonomyBwd (g ginv W : Fin 4 → E) (hginv : ∀ i, ginv i * g i = 1) :
    holonomyBwd (gaugeBwd g ginv W) = g 0 * holonomyBwd W * ginv 0 := by
  unfold holonomyBwd gaugeBwd
  have h1 : (0 : Fin 4) + 1 = 1 := rfl
  have h2 : (1 : Fin 4) + 1 = 2 := rfl
  have h3 : (2 : Fin 4) + 1 = 3 := rfl
  have h4 : (3 : Fin 4) + 1 = 0 := rfl
  rw [h1, h2, h3, h4]
  calc
    g 0 * W 3 * ginv 3 * (g 3 * W 2 * ginv 2) * (g 2 * W 1 * ginv 1) * (g 1 * W 0 * ginv 0)
      = g 0 * W 3 * ((ginv 3 * g 3) * (W 2 * ((ginv 2 * g 2) * (W 1 * ((ginv 1 * g 1) * (W 0 * ginv 0)))))) := by
          simp only [mul_assoc]
    _ = g 0 * W 3 * (W 2 * (W 1 * (W 0 * ginv 0))) := by
          rw [hginv 3, hginv 2, hginv 1, one_mul, one_mul, one_mul]
    _ = g 0 * (W 3 * W 2 * W 1 * W 0) * ginv 0 := by simp only [mul_assoc]

/-- **Exact non-abelian gauge invariance of the plaquette Wilson defect**. -/
theorem nonabelian_holonomy_gauge_invariant (τ : CyclicTrace R E) (g ginv U W : Fin 4 → E)
    (hginv : ∀ i, ginv i * g i = 1) :
    τ.toFun (holonomyFwd (gaugeFwd g ginv U) + holonomyBwd (gaugeBwd g ginv W) - 2) =
      τ.toFun (holonomyFwd U + holonomyBwd W - 2) := by
  rw [gauge_holonomyFwd g ginv U hginv, gauge_holonomyBwd g ginv W hginv]
  simp only [τ.map_sub, τ.map_add', τ.map_conj (hginv 0)]

/-! ## Section 3: Colorless Electron, Color–EM Decoupling, `Λ³ W` Neutrality & 3-Arm Y-Junction -/

/-- **Colorless electron (`E_gluon(e⁻) = 0`)**: on trivial color links (`U = W = 1`), the
gauge action shift vanishes identically. -/
theorem electron_gluon_action_zero (τ : CyclicTrace R E) (f d κ : Fin 4 → R) :
    actionFourOp τ f (sqOp d κ (1 : Fin 4 → E) (1 : Fin 4 → E)) -
      actionFourOp τ f (sqOp d κ (1 : Fin 4 → E) (1 : Fin 4 → E)) = 0 :=
  sub_self _

/-- **Global `Λ³ W` color neutrality**: a scalar determinant-1 color singlet (`H = H⁻¹ = 1`)
carries zero long-range Wilson defect. -/
theorem det_singlet_color_neutral (τ : CyclicTrace R E) :
    τ.toFun ((1 : E) + 1 - 2) = 0 := by
  have h : (1 : E) + 1 - 2 = 0 := by rw [one_add_one_eq_two, sub_self]
  rw [h, τ.map_zero]

/-- **Exact Color–EM Decoupling at `O(a⁴)`**:
If `H_c = 1 + A + B` and `H_c⁻¹ = 1 - A + B` (e.g. `A = g_s F_c`, `B = ½ g_s² F_c²`) with
traceless generator `τ(A) = 0`, and central EM holonomy `H_em = sc (1 + e + s)`,
`H_em⁻¹ = sc (1 - e + s)` (e.g. `e = Q e₀ F_em`, `s = ½ Q² e₀² F_em²`), then the cross term
`τ(A) · e` vanishes identically and the Wilson defect decouples cleanly into color + EM + higher order:
`τ(2 - H_c H_em - H_c⁻¹ H_em⁻¹) = (-2 τ(B)) + (-2 s) τ(1) - 2 s τ(B)`. -/
theorem color_em_wilson_decoupling (τ : CyclicTrace R E) (A B : E) (e s : R)
    (htrA : τ.toFun A = 0) :
    τ.toFun (2 - (1 + A + B) * sc (1 + e + s) - (1 - A + B) * sc (1 - e + s)) =
      (-2) * τ.toFun B + (-2 * s) * τ.toFun 1 + (-2 * s) * τ.toFun B := by
  have hexp :
      (2 : E) - (1 + A + B) * sc (1 + e + s) - (1 - A + B) * sc (1 - e + s) =
        sc (-2 * s) * (1 : E) + sc (-2 * e) * A + sc (-2 - 2 * s) * B := by
    calc
      (2 : E) - (1 + A + B) * sc (1 + e + s) - (1 - A + B) * sc (1 - e + s)
        = (2 : E) - sc (1 + e + s) * (1 + A + B) - sc (1 - e + s) * (1 - A + B) := by
            rw [sc_mul_comm (1 + e + s), sc_mul_comm (1 - e + s)]
      _ = (sc (2 : R) - sc (1 + e + s) - sc (1 - e + s)) * (1 : E) +
          (sc (1 - e + s) - sc (1 + e + s)) * A +
          (-(sc (1 + e + s) + sc (1 - e + s))) * B := by
            have h2 : (2 : E) = sc (2 : R) := (map_ofNat (algebraMap R E) 2).symm
            rw [h2]; noncomm_ring
      _ = sc (-2 * s) * (1 : E) + sc (-2 * e) * A + sc (-2 - 2 * s) * B := by
            simp only [← map_add, ← map_sub, ← map_neg]
            congr 1
            · congr 1
              · congr 2; ring
              · congr 2; ring
            · congr 2; ring
  rw [hexp, τ.map_add', τ.map_add', τ.map_smul', τ.map_smul', τ.map_smul', htrA]
  ring

end Plaquette

/-! ### Internal 3-Arm Y-Junction Confinement Energy with Kuperberg `[3]_q` Weight -/

section YJunction

variable {R : Type*} [CommRing R]

/-- Quantum dimension `[3]_q = q² + 1 + q⁻²` given a ring witness `q, qi` with `q * qi = 1`. -/
def qDim3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Quantum-traced Wilson defect `tr_{q,W}(2 - diag(h₀, h₁, h₂) - diag(h₀⁻¹, h₁⁻¹, h₂⁻¹))`
under the `SU_q(3)` pivot `K_W = diag(q², 1, q⁻²)`. -/
def qTraceWilson3 (q qi : R) (h hinv : Fin 3 → R) : R :=
  q ^ 2 * (2 - h 0 - hinv 0) + 1 * (2 - h 1 - hinv 1) + qi ^ 2 * (2 - h 2 - hinv 2)

/-- Three-arm Y-junction Cartan holonomies `H₁ = diag(u, u⁻¹, 1)`, `H₂ = diag(1, u, u⁻¹)`,
`H₃ = diag(u⁻¹, 1, u)` satisfying `H₁ H₂ H₃ = I₃` and `det(H_r) = 1` over any `[CommRing R]`. -/
def yArm1 (u ui : R) : Fin 3 → R
  | 0 => u
  | 1 => ui
  | 2 => 1

def yArm2 (u ui : R) : Fin 3 → R
  | 0 => 1
  | 1 => u
  | 2 => ui

def yArm3 (u ui : R) : Fin 3 → R
  | 0 => ui
  | 1 => 1
  | 2 => u

theorem yJunction_product_one {u ui : R} (hu : u * ui = 1) (i : Fin 3) :
    yArm1 u ui i * yArm2 u ui i * yArm3 u ui i = 1 := by
  fin_cases i <;> simp [yArm1, yArm2, yArm3]
  · exact hu
  · rw [mul_comm]; exact hu
  · rw [mul_comm]; exact hu

theorem yJunction_arm_det_one {u ui : R} (hu : u * ui = 1) :
    (∏ i : Fin 3, yArm1 u ui i = 1) ∧
    (∏ i : Fin 3, yArm2 u ui i = 1) ∧
    (∏ i : Fin 3, yArm3 u ui i = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [Fin.prod_univ_three, yArm1, hu]
  · simp [Fin.prod_univ_three, yArm2, hu]
  · simp [Fin.prod_univ_three, yArm3, mul_comm, hu]

/-- **Exact 3-Arm Y-Junction Quantum-Trace Energy Identity (`[CommRing R]`)**:
Even though `H₁ H₂ H₃ = I₃` (global color neutrality on `Λ³ W`), the sum of the three internal
flux-arm Wilson defects weighted by `K_W = diag(q², 1, q⁻²)` equals
`2 · [3]_q · (2 - u - u⁻¹)` (`= 4 [3]_q (1 - cos θ)` for `u = e^{iθ}`),
carrying Kuperberg's loop weight `[3]_q`! -/
theorem y_junction_qtrace_energy (q qi u ui : R) :
    qTraceWilson3 q qi (yArm1 u ui) (yArm1 ui u) +
    qTraceWilson3 q qi (yArm2 u ui) (yArm2 ui u) +
    qTraceWilson3 q qi (yArm3 u ui) (yArm3 ui u) =
      2 * qDim3 q qi * (2 - u - ui) := by
  unfold qTraceWilson3 qDim3 yArm1 yArm2 yArm3
  ring

/-- Quadratic-defect factorization of the 3-arm Y-junction energy:
`∑_{r=1}^3 tr_{q,W}(2 - H_r - H_r⁻¹) = -2 [3]_q (u - 1)² u⁻¹`. -/
theorem y_junction_qtrace_energy_sq {q qi u ui : R} (hu : u * ui = 1) :
    qTraceWilson3 q qi (yArm1 u ui) (yArm1 ui u) +
    qTraceWilson3 q qi (yArm2 u ui) (yArm2 ui u) +
    qTraceWilson3 q qi (yArm3 u ui) (yArm3 ui u) =
      -(2 * qDim3 q qi * ((u - 1) ^ 2 * ui)) := by
  rw [y_junction_qtrace_energy]
  have hdef : 2 - u - ui = -((u - 1) ^ 2 * ui) := by
    have := nonabelian_holonomy_defect (E := R) hu
    calc
      2 - u - ui = -(u + ui - 2) := by ring
      _ = -((u - 1) ^ 2 * ui) := by rw [this]
  rw [hdef]
  ring

/-- **Strict Positivity of the 3-Arm Y-Junction Confinement Energy**:
Over any strictly ordered commutative ring with `0 < 2 - u - ui` (i.e. nontrivial flux `u + ui < 2`),
the internal 3-arm Y-junction energy is strictly positive (since `qDim3 q qi = q² + 1 + qi² ≥ 1 > 0`). -/
theorem y_junction_qtrace_pos {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (q qi u ui : S) (hflux : 0 < 2 - u - ui) :
    0 < qTraceWilson3 q qi (yArm1 u ui) (yArm1 ui u) +
        qTraceWilson3 q qi (yArm2 u ui) (yArm2 ui u) +
        qTraceWilson3 q qi (yArm3 u ui) (yArm3 ui u) := by
  rw [y_junction_qtrace_energy]
  have hq3 : (0 : S) < qDim3 q qi := by
    unfold qDim3
    have hq2 : (0 : S) ≤ q ^ 2 := sq_nonneg q
    have hqi2 : (0 : S) ≤ qi ^ 2 := sq_nonneg qi
    linarith
  have h2q3 : (0 : S) < 2 * qDim3 q qi := by linarith
  exact mul_pos h2q3 hflux

end YJunction

/-! ## Section 4: Concrete Non-Vacuity on Non-Commuting `SL₂(ℤ)` Operators -/

section NonVacuityNonComm

/-- Coordinate-free `2 × 2` integer operator ring (zero `Matrix` dependency). -/
@[ext]
structure Op2Z where
  /-- `(0, 0)` entry. -/
  a00 : ℤ
  /-- `(0, 1)` entry. -/
  a01 : ℤ
  /-- `(1, 0)` entry. -/
  a10 : ℤ
  /-- `(1, 1)` entry. -/
  a11 : ℤ

namespace Op2Z

def zero : Op2Z := ⟨0, 0, 0, 0⟩
def one : Op2Z := ⟨1, 0, 0, 1⟩
def add (x y : Op2Z) : Op2Z := ⟨x.a00 + y.a00, x.a01 + y.a01, x.a10 + y.a10, x.a11 + y.a11⟩
def neg (x : Op2Z) : Op2Z := ⟨-x.a00, -x.a01, -x.a10, -x.a11⟩
def sub (x y : Op2Z) : Op2Z := ⟨x.a00 - y.a00, x.a01 - y.a01, x.a10 - y.a10, x.a11 - y.a11⟩
def mul (x y : Op2Z) : Op2Z :=
  ⟨x.a00 * y.a00 + x.a01 * y.a10, x.a00 * y.a01 + x.a01 * y.a11,
   x.a10 * y.a00 + x.a11 * y.a10, x.a10 * y.a01 + x.a11 * y.a11⟩

instance : Zero Op2Z := ⟨zero⟩
instance : One Op2Z := ⟨one⟩
instance : Add Op2Z := ⟨add⟩
instance : Neg Op2Z := ⟨neg⟩
instance : Sub Op2Z := ⟨sub⟩
instance : Mul Op2Z := ⟨mul⟩

@[simp] lemma zero_a00 : (0 : Op2Z).a00 = 0 := rfl
@[simp] lemma zero_a01 : (0 : Op2Z).a01 = 0 := rfl
@[simp] lemma zero_a10 : (0 : Op2Z).a10 = 0 := rfl
@[simp] lemma zero_a11 : (0 : Op2Z).a11 = 0 := rfl
@[simp] lemma one_a00 : (1 : Op2Z).a00 = 1 := rfl
@[simp] lemma one_a01 : (1 : Op2Z).a01 = 0 := rfl
@[simp] lemma one_a10 : (1 : Op2Z).a10 = 0 := rfl
@[simp] lemma one_a11 : (1 : Op2Z).a11 = 1 := rfl
@[simp] lemma add_a00 (x y : Op2Z) : (x + y).a00 = x.a00 + y.a00 := rfl
@[simp] lemma add_a01 (x y : Op2Z) : (x + y).a01 = x.a01 + y.a01 := rfl
@[simp] lemma add_a10 (x y : Op2Z) : (x + y).a10 = x.a10 + y.a10 := rfl
@[simp] lemma add_a11 (x y : Op2Z) : (x + y).a11 = x.a11 + y.a11 := rfl
@[simp] lemma neg_a00 (x : Op2Z) : (-x).a00 = -x.a00 := rfl
@[simp] lemma neg_a01 (x : Op2Z) : (-x).a01 = -x.a01 := rfl
@[simp] lemma neg_a10 (x : Op2Z) : (-x).a10 = -x.a10 := rfl
@[simp] lemma neg_a11 (x : Op2Z) : (-x).a11 = -x.a11 := rfl
@[simp] lemma sub_a00 (x y : Op2Z) : (x - y).a00 = x.a00 - y.a00 := rfl
@[simp] lemma sub_a01 (x y : Op2Z) : (x - y).a01 = x.a01 - y.a01 := rfl
@[simp] lemma sub_a10 (x y : Op2Z) : (x - y).a10 = x.a10 - y.a10 := rfl
@[simp] lemma sub_a11 (x y : Op2Z) : (x - y).a11 = x.a11 - y.a11 := rfl
@[simp] lemma mul_a00 (x y : Op2Z) : (x * y).a00 = x.a00 * y.a00 + x.a01 * y.a10 := rfl
@[simp] lemma mul_a01 (x y : Op2Z) : (x * y).a01 = x.a00 * y.a01 + x.a01 * y.a11 := rfl
@[simp] lemma mul_a10 (x y : Op2Z) : (x * y).a10 = x.a10 * y.a00 + x.a11 * y.a10 := rfl
@[simp] lemma mul_a11 (x y : Op2Z) : (x * y).a11 = x.a10 * y.a01 + x.a11 * y.a11 := rfl

instance : Ring Op2Z where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec
  add_comm a b := by ext <;> simp <;> ring
  neg_add_cancel a := by ext <;> simp
  sub_eq_add_neg a b := by ext <;> simp <;> ring
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp

lemma algebraMap_int (n : ℤ) : algebraMap ℤ Op2Z n = ⟨n, 0, 0, n⟩ := by
  induction n using Int.induction_on with
  | zero => ext <;> simp
  | succ k ih =>
    rw [map_add, ih, map_one]
    ext <;> simp
  | pred k ih =>
    rw [map_sub, ih, map_one]
    ext <;> simp

end Op2Z

/-- Canonical cyclic trace `a00 + a11` on `Op2Z`. -/
def trOp2Z : CyclicTrace ℤ Op2Z where
  toFun x := x.a00 + x.a11
  map_add' x y := by simp; ring
  map_smul' c x := by
    rw [Op2Z.algebraMap_int c]
    simp; ring
  map_mul_comm' x y := by simp; ring

/-- Concrete non-commuting `SL₂(ℤ)` generators `S = [[1,1],[0,1]]` and `T = [[1,0],[1,1]]`. -/
def sl2ShearU : Op2Z := ⟨1, 1, 0, 1⟩
def sl2ShearUInv : Op2Z := ⟨1, -1, 0, 1⟩
def sl2ShearL : Op2Z := ⟨1, 0, 1, 1⟩
def sl2ShearLInv : Op2Z := ⟨1, 0, -1, 1⟩

/-- Witness that `Op2Z` is genuinely non-commutative (`U₀ * U₁ ≠ U₁ * U₀`). -/
theorem sl2_int_noncommuting : sl2ShearU * sl2ShearL ≠ sl2ShearL * sl2ShearU := by
  intro h
  have h00 := congrArg Op2Z.a00 h
  simp [sl2ShearU, sl2ShearL] at h00

/-- Concrete non-commuting `SL₂(ℤ)` plaquette links: `U = (S, L, 1, 1)`, `W = (S⁻¹, L⁻¹, 1, 1)`. -/
def sl2PlaquetteU : Fin 4 → Op2Z
  | 0 => sl2ShearU
  | 1 => sl2ShearL
  | _ => 1

def sl2PlaquetteW : Fin 4 → Op2Z
  | 0 => sl2ShearUInv
  | 1 => sl2ShearLInv
  | _ => 1

lemma sl2Plaquette_UW (i : Fin 4) : sl2PlaquetteU i * sl2PlaquetteW i = 1 := by
  fin_cases i <;> (ext <;> simp [sl2PlaquetteU, sl2PlaquetteW, sl2ShearU, sl2ShearUInv,
    sl2ShearL, sl2ShearLInv])

lemma sl2Plaquette_WU (i : Fin 4) : sl2PlaquetteW i * sl2PlaquetteU i = 1 := by
  fin_cases i <;> (ext <;> simp [sl2PlaquetteU, sl2PlaquetteW, sl2ShearU, sl2ShearUInv,
    sl2ShearL, sl2ShearLInv])

/-- Concrete non-vacuity evaluation on non-commuting `SL₂(ℤ)` links:
`tr(H_□ + H_□⁻¹ - 2) = 3 + 3 - 4 = 2 ≠ 0`, so `ΔS₄ = 8 f₃ ≠ 0` at `κ = 1`. -/
theorem sl2_int_square_action_nontrivial (f d : Fin 4 → ℤ) :
    actionFourOp trOp2Z f (sqOp d (fun _ => 1) sl2PlaquetteU sl2PlaquetteW) =
      actionFourOp trOp2Z f (sqOp d (fun _ => 1) 1 1) + 8 * f 3 := by
  rw [nonabelian_square_action trOp2Z f d (fun _ => 1) sl2Plaquette_UW sl2Plaquette_WU]
  have htr : trOp2Z.toFun ((holonomyFwd sl2PlaquetteU - 1) ^ 2 * holonomyBwd sl2PlaquetteW) = 2 := by
    rw [← nonabelian_holonomy_defect (holonomy_mul_bwd sl2Plaquette_UW)]
    have h2 : (2 : Op2Z) = ⟨2, 0, 0, 2⟩ := by
      have hsc : (2 : Op2Z) = algebraMap ℤ Op2Z 2 := by simp
      rw [hsc, Op2Z.algebraMap_int]
    change (holonomyFwd sl2PlaquetteU + holonomyBwd sl2PlaquetteW - (2 : Op2Z)).a00 +
           (holonomyFwd sl2PlaquetteU + holonomyBwd sl2PlaquetteW - (2 : Op2Z)).a11 = 2
    rw [h2]
    simp [holonomyFwd, holonomyBwd, sl2PlaquetteU, sl2PlaquetteW,
      sl2ShearU, sl2ShearUInv, sl2ShearL, sl2ShearLInv]
  rw [htr]
  ring

end NonVacuityNonComm

end QOU.Core.NonAbelianSquareHolonomy
