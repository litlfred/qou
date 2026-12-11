import Mathlib.Algebra.Field.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import QOU.StandardModel.SpinFlavourAxialCharge
import QOU.StandardModel.ElectroweakBringSchwingerBridge

/-!
# `QOU.StandardModel.WeakDecayKMSPassivityAndCouplings` — Reflection-Depleted Axial Charge,
# Unitary Cayley Cabibbo Identity, and Pusz–Woronowicz KMS Ground-State Passivity

Pure commutative-ring, field, and ordered-ring formalization (`0 ℝ`, `0 sorry`, `0` custom axioms,
`0` global instances) for the conditional weak-decay coupling and passivity bridge:

1. **Section 1 (`[CommRing R]`, `Ring.inverse` for division):** Division-free Laurent identity
   `(q + q⁻¹)^2 - 1 = q^2 + 1 + q⁻²` (`[2]_q^2 - 1 = [3]_q`), combining with
   `QOU.QFTMath.SpinFlavour.axial_charge` (`5/3` on `Sym³(ℚ⁴)`) so subtracting the `(2,1)`
   reflection-block Markov weight `[2]_q⁻²` gives `g_A^{(0)}(q) = (5/3)(1 - [2]_q⁻²) =
   (5/3)([3]_q / [2]_q^2)`.
2. **Section 2 (`[CommRing R]`, `Ring.inverse` for division, unit hypotheses):** Cleared-denominator unitary Cayley / Padé Cabibbo
   identity `([2]_q^2 + 4 h_A^2) V_{ud}^2 = [2]_q^2` and exact two-generation unitarity
   `V_{ud}^2 + V_{us}^2 = 1` with `V_{ud}^2 (1 + 4 P_q^{\mathrm{coll}}) = 1`.
3. **Section 3 (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):** Constructive
   Pusz–Woronowicz (`pusz-woronowicz1978`) ground-state passivity `0 ≤ ∑ i, W i 0 * (E i - E 0)`
   under every doubly stochastic transition matrix `W` on any ordered spectrum `Monotone E`, and
   exact emptiness of strictly energy-lowering decay channels (`Γ_p = 0` in the `B = 1` ground
   state).
4. **Section 4 (`§3b-cond` Hypothesis Classes):** `WeakAxialAndCabibboCayleyClass` and
   `NeutronLifetimeWeakBridgeClass` with zero global instances and constructive `trivialModel`
   witnesses over `ℚ`.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open QOU.QFTMath.SpinFlavour (Q3 pUp axialDiag axial_charge pUp_normSq)

/-! ## Section 1: Division-Free Axial Coupling `g_A^{(0)}(q)` (`[2]_q^2 - 1 = [3]_q`) -/

