/-
A3 (electron count) and A4 (Habiro membership of the tower), 2026-12-18.
Mathlib-only, ring-first: a commutative ring with q and an explicit inverse qi (q * qi = 1),
explicit inverses for 2q - 1 and 3; no Field. The non-unit facts are proved by ring maps to ZMod p.
-/
import Mathlib.Tactic
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Data.ZMod.Basic

set_option linter.unusedSimpArgs false

open Polynomial

namespace QOU.Nuclear.NPElectronCountHabiro

section Ring
variable {A : Type*} [CommRing A] (q qi : A)

/-- quantum integers -/
def two : A := q + qi
def four : A := q ^ 3 + q + qi + qi ^ 3
def h : A := q - qi
def mrw : A := two q qi * h q qi * qi ^ 2
def mfree : A := qi ^ 4 * two q qi ^ 2
def classMass : A := qi ^ 3 * four q qi

variable {q qi}

/-- P3.1: the Hopf class mass splits into rewrite and free channels; the free channel is the
framed split two-unlink, value [2]². -/
theorem skein_split (hq : q * qi = 1) : classMass q qi = mrw q qi + mfree q qi := by
  unfold classMass mrw mfree two four h
  linear_combination (qi ^ 2 * (q - 2 * qi) * (q + qi)) * hq

/-- [4] = [2]([2]² − 2), so [4]/[2] = [2]² − 2. -/
theorem four_eq (hq : q * qi = 1) : four q qi = two q qi * (two q qi ^ 2 - 2) := by
  unfold four two; linear_combination (-3 * (q + qi)) * hq

/-- P3.2: K-weighted trace of the identity on V⊗V is [2]² (the plain trace is 4). -/
theorem trKK (hq : q * qi = 1) : q ^ 2 + 1 + 1 + qi ^ 2 = two q qi ^ 2 := by
  unfold two; linear_combination (-2) * hq

/-- P3.3: the right partial quantum trace of Ř² is the scalar q³ + qi on V; framed by qi⁴ and
multiplied by dim_q V = [2] it gives the class mass. So the opened Hopf link is class mass / [2]. -/
theorem open_hopf (hq : q * qi = 1) :
    qi ^ 4 * (q ^ 3 + qi) * two q qi = classMass q qi := by
  unfold classMass two four
  linear_combination (qi ^ 3 * (q + qi) * (q ^ 2 + 1)) * hq

/-- P3.8: [4] is q³ times the class mass (the achiral electron mass), not a state count. -/
theorem four_eq_q3_classMass (hq : q * qi = 1) : four q qi = q ^ 3 * classMass q qi := by
  unfold classMass
  have h3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  linear_combination (-(four q qi)) * h3

/-- The cell with count [2]²: h·[2]² = m_rw · ([2] q²), so cell([2]²) = [2] q² (t/3) T. -/
theorem cell_two_sq (hq : q * qi = 1) :
    h q qi * two q qi ^ 2 = mrw q qi * (two q qi * q ^ 2) := by
  unfold mrw two h
  linear_combination (-(q - qi) * (q + qi) ^ 2 * (q * qi + 1)) * hq

/-- P3.5: the pivotal-unital rule U2 (divide by Tr(K|W) = 3q^{±1}) kills the nucleon split. -/
theorem U2_split_zero (t i3 : A) :
    q * t * (i3 * qi) - qi * t * (i3 * q) = 0 := by ring

/-- P3.4: the classical rule U1 (divide by dim W = 3) keeps it: (q − qi) t / 3. -/
theorem U1_split (t i3 : A) : q * t * i3 - qi * t * i3 = h q qi * t * i3 := by
  unfold h; ring

/-- A4, P4.1: T = q² s with s (2q − 1) = 1; T⁻¹ = (2q − 1) qi² = 1 − ħ², ħ = 1 − qi; T T⁻¹ = 1. -/
theorem Tinv_eq (hq : q * qi = 1) : (2 * q - 1) * qi ^ 2 = 1 - (1 - qi) ^ 2 := by
  linear_combination (2 * qi) * hq

theorem T_mul_Tinv (hq : q * qi = 1) (s : A) (hs : s * (2 * q - 1) = 1) :
    (q ^ 2 * s) * ((2 * q - 1) * qi ^ 2) = 1 := by
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  linear_combination (qi ^ 2 * q ^ 2) * hs + h2

end Ring

/-- A ring map to a nontrivial ring that kills `a` shows `a` is not a unit. -/
theorem not_isUnit_of_map_zero {A B : Type*} [CommRing A] [CommRing B] [Nontrivial B]
    (f : A →+* B) {a : A} (ha : f a = 0) : ¬ IsUnit a := by
  intro hu
  have := hu.map f
  rw [ha] at this
  exact not_isUnit_zero this

