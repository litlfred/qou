import MathlibExt.DomainWallZeroMode
import QOU.Core.ReebStepReadings

/-!
# QOU.PreTranscription.T2N66ThermalCircleWall — the thermal circle does not replace the wall

Stage `T2`: a commutative ring, and an ordered one for the last two results.

N66 obtains one chiral species per fermion from Kaplan's domain wall: the root-weighted hopping
`S(q, z) = q z − q⁻¹ z⁻¹` runs along an extra direction with a boundary, and the half-chain carries
one zero mode, `φ m = φ 0 · q^{-2m}` (`DomainWallZeroMode.zeroMode_iff`).  The attack of
2026-12-22 asked whether the thermal circle of the Reeb grading (`def:reeb-thermal-circle`, closed
by the thermal step `σ_q = φ_{q⁻²}`) can be that extra direction, so that the boundary is no longer
chosen.  It cannot, and this file proves why:

1. `zeroMode_step`, `zeroModeMinus_step`: the two sublattice zero-mode equations advance by `q⁻²`
   and by `q²` per site.  These are the thermal multipliers at Reeb weights `+1` and `−1`.
2. `zeroMode_twisted`, `zeroModeMinus_twisted`: on a closed chain of `Ω` sites with twist `u`
   (`φ Ω = u · φ 0`), the `+` mode needs `φ 0 · (q^{-2Ω} − u) = 0`, the `−` mode
   `ψ 0 · (q^{2Ω} − u) = 0`.
3. `untwisted_no_zeroMode`: for `q > 1` in an ordered ring an untwisted closed chain (`u = 1`,
   `Ω ≥ 1`) has no nonzero zero mode of either chirality.
4. `thermal_twist_pairs`: with the thermal twist at weight `n`, `u = q^{-2n}`, the `+` mode lives
   only at `n = Ω` and the `−` mode only at `n = −Ω`.  Both occur, at opposite weights, so the
   thermal circle carries the chiral pair and no net chirality.

So closing the extra direction, twisted or not, gives back Nielsen–Ninomiya: the boundary of N66
stays a choice.  No measured value.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2N66ThermalCircleWall

open DomainWallZeroMode

section Ring

variable {R : Type*} [CommRing R]

/-- The other sublattice: `q⁻¹ ψ(m+1) = q ψ(m)`. -/
def IsZeroModeMinus (q : Rˣ) (ψ : ℕ → R) : Prop :=
  ∀ m, ((q⁻¹ : Rˣ) : R) * ψ (m + 1) = (q : R) * ψ m

/-- The `+` zero mode advances by the thermal multiplier `q⁻²` per site. -/
theorem zeroMode_step (q : Rˣ) (φ : ℕ → R) :
    IsZeroMode q φ ↔ ∀ m, φ (m + 1) = ((q⁻¹ : Rˣ) : R) ^ 2 * φ m := by
  have h1 : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  have h2 : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  constructor
  · intro h m
    linear_combination ((q⁻¹ : Rˣ) : R) * h m - φ (m + 1) * h1
  · intro h m
    linear_combination (q : R) * h m + (((q⁻¹ : Rˣ) : R) * φ m) * h2

/-- The `−` zero mode advances by `q²` per site. -/
theorem zeroModeMinus_step (q : Rˣ) (ψ : ℕ → R) :
    IsZeroModeMinus q ψ ↔ ∀ m, ψ (m + 1) = (q : R) ^ 2 * ψ m := by
  have h1 : ((q⁻¹ : Rˣ) : R) * (q : R) = 1 := q.inv_mul
  constructor
  · intro h m
    linear_combination (q : R) * h m - ψ (m + 1) * h1
  · intro h m
    linear_combination ((q⁻¹ : Rˣ) : R) * h m + ((q : R) * ψ m) * h1

theorem zeroModeMinus_iff (q : Rˣ) (ψ : ℕ → R) :
    IsZeroModeMinus q ψ ↔ ∀ m, ψ m = ψ 0 * (q : R) ^ (2 * m) := by
  rw [zeroModeMinus_step]
  constructor
  · intro h m
    induction m with
    | zero => simp
    | succ n ih => rw [h n, ih]; ring
  · intro h m
    rw [h (m + 1), h m]; ring

/-- A twisted closed chain of `Ω` sites: the `+` mode needs `φ 0 (q^{-2Ω} − u) = 0`. -/
theorem zeroMode_twisted (q : Rˣ) (φ : ℕ → R) (u : R) (Ω : ℕ) (h : IsZeroMode q φ)
    (hclose : φ Ω = u * φ 0) : φ 0 * (((q⁻¹ : Rˣ) : R) ^ (2 * Ω) - u) = 0 := by
  have := (zeroMode_iff q φ).1 h Ω
  linear_combination hclose.symm.trans this |>.symm

