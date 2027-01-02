import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gabriels-horn-differential-redshift",
  title:
    "Differential q-redshift, conformal lapse cancellation, and Gabriel's-horn throat conservation",
  lean: {
    ref: "qou:QOU.Observations.GabrielsHornDifferentialRedshift.gabriels_horn_differential_redshift_package",
  },
  proofs: ["prf:gabriels-horn-differential-redshift-proof"],
  computation: {
    engine: "mpmath",
    script: "computations/cosmology/jwst_lrd_q_throat_95dps.py",
    witness: "computations/cosmology/jwst-lrd-q-throat.witness.json",
    status: "verified",
  },
  uses: ["thm:gauge-conformal-invariance"],
  tags: [
    "jwst",
    "little-red-dots",
    "differential-redshift",
    "gabriels-horn",
    "conformal-shift",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-09",
      body: "Backed by Stage-T2 module QOU/Observations/GabrielsHornDifferentialRedshift.lean (0 sorry, 0 axiom, 0 Matrix, 0 Real, 0 field division) and 95-dps witness computations/cosmology/jwst-lrd-q-throat.witness.json (qou-lr2s).",
    },
  ],
});
