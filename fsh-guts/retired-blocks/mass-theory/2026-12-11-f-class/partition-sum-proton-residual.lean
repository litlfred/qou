import Mathlib.Tactic

/-!
# Proton tower residual and the partition sum `Σ_{λ ⊢ 3} 1/dim_q λ` (symbolic)

`conj:partition-sum-proton-residual` compares the proton tower residual
`Δm_p` with `m_e · Σ_{λ ⊢ 3} 1/dim_q λ = m_e · (2 + 1/[2]_q)`.  This file
states both sides for **arbitrary** symbols: `Δ` (the residual), `mₑ` (the
mass scale) and a unit `b` standing for `[2]_q = q + q⁻¹`.  No measured or
fitted number enters a statement or a proof (owner ruling 2026-12-11,
"Symbolic + remark (Recommended)").

What is proved:

* the formal partition sum over `λ ⊢ 3`, with quantum dimensions
  `1, 1, [2]_q` for `(3), (1³), (2,1)`, is `2 + [2]_q⁻¹`, and in
  fraction-free form `[2]_q · S = 2·[2]_q + 1`;
* at `[2]_q = 2` (the classical point `q = 1`) the sum satisfies `2·S = 5`;
* the conjectured identity `Δ = mₑ · S` is equivalent to the
  fraction-free identity `[2]_q · Δ = mₑ · (2·[2]_q + 1)`;
* **the identity fails symbolically against the live tower**
  (added 2026-12-11): `S > 2` whenever `[2]_q > 0`, so `mₑ · S > 0` for a
  positive scale and no residual `Δ ≤ 0` satisfies the identity
  (`not_protonResidualPartitionSum_of_nonpos`).  The live tower fixes `q₀`
  from the production identity `m_p = m_tower − 12·mₑ`, so its residual is
  `−12·mₑ` by construction; `proton_residual_live_tower_fails` shows the
  identity is false for that residual at every `q > 0`, and
  `proton_residual_live_tower_iff` gives the ring form
  `mₑ · (14·[2]_q + 1) = 0`.

What is **not** asserted: the conjectured identity.  The conjecture audit M2
(`docs/audits/2026-11-28-conjecture-audit-M2.md`) found it false against
the live tower, and the theorems above confirm this without numbers; the numbers (CODATA `m_p`, `m_e`, the tower values, the
neutron counterpart) are in
`rem:partition-sum-proton-residual-measured-comparison`.

The previous file proved a 0.4 % numeric tolerance on decimal definitions
(`protonTowerResidualMeV = 1.2779`, `electronMass = 0.51099895`,
`qSubstrate = 1.10998`) and the neutron-side miss from CODATA decimals; it
is kept byte-identical in the Recycle Bin at
`fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/partition-sum-proton-residual.lean`
(fsh-guts commit 7726067ad).

Ref: [leitner2026] Chapter 6, §Nuclear Binding and Beta Stability
LaTeX label: `conj:partition-sum-proton-residual`
-/

namespace QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- The formal inverse-quantum-dimension sum over the partitions of 3,
    `1/dim_q(3) + 1/dim_q(1³) + 1/dim_q(2,1) = 1 + 1 + [2]_q⁻¹`, where the
    unit `b` stands for `[2]_q`. -/
def partitionSumN3 (b : Rˣ) : R :=
  1 + 1 + ((b⁻¹ : Rˣ) : R)

/-- The partition sum is `2 + [2]_q⁻¹`. -/
theorem partitionSumN3_eq (b : Rˣ) : partitionSumN3 b = 2 + ((b⁻¹ : Rˣ) : R) := by
  unfold partitionSumN3; ring

/-- Fraction-free form: `[2]_q · S = 2·[2]_q + 1`. -/
theorem partitionSumN3_mul (b : Rˣ) :
    (b : R) * partitionSumN3 b = 2 * (b : R) + 1 := by
  unfold partitionSumN3
  have h : (b : R) * ((b⁻¹ : Rˣ) : R) = 1 := by simp
  linear_combination h