/-- Balanced quantum two `[2]_q = q + q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qTwoUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) + ↑q⁻¹

/-- Balanced quantum three `[3]_q = q^2 + 1 + q⁻²` for a unit `q : Rˣ` over `[CommRing R]`. -/
def qThreeUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2

/-- Unimodular skein difference `h_A = q - q⁻¹` for a unit `q : Rˣ` over `[CommRing R]`. -/
def hSkeinUnit {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (q : R) - ↑q⁻¹

/-- **Exact Division-Free Identity `[2]_q^2 - 1 = [3]_q`** over every `[CommRing R]`. -/
theorem qTwoUnit_sq_sub_one {R : Type*} [CommRing R] (q : Rˣ) :
    (qTwoUnit q) ^ 2 - 1 = qThreeUnit q := by
  unfold qTwoUnit qThreeUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  calc
    ((q : R) + ↑q⁻¹) ^ 2 - 1
        = (q : R) ^ 2 + 2 * ((q : R) * ↑q⁻¹) + (↑q⁻¹ : R) ^ 2 - 1 := by ring
    _ = (q : R) ^ 2 + 2 * 1 + (↑q⁻¹ : R) ^ 2 - 1 := by rw [hq]
    _ = (q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2 := by ring

/-- Exact skein excess above the classical `3/4` ratio:
`4 [3]_q - 3 [2]_q^2 = (q - q⁻¹)^2`. -/
theorem four_qThreeUnit_sub_three_qTwoUnit_sq {R : Type*} [CommRing R] (q : Rˣ) :
    4 * qThreeUnit q - 3 * (qTwoUnit q) ^ 2 = (hSkeinUnit q) ^ 2 := by
  rw [← qTwoUnit_sq_sub_one]
  unfold qTwoUnit hSkeinUnit
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  calc
    4 * (((q : R) + ↑q⁻¹) ^ 2 - 1) - 3 * ((q : R) + ↑q⁻¹) ^ 2
        = ((q : R) - ↑q⁻¹) ^ 2 + 4 * ((q : R) * ↑q⁻¹ - 1) := by ring
    _ = ((q : R) - ↑q⁻¹) ^ 2 + 4 * (1 - 1) := by rw [hq]
    _ = ((q : R) - ↑q⁻¹) ^ 2 := by ring

/-- Unnormalised spin-flavour axial expectation `⟨p↑| Σᵢ σ_z⁽ⁱ⁾ τ₃⁽ⁱ⁾ |p↑⟩` from `SpinFlavour`. -/
def spinFlavourAxialSum : ℤ :=
  ∑ x : Q3, pUp x * axialDiag x * pUp x

/-- Unnormalised proton state squared norm `⟨p↑|p↑⟩ = 18` from `SpinFlavour`. -/
def spinFlavourNormSq : ℤ :=
  ∑ x : Q3, pUp x * pUp x

/-- Cast of `SpinFlavour.axial_charge` (`3 ⟨p↑|A|p↑⟩ = 5 ⟨p↑|p↑⟩`) to any `[CommRing R]`. -/
theorem three_mul_spinFlavourAxial_cast {R : Type*} [CommRing R] :
    3 * (spinFlavourAxialSum : R) = 5 * (spinFlavourNormSq : R) := by
  have h : ((3 * spinFlavourAxialSum : ℤ) : R) = ((5 * spinFlavourNormSq : ℤ) : R) :=
    congrArg Int.cast axial_charge
  push_cast at h
  exact h

/-- Cleared-denominator `(2,1)` reflection-depletion identity over `[CommRing R]`:
`3 ⟨p↑|A|p↑⟩ ([2]_q^2 - 1) = 5 ⟨p↑|p↑⟩ [3]_q`. -/
theorem axial_reflection_depletion_cleared {R : Type*} [CommRing R] (q : Rˣ) :
    3 * (spinFlavourAxialSum : R) * ((qTwoUnit q) ^ 2 - 1) =
      5 * (spinFlavourNormSq : R) * qThreeUnit q := by
  calc
    3 * (spinFlavourAxialSum : R) * ((qTwoUnit q) ^ 2 - 1)
        = (3 * (spinFlavourAxialSum : R)) * qThreeUnit q := by rw [qTwoUnit_sq_sub_one]
    _ = (5 * (spinFlavourNormSq : R)) * qThreeUnit q := by rw [three_mul_spinFlavourAxial_cast]
    _ = 5 * (spinFlavourNormSq : R) * qThreeUnit q := by ring

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inverse_eq_of_mul_eq_one {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    Ring.inverse a = b := by
  have ha : IsUnit a := isUnit_of_mul_eq_one a b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- Reflection-depleted axial charge `g_A^{(0)}(q) = (5/3)(1 - [2]_q⁻²)` over `[CommRing R]`,
with `Ring.inverse` in place of division (over a field this is `(5/3)(1 - [2]_q⁻²)`). -/
noncomputable def gAZero {R : Type*} [CommRing R] (q : Rˣ) : R :=
  5 * Ring.inverse 3 * (1 - Ring.inverse ((qTwoUnit q) ^ 2))

/-- Equivalence `g_A^{(0)}(q) = (5/3)(1 - [2]_q⁻²) = (5/3)([3]_q / [2]_q^2)` over `[CommRing R]`
when `[2]_q` is a unit. -/
theorem gAZero_eq_five_thirds_qThree_div_qTwo_sq {R : Type*} [CommRing R] (q : Rˣ)
    (hq2 : IsUnit (qTwoUnit q)) :
    gAZero q = 5 * Ring.inverse 3 * (qThreeUnit q * Ring.inverse ((qTwoUnit q) ^ 2)) := by
  unfold gAZero
  rw [← qTwoUnit_sq_sub_one]
  have e := Ring.mul_inverse_cancel _ (hq2.pow 2)
  linear_combination (-(5 * Ring.inverse (3 : R))) * e

/-- Normalised spin-flavour expectation times `(1 - [2]_q⁻²)` equals `gAZero q` whenever `2` and
`3` are units of `R` (automatic over a field of characteristic zero). -/
theorem spinFlavour_reflection_eq_gAZero {R : Type*} [CommRing R]
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (q : Rˣ) :
    ((spinFlavourAxialSum : R) * Ring.inverse (spinFlavourNormSq : R)) *
        (1 - Ring.inverse ((qTwoUnit q) ^ 2)) = gAZero q := by
  unfold gAZero
  have hnorm_int : spinFlavourNormSq = 18 := pUp_normSq
  have hax_int : 3 * spinFlavourAxialSum = 5 * spinFlavourNormSq := axial_charge
  have hax_val : spinFlavourAxialSum = 30 := by omega
  have e2 := Ring.mul_inverse_cancel _ h2
  have e3 := Ring.mul_inverse_cancel _ h3
  have h18 : Ring.inverse (spinFlavourNormSq : R) =
      Ring.inverse (3 : R) * Ring.inverse 3 * Ring.inverse 2 := by
    rw [hnorm_int]
    apply inverse_eq_of_mul_eq_one
    push_cast
    linear_combination (3 * Ring.inverse (3 : R) * 2 * Ring.inverse (2 : R) + 2 * Ring.inverse (2 : R)) * e3 + e2
  have hdiv : (spinFlavourAxialSum : R) * Ring.inverse (spinFlavourNormSq : R) =
      5 * Ring.inverse 3 := by
    rw [h18, hax_val]
    push_cast
    linear_combination (5 * Ring.inverse (3 : R) * 2 * Ring.inverse (2 : R)) * e3 +
      (5 * Ring.inverse (3 : R)) * e2
  rw [hdiv]

/-- Bar-symmetry `g_A^{(0)}(q⁻¹) = g_A^{(0)}(q)`. -/
theorem gAZero_inv_eq {R : Type*} [CommRing R] (q : Rˣ) :
    gAZero q⁻¹ = gAZero q := by
  unfold gAZero qTwoUnit
  simp [add_comm]

/-! ## Section 2: Unitary Cayley / Padé Cabibbo Identity (`|V_{ud}|^2 + |V_{us}|^2 = 1`) -/

/-- Cleared Cayley denominator `[2]_q^2 + 4 h_A^2` over `[CommRing R]`. -/
def cabibboCayleyDen {R : Type*} [CommRing R] (q2 hA : R) : R :=
  q2 ^ 2 + 4 * hA ^ 2

/-- Expresses `[2]_q^2 + 4 h_A^2 = 5 h_A^2 + 4` via `ElectroweakBringSchwingerBridge`. -/
theorem cabibboCayleyDen_eq_five_hSkein_sq_add_four {R : Type*} [CommRing R] (q : Rˣ) :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) = 5 * (hSkeinUnit q) ^ 2 + 4 := by
  unfold cabibboCayleyDen qTwoUnit hSkeinUnit
  have hsq := qInt2_sq_eq_h_sq_add_four (q : R) (↑q⁻¹ : R) (Units.mul_inv q)
  linear_combination hsq

/-- Single-crossing collision probability `P_q^coll = (h_A / [2]_q)^2` over `[CommRing R]`. -/
noncomputable def pColl {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (hSkeinUnit q * Ring.inverse (qTwoUnit q)) ^ 2

/-- Squared Cabibbo-favoured matrix element `V_{ud}^2 = [2]_q^2 / ([2]_q^2 + 4 h_A^2)`. -/
noncomputable def vUdSq {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (qTwoUnit q) ^ 2 * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))

/-- Squared Cabibbo-suppressed matrix element `V_{us}^2 = 4 h_A^2 / ([2]_q^2 + 4 h_A^2)`. -/
noncomputable def vUsSq {R : Type*} [CommRing R] (q : Rˣ) : R :=
  (4 * (hSkeinUnit q) ^ 2) * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))

/-- **Cleared-Denominator Unitarity & Padé Identity (`|V_{ud}|^2 + |V_{us}|^2 = 1`):**
1. `([2]_q^2 + 4 h_A^2) * V_{ud}^2 = [2]_q^2`;
2. `V_{ud}^2 + V_{us}^2 = 1`;
3. `V_{ud}^2 * (1 + 4 * P_q^coll) = 1`. -/
theorem cabibbo_cayley_unitarity {R : Type*} [CommRing R] (q : Rˣ)
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)))
    (hq2 : IsUnit (qTwoUnit q)) :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) * vUdSq q = (qTwoUnit q) ^ 2 ∧
      vUdSq q + vUsSq q = 1 ∧
      vUdSq q * (1 + 4 * pColl q) = 1 := by
  have eD := Ring.mul_inverse_cancel _ hden
  have eT := Ring.mul_inverse_cancel _ hq2
  refine ⟨?_, ?_, ?_⟩
  · unfold vUdSq
    linear_combination (qTwoUnit q) ^ 2 * eD
  · unfold vUdSq vUsSq
    unfold cabibboCayleyDen at eD ⊢
    linear_combination eD
  · unfold vUdSq pColl
    unfold cabibboCayleyDen at eD ⊢
    linear_combination (4 * hSkeinUnit q ^ 2 *
        Ring.inverse (qTwoUnit q ^ 2 + 4 * hSkeinUnit q ^ 2) *
        (qTwoUnit q * Ring.inverse (qTwoUnit q) + 1)) * eT + eD

/-- Over a strict ordered ring, `0 < q` makes `[2]_q` and the Cayley denominator positive. -/
theorem qTwoUnit_pos_and_cabibboCayleyDen_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 0 < (q : R)) :
    0 < qTwoUnit q ∧ 0 < cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) := by
  have hqi : 0 < (↑q⁻¹ : R) := by
    by_contra hle
    push_neg at hle
    have hmul : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
    have hnp : (q : R) * ↑q⁻¹ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq.le hle
    linarith
  refine ⟨add_pos hq hqi, ?_⟩
  rw [cabibboCayleyDen_eq_five_hSkein_sq_add_four]
  have hsq_nonneg : 0 ≤ (hSkeinUnit q) ^ 2 := sq_nonneg _
  linarith

/-- Over any strict ordered ring, `0 < q` together with invertibility of the (positive) Cayley
denominator (automatic over an ordered field) places `vUdSq q ∈ (0, 1]` with
`vUdSq q + vUsSq q = 1`. -/
theorem cabibbo_cayley_ordered_unitarity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 0 < (q : R))
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))) :
    0 < qTwoUnit q ∧
      0 < cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) ∧
      0 < vUdSq q ∧
      vUdSq q ≤ 1 ∧
      vUdSq q + vUsSq q = 1 := by
  obtain ⟨hq2_pos, hden_pos⟩ := qTwoUnit_pos_and_cabibboCayleyDen_pos q hq
  have eD := Ring.mul_inverse_cancel _ hden
  have hinv_pos : 0 < Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) := by
    by_contra hle
    push_neg at hle
    have hnp := mul_nonpos_of_nonneg_of_nonpos hden_pos.le hle
    linarith
  have hsum : vUdSq q + vUsSq q = 1 := by
    unfold vUdSq vUsSq
    unfold cabibboCayleyDen at eD ⊢
    linear_combination eD
  have hvud_pos : 0 < vUdSq q := mul_pos (pow_pos hq2_pos 2) hinv_pos
  have hvus_nonneg : 0 ≤ vUsSq q := by
    unfold vUsSq
    exact mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) hinv_pos.le
  have hvud_le_one : vUdSq q ≤ 1 := by linarith
  exact ⟨hq2_pos, hden_pos, hvud_pos, hvud_le_one, hsum⟩

/-! ## Section 3: Pusz–Woronowicz KMS Ground-State Passivity & Exact Proton Stability (`Γ_p = 0`) -/

/-- Ground-state population `(1, 0, ..., 0)` on `Fin (m + 1)`. -/
def groundStatePop {R : Type*} [CommRing R] (m : ℕ) (i : Fin (m + 1)) : R :=
  if i = 0 then 1 else 0

/-- Doubly stochastic transition matrix on `Fin n` (`0 ≤ W i j`, column sums `1`, row sums `1`). -/
def IsDoublyStochastic {R : Type*} [CommRing R] [LinearOrder R] {n : ℕ}
    (W : Fin n → Fin n → R) : Prop :=
  (∀ i j, 0 ≤ W i j) ∧ (∀ j, ∑ i, W i j = 1) ∧ (∀ i, ∑ j, W i j = 1)

/-- Expected energy of `groundStatePop` equals `E 0`. -/
theorem groundState_expectedEnergy {R : Type*} [CommRing R] {m : ℕ}
    (E : Fin (m + 1) → R) :
    ∑ i : Fin (m + 1), groundStatePop m i * E i = E 0 := by
  unfold groundStatePop
  simp

/-- Energy change from `groundStatePop` under any transition matrix `W` with `∑ i, W i 0 = 1`. -/
theorem evolvedGroundState_energyShift {R : Type*} [CommRing R] {m : ℕ}
    (E : Fin (m + 1) → R) (W : Fin (m + 1) → Fin (m + 1) → R)
    (hcol0 : ∑ i : Fin (m + 1), W i 0 = 1) :
    (∑ i : Fin (m + 1), (∑ j : Fin (m + 1), W i j * groundStatePop m j) * E i) -
        (∑ i : Fin (m + 1), groundStatePop m i * E i) =
      ∑ i : Fin (m + 1), W i 0 * (E i - E 0) := by
  have hinit : ∑ i : Fin (m + 1), groundStatePop m i * E i = E 0 :=
    groundState_expectedEnergy E
  have hfin :
      ∑ i : Fin (m + 1), (∑ j : Fin (m + 1), W i j * groundStatePop m j) * E i =
        ∑ i : Fin (m + 1), W i 0 * E i := by
    refine Finset.sum_congr rfl fun i _ => ?_
    have hj : ∑ j : Fin (m + 1), W i j * groundStatePop m j = W i 0 := by
      unfold groundStatePop
      simp
    rw [hj]
  rw [hfin, hinit]
  calc
    (∑ i : Fin (m + 1), W i 0 * E i) - E 0
        = (∑ i : Fin (m + 1), W i 0 * E i) - (∑ i : Fin (m + 1), W i 0) * E 0 := by
          rw [hcol0, one_mul]
    _ = (∑ i : Fin (m + 1), W i 0 * E i) - ∑ i : Fin (m + 1), W i 0 * E 0 := by
          rw [Finset.sum_mul]
    _ = ∑ i : Fin (m + 1), (W i 0 * E i - W i 0 * E 0) := by
          rw [← Finset.sum_sub_distrib]
    _ = ∑ i : Fin (m + 1), W i 0 * (E i - E 0) := by
          refine Finset.sum_congr rfl fun i _ => by ring

/-- **Pusz–Woronowicz KMS Ground-State Passivity (`isPassive_groundState`, `0 ℝ`):**
For any ordered spectrum `Monotone E` (`E_0 ≤ E_1 ≤ ... ≤ E_m`) in a superselected sector and
every doubly stochastic transition matrix `W`, `0 ≤ ∑ i, W i 0 * (E i - E 0)` and the final
expected energy is at least `E 0`.
-- Ref: [pusz-woronowicz1978] Pusz & Woronowicz, Passive states and KMS states for general quantum systems, Commun. Math. Phys. 58 (1978), 273-290 -/
theorem isPassive_groundState
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {m : ℕ}
    (E : Fin (m + 1) → R) (hord : Monotone E)
    (W : Fin (m + 1) → Fin (m + 1) → R) (hW : IsDoublyStochastic W) :
    0 ≤ ∑ i : Fin (m + 1), W i 0 * (E i - E 0) ∧
      E 0 ≤ ∑ i : Fin (m + 1), (∑ j : Fin (m + 1), W i j * groundStatePop m j) * E i := by
  have hnonneg : 0 ≤ ∑ i : Fin (m + 1), W i 0 * (E i - E 0) := by
    refine Finset.sum_nonneg fun i _ => ?_
    have hw : 0 ≤ W i 0 := hW.1 i 0
    have he : 0 ≤ E i - E 0 := sub_nonneg.mpr (hord (Fin.zero_le i))
    exact mul_nonneg hw he
  refine ⟨hnonneg, ?_⟩
  have hshift := evolvedGroundState_energyShift E W (hW.2.1 0)
  rw [groundState_expectedEnergy] at hshift
  linarith

/-- Strictly energy-lowering decay channels `{i | E i < E 0}` from the ground state. -/
def openDecayChannels {R : Type*} [LinearOrder R]
    [DecidableRel ((· < ·) : R → R → Prop)] {m : ℕ} (E : Fin (m + 1) → R) :
    Finset (Fin (m + 1)) :=
  Finset.univ.filter (fun i => E i < E 0)

/-- Feshbach open-channel decay width `Γ = ∑_{E_i < E_0} γ_i` of the ground state.
-- Ref: [feshbach1958] Feshbach, Unified theory of nuclear reactions, Ann. Phys. 5 (1958), 357-390 -/
def groundDecayWidth {R : Type*} [CommRing R] [LinearOrder R]
    [DecidableRel ((· < ·) : R → R → Prop)] {m : ℕ}
    (E : Fin (m + 1) → R) (γ : Fin (m + 1) → R) : R :=
  ∑ i ∈ openDecayChannels E, γ i

/-- **Exact Proton Ground-State Stability (`Γ_p = 0`):**
In any ordered spectrum `Monotone E` of the superselected `B = 1` baryon sector, the strictly
energy-lowering open-channel set `openDecayChannels E` is empty and `groundDecayWidth E γ = 0`
for all partial channel weights `γ`. -/
theorem proton_groundState_exact_stability {R : Type*} [CommRing R] [LinearOrder R]
    [DecidableRel ((· < ·) : R → R → Prop)] {m : ℕ}
    (E : Fin (m + 1) → R) (hord : Monotone E) (γ : Fin (m + 1) → R) :
    openDecayChannels E = ∅ ∧ groundDecayWidth E γ = 0 := by
  have hemp : openDecayChannels E = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]
    intro i hi
    rw [openDecayChannels, Finset.mem_filter] at hi
    exact not_lt_of_ge (hord (Fin.zero_le i)) hi.2
  refine ⟨hemp, ?_⟩
  unfold groundDecayWidth
  rw [hemp, Finset.sum_empty]

/-! ## Section 4: `§3b-cond` Hypothesis Classes (`0` Global Instances + `trivialModel`) -/

/-- **`§3b-cond` Weak Axial & Unitary Cayley Cabibbo Hypothesis Class (`0` global instances):**
Encodes the `(2,1)` reflection-block axial depletion hypothesis (`3 gANum = 5 ([2]_q^2 - 1)`,
`gADen = [2]_q^2`) and cleared-denominator Cayley collision-channel assignment
(`([2]_q^2 + 4 h_A^2) vUdSqVal = [2]_q^2`, `([2]_q^2 + 4 h_A^2) vUsSqVal = 4 h_A^2`). -/
class WeakAxialAndCabibboCayleyClass (R : Type*) [CommRing R]
    (q : Rˣ) (gANum gADen vUdSqVal vUsSqVal : R) : Prop where
  axial_num_depletion : 3 * gANum = 5 * ((qTwoUnit q) ^ 2 - 1)
  axial_den_sq : gADen = (qTwoUnit q) ^ 2
  cabibbo_ud_cayley :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) * vUdSqVal = (qTwoUnit q) ^ 2
  cabibbo_us_cayley :
    cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) * vUsSqVal = 4 * (hSkeinUnit q) ^ 2

/-- Conditional consequences derived from `WeakAxialAndCabibboCayleyClass`:
`3 gANum = 5 [3]_q`, exact skein excess `12 gANum - 15 gADen = 5 h_A^2`, and cleared Cabibbo
unitarity `([2]_q^2 + 4 h_A^2) (vUdSqVal + vUsSqVal - 1) = 0`. -/
theorem weak_axial_and_cabibbo_derived {R : Type*} [CommRing R]
    (q : Rˣ) (gANum gADen vUdSqVal vUsSqVal : R)
    [inst : WeakAxialAndCabibboCayleyClass R q gANum gADen vUdSqVal vUsSqVal] :
    3 * gANum = 5 * qThreeUnit q ∧
      12 * gANum - 15 * gADen = 5 * (hSkeinUnit q) ^ 2 ∧
      cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q) * (vUdSqVal + vUsSqVal - 1) = 0 := by
  have h1 : 3 * gANum = 5 * qThreeUnit q := by
    rw [inst.axial_num_depletion, qTwoUnit_sq_sub_one]
  refine ⟨h1, ?_, ?_⟩
  · have h43 := four_qThreeUnit_sub_three_qTwoUnit_sq q
    have hden := inst.axial_den_sq
    linear_combination 4 * h1 + 5 * h43 - 15 * hden
  · have hud := inst.cabibbo_ud_cayley
    have hus := inst.cabibbo_us_cayley
    unfold cabibboCayleyDen at hud hus ⊢
    linear_combination hud + hus

/-- **Constructive consistency witness `trivialModel` (`def`, NEVER `instance`):**
Realises `WeakAxialAndCabibboCayleyClass` over `ℚ` at `q = 1`. -/
def trivialModelWeakAxialAndCabibbo :
    ∃ (q : ℚˣ) (gANum gADen vUdSqVal vUsSqVal : ℚ),
      WeakAxialAndCabibboCayleyClass ℚ q gANum gADen vUdSqVal vUsSqVal := by
  refine ⟨1, 5, 4, 1, 0, ?_⟩
  refine
    { axial_num_depletion := by unfold qTwoUnit; norm_num
      axial_den_sq := by unfold qTwoUnit; norm_num
      cabibbo_ud_cayley := by unfold cabibboCayleyDen qTwoUnit hSkeinUnit; norm_num
      cabibbo_us_cayley := by unfold cabibboCayleyDen qTwoUnit hSkeinUnit; norm_num }

/-- **`§3b-cond` Dependent Hypothesis Class for Free-Neutron Beta-Decay Lifetime (`0` instances):**
Conditioned on `ElectroweakVevFixedPointClassPR p (q : K) α_v` (`G_F = α_v^2 / (√2 m_p^2)`),
stated over an ordered commutative ring (over an ordered field of characteristic zero the carrier
agrees with `ElectroweakVevFixedPointClassP`, `electroweakVevFixedPointClassPR_iff`),
encodes the Behrens–Bühring / Feshbach Fermi golden-rule rate relation
`gamma_n * (4 p^3 hbar m_p^4) = α_v^4 m_e^5 vUdSq(q) (1 + 3 gAZero(q)^2) phaseSpace radCorr`,
with `radCorr = (1 + δ_R′)(1 + Δ_R^V)` the radiative factor of the standard law, and the
reciprocal lifetime relation `tau_n * gamma_n = 1`.
-- Ref: [behrens-buhring1982] Behrens & Buhring, Electron Radial Wave Functions and Nuclear Beta-decay, Clarendon Press (1982) -/
class NeutronLifetimeWeakBridgeClass (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n : K)
    [ElectroweakVevFixedPointClassPR p (q : K) α_v] : Prop where
  period_pos : 0 < p
  q_pos : 0 < (q : K)
  me_pos : 0 < m_e
  mp_pos : 0 < m_p
  phaseSpace_pos : 0 < phaseSpace
  /-- The radiative factor `(1 + δ_R′)(1 + Δ_R^V)` of the standard rate law: a QED input of the
  rate law, like the phase space `f`, not of the model (owner card 2026-12-04, "Add RC input"). -/
  radCorr_pos : 0 < radCorr
  hbar_pos : 0 < hbar
  fermi_rate_law :
    gamma_n * (4 * p ^ 3 * hbar * m_p ^ 4) =
      α_v ^ 4 * m_e ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * phaseSpace * radCorr
  lifetime_inv_rate : tau_n * gamma_n = 1

/-- Conditional consequences derived from `NeutronLifetimeWeakBridgeClass`:
1. `ewFixedPointCubicPR p (q : K) α_v = 0` (the Bring–Schwinger VEV cubic holds);
2. `0 < gamma_n ∧ 0 < tau_n` (strictly positive neutron decay width and finite positive lifetime);
3. Cleared inverse-lifetime identity
   `tau_n * (α_v^4 m_e^5 vUdSq(q) (1 + 3 gAZero(q)^2) phaseSpace) = 4 p^3 hbar m_p^4`.
The Cayley denominator is assumed a unit (automatic over an ordered field). -/
theorem neutron_lifetime_weak_bridge_derived
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n : K)
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)))
    [ew : ElectroweakVevFixedPointClassPR p (q : K) α_v]
    [inst : NeutronLifetimeWeakBridgeClass K p q α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n] :
    ewFixedPointCubicPR p (q : K) α_v = 0 ∧
      0 < gamma_n ∧
      0 < tau_n ∧
      tau_n * (α_v ^ 4 * m_e ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * phaseSpace * radCorr) =
        4 * p ^ 3 * hbar * m_p ^ 4 := by
  have hcub : ewFixedPointCubicPR p (q : K) α_v = 0 :=
    (ewFixedPoint_iff_cubicPR p (q : K) α_v ew.alpha_v_unit).mp ew.fixed_point
  have hvud : 0 < vUdSq q := (cabibbo_cayley_ordered_unitarity q inst.q_pos hden).2.2.1
  have hgA_pos : 0 < 1 + 3 * (gAZero q) ^ 2 := by
    have hsq : 0 ≤ (gAZero q) ^ 2 := sq_nonneg _
    linarith
  have hrhs_pos :
      0 < α_v ^ 4 * m_e ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * phaseSpace * radCorr := by
    have ha4 : 0 < α_v ^ 4 := pow_pos ew.alpha_v_pos 4
    have hm5 : 0 < m_e ^ 5 := pow_pos inst.me_pos 5
    exact mul_pos (mul_pos (mul_pos (mul_pos (mul_pos ha4 hm5) hvud) hgA_pos) inst.phaseSpace_pos)
      inst.radCorr_pos
  have hden_pos : 0 < 4 * p ^ 3 * hbar * m_p ^ 4 := by
    have hp3 : 0 < p ^ 3 := pow_pos inst.period_pos 3
    have hmp4 : 0 < m_p ^ 4 := pow_pos inst.mp_pos 4
    have h4p : 0 < 4 * p ^ 3 := mul_pos (by norm_num) hp3
    exact mul_pos (mul_pos h4p inst.hbar_pos) hmp4
  have hgam_pos : 0 < gamma_n := by
    by_contra hle
    push_neg at hle
    have hprod_nonpos : gamma_n * (4 * p ^ 3 * hbar * m_p ^ 4) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hden_pos.le
    linarith [inst.fermi_rate_law]
  have htau_pos : 0 < tau_n := by
    by_contra hle
    push_neg at hle
    have hprod_nonpos : tau_n * gamma_n ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hgam_pos.le
    linarith [inst.lifetime_inv_rate]
  have hinv_law :
      tau_n * (α_v ^ 4 * m_e ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * phaseSpace * radCorr) =
        4 * p ^ 3 * hbar * m_p ^ 4 := by
    rw [← inst.fermi_rate_law]
    calc
      tau_n * (gamma_n * (4 * p ^ 3 * hbar * m_p ^ 4))
          = (tau_n * gamma_n) * (4 * p ^ 3 * hbar * m_p ^ 4) := by ring
      _ = 1 * (4 * p ^ 3 * hbar * m_p ^ 4) := by rw [inst.lifetime_inv_rate]
      _ = 4 * p ^ 3 * hbar * m_p ^ 4 := by ring
  exact ⟨hcub, hgam_pos, htau_pos, hinv_law⟩

/-- **Constructive consistency witness `trivialModel` over `ℚ` (`def`, NEVER `instance`):**
Exhibits an explicit positive rational tuple `(p, q = 2, α_v = 1/1000000, ...)` over `ℚ` (`0 ℝ`)
simultaneously satisfying `ElectroweakVevFixedPointClassP` and `NeutronLifetimeWeakBridgeClass`. -/
noncomputable def trivialModelNeutronLifetimeWeakBridge :
    ∃ (p : ℚ) (q : ℚˣ) (α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n : ℚ)
      (_ : ElectroweakVevFixedPointClassPR p (q : ℚ) α_v),
      NeutronLifetimeWeakBridgeClass ℚ p q α_v m_e m_p phaseSpace radCorr hbar tau_n gamma_n := by
  let q : ℚˣ := Units.mk0 2 (by norm_num)
  let α_v : ℚ := 1 / 1000000
  let numP : ℚ := 1 - α_v * (QOU.QInteger.qIntBal (q : ℚ) 2 / 8) * (1 - (hbarQ (q : ℚ)) ^ 2 * α_v)
  let denP : ℚ := 1 / α_v - ewDressedTreeComplexity (q : ℚ)
  let p : ℚ := numP / denP
  have hnumP_pos : 0 < numP := by
    dsimp only [numP, α_v, q]
    unfold hbarQ QStep.stepBwd
    rw [QOU.QInteger.qIntBal_def]
    norm_num
  have hdenP_pos : 0 < denP := by
    dsimp only [denP, α_v, q]
    unfold ewDressedTreeComplexity ewBareCrossingComplexity
    rw [QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def,
        QOU.QInteger.qIntBal_def, QOU.QInteger.qIntBal_def]
    norm_num
  have hp_pos : 0 < p := div_pos hnumP_pos hdenP_pos
  have hp_ne : p ≠ 0 := hp_pos.ne'
  have hfp : IsElectroweakVevFixedPointP p (q : ℚ) α_v := by
    unfold IsElectroweakVevFixedPointP ewFixedPointConstP ewHabiroNormP
    rw [ewBringZeroModeP_eq_one_div_p hp_ne]
    have hdiv : 1 / p = denP / numP := by
      dsimp only [p]
      field_simp [hnumP_pos.ne', hdenP_pos.ne']
    have h1 :
        1 / p - α_v * (QOU.QInteger.qIntBal (q : ℚ) 2 / (8 * p)) *
            (1 - (hbarQ (q : ℚ)) ^ 2 * α_v) =
          (1 / p) * numP := by
      dsimp only [numP]
      field_simp [hp_ne]
    calc
      1 / α_v = ewDressedTreeComplexity (q : ℚ) + denP := by
        dsimp only [denP]; ring
      _ = ewDressedTreeComplexity (q : ℚ) + (denP / numP) * numP := by
        rw [div_mul_cancel₀ _ hnumP_pos.ne']
      _ = ewDressedTreeComplexity (q : ℚ) + (1 / p) * numP := by
        rw [← hdiv]
      _ = ewDressedTreeComplexity (q : ℚ) + 1 / p -
            α_v * (QOU.QInteger.qIntBal (q : ℚ) 2 / (8 * p)) *
              (1 - (hbarQ (q : ℚ)) ^ 2 * α_v) := by
        linarith [h1]
  let ewInstF : ElectroweakVevFixedPointClassP p (q : ℚ) α_v :=
    { alpha_v_pos := by dsimp only [α_v]; norm_num
      fixed_point := hfp }
  have ewInst : ElectroweakVevFixedPointClassPR p (q : ℚ) α_v :=
    (electroweakVevFixedPointClassPR_iff p (q : ℚ) α_v).mpr ewInstF
  let rhs : ℚ := α_v ^ 4 * 1 ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * 1 * 1
  let lhsDen : ℚ := 4 * p ^ 3 * 1 * 1 ^ 4
  let gamma_n : ℚ := rhs / lhsDen
  let tau_n : ℚ := lhsDen / rhs
  have hq_pos : 0 < (q : ℚ) := by dsimp only [q]; norm_num
  have hvud_pos : 0 < vUdSq q := (cabibbo_cayley_ordered_unitarity q hq_pos
    (qTwoUnit_pos_and_cabibboCayleyDen_pos q hq_pos).2.ne'.isUnit).2.2.1
  have hrhs_pos : 0 < rhs := by
    dsimp only [rhs]
    have ha4 : 0 < α_v ^ 4 := by dsimp only [α_v]; norm_num
    have hgA : 0 < 1 + 3 * (gAZero q) ^ 2 := by positivity
    positivity
  have hlhsDen_pos : 0 < lhsDen := by
    dsimp only [lhsDen]
    positivity
  refine ⟨p, q, α_v, 1, 1, 1, 1, 1, tau_n, gamma_n, ewInst, ?_⟩
  refine
    { period_pos := hp_pos
      q_pos := hq_pos
      me_pos := one_pos
      mp_pos := one_pos
      phaseSpace_pos := one_pos
      radCorr_pos := one_pos
      hbar_pos := one_pos
      fermi_rate_law := by
        dsimp only [gamma_n, lhsDen, rhs]
        exact div_mul_cancel₀ rhs hlhsDen_pos.ne'
      lifetime_inv_rate := by
        dsimp only [tau_n, gamma_n]
        field_simp [hrhs_pos.ne', hlhsDen_pos.ne'] }

end QOU.StandardModel
