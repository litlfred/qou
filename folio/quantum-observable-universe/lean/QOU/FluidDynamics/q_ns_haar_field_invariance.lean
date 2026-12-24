import CompactQuantumMetrics.OqSU2BudgetLittleQJacobi
import QOU.FluidDynamics.q_ns_block_ladder

/-!
# QOU.FluidDynamics.q_ns_haar_field_invariance — `h ∘ X₊ = 0` and `h ∘ X₋ = 0` on the
# blocks that the integration by parts uses

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`), triad front.

The off-diagonal fields `X₊`, `X₋` of `OqSU2OffDiagonal` move torus weight. The Haar state
reads only weight zero. So `h(X₊ x) = 0` is automatic unless `X₊ x` has weight zero, and
`h(X₋ x) = 0` is automatic unless `X₋ x` has weight zero. This file proves both on every
block where `X₊ x` or `X₋ x` can land in weight zero, among the blocks the corpus has:

| `x` in | `X₊ x` in | `h(X₊ x) = 0` | `X₋ x` in | `h(X₋ x) = 0` |
|---|---|---|---|---|
| `K[ζ]` | `αγ · K[ζ]` | weight (`haarState_fieldPlus_ev`) | `βδ · K[ζ]` | weight (`haarState_fieldMinus_ev`) |
| `βδ · K[ζ]` | `K[ζ]` | `h(L ζ^{k+1}) = 0` (`haarState_fieldPlus_ev_betaDelta`) | — | — |
| `αγ · K[ζ]` | — | — | `K[ζ]` | moment identity (`haarState_fieldMinus_ev_alphaGamma`) |

Here `ζ = βγ`. The `βδ` row uses that `ζ^k βδ` is a multiple of `X₋ ζ^{k+1}`, so
`h(X₊(ζ^k βδ))` is a multiple of `h(L ζ^{k+1})`, which is zero (`haarState_lap_const`).
The `αγ` row is a direct computation with the Jackson moments `h(ζ^m) = (−q)^m/[m+1]_{q²}`,
using `βδ · αγ = ζ + q⁻¹ ζ²` (`betaDelta_alphaGamma`).

Hypotheses. `K` is a commutative ring. `hq1 : IsUnit ((q : K) - 1)` is used only to make a
torus automorphism act on the weight vectors `αγ`, `βδ` by a scalar other than `1`.
`hq : ∀ n, IsUnit (qSqNum q n)` is the invertibility of `[n+1]_{q²}` that every Haar moment
needs. Over a field these read `q ≠ 1` and `[n+1]_{q²} ≠ 0`.

## Not established

* `h ∘ X₊ = 0` on the whole algebra is **not proved in this file**. It is now proved in
  `q_ns_haar_field_invariance_full` (`haarState_fieldPlus_eq_zero`,
  `haarState_fieldMinus_eq_zero`, for `q` not a root of unity), from the PBW basis of
  `CompactQuantumMetrics.OqSU2PBW` and the block lemmas below. The full invariance
  `(id ⊗ h)Δ = h(·)1` is still open.
  The rows above are exactly the blocks that `q_ns_block_weight_lap` and
  `q_ns_block_ladder` produce at block index `0` and `±1`.
* The blocks `(αγ)^s K[ζ]`, `(βδ)^s K[ζ]` for `s ≥ 2`, whose image under `X∓` has weight
  `±2(s − 1) ≠ 0` and so pairs to zero for the same weight reason; that is not stated here.
* Any link to the q-NS advection term: the corpus defines no `∇_q` on `O_q(SU(2))`.

Everything is algebraic, so the file stays out of `QOU/Transcendental/`. No empirical
value enters any proof.

-- Ref: [woronowicz1987-twisted-su2] (the relations and Haar state of `S_μU(2)`)
-- Ref: [leitner2026] (`conj:regularity-breakdown`)
-/

namespace QOU.FluidDynamics.HaarFieldInvariance

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.FluidDynamics.BlockLadder

variable {K : Type*} [CommRing K] (q : Kˣ)

/-! ## Weight: the Haar state kills `αγ · K[ζ]` and `βδ · K[ζ]` -/

theorem torus_alphaGamma (u b : Kˣ) :
    torusScaleAlgHom q u b (α q * γ q) = ((u : K) * ((b⁻¹ : Kˣ) : K)) • (α q * γ q) := by
  simp only [map_mul, torusScaleAlgHom, liftQuadruple_alpha, liftQuadruple_gamma,
    smul_mul_smul_comm]

theorem torus_betaDelta (u b : Kˣ) :
    torusScaleAlgHom q u b (β q * δ q) = ((b : K) * ((u⁻¹ : Kˣ) : K)) • (β q * δ q) := by
  simp only [map_mul, torusScaleAlgHom, liftQuadruple_beta, liftQuadruple_delta,
    smul_mul_smul_comm]

/-- `h(ζ^m · αγ) = 0` for `q − 1` a unit: `αγ` has nonzero torus weight. -/
theorem haarState_zeta_pow_alphaGamma (hq1 : IsUnit ((q : K) - 1)) (m : ℕ) :
    haarState q (zetaB q ^ m * (α q * γ q)) = 0 := by
  have h := haarState_torus q q 1 (zetaB q ^ m * (α q * γ q))
  rw [map_mul, map_pow, torus_zeta, torus_alphaGamma, mul_smul_comm, map_smul,
    smul_eq_mul] at h
  have h' : ((q : K) - 1) * haarState q (zetaB q ^ m * (α q * γ q)) = 0 := by
    simp only [inv_one, Units.val_one, mul_one] at h
    linear_combination h
  exact hq1.mul_right_eq_zero.mp h'

/-- `h(ζ^m · βδ) = 0` for `q − 1` a unit: `βδ` has nonzero torus weight. -/
theorem haarState_zeta_pow_betaDelta (hq1 : IsUnit ((q : K) - 1)) (m : ℕ) :
    haarState q (zetaB q ^ m * (β q * δ q)) = 0 := by
  have h := haarState_torus q 1 q (zetaB q ^ m * (β q * δ q))
  rw [map_mul, map_pow, torus_zeta, torus_betaDelta, mul_smul_comm, map_smul,
    smul_eq_mul] at h
  have h' : ((q : K) - 1) * haarState q (zetaB q ^ m * (β q * δ q)) = 0 := by
    simp only [inv_one, Units.val_one, mul_one] at h
    linear_combination h
  exact hq1.mul_right_eq_zero.mp h'

/-! ## The Cartan block `K[ζ]` -/

theorem haarState_fieldPlus_zeta_pow (hq1 : IsUnit ((q : K) - 1)) (k : ℕ) :
    haarState q (fieldPlus q (zetaB q ^ k)) = 0 := by
  rcases k with _ | k
  · rw [pow_zero, fieldPlus_one, map_zero]
  · rw [fieldPlus_zeta_pow, map_smul, haarState_zeta_pow_alphaGamma q hq1, smul_zero]

theorem haarState_fieldMinus_zeta_pow (hq1 : IsUnit ((q : K) - 1)) (k : ℕ) :
    haarState q (fieldMinus q (zetaB q ^ k)) = 0 := by
  rcases k with _ | k
  · rw [pow_zero, fieldMinus_one, map_zero]
  · rw [fieldMinus_zeta_pow, map_smul, haarState_zeta_pow_betaDelta q hq1, smul_zero]

/-- **`h ∘ X₊ = 0` on `K[ζ]`.** -/
theorem haarState_fieldPlus_ev (hq1 : IsUnit ((q : K) - 1)) (P : Polynomial K) :
    haarState q (fieldPlus q (ev q P)) = 0 := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, map_add, map_add, h₁, h₂, add_zero]
  | monomial n c =>
    rw [ev_monomial, map_smul, map_smul, haarState_fieldPlus_zeta_pow q hq1, smul_zero]

/-- **`h ∘ X₋ = 0` on `K[ζ]`.** -/
theorem haarState_fieldMinus_ev (hq1 : IsUnit ((q : K) - 1)) (P : Polynomial K) :
    haarState q (fieldMinus q (ev q P)) = 0 := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, map_add, map_add, h₁, h₂, add_zero]
  | monomial n c =>
    rw [ev_monomial, map_smul, map_smul, haarState_fieldMinus_zeta_pow q hq1, smul_zero]

/-! ## The block `βδ · K[ζ]`: `h ∘ X₊ = 0` from `h(L ζ^{k+1}) = 0` -/

theorem haarState_fieldPlus_zeta_pow_betaDelta (hq : ∀ n, IsUnit (qSqNum q n)) (k : ℕ) :
    haarState q (fieldPlus q (zetaB q ^ k * (β q * δ q))) = 0 := by
  have hc : IsUnit (jk ((((q⁻¹ : Kˣ) : K)) * ((q⁻¹ : Kˣ) : K)) (k + 1)) := by
    rw [jk_inv_eq, ← qSqNum_eq_jk]
    exact (((q⁻¹).isUnit.mul (q⁻¹).isUnit).pow k).mul (hq k)
  have h := haarState_lap_const q hq (k + 1)
  rw [lap_apply, fieldMinus_zeta_pow, map_smul, map_smul, smul_eq_mul] at h
  exact hc.mul_right_eq_zero.mp h

/-- **`h ∘ X₊ = 0` on `βδ · K[ζ]`.** -/
theorem haarState_fieldPlus_ev_betaDelta (hq : ∀ n, IsUnit (qSqNum q n)) (P : Polynomial K) :
    haarState q (fieldPlus q (ev q P * (β q * δ q))) = 0 := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, add_mul, map_add, map_add, h₁, h₂, add_zero]
  | monomial n c =>
    rw [ev_monomial, smul_mul_assoc, map_smul, map_smul,
      haarState_fieldPlus_zeta_pow_betaDelta q hq, smul_zero]

/-! ## The block `αγ · K[ζ]`: `h ∘ X₋ = 0` from the Jackson moments -/

/-- `βδ · αγ = ζ + q⁻¹ ζ²`. -/
theorem betaDelta_alphaGamma :
    (β q * δ q) * (α q * γ q) =
      zetaB (R := K) q + (((q⁻¹ : Kˣ) : K)) • (zetaB q * zetaB q) := by
  have hda : δ q * α q = 1 + (((q⁻¹ : Kˣ) : K)) • zetaB (R := K) q := by
    rw [← rel_det_right q]; simp [zetaB]
  have hb : β q * zetaB (R := K) q * γ q = zetaB q * zetaB q := by
    simp only [zetaB, mul_assoc]
    rw [← mul_assoc (γ q) (β q), ← rel_bg, mul_assoc]
  calc β q * δ q * (α q * γ q) = β q * (δ q * α q) * γ q := by simp only [mul_assoc]
    _ = _ := by
      rw [hda, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, hb]
      rfl

theorem haarState_fieldMinus_zeta_pow_alphaGamma (hq : ∀ n, IsUnit (qSqNum q n)) (k : ℕ) :
    haarState q (fieldMinus q (zetaB q ^ k * (α q * γ q))) = 0 := by
  obtain ⟨ta, -, tg, -⟩ := field_twist_generators (R := K) q
  have htw : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ (α q * γ q) =
      ((((q⁻¹ : Kˣ) : K)) * ((q⁻¹ : Kˣ) : K)) • (α q * γ q) := by
    rw [map_mul, ta, tg, smul_mul_smul_comm]
  rw [field_leibniz, htw, fieldMinus_alphaGamma]
  rcases k with _ | m
  · rw [pow_zero, fieldMinus_one, zero_mul, zero_add, one_mul, map_add, map_smul,
      haarState_one, smul_eq_mul, ← pow_one (zetaB q), haarState_zetaB_pow]
    have eq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
    have e1 := Ring.mul_inverse_cancel _ (hq 1)
    have s1 : qSqNum q 1 = 1 + (q : K) ^ 2 := by
      simp only [qSqNum, Finset.sum_range_succ, Finset.sum_range_zero]; ring
    unfold haarMoment
    generalize Ring.inverse (qSqNum q 1) = i1 at e1 ⊢
    rw [s1] at e1
    linear_combination (-1 : K) * e1 - i1 * eq
  · rw [fieldMinus_zeta_pow, smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc,
      betaDelta_alphaGamma, mul_add, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
    simp only [← mul_assoc, ← pow_succ]
    simp only [map_add, map_smul, smul_eq_mul, haarState_zetaB_pow, haarMoment]
    have eq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := Units.mul_inv q
    have eZ : ((q : K) * q) ^ m * (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) ^ m = 1 := by
      rw [← mul_pow, show (q : K) * q * (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) =
        ((q : K) * ((q⁻¹ : Kˣ) : K)) * ((q : K) * ((q⁻¹ : Kˣ) : K)) by ring, eq, one_mul, one_pow]
    have hJ : jk (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) (m + 1) =
        (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) ^ m * qSqNum q m := by
      rw [jk_inv_eq, qSqNum_eq_jk]
    have s1 : qSqNum q (m + 1) = qSqNum q m + ((q : K) * q) ^ m * ((q : K) * q) := by
      rw [qSqNum_eq_jk, qSqNum_eq_jk, jk_succ, pow_succ]
    have s2 : qSqNum q (m + 1 + 1) =
        qSqNum q m + ((q : K) * q) ^ m * ((q : K) * q) + ((q : K) * q) ^ m * ((q : K) * q) ^ 2 := by
      rw [qSqNum_eq_jk, qSqNum_eq_jk, jk_succ, jk_succ, pow_succ, pow_succ, pow_succ]; ring
    have e1 := Ring.mul_inverse_cancel _ (hq (m + 1))
    have e2 := Ring.mul_inverse_cancel _ (hq (m + 1 + 1))
    rw [hJ, pow_succ (-(q : K)) (m + 1)]
    generalize Ring.inverse (qSqNum q (m + 1)) = i1 at e1 ⊢
    generalize Ring.inverse (qSqNum q (m + 1 + 1)) = i2 at e2 ⊢
    rw [s1] at e1
    rw [s2] at e2
    clear ta tg htw hJ s1 s2
    generalize qSqNum q m = A at *
    generalize ((q : K) * q) ^ m = Z at *
    generalize (((q⁻¹ : Kˣ) : K) * ((q⁻¹ : Kˣ) : K)) ^ m = W at *
    generalize (-(q : K)) ^ (m + 1) = nn at *
    generalize ((q⁻¹ : Kˣ) : K) = x at *
    clear hq
    generalize (q : K) = y at *
    linear_combination (-A*W*i2*nn*x^2 - W*Z*i1*nn*x*y - W*Z*i1*nn + W*Z*i2*nn*x*y^3 + W*Z*i2*nn*x*y +
        W*Z*i2*nn*y^2 + W*Z*i2*nn - i2*nn) * eq + (-i1*nn + i2*nn*y^2 + i2*nn) * eZ +
        (W*nn*x^2) * e1 + (-W*nn*x^2) * e2

/-- **`h ∘ X₋ = 0` on `αγ · K[ζ]`.** -/
theorem haarState_fieldMinus_ev_alphaGamma (hq : ∀ n, IsUnit (qSqNum q n)) (P : Polynomial K) :
    haarState q (fieldMinus q (ev q P * (α q * γ q))) = 0 := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => rw [map_add, add_mul, map_add, map_add, h₁, h₂, add_zero]
  | monomial n c =>
    rw [ev_monomial, smul_mul_assoc, map_smul, map_smul,
      haarState_fieldMinus_zeta_pow_alphaGamma q hq, smul_zero]

end QOU.FluidDynamics.HaarFieldInvariance
