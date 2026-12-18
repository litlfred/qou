import QOU.StandardModel.VacuumRingCarrierBridges
import HeckeTemperleyLieb.QIntegerCanonical
import MathlibExt.JonesTLPositivity
import QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator
import QOU.PreTranscription.T2KinkTwistDimension
import QOU.StandardModel.BornGnsTotalityChannelFusionAndGaloisCptN20N18N32
import QOU.MassTheory.MTower.KenyonLambdaDividedPower

/-!
# Carrier bridges, part 2: the Laurent q-integer, the remaining sequences, the sign-flipped ring

Continues `QOU.StandardModel.VacuumRingCarrierBridges` (owner rulings 2026-12-17: canonical
`u_n(δ)` is Mathlib's `Polynomial.Chebyshev.S`; the canonical aether ring is the coordinate-pair
ring `AetherExt K δ`). No existing statement is changed.

* `qIntBal_eq_chebU`: the Laurent quotient `qIntBal q n = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` equals
  `u_n(q + q⁻¹)` whenever `q` and `h = q − q⁻¹` are units.
* `qIntBal_one_ne_chebU_two`: at the classical point they differ. `qIntBal 1 n = 0` in every
  commutative ring (the quotient is `0/0`, read as `0`), while `u_n(2) = n`; so they disagree for
  every `n` that is nonzero in the ring. Replacing one carrier by the other is therefore a change
  of statement at `q = 1`, and the hypothesis "`h` is a unit" in `qIntBal_eq_chebU` cannot be
  dropped.
* `chebU_eq_qn`, `chebU_eq_qCheb`, `tlWeight_eq_chebU_succ`: three more copies of the recursion.
* `aetherQuadExtEquivNeg`, `aetherQuadExtEquiv`: the pair ring for `q² + δq + 1` is the canonical
  pair ring at `−δ` (identity on coordinates), and at `δ` after `q ↦ −q`.
* `lamAlgEquiv`: `LamAlg t = AdjoinRoot (X² − tX + 1)` is the canonical pair ring.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VacuumRingCarrierBridges

open QOU.PreTranscription
open QOU.PreTranscription.T2VacuumAetherHypothesisStrata (chebU chebS cheb_pullback_specialization)

variable {K : Type*} [CommRing K]

/-! ## The Laurent quotient -/

/-- **Agreement away from the branch locus.** If `q qi = 1` and `h = q − qi` is a unit (with
inverse `hi`), the Laurent quotient `qIntBal q n` is `u_n(q + qi)`. -/
theorem qIntBal_eq_chebU {q qi hi : K} (hq : q * qi = 1) (hh : (q - qi) * hi = 1) (n : ℕ) :
    QOU.QInteger.qIntBal q n = chebU (q + qi) n := by
  have e1 : Ring.inverse q = qi := by
    simpa using Ring.inverse_unit (Units.mkOfMulEqOne q qi hq)
  have e2 : Ring.inverse (q - qi) = hi := by
    simpa using Ring.inverse_unit (Units.mkOfMulEqOne (q - qi) hi hh)
  have hp := (cheb_pullback_specialization hq n).2.2
  show (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q) = chebU (q + qi) n
  rw [e1, e2, ← hp]
  linear_combination chebU (q + qi) n * hh

/-- `u_n(2) = n`: the value of the vacuum-ring sequence at the classical point. -/
theorem chebU_two (n : ℕ) : chebU (2 : K) n = (n : K) := by
  rw [chebU_eq_uCheb]
  exact VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb_at_two n

/-- The Laurent quotient vanishes at `q = 1` in every commutative ring. -/
theorem qIntBal_one (n : ℕ) : QOU.QInteger.qIntBal (1 : K) n = 0 := by
  show ((1 : K) ^ n - Ring.inverse 1 ^ n) * Ring.inverse (1 - Ring.inverse 1) = 0
  simp

/-- **Disagreement at the classical point.** At `q = 1` (so `δ = 2`) the Laurent quotient is `0`
and the vacuum-ring sequence is `n`; they differ for every `n` that is nonzero in `K`. -/
theorem qIntBal_one_ne_chebU_two (n : ℕ) (hn : (n : K) ≠ 0) :
    QOU.QInteger.qIntBal (1 : K) n ≠ chebU (2 : K) n := by
  rw [qIntBal_one, chebU_two]
  exact fun h => hn h.symm

/-! ## Three more copies of the recursion -/

