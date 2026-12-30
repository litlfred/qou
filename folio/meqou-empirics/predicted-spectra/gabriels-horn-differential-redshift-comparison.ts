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
});
