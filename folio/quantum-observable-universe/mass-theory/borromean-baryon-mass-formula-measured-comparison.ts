import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-baryon-mass-formula-measured-comparison",
  interprets: "conj:borromean-baryon-mass-formula",
  title: "Measured comparison: the Borromean common term at the proton and the neutron",
  uses: ["conj:borromean-baryon-mass-formula"],
  cites: ["codata2022"],
  computation: {
    engine: "mpmath",
    script: "computations/derive_m_baryon_volume_form.py",
    witness: "computations/m-baryon-volume-form.witness.json",
    status: "verified",
  },
  tags: ["borromean", "baryon", "mass-formula", "measured-comparison"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Takes the 1015 ppm agreement, the two closure targets of the former Lean class BorromeanCommonScale (2.4599527869 from the proton, 2.4633436333 from the neutron) and the volume-form witness from conj:borromean-baryon-mass-formula, which is now symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"). Measured values are labelled inputs; no Lean." },
  ],
});