private theorem chebU_eq_qn_aux (q qi : K) : ∀ n : ℕ,
    chebU (q + qi) n = QOU.PreTranscription.qn q qi n ∧
      chebU (q + qi) (n + 1) = QOU.PreTranscription.qn q qi (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show (q + qi) * chebU (q + qi) (k + 1) - chebU (q + qi) k
      = (q + qi) * QOU.PreTranscription.qn q qi (k + 1) - QOU.PreTranscription.qn q qi k
    rw [ih.1, ih.2]

/-- `qn q qi` of `T2KinkTwistDimension` is `u_n(q + qi)`. -/
theorem chebU_eq_qn (q qi : K) (n : ℕ) :
    chebU (q + qi) n = QOU.PreTranscription.qn q qi n :=
  (chebU_eq_qn_aux q qi n).1

private theorem chebU_eq_qCheb_aux (q qi : K) : ∀ n : ℕ,
    chebU (q + qi) n = QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb q qi n ∧
      chebU (q + qi) (n + 1)
        = QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb q qi (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show (q + qi) * chebU (q + qi) (k + 1) - chebU (q + qi) k
      = (q + qi) * QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb q qi (k + 1)
        - QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb q qi k
    rw [ih.1, ih.2]

/-- `qCheb q qi` of the crossing-energy module is `u_n(q + qi)`. -/
theorem chebU_eq_qCheb (q qi : K) (n : ℕ) :
    chebU (q + qi) n = QOU.EightfoldWay.CrossingEnergySecondOrderDiscriminator.qCheb q qi n :=
  (chebU_eq_qCheb_aux q qi n).1

private theorem tlWeight_eq_chebU_succ_aux (δ : K) : ∀ n : ℕ,
    TemperleyLieb.JonesPositivity.tlWeight δ n = chebU δ (n + 1) ∧
      TemperleyLieb.JonesPositivity.tlWeight δ (n + 1) = chebU δ (n + 2) := by
  intro n
  induction n with
  | zero =>
    refine ⟨rfl, ?_⟩
    show δ = δ * 1 - 0
    ring
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show δ * TemperleyLieb.JonesPositivity.tlWeight δ (k + 1)
        - TemperleyLieb.JonesPositivity.tlWeight δ k
      = δ * chebU δ (k + 2) - chebU δ (k + 1)
    rw [ih.1, ih.2]

/-- The Jones–Wenzl weight `d_k(δ)` is `u_{k+1}(δ)`. -/
theorem tlWeight_eq_chebU_succ (δ : K) (n : ℕ) :
    TemperleyLieb.JonesPositivity.tlWeight δ n = chebU δ (n + 1) :=
  (tlWeight_eq_chebU_succ_aux δ n).1

/-! ## The sign-flipped pair ring and `LamAlg` -/

/-- The pair ring for `q² + δq + 1` is the canonical pair ring at `−δ`, by the identity on
coordinates. -/
def aetherQuadExtEquivNeg (δ : K) :
    BornGnsTotalityChannelFusionAndGaloisCptN20N18N32.AetherQuadExt K δ ≃+*
      T2VacuumAetherHypothesisStrata.AetherExt K (-δ) where
  toFun x := ⟨x.c0, x.c1⟩
  invFun u := ⟨u.fst, u.snd⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' x y := by
    ext
    · rfl
    · show x.c0 * y.c1 + x.c1 * y.c0 - δ * x.c1 * y.c1
        = x.c0 * y.c1 + x.c1 * y.c0 + -δ * x.c1 * y.c1
      ring
  map_add' _ _ := rfl

/-- The pair ring for `q² + δq + 1` is the canonical pair ring at `δ` after `q ↦ −q`:
`⟨a, b⟩ ↦ ⟨a, −b⟩`. -/
def aetherQuadExtEquiv (δ : K) :
    BornGnsTotalityChannelFusionAndGaloisCptN20N18N32.AetherQuadExt K δ ≃+*
      T2VacuumAetherHypothesisStrata.AetherExt K δ where
  toFun x := ⟨x.c0, -x.c1⟩
  invFun u := ⟨u.fst, -u.snd⟩
  left_inv x := by ext <;> simp
  right_inv u := by ext <;> simp
  map_mul' x y := by
    ext
    · show x.c0 * y.c0 - x.c1 * y.c1 = x.c0 * y.c0 - -x.c1 * -y.c1
      ring
    · show -(x.c0 * y.c1 + x.c1 * y.c0 - δ * x.c1 * y.c1)
        = x.c0 * -y.c1 + -x.c1 * y.c0 + δ * -x.c1 * -y.c1
      ring
  map_add' x y := by
    ext
    · rfl
    · show -(x.c1 + y.c1) = -x.c1 + -y.c1
      ring

/-- `LamAlg t = AdjoinRoot (X² − tX + 1)` of the Kenyon module is the canonical pair ring. -/
noncomputable def lamAlgEquiv (t : K) :
    T2VacuumAetherHypothesisStrata.AetherExt K t ≃+*
      QOU.MTower.KenyonLambdaDividedPower.LamAlg t :=
  aetherExtEquivQuadExt t

end QOU.StandardModel.VacuumRingCarrierBridges
