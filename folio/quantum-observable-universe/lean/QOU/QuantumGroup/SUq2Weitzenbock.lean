/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesFields
import CompactQuantumMetrics.OqSU2HaarBiinvariant

/-!
# The Weitzenböck identity on quantum `SU(2)` (bean qou-vr0o)

`R` is a commutative ring and `q` a unit. On `O_q(SU(2))` the left-invariant fields `X₊ = raise`
and `X₋ = lower` shift the weight grading `F n` by `±2`, and they do not commute:
`q⁻² X₊X₋ - X₋X₊ = cw(n)` on `F n` (`PodlesFields.commutation`). The Reeb direction is the weight
grading itself. A spinor of total charge `m` is a pair `(x, y)` with `x ∈ F (m+1)` and
`y ∈ F (m-1)`, and the Dirac operator with horizontal weight `u` and Reeb readouts `φ`, `ψ` is
`D(x, y) = (φ x + u X₊ y, u X₋ x + ψ y)`. The Podleś case is `m = 0`, `φ = ψ = 0`, `u = 1`.

* `diracR_sq`: `D²` is diagonal except for the term `u (φ + ψ) (X₊ y, X₋ x)`, which is of first
  order. It comes from the Reeb term not commuting with the Clifford action of `X₊`, `X₋`.
* `mixing_zero_iff`: on every charge sector this term vanishes exactly when `u (φ + ψ) = 0`.
  The witness is `y = β z` with `z` of weight `m` and counit `1`. So a Weitzenböck identity
  `D² = Laplacian + (order zero)` holds only after the spin shift `ψ = -φ`.
* `casimir_raise`, `casimir_lower`: `Ω_n = q^n X₋X₊ + b n` on `F n` commutes with both fields when
  `b (n + 2) = b n + q^(n+2) cw(n + 2)` (`IsCasimirCoeff`). Such `b` exist (`exists_casimirCoeff`).
  This Laplacian is defined from the fields alone, with no reference to `D`.
* `weitzenbock`: with `ψ = -φ`, on the sector of charge `m`,
  `D² = u² q^(1-m) Ω + (φ² - u² q^(1-m) b (m-1))`.
  The curvature term is a **scalar** on each sector, the same on both chiralities.

Over a ring, with no division. No measured value appears.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.QuantumGroup.SUq2Weitzenbock

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule
open QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesFields

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ### The Dirac operator and its square -/

/-- The Dirac operator with horizontal weight `u` and Reeb readouts `φ`, `ψ`. -/
noncomputable def diracR (u φ ψ : R) (p : Spinor q) : Spinor q :=
  (φ • p.1 + u • raise q p.2, u • lower q p.1 + ψ • p.2)

/-- **The square of the Dirac operator.** -/
theorem diracR_sq (u φ ψ : R) (x y : OqSU2 R q) :
    diracR q u φ ψ (diracR q u φ ψ (x, y)) =
      (φ ^ 2 • x + u ^ 2 • raise q (lower q x) + (u * (φ + ψ)) • raise q y,
        (u * (φ + ψ)) • lower q x + u ^ 2 • lower q (raise q y) + ψ ^ 2 • y) := by
  simp only [diracR, map_add, map_smul]
  refine Prod.ext ?_ ?_ <;> module

/-! ### The mixing term vanishes only after the spin shift -/

theorem pow_mem_F {n : ℤ} {x : OqSU2 R q} (hx : x ∈ F q n) (k : ℕ) : x ^ k ∈ F q (k * n) := by
  induction k with
  | zero => simpa [mono, wordWt] using mono_mem (R := R) q []
  | succ k ih => rw [pow_succ]; exact F_mul q ih hx (by push_cast; ring)

/-- Every weight has an element of counit `1`: `α ^ k` or `δ ^ k`. -/
theorem exists_counit_one (m : ℤ) : ∃ z ∈ F q m, counit q z = 1 := by
  rcases Int.eq_nat_or_neg m with ⟨k, rfl | rfl⟩
  · exact ⟨α q ^ k, by simpa using pow_mem_F q (alpha_mem (R := R) q) k, by simp⟩
  · exact ⟨δ q ^ k, by simpa using pow_mem_F q (delta_mem (R := R) q) k, by simp⟩

theorem counit_raise_beta {m : ℤ} {z : OqSU2 R q} (hz : z ∈ F q m) :
    counit q (raise q (β q * z)) = ((q⁻¹ ^ m : Rˣ) : R) * counit q z := by
  rw [raise_mul q _ hz, map_add, map_smul, map_mul, map_mul, PodlesSpinorDirac.field_beta]
  simp

