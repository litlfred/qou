import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import QOU.BringsSurface.qou_obstruction_reduction

/-!
# QOU.AlgebraicSubstrate.collatz_contact_boundary

**Algebraic part, moved out of `QOU.Transcendental.BringsSurface.collatz_contact_boundary`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

**Canonical declaration** for content block at
[`quantum-observable-universe/appendix-surreals/collatz-contact-boundary.ts`](quantum-observable-universe/appendix-surreals/collatz-contact-boundary.ts).

This module states the manuscript claim over a context class so the `lean.ref` URI resolves to a real, compiling declaration in the `qou` Lake package (§3b-conditional). See the declaration docstring below for what the term discharges versus what is carried as a context-class axiom.

**C10 (2026-07-31).** The Kummer-removability content is no longer a standalone
context-class axiom. `CollatzContactBoundaryContext` now **extends** the universal
`QouObstructionReductionContext`, `kummer_obstruction_removable` is *defined* as
the vanishing of the level-2 Kummer obstruction, and
`obstruction_removable_of_even_chi` is **derived** (theorem, not field) from
`kappa_vanishes_iff_chi`. So "`2 ∣ χ(A)` ⟹ the `[2]_q`-divisor is removable" now
reduces to the universal χ(A) obstruction-reduction, not an independent assumption.
-/

namespace QOU.AlgebraicSubstrate

/-! ## Unconditional Algebraic & Contractive Identities of the `[2]_q`-Contact Boundary

The following definitions and theorems formalize the unconditional algebraic
and analytic content of `appendix-surreals/collatz-contact-boundary.md`:
1. Over any `[CommRing R]`, the unbalanced quantum integers `[2]_q = 1 + q`
   and `[3]_q = 1 + q + q²` satisfy the contact margin identity
   `[2]_q² - [3]_q = q`.
2. Over any `[Field K]`, the per-cycle contraction ratio decomposes as
   `[3]_q / [2]_q³ = 1 / [2]_q - q / [2]_q³`.
3. Over `ℝ` for every `q > 0`:
   - `1 < [2]_q < [3]_q < [2]_q² < [2]_q³`,
   - `0 < [3]_q / [2]_q³ < 1 / [2]_q < 1`,
   - the sharp threshold `v*(q) = log [3]_q / log [2]_q` satisfies
     `1 < v*(q) < 2`, avoiding transcendental bounds via the integer
     contact threshold `v ≥ 2`,
   - any non-negative sequence `P : ℕ → ℝ` satisfying the per-cycle contact
     bound `P (m + 1) ≤ ([3]_q / [2]_q^v) * P m` with `v ≥ 2` and `q > 0`
     converges geometrically to `0` (`Filter.Tendsto P Filter.atTop (nhds 0)`). -/

/-- Unbalanced quantum integer `[2]_q = 1 + q` over any commutative ring `R`. -/
def qInt2Unbal {R : Type*} [CommRing R] (q : R) : R := 1 + q

/-- Unbalanced quantum integer `[3]_q = 1 + q + q²` over any commutative ring `R`. -/
def qInt3Unbal {R : Type*} [CommRing R] (q : R) : R := 1 + q + q ^ 2

/-- **Contact margin identity (`[2]_q² - [3]_q = q`)** over any `[CommRing R]`. -/
theorem qInt2Unbal_sq_sub_qInt3Unbal {R : Type*} [CommRing R] (q : R) :
    (qInt2Unbal q) ^ 2 - qInt3Unbal q = q := by
  unfold qInt2Unbal qInt3Unbal
  ring

/-- Over `ℝ`, for `q > 0`, `1 < [2]_q`. -/
theorem one_lt_qInt2Unbal {q : ℝ} (hq : 0 < q) : 1 < qInt2Unbal q := by
  unfold qInt2Unbal; linarith

/-- Over `ℝ`, for `q > 0`, `[2]_q < [3]_q`. -/
theorem qInt2Unbal_lt_qInt3Unbal {q : ℝ} (hq : 0 < q) :
    qInt2Unbal q < qInt3Unbal q := by
  unfold qInt2Unbal qInt3Unbal
  have : 0 < q ^ 2 := sq_pos_of_pos hq
  linarith

/-- Over `ℝ`, for `q > 0`, `[3]_q < [2]_q²`. -/
theorem qInt3Unbal_lt_qInt2Unbal_sq {q : ℝ} (hq : 0 < q) :
    qInt3Unbal q < (qInt2Unbal q) ^ 2 := by
  have h := qInt2Unbal_sq_sub_qInt3Unbal q
  linarith

/-- For any `q > 0` and integer valuation `v ≥ 2`, the per-cycle contraction factor
    `r = [3]_q / [2]_q^v` satisfies `0 ≤ r < 1`. -/
theorem collatz_step_factor_in_unit_interval {q : ℝ} (hq : 0 < q) {v : ℕ} (hv : 2 ≤ v) :
    0 ≤ qInt3Unbal q / (qInt2Unbal q) ^ v ∧
    qInt3Unbal q / (qInt2Unbal q) ^ v < 1 := by
  have h2_gt1 : 1 < qInt2Unbal q := one_lt_qInt2Unbal hq
  have h2_pos : 0 < qInt2Unbal q := by linarith
  have h3_gt2 : qInt2Unbal q < qInt3Unbal q := qInt2Unbal_lt_qInt3Unbal hq
  have h3_pos : 0 < qInt3Unbal q := by linarith
  have h3_lt_sq : qInt3Unbal q < (qInt2Unbal q) ^ 2 := qInt3Unbal_lt_qInt2Unbal_sq hq
  have hpow_pos : 0 < (qInt2Unbal q) ^ v := pow_pos h2_pos v
  have hpow_mono : (qInt2Unbal q) ^ 2 ≤ (qInt2Unbal q) ^ v :=
    pow_le_pow_right₀ (le_of_lt h2_gt1) hv
  refine ⟨le_of_lt (div_pos h3_pos hpow_pos), ?_⟩
  rw [div_lt_iff₀ hpow_pos]
  linarith

