/-
  Why the Lamb self-energy has two vertices: photon-number parity of the Schur complement.

  Grade the atom-plus-field space by photon number. The bare part `H₀` keeps the grade, the
  coupling `V` changes it by one (the lepton response is affine in the photon amplitude,
  `LeptonPhotonResponse.response_expand`). Encode the grade parity by an involution `ε`
  (`ε² = 1`) commuting with `H₀` and anticommuting with `V`, and the no-photon block by a
  projector-like `P` fixed by `ε`. Then:

  * `parity_compression`: `P (z − H₀ − tV)⁻¹ P = P (z − H₀ + tV)⁻¹ P`, so the effective
    no-photon operator (the Schur complement onto that block) is even in `t`: an odd number of
    vertices never contributes;
  * `first_order_odd`: the one-vertex term `P G₀ V G₀ P` equals its own negative;
  * `one_photon_schur`: with only the no-photon and one-photon blocks, the Schur complement is
    `a − t² (b m c)`, exactly degree two.

  Ring-first: any ring `A`, any commutative ring `R`, no division, no order.
  Preregistration: computations/probes/lamb_two_vertex/PREREGISTRATION.md.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

namespace QOU.StandardModel.LambTwoVertex

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- Conjugating by the parity involution flips the sign of the coupling. -/
theorem parity_conj (ε Z H₀ V : A) (t : R) (hε : ε * ε = 1) (hZ : ε * Z = Z * ε)
    (hH : ε * H₀ = H₀ * ε) (hV : ε * V = -(V * ε)) :
    ε * (Z - H₀ - t • V) * ε = Z - H₀ + t • V := by
  have e1 : ε * Z * ε = Z := by rw [hZ, mul_assoc, hε, mul_one]
  have e2 : ε * H₀ * ε = H₀ := by rw [hH, mul_assoc, hε, mul_one]
  have e3 : ε * V * ε = -V := by rw [hV, neg_mul, mul_assoc, hε, mul_one]
  have e4 : ε * (t • V) * ε = t • (ε * V * ε) := by
    rw [mul_smul_comm, smul_mul_assoc]
  rw [mul_sub, mul_sub, sub_mul, sub_mul, e1, e2, e4, e3, smul_neg, sub_neg_eq_add]

/-- **Parity of the compressed resolvent.** If `u = z − H₀ − tV` and `u' = z − H₀ + tV` are
units and `ε u ε = u'`, the no-photon compressions of their inverses agree. -/
theorem parity_compression (ε P : A) (u u' : Aˣ) (hε : ε * ε = 1)
    (hconj : ε * (u : A) * ε = u') (hPε : P * ε = P) (hεP : ε * P = P) :
    P * ((u'⁻¹ : Aˣ) : A) * P = P * ((u⁻¹ : Aˣ) : A) * P := by
  have hinv : ((u'⁻¹ : Aˣ) : A) = ε * ((u⁻¹ : Aˣ) : A) * ε := by
    apply Units.inv_eq_of_mul_eq_one_right
    rw [← hconj]
    calc ε * (u : A) * ε * (ε * ((u⁻¹ : Aˣ) : A) * ε)
        = ε * (u : A) * (ε * ε) * ((u⁻¹ : Aˣ) : A) * ε := by noncomm_ring
      _ = ε * ((u : A) * ((u⁻¹ : Aˣ) : A)) * ε := by rw [hε]; noncomm_ring
      _ = 1 := by rw [Units.mul_inv, mul_one, hε]
  rw [hinv]
  calc P * (ε * ((u⁻¹ : Aˣ) : A) * ε) * P
      = (P * ε) * ((u⁻¹ : Aˣ) : A) * (ε * P) := by noncomm_ring
    _ = P * ((u⁻¹ : Aˣ) : A) * P := by rw [hPε, hεP]

/-- **The one-vertex term is odd.** -/
theorem first_order_odd (ε P G₀ V : A) (hG : ε * G₀ = G₀ * ε) (hV : ε * V = -(V * ε))
    (hPε : P * ε = P) (hεP : ε * P = P) :
    P * G₀ * V * G₀ * P = -(P * G₀ * V * G₀ * P) := by
  calc P * G₀ * V * G₀ * P
      = P * ε * G₀ * V * G₀ * P := by rw [hPε]
    _ = P * G₀ * (ε * V) * G₀ * P := by rw [mul_assoc P ε G₀, hG]; noncomm_ring
    _ = -(P * G₀ * V * (ε * G₀) * P) := by rw [hV]; noncomm_ring
    _ = -(P * G₀ * V * G₀ * (ε * P)) := by rw [hG]; noncomm_ring
    _ = -(P * G₀ * V * G₀ * P) := by rw [hεP]

/-- **One-photon truncation: exactly two vertices.** -/
theorem one_photon_schur (a b c m : A) (t : R) :
    a - (t • b) * m * (t • c) = a - t ^ 2 • (b * m * c) := by
  rw [smul_mul_assoc, smul_mul_assoc, mul_smul_comm, smul_smul, pow_two]

end QOU.StandardModel.LambTwoVertex