/-- **The mixing term vanishes only after the spin shift.** On the sector of charge `m`,
`c X₊ y = 0` for every `y ∈ F (m - 1)` exactly when `c = 0`. -/
theorem mixing_zero_iff (m : ℤ) (c : R) : (∀ y ∈ F q (m - 1), c • raise q y = 0) ↔ c = 0 := by
  constructor
  · intro h
    obtain ⟨z, hz, hz1⟩ := exists_counit_one q m
    have hy : β q * z ∈ F q (m - 1) := F_mul q (beta_mem (R := R) q) hz (by ring)
    have h0 := congrArg (counit q) (h _ hy)
    rw [map_smul, counit_raise_beta q hz, hz1, map_zero, smul_eq_mul, mul_one] at h0
    have hu : ((q⁻¹ ^ m : Rˣ) : R) * ((q ^ m : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, inv_zpow', ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one]
    calc c = c * (((q⁻¹ ^ m : Rˣ) : R) * ((q ^ m : Rˣ) : R)) := by rw [hu, mul_one]
      _ = 0 := by rw [← mul_assoc, h0, zero_mul]
  · rintro rfl y _
    simp

/-- `D²` has no term mixing the two chiralities on a sector exactly when `u (φ + ψ) = 0`. -/
theorem diagonal_iff (u φ ψ : R) (m : ℤ) :
    (∀ y ∈ F q (m - 1), (diracR q u φ ψ (diracR q u φ ψ (0, y))).1 = 0) ↔ u * (φ + ψ) = 0 := by
  rw [← mixing_zero_iff q m]
  refine forall₂_congr fun y _ => ?_
  rw [diracR_sq]
  simp

/-! ### The Casimir Laplacian -/

/-- The coefficients of the Casimir: `b (n + 2) = b n + q^(n+2) cw(n + 2)`. -/
def IsCasimirCoeff (b : ℤ → R) : Prop :=
  ∀ n : ℤ, b (n + 2) = b n + ((q ^ (n + 2) : Rˣ) : R) * cw (q⁻¹ ^ (2 : ℤ)) (n + 2)

/-- **The Casimir Laplacian** on weight `n`: `Ω_n = q^n X₋X₊ + b n`. -/
noncomputable def casimir (b : ℤ → R) (n : ℤ) (x : OqSU2 R q) : OqSU2 R q :=
  ((q ^ n : Rˣ) : R) • lower q (raise q x) + b n • x

theorem zpow_two_inv (n : ℤ) :
    ((q ^ (n + 2) : Rˣ) : R) * ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) = ((q ^ n : Rˣ) : R) := by
  rw [← Units.val_mul]; congr 1; group

/-- `Ω` commutes with the raising field. -/
theorem casimir_raise {b : ℤ → R} (hb : IsCasimirCoeff q b) {n : ℤ} {x : OqSU2 R q}
    (hx : x ∈ F q n) : casimir q b (n + 2) (raise q x) = raise q (casimir q b n x) := by
  have hc := commutation q (raise_shift q n hx)
  have e := zpow_two_inv q n
  simp only [casimir, map_add, map_smul, hb n]
  linear_combination (norm := skip) (-((q ^ (n + 2) : Rˣ) : R)) • hc
  match_scalars <;> first | ring1 | linear_combination e | linear_combination -e

/-- `Ω` commutes with the lowering field. -/
theorem casimir_lower {b : ℤ → R} (hb : IsCasimirCoeff q b) {n : ℤ} {x : OqSU2 R q}
    (hx : x ∈ F q n) : casimir q b (n - 2) (lower q x) = lower q (casimir q b n x) := by
  have hc := congrArg (lower q) (commutation q hx)
  simp only [map_sub, map_smul] at hc
  have e := zpow_two_inv q (n - 2)
  have hb' := hb (n - 2)
  simp only [sub_add_cancel] at e hb'
  simp only [casimir, map_add, map_smul, hb']
  linear_combination (norm := skip) ((q ^ n : Rˣ) : R) • hc
  match_scalars <;> first | ring1 | linear_combination e | linear_combination -e

/-- The coefficients of the Casimir exist. -/
theorem exists_casimirCoeff : ∃ b : ℤ → R, IsCasimirCoeff q b := by
  set c : ℤ → R := fun n => ((q ^ n : Rˣ) : R) * cw (q⁻¹ ^ (2 : ℤ)) n with hc
  let bN : ℕ → R := fun k => Nat.rec (motive := fun _ => R × R) (0, 0)
    (fun j p => (p.2, p.1 + c (j + 2))) k |>.1
  let bM : ℕ → R := fun k => Nat.rec (motive := fun _ => R × R) (-c 1, -c 0)
    (fun j p => (p.2, p.1 - c (-((j : ℤ) + 1)))) k |>.1
  have hN : ∀ k : ℕ, bN (k + 2) = bN k + c (k + 2) := fun k => rfl
  have hM : ∀ k : ℕ, bM (k + 2) = bM k - c (-((k : ℤ) + 1)) := fun k => rfl
  let B : ℤ → R := fun n => match n with | Int.ofNat k => bN k | Int.negSucc k => bM k
  refine ⟨B, fun n => ?_⟩
  show B (n + 2) = B n + c (n + 2)
  rcases n with k | k
  · exact hN k
  · rcases k with _ | _ | k
    · have h : Int.negSucc 0 + 2 = 1 := rfl
      rw [h]
      show (0 : R) = -c 1 + c 1
      ring
    · have h : Int.negSucc 1 + 2 = 0 := rfl
      rw [h]
      show (0 : R) = -c 0 + c 0
      ring
    · have h : Int.negSucc (k + 2) + 2 = Int.negSucc k := by omega
      rw [h]
      show bM k = bM (k + 2) + c (Int.negSucc k)
      rw [hM k, Int.negSucc_eq]
      ring

/-! ### The Weitzenböck identity -/

theorem zpow_sector (m : ℤ) :
    ((q ^ (1 - m) : Rˣ) : R) * ((q ^ (m + 1) : Rˣ) : R) = (q : R) ^ 2 ∧
      ((q ^ (1 - m) : Rˣ) : R) * ((q ^ (m - 1) : Rˣ) : R) = 1 ∧
      ((q⁻¹ ^ (2 : ℤ) : Rˣ) : R) * (q : R) ^ 2 = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← Units.val_mul, ← zpow_add, show 1 - m + (m + 1) = 2 by ring]; norm_cast
  · rw [← Units.val_mul, ← zpow_add, show 1 - m + (m - 1) = 0 by ring, zpow_zero, Units.val_one]
  · rw [show (q : R) ^ 2 = ((q ^ (2 : ℤ) : Rˣ) : R) by norm_cast, ← Units.val_mul, inv_zpow',
      ← zpow_add, neg_add_cancel, zpow_zero, Units.val_one]

/-- **The Weitzenböck identity on quantum `SU(2)`.** With the spin shift `ψ = -φ`, on the sector
of charge `m`, `D² = u² q^(1-m) Ω + (φ² - u² q^(1-m) b (m - 1))`. -/
theorem weitzenbock {b : ℤ → R} (hb : IsCasimirCoeff q b) (u φ : R) (m : ℤ) {x y : OqSU2 R q}
    (hx : x ∈ F q (m + 1)) :
    diracR q u φ (-φ) (diracR q u φ (-φ) (x, y)) =
      (u ^ 2 * ((q ^ (1 - m) : Rˣ) : R)) • (casimir q b (m + 1) x, casimir q b (m - 1) y)
        + (φ ^ 2 - u ^ 2 * ((q ^ (1 - m) : Rˣ) : R) * b (m - 1)) • ((x, y) : Spinor q) := by
  have hc := commutation q hx
  obtain ⟨e1, e2, e3⟩ := zpow_sector q m
  have hb' := hb (m - 1)
  simp only [sub_add_cancel, show m - 1 + 2 = m + 1 by ring] at hb'
  rw [diracR_sq, add_neg_cancel, mul_zero, zero_smul, add_zero, zero_smul, zero_add]
  refine Prod.ext ?_ ?_
  · simp only [casimir, Prod.fst_add, Prod.smul_fst, hb']
    linear_combination (norm := skip) (u ^ 2 * (q : R) ^ 2) • hc
    match_scalars <;> first
      | ring1
      | linear_combination (-u ^ 2) * e3
      | linear_combination u ^ 2 * e3
      | linear_combination (-u ^ 2) * e1
      | linear_combination u ^ 2 * e1
      | linear_combination (-u ^ 2 * cw (q⁻¹ ^ (2 : ℤ)) (m + 1)) * e1
      | linear_combination (u ^ 2 * cw (q⁻¹ ^ (2 : ℤ)) (m + 1)) * e1
  · simp only [casimir, Prod.snd_add, Prod.smul_snd]
    match_scalars <;> first
      | ring1
      | linear_combination (-u ^ 2) * e2
      | linear_combination u ^ 2 * e2

end QOU.QuantumGroup.SUq2Weitzenbock