/-- P3.9 helper: [2]² is not 4 times a framing unit ±q^m (evaluate (q²+1)² = ±4 q^{m+2} at q = 2). -/
theorem twoSq_not_four_unit (k : ℕ) :
    (25 : ℤ) ≠ 4 * 2 ^ k ∧ (25 : ℤ) ≠ -(4 * 2 ^ k) ∧ (25 : ℤ) * 2 ^ k ≠ 4 ∧ (25 : ℤ) * 2 ^ k ≠ -4 := by
  have hp : (0 : ℤ) < 2 ^ k := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    have : (2 : ℤ) ∣ 25 := ⟨2 * 2 ^ k, by rw [h]; ring⟩
    omega
  · intro h; omega
  · intro h
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · simp at h
    · have : (2 : ℤ) ^ k ≥ 2 := by
        calc (2 : ℤ) ^ k ≥ 2 ^ 1 := pow_le_pow_right₀ (by norm_num) hk
          _ = 2 := by norm_num
      omega
  · intro h; omega

/-! A4: T(ζ) and 1/(3 − [2]) at roots of unity. Z[ζ_m] = AdjoinRoot of the cyclotomic polynomial;
a ring map to ZMod p sending ζ to 2⁻¹ (resp. to a root of x² − 3x + 1) kills the denominator. -/

instance : Fact (1 < 3) := ⟨by norm_num⟩
instance : Fact (1 < 5) := ⟨by norm_num⟩
instance : Fact (1 < 7) := ⟨by norm_num⟩
instance : Fact (1 < 11) := ⟨by norm_num⟩
instance : Fact (1 < 31) := ⟨by norm_num⟩

/-- ζ₂ = −1: 2ζ − 1 = −3 is not a unit in ℤ. -/
theorem m2_T : ¬ IsUnit (2 * (-1 : ℤ) - 1) :=
  not_isUnit_of_map_zero (Int.castRingHom (ZMod 3)) (by decide)

/-- ζ₂ = −1: ζ² − 3ζ + 1 = 5 is not a unit in ℤ. -/
theorem m2_F : ¬ IsUnit ((-1 : ℤ) ^ 2 - 3 * (-1) + 1) :=
  not_isUnit_of_map_zero (Int.castRingHom (ZMod 5)) (by decide)

noncomputable def phi3 : ℤ[X] := X ^ 2 + X + 1
noncomputable def phi4 : ℤ[X] := X ^ 2 + 1
noncomputable def phi5 : ℤ[X] := X ^ 4 + X ^ 3 + X ^ 2 + X + 1

/-- ζ₃: 2ζ − 1 has norm 7; the map ζ ↦ 4 ∈ ZMod 7 kills it. -/
theorem m3_T : ¬ IsUnit (2 * AdjoinRoot.root phi3 - 1) := by
  have hz : (phi3.map (Int.castRingHom (ZMod 7))).eval 4 = 0 := by
    simp [phi3]; decide
  let f := AdjoinRoot.lift (Int.castRingHom (ZMod 7)) 4 (by rwa [eval₂_eq_eval_map])
  exact not_isUnit_of_map_zero f (by
    simp only [f, map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, AdjoinRoot.lift_root]; decide)

/-- ζ₄: 2ζ − 1 has norm 5; ζ ↦ 3 ∈ ZMod 5. -/
theorem m4_T : ¬ IsUnit (2 * AdjoinRoot.root phi4 - 1) := by
  have hz : (phi4.map (Int.castRingHom (ZMod 5))).eval 3 = 0 := by
    simp [phi4]; decide
  let f := AdjoinRoot.lift (Int.castRingHom (ZMod 5)) 3 (by rwa [eval₂_eq_eval_map])
  exact not_isUnit_of_map_zero f (by
    simp only [f, map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, AdjoinRoot.lift_root]; decide)

/-- ζ₅: 2ζ − 1 has norm 31; ζ ↦ 16 ∈ ZMod 31. -/
theorem m5_T : ¬ IsUnit (2 * AdjoinRoot.root phi5 - 1) := by
  have hz : (phi5.map (Int.castRingHom (ZMod 31))).eval 16 = 0 := by
    simp [phi5]; decide
  let f := AdjoinRoot.lift (Int.castRingHom (ZMod 31)) 16 (by rwa [eval₂_eq_eval_map])
  exact not_isUnit_of_map_zero f (by
    simp only [f, map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, AdjoinRoot.lift_root]; decide)

/-- ζ₅: ζ² − 3ζ + 1 has norm L₅² = 121; ζ ↦ 9 ∈ ZMod 11. -/
theorem m5_F : ¬ IsUnit (AdjoinRoot.root phi5 ^ 2 - 3 * AdjoinRoot.root phi5 + 1) := by
  have hz : (phi5.map (Int.castRingHom (ZMod 11))).eval 9 = 0 := by
    simp [phi5]; decide
  let f := AdjoinRoot.lift (Int.castRingHom (ZMod 11)) 9 (by rwa [eval₂_eq_eval_map])
  exact not_isUnit_of_map_zero f (by
    simp only [f, map_sub, map_add, map_mul, map_pow, map_ofNat, map_one, AdjoinRoot.lift_root]; decide)

/-- P4.4: T⁻¹ = (2q − 1) qi² is not τ-invariant (q = 2, qi = 4 in ZMod 7), so it is no norm f·τf. -/
theorem Tinv_not_tau_invariant :
    ((2 * 2 - 1) * 4 ^ 2 : ZMod 7) ≠ (2 * 4 - 1) * 2 ^ 2 := by decide

end QOU.Nuclear.NPElectronCountHabiro