/-- With `[2]_q = q + q⁻¹` for a unit `q`, the fraction-free form reads
    `(q + q⁻¹) · S = 2(q + q⁻¹) + 1`. -/
theorem partitionSumN3_mul_qInt (q b : Rˣ) (hb : (b : R) = q + ((q⁻¹ : Rˣ) : R)) :
    (q + ((q⁻¹ : Rˣ) : R)) * partitionSumN3 b = 2 * (q + ((q⁻¹ : Rˣ) : R)) + 1 := by
  rw [← hb]; exact partitionSumN3_mul b

/-- Classical point: at `[2]_q = 2` the sum satisfies `2·S = 5`
    (the classical value `5/2`, written without a fraction). -/
theorem partitionSumN3_classical (b : Rˣ) (hb : (b : R) = 2) :
    2 * partitionSumN3 b = 5 := by
  have h := partitionSumN3_mul b
  rw [hb] at h
  linear_combination h

/-- The conjectured identity `Δm_p = mₑ · Σ_{λ ⊢ 3} 1/dim_q λ`, for a
    residual `Δ`, a mass scale `mₑ` and `b = [2]_q`.  A proposition about
    symbols; whether it holds for the actual proton residual is the
    conjecture. -/
def ProtonResidualPartitionSum (Δ mₑ : R) (b : Rˣ) : Prop :=
  Δ = mₑ * partitionSumN3 b

/-- **Proton tower residual vs the partition sum (symbolic).**  For any
    residual `Δ`, mass scale `mₑ` and unit `b = [2]_q`, the conjectured
    identity `Δ = mₑ · (2 + [2]_q⁻¹)` holds exactly when the fraction-free
    identity `[2]_q · Δ = mₑ · (2·[2]_q + 1)` holds. -/
theorem proton_tower_residual_frobenius (Δ mₑ : R) (b : Rˣ) :
    ProtonResidualPartitionSum Δ mₑ b ↔
      (b : R) * Δ = mₑ * (2 * (b : R) + 1) := by
  unfold ProtonResidualPartitionSum
  rw [← partitionSumN3_mul b]
  constructor
  · intro h; rw [h]; ring
  · intro h
    have h' := congrArg (fun x => ((b⁻¹ : Rˣ) : R) * x) h
    simp only at h'
    have e1 : ((b⁻¹ : Rˣ) : R) * ((b : R) * Δ) = Δ := by
      rw [← mul_assoc, Units.inv_mul, one_mul]
    have e2 : ((b⁻¹ : Rˣ) : R) * (mₑ * ((b : R) * partitionSumN3 b))
        = mₑ * partitionSumN3 b := by
      rw [mul_left_comm, ← mul_assoc ((b⁻¹ : Rˣ) : R), Units.inv_mul, one_mul]
    rw [e1, e2] at h'
    exact h'

/-- At the classical point `[2]_q = 2` the conjectured identity is
    equivalent to `2·Δ = 5·mₑ`. -/
theorem proton_tower_residual_classical (Δ mₑ : R) (b : Rˣ) (hb : (b : R) = 2) :
    ProtonResidualPartitionSum Δ mₑ b ↔ 2 * Δ = 5 * mₑ := by
  rw [proton_tower_residual_frobenius, hb]
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-! ## The identity fails against a non-positive residual

The partition sum is positive whenever `[2]_q` is: `S = 2 + [2]_q⁻¹` and the
inverse of a positive unit is positive.  So `mₑ · S` is positive for a positive
scale, and the conjectured identity cannot hold for a residual `Δ ≤ 0`.  The live
proton tower is such a case: the aether value `q₀` is solved from the production
identity `m_p = m_tower − 12·mₑ`, so against that tower the residual is `−12·mₑ`
by construction, for every value of the inputs (no measured number is used). -/

