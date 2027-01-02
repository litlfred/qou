/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:isobaric-perturbation-wigner-and-atomic-rearrangement`

Re-exports the bundled Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` theorem statement for
[`thm:isobaric-perturbation-wigner-and-atomic-rearrangement`](isobaric-perturbation-wigner-and-atomic-rearrangement.md)
from [`QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement`](../../quantum-observable-universe/lean/QOU/Nuclear/IsobaricPerturbationWignerAndAtomicRearrangement.lean)
with zero matrix imports, zero field classes, zero division, zero classical tactics, and zero transcendental imports.

-- Ref: [leitner2026] thm:isobaric-perturbation-wigner-and-atomic-rearrangement — content block
-/

namespace QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangementBlock

open QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement

/-- Bundled Stage-`T2` witness for `thm:isobaric-perturbation-wigner-and-atomic-rearrangement`. -/
theorem thm_isobaric_perturbation_wigner_and_atomic_rearrangement
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (volTerm surfTerm strutinskySmoothA : ℕ → R) (isoZN : ℕ → ℕ → ℕ → R)
    (Z N : ℕ) (hZ : 1 ≤ Z) (hN : 1 ≤ N)
    (Z_z N_z : ℤ) (hI : 2 ≤ N_z - Z_z)
    (a_sym w_tet sqA_inv thetaEffSq : R)
    (hw : 0 < w_tet) (hs : 0 < sqA_inv) (hth0 : 0 ≤ thetaEffSq) (hth1 : thetaEffSq < 1)
    (m_p m_n m_e dm_np Q_n B_parent B_daughter E_h c_num c_den r0 r1 : R)
    (B_e : ℕ → R)
    (hdm : dm_np = m_n - m_p) (hqn : Q_n = dm_np - m_e)
    (hEh : 0 < E_h) (hcden : 0 < c_den) (hctf : c_den ≤ 2 * c_num)
    (hr0_pos : 0 < r0) (hr1_pos : 0 < r1)
    (hr0_cube : r0 ^ 3 = (Z : R)) (hr1_cube : r1 ^ 3 = ((Z + 1 : ℕ) : R)) :
    (sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN (Z + 1) (N - 1) -
        sharedCoreTotalBinding (macroscopicCoreA volTerm surfTerm strutinskySmoothA) isoZN Z N =
      isoZN (Z + N) (Z + 1) (N - 1) - isoZN (Z + N) Z N) ∧
    (wignerSU4Casimir (R := R) (Z_z - 2) (N_z - 2) = wignerSU4Casimir (R := R) Z_z N_z ∧
      ((-a_sym * wignerSU4Casimir (R := R) (Z_z - 2) (N_z - 2)) +
        (-a_sym * wignerSU4Casimir (R := R) 2 2) -
        (-a_sym * wignerSU4Casimir (R := R) Z_z N_z)) = 0 ∧
      parabolaSymCasimir (R := R) Z_z N_z - parabolaSymCasimir (R := R) (Z_z + 1) (N_z - 1) =
        4 * (((Int.natAbs (N_z - Z_z) : ℕ) : R) - 1) ∧
      wignerSU4Casimir (R := R) Z_z N_z - wignerSU4Casimir (R := R) (Z_z + 1) (N_z - 1) =
        4 * (((Int.natAbs (N_z - Z_z) : ℕ) : R) - 1) + 8) ∧
    ((racahSeniorityCleared4 w_tet 6 7 1 + racahSeniorityCleared4 w_tet 6 5 1) -
        2 * racahSeniorityCleared4 w_tet 6 6 0 = 28 * w_tet ∧
      6 * w_tet * sqA_inv < lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ∧
      lipkinNogamiDeformedCleared2 w_tet sqA_inv thetaEffSq ≤ 7 * w_tet * sqA_inv) ∧
    (neutralAtomicMass m_p m_n m_e Z N B_parent (B_e Z) -
        neutralAtomicMass m_p m_n m_e (Z + 1) (N - 1) B_daughter (B_e (Z + 1)) =
      (Q_n + (B_daughter - B_parent)) + (B_e (Z + 1) - B_e Z) ∧
      0 < tfsAtomicCleared2 E_h c_num c_den r1 - tfsAtomicCleared2 E_h c_num c_den r0) :=
  isobaric_perturbation_wigner_and_atomic_rearrangement_package
    volTerm surfTerm strutinskySmoothA isoZN Z N hZ hN Z_z N_z hI
    a_sym w_tet sqA_inv thetaEffSq hw hs hth0 hth1
    m_p m_n m_e dm_np Q_n B_parent B_daughter E_h c_num c_den r0 r1 B_e
    hdm hqn hEh hcden hctf hr0_pos hr1_pos hr0_cube hr1_cube

end QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangementBlock
