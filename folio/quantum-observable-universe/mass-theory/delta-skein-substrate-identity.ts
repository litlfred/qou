import { remark } from "../../schema/builders";

export default remark({
  label: "rem:delta-skein-aether-identity",
  renamedFrom: ["rem:delta-skein-substrate-identity"],
  title:
    "Aether identity for the proton–neutron Skein difference $\\Delta S(n-p)$",
  interprets: "ident:borromean-baryon-mass-formula",
  computation: {
    engine: "mpmath",
    script:
      "computations/derive_m_baryon_volume_form.py",
    witness: [
      "computations/m-baryon-volume-form.witness.json",
      "computations/codata-masses.witness.json",
    ],
    status: "verified",
  },
  uses: [
    "ident:borromean-baryon-mass-formula",
    "conj:q-beta-spectral-bridge",
  ],
  cites: ["codata2022"],
  tags: [
    "borromean",
    "skein",
    "delta-s",
    "neutron-proton",
    "q-beta",
    "substrate-only",
    "no-fitting",
    "three-calibration",
    "common-scale",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"via the :refterm[aether]{#aether} $\\mathfrak{Q}_\\beta$ Form A, recorded in the witness file, with no calibration\". Value recorded in the block's computation witness." },
  ],
});