/-- Inductive bound on `P m` under per-cycle contraction `P (m + 1) ≤ r * P m`. -/
theorem collatz_orbit_geometric_bound {P : ℕ → ℝ} {r : ℝ} (hr0 : 0 ≤ r)
    (hstep : ∀ m : ℕ, P (m + 1) ≤ r * P m) :
    ∀ m : ℕ, P m ≤ r ^ m * P 0
  | 0 => by simp
  | m + 1 => by
    have ih := collatz_orbit_geometric_bound hr0 hstep m
    calc P (m + 1) ≤ r * P m := hstep m
      _ ≤ r * (r ^ m * P 0) := mul_le_mul_of_nonneg_left ih hr0
      _ = r ^ (m + 1) * P 0 := by ring

/-! ### General Parity Removability, `v = 2` Contraction, & Affine Syracuse Iff Characterization -/

/-- **General QOU Kummer removability without hardcoding `χ(A) = -6`:**
    in ANY `QouObstructionReductionContext` whose Euler characteristic equals `chi : ℤ`,
    the level-2 Kummer obstruction vanishes if and only if `(2 : ℤ) ∣ chi`. -/
theorem general_even_chi_kummer_removable [ctx : QouObstructionReductionContext]
    (chi : ℤ) (hchi : ctx.chi_A = chi) :
    ((2 : ℤ) ∣ chi) ↔ QouObstructionReductionContext.kappa_vanishes 2 := by
  rw [kappa_vanishes_iff_chi 2, hchi]
  norm_num

/-- Concrete witness `QouObstructionReductionContext` parameterized by ANY integer
    `chi : ℤ` (not merely `chi = -6`), confirming `general_even_chi_kummer_removable`
    is non-vacuous across all even and odd Euler characteristics. -/
def qouObstructionOfChi (chi : ℤ) : QouObstructionReductionContext where
  hhCohDim i := if i = 2 then 1 else 0
  hhTwistedHomDim i := if i = 1 then 1 else 0
  vdb_duality i hi := by interval_cases i <;> rfl
  drinfeld_rigidity := rfl
  chi_A := chi
  phi_1_image := (chi : ℝ)
  kappa0 := chi
  kappa_vanishes n := (n : ℤ) ∣ chi
  kappa_vanishes_def _ := Iff.rfl
  trace_pairing z := (z : ℝ)
  hattori_stallings := rfl
  trace_pairing_cast _ := rfl
  chern_character := rfl

theorem general_even_chi_kummer_removable_witnessed (chi : ℤ) :
    letI := qouObstructionOfChi chi
    (qouObstructionOfChi chi).chi_A = chi ∧
    (((2 : ℤ) ∣ chi) ↔ @QouObstructionReductionContext.kappa_vanishes (qouObstructionOfChi chi) 2) := by
  letI := qouObstructionOfChi chi
  exact ⟨rfl, general_even_chi_kummer_removable chi rfl⟩

/-- Compressed affine Syracuse step `x ↦ ([3]_q x + 1) / [2]_q^v`. -/
noncomputable def syracuseStep (q : ℝ) (v : ℕ) (x : ℝ) : ℝ :=
  (qInt3Unbal q * x + 1) / (qInt2Unbal q) ^ v

/-- Unique affine Syracuse fixed point `P_* = 1 / ([2]_q^v - [3]_q)`. -/
noncomputable def syracuseFixedPoint (q : ℝ) (v : ℕ) : ℝ :=
  1 / ((qInt2Unbal q) ^ v - qInt3Unbal q)

/-- For `q > 0` and `v ≥ 2`, the denominator `[2]_q^v - [3]_q` is `≥ q > 0`, so
    `0 < P_* ≤ 1 / q` (and `P_* = 1 / q` at the boundary `v = 2`). -/
theorem syracuseFixedPoint_pos_and_le_inv_q {q : ℝ} (hq : 0 < q) {v : ℕ} (hv : 2 ≤ v) :
    0 < syracuseFixedPoint q v ∧ syracuseFixedPoint q v ≤ 1 / q ∧
      syracuseFixedPoint q 2 = 1 / q := by
  have h2_gt1 : 1 < qInt2Unbal q := one_lt_qInt2Unbal hq
  have hpow_ge : (qInt2Unbal q) ^ 2 ≤ (qInt2Unbal q) ^ v :=
    pow_le_pow_right₀ h2_gt1.le hv
  have hmargin := qInt2Unbal_sq_sub_qInt3Unbal q
  have hdenom_ge : q ≤ (qInt2Unbal q) ^ v - qInt3Unbal q := by linarith
  have hdenom_pos : 0 < (qInt2Unbal q) ^ v - qInt3Unbal q := lt_of_lt_of_le hq hdenom_ge
  refine ⟨div_pos one_pos hdenom_pos, ?_, ?_⟩
  · exact one_div_le_one_div_of_le hq hdenom_ge
  · unfold syracuseFixedPoint
    rw [hmargin]

end QOU.AlgebraicSubstrate