/-- A twisted closed chain of `Ω` sites: the `−` mode needs `ψ 0 (q^{2Ω} − u) = 0`. -/
theorem zeroModeMinus_twisted (q : Rˣ) (ψ : ℕ → R) (u : R) (Ω : ℕ) (h : IsZeroModeMinus q ψ)
    (hclose : ψ Ω = u * ψ 0) : ψ 0 * ((q : R) ^ (2 * Ω) - u) = 0 := by
  have := (zeroModeMinus_iff q ψ).1 h Ω
  linear_combination hclose.symm.trans this |>.symm

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `q^k = q^j` forces `k = j` for a unit above one. -/
theorem zpow_inj_of_one_lt {q : Kˣ} (hq : 1 < (q : K)) {k j : ℤ} (h : q ^ k = q ^ j) : k = j := by
  by_contra hne
  apply QOU.Core.ReebStepReadings.zpow_ne_one_of_one_lt hq (sub_ne_zero.mpr hne)
  rw [zpow_sub, h, mul_inv_cancel]

/-- **No zero mode on an untwisted closed chain** at real `q > 1`. -/
theorem untwisted_no_zeroMode {q : Kˣ} (hq : 1 < (q : K)) {Ω : ℕ} (hΩ : Ω ≠ 0)
    (φ ψ : ℕ → K) (hφ : IsZeroMode q φ) (hφc : φ Ω = φ 0)
    (hψ : IsZeroModeMinus q ψ) (hψc : ψ Ω = ψ 0) : φ 0 = 0 ∧ ψ 0 = 0 := by
  have h2 : 2 * Ω ≠ 0 := by omega
  have ne : ∀ k : ℤ, k ≠ 0 → ((q ^ k : Kˣ) : K) ≠ 1 := fun k hk h1 =>
    QOU.Core.ReebStepReadings.zpow_ne_one_of_one_lt hq hk (Units.val_eq_one.mp h1)
  constructor
  · have e := zeroMode_twisted q φ 1 Ω hφ (by rw [hφc, one_mul])
    rcases mul_eq_zero.1 e with h | h
    · exact h
    · exfalso
      apply ne (-((2 * Ω : ℕ) : ℤ)) (by push_cast; omega)
      rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
      exact sub_eq_zero.mp h
  · have e := zeroModeMinus_twisted q ψ 1 Ω hψ (by rw [hψc, one_mul])
    rcases mul_eq_zero.1 e with h | h
    · exact h
    · exfalso
      apply ne ((2 * Ω : ℕ) : ℤ) (by push_cast; omega)
      rw [zpow_natCast, Units.val_pow_eq_pow_val]
      exact sub_eq_zero.mp h

/-- **The thermal circle carries the chiral pair.**  With the thermal twist at weight `n`,
`u = q^{-2n}`, a closed chain of `Ω` sites carries a nonzero `+` mode only at `n = Ω`, a nonzero
`−` mode only at `n = −Ω`, and both occur there. -/
theorem thermal_twist_pairs {q : Kˣ} (hq : 1 < (q : K)) (Ω : ℕ) (n : ℤ) :
    ((∃ φ : ℕ → K, IsZeroMode q φ ∧ φ 0 ≠ 0 ∧ φ Ω = ((q ^ (-2 * n) : Kˣ) : K) * φ 0) ↔
        n = Ω) ∧
      ((∃ ψ : ℕ → K, IsZeroModeMinus q ψ ∧ ψ 0 ≠ 0 ∧ ψ Ω = ((q ^ (-2 * n) : Kˣ) : K) * ψ 0) ↔
        n = -Ω) := by
  have hplus : ((q⁻¹ : Kˣ) : K) ^ (2 * Ω) = ((q ^ (-2 * (Ω : ℤ)) : Kˣ) : K) := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
    rw [inv_pow, ← zpow_natCast, ← zpow_neg]; push_cast; ring_nf
  have hminus : (q : K) ^ (2 * Ω) = ((q ^ (-2 * (-(Ω : ℤ))) : Kˣ) : K) := by
    rw [← Units.val_pow_eq_pow_val]; congr 1
    rw [← zpow_natCast]; push_cast; ring_nf
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · rintro ⟨φ, hφ, h0, hc⟩
    have e := zeroMode_twisted q φ _ Ω hφ hc
    rcases mul_eq_zero.1 e with h | h
    · exact absurd h h0
    · rw [hplus, sub_eq_zero, Units.val_inj] at h
      have := zpow_inj_of_one_lt hq h
      omega
  · rintro rfl
    refine ⟨fun m => ((q⁻¹ : Kˣ) : K) ^ (2 * m), ?_, by simp, ?_⟩
    · exact (zeroMode_iff q _).2 (fun m => by simp)
    · simp only [mul_zero, pow_zero, mul_one]; exact hplus
  · rintro ⟨ψ, hψ, h0, hc⟩
    have e := zeroModeMinus_twisted q ψ _ Ω hψ hc
    rcases mul_eq_zero.1 e with h | h
    · exact absurd h h0
    · rw [hminus, sub_eq_zero, Units.val_inj] at h
      have := zpow_inj_of_one_lt hq h
      omega
  · rintro rfl
    refine ⟨fun m => (q : K) ^ (2 * m), ?_, by simp, ?_⟩
    · exact (zeroModeMinus_iff q _).2 (fun m => by simp)
    · simp only [mul_zero, pow_zero, mul_one]; exact hminus

end Ordered

end QOU.PreTranscription.T2N66ThermalCircleWall

#print axioms QOU.PreTranscription.T2N66ThermalCircleWall.untwisted_no_zeroMode
#print axioms QOU.PreTranscription.T2N66ThermalCircleWall.thermal_twist_pairs
