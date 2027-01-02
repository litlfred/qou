import { remark } from "../../schema/builders";

export default remark({
  label: "rem:giant-dipole-resonances",
  title: "Giant dipole resonances from the symmetry energy",
  interprets: "meqou-standard-model:chap:nuclear-interactions",
  uses: [],
  cites: ["myers1977", "rocamaza2013", "danos1958", "okamoto1958", "berman1975", "birkhan2017", "tamii2011", "rocamaza2015"],
  tags: ["giant-dipole-resonance", "polarizability", "symmetry-energy", "comparison"],
  computation: {
    engine: "python",
    script: "computations/nuclear/nuclear_gdr_and_dipole_polarizability_probe.py",
    witness: ["computations/nuclear/nuclear-gdr-and-dipole-polarizability.witness.json"],
    status: "verified",
  },
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Replaces one sentence of the closing of the nuclear chapter (owner card 2027-01-02, \"Yes, keep the paragraph\"). Each statement was checked against QOU.Nuclear.NuclearGDRAndDipolePolarizabilityBridge and the witness. The old sentence gave neither the formulas that are assumed nor the number of versions computed. Audit: docs/audits/2026-12-30-nuclear-gdr-and-dipole-polarizability-audit.md." },
  ],
});
