import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gabriels-horn-differential-redshift-comparison",
  title:
    "Differential elasticity lever arms and zero-fit JWST Little Red Dot diagnostics",
  interprets: "meqou-standard-model:thm:gabriels-horn-differential-redshift",
  uses: [
    "meqou-standard-model:thm:gabriels-horn-differential-redshift",
    "conj:three-phase-balmer-cutoff",
  ],
  cites: ["matthee2024", "greene2024"],
  computation: {
    engine: "mpmath",
    script: "computations/cosmology/jwst_lrd_q_throat_95dps.py",
    witness: "computations/cosmology/jwst-lrd-q-throat.witness.json",
    status: "verified",
  },
  tags: [
    "jwst",
    "little-red-dots",
    "differential-redshift",
    "gabriels-horn",
    "precision-comparison",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21961 (QOU.StandardModel.JwstNeutralHydrogenCocoonShapeBridge; " +
        "witness jwst-lrd-cocoon-shape-reconstruction.witness.json): 27 SHA-256-verified DJA v4.5 " +
        "broad-line LRDs beat a static uniform spherical shell at 29.6 sigma (blue-pulled " +
        "accelerating radial outflow, 4x-7.4x blue wing) and 10.0 sigma (clumpy partial covering " +
        "C_f = 0.84-0.90 collapsing apparent tau_Ha/tau_Hb from 7.2494 to 1.02-1.73), while untied " +
        "Delta v_abs(Ha - Hb) = -13.1 +/- 20.4 km/s (-0.64 sigma) and 3D dipole (F = 0.32, p = 0.81) " +
        "confirm pure achromatic local kinematics (|A_QP^cocoon| < 0.143 eV).",
    },
  ],
});