section Ordered

variable {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]

/-- The inverse of a positive unit is positive. -/
theorem units_inv_pos {b : Sˣ} (hb : 0 < (b : S)) : 0 < ((b⁻¹ : Sˣ) : S) := by
  have h1 : (b : S) * ((b⁻¹ : Sˣ) : S) = 1 := by simp
  rcases lt_trichotomy ((b⁻¹ : Sˣ) : S) 0 with h | h | h
  · have : (b : S) * ((b⁻¹ : Sˣ) : S) < 0 := mul_neg_of_pos_of_neg hb h
    rw [h1] at this; exact absurd this (not_lt.mpr zero_le_one)
  · rw [h, mul_zero] at h1; exact absurd h1 zero_ne_one
  · exact h

/-- `[2]_q = q + q⁻¹` is positive for a positive unit `q`. -/
theorem qInt2_pos {q : Sˣ} (hq : 0 < (q : S)) : 0 < (q : S) + ((q⁻¹ : Sˣ) : S) :=
  add_pos hq (units_inv_pos hq)

/-- The partition sum over `λ ⊢ 3` is positive when `[2]_q > 0`; in fact
    `S > 2`. -/
theorem partitionSumN3_gt_two {b : Sˣ} (hb : 0 < (b : S)) : 2 < partitionSumN3 b := by
  rw [partitionSumN3_eq]; linarith [units_inv_pos hb]

/-- **The conjectured identity fails for every non-positive residual.**  If
    the scale is positive, `[2]_q > 0` and `Δ ≤ 0`, then
    `Δ ≠ mₑ · Σ_{λ ⊢ 3} 1/dim_q λ`. -/
theorem not_protonResidualPartitionSum_of_nonpos {Δ mₑ : S} {b : Sˣ}
    (hm : 0 < mₑ) (hb : 0 < (b : S)) (hΔ : Δ ≤ 0) :
    ¬ ProtonResidualPartitionSum Δ mₑ b := by
  intro h
  have hS : 0 < partitionSumN3 b := lt_trans two_pos (partitionSumN3_gt_two hb)
  have : 0 < mₑ * partitionSumN3 b := mul_pos hm hS
  unfold ProtonResidualPartitionSum at h
  linarith

/-- **Against the live tower the identity fails for every `q > 0`.**  The live
    residual is `−k·mₑ` with `k = 12` (the integer of the production identity
    from which `q₀` is solved).  For any `k : ℕ`, any positive scale and any
    positive unit `q`, with `[2]_q = q + q⁻¹`, the identity
    `−k·mₑ = mₑ(2 + 1/[2]_q)` is false. -/
theorem proton_residual_live_tower_fails (k : ℕ) {mₑ : S} (hm : 0 < mₑ)
    (q b : Sˣ) (hq : 0 < (q : S)) (hb : (b : S) = q + ((q⁻¹ : Sˣ) : S)) :
    ¬ ProtonResidualPartitionSum (-((k : S) * mₑ)) mₑ b := by
  refine not_protonResidualPartitionSum_of_nonpos hm (hb ▸ qInt2_pos hq) ?_
  have : 0 ≤ (k : S) * mₑ := mul_nonneg (Nat.cast_nonneg k) hm.le
  linarith

end Ordered

/-- Ring form of the live-tower case, `k = 12`: the identity
    `−12·mₑ = mₑ · S` holds exactly when `mₑ · (14·[2]_q + 1) = 0`.  Over any
    commutative ring; the identity can hold only at `[2]_q = −1/14` or
    `mₑ = 0`. -/
theorem proton_residual_live_tower_iff (mₑ : R) (b : Rˣ) :
    ProtonResidualPartitionSum (-(12 * mₑ)) mₑ b ↔ mₑ * (14 * (b : R) + 1) = 0 := by
  rw [proton_tower_residual_frobenius]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

end QOU.BraidKnot
