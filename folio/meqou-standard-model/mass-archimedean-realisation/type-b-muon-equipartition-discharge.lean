/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TypeBMuonEquipartitionDischarge

set_option autoImplicit false

/-!
# Folio Block Lean Witness — `thm:type-b-muon-equipartition-discharge`

Re-exports the bundled Stage-`T2` `[CommRing R]` theorem statement for
[`thm:type-b-muon-equipartition-discharge`](type-b-muon-equipartition-discharge.md) from
[`QOU.StandardModel.TypeBMuonEquipartitionDischarge`](../../quantum-observable-universe/lean/QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean)
with zero coordinate-matrix imports, zero module/linear-map imports, zero field classes, and zero
transcendental imports.

-- Ref: [leitner2026] thm:type-b-muon-equipartition-discharge — content block
-/

namespace QOU.MassTheory.TypeBMuonEquipartitionDischargeBlock

open QOU.MassTheory.MuonN5ConnectorAndFrechet
open QOU.StandardModel.TypeBMuonEquipartitionDischarge

/-- Bundled Stage-`T2` witness for `thm:type-b-muon-equipartition-discharge`. -/
theorem thm_type_b_muon_equipartition_discharge
    {R : Type*} [CommRing R] (q : Rˣ) (z lambdaBor : R)
    (dkUnit_R dkUnit_G dkUnit_B : R)
    (dk_R dk_G dk_B : R)
    (a b xi dxi se smu dsmu stau dstau : R)
    (hz : z * ((q : R) ^ 2 + 1) = (q : R) ^ 3)
    (hZ3u_1 : dkUnit_G = dkUnit_R) (hZ3u_2 : dkUnit_B = dkUnit_R)
    (hCancelUnit :
      dkUnit_R + dkUnit_G + dkUnit_B + typeBReflectionDefectTrace ((q⁻¹ : Rˣ) : R) = 0)
    (hZ3_1 : dk_G = dk_R) (hZ3_2 : dk_B = dk_R)
    (hCancelBor :
      dk_R + dk_G + dk_B +
        (((q : R) - ((q⁻¹ : Rˣ) : R)) * z) *
          H3NF.trM3 z ((q : R) - ((q⁻¹ : Rˣ) : R))
            (H3NF.borromeanCoreV3 ((q : R) - ((q⁻¹ : Rˣ) : R)) - H3NF.one) *
          lambdaBor = 0)
    (hSimplePole :
      (DualJet.mkJet (q : R) 1 - 1) * DualJet.mkJet xi dxi = DualJet.mkJet (q : R) 1)
    (hKoideJet :
      koideClearedPoly (DualJet.const se) (DualJet.mkJet smu dsmu) (DualJet.mkJet stau dstau) = 0) :
    let qv : R := (q : R)
    let qi : R := ((q⁻¹ : Rˣ) : R)
    let h : R := qv - qi
    let v3m1 : H3NF R := H3NF.borromeanCoreV3 h - H3NF.one
    ((typeBSpinorT0 qv - Mat2.scalar (qv ^ 2)) * (typeBSpinorT0 qv - 1) = 0 ∧
     Mat2.det (typeBSpinorT0 qv) = qv ^ 2 ∧
     Mat2.tr (1 - typeBSpinorT0Inv qi) = 1 - qi ^ 2 ∧
     typeBReflectionDefectTrace qi = qi * h ∧
     (qv ^ 2 + 1) * Mat2.tr (1 - typeBSpinorT0Inv qi) = qv ^ 2 - qi ^ 2 ∧
     3 * dkUnit_R = -(1 - qi ^ 2)) ∧
    (H3NF.chi1D qv v3m1 = 0 ∧
     H3NF.chi1D (-qi) v3m1 = 0 ∧
     H3NF.chi21 qv qi v3m1 = -(h ^ 4 * (h ^ 2 + 3)) ∧
     (∀ x : H3NF R,
       (qv ^ 2 + 1) ^ 2 * H3NF.trM3 z h x =
         (qv ^ 4 + 1) * H3NF.chi1D qv x + qv ^ 2 * H3NF.chi21 qv qi x) ∧
     (qv ^ 2 + 1) ^ 2 * H3NF.trM3 z h v3m1 = qv ^ 2 * H3NF.chi21 qv qi v3m1) ∧
    ((qv ^ 2 + 1) * (h * z) = qv ^ 4 * Mat2.tr (1 - typeBSpinorT0Inv qi) ∧
     qv ^ 2 * (qv ^ 2 + 1) ^ 3 * ((h * z) * H3NF.trM3 z h v3m1) =
       (qv ^ 2 * Mat2.tr (1 - typeBSpinorT0Inv qi)) * (qv ^ 6 * H3NF.chi21 qv qi v3m1) ∧
     3 * dk_R = -(h ^ 5 * z * (z ^ 2 - h * z - 1)) * lambdaBor ∧
     qv ^ 2 * (qv ^ 2 + 1) ^ 3 * (3 * dk_R) =
       (qv ^ 2 - 1) ^ 5 * (qv ^ 4 + qv ^ 2 + 1) * lambdaBor) ∧
    ((a * xi) * b = (b * xi) * a ∧
     (qv - 1) ^ 2 * (xi - qv * dxi) = qv ^ 2 ∧
     3 * (se ^ 2 + smu ^ 2 + stau ^ 2) - 2 * (se + smu + stau) ^ 2 =
       koideClearedPoly se smu stau ∧
     (2 * stau - 4 * (se + smu)) * dstau = (4 * (se + stau) - 2 * smu) * dsmu) :=
  type_b_muon_equipartition_discharge_package q z lambdaBor dkUnit_R dkUnit_G dkUnit_B
    dk_R dk_G dk_B a b xi dxi se smu dsmu stau dstau hz hZ3u_1 hZ3u_2 hCancelUnit
    hZ3_1 hZ3_2 hCancelBor hSimplePole hKoideJet

end QOU.MassTheory.TypeBMuonEquipartitionDischargeBlock
