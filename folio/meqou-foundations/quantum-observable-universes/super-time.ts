import { definition } from "../../schema/builders";

export default definition({
  label: "def:super-time",
  title: "Super time of a particle",
  lean: {
    ref: "qou:QOU.QuantumGroup.SuperTime.dirac",
    validation: "not_checked",
  },
  defines: ["super-time"],
  uses: [
    "def:categorical-time",
    "prop:twist-symmetric-power",
  ],
  cites: ["kostant1999"],
  tags: ["time", "dirac", "twist", "casimir", "sl2"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body: "17:41Z time-terminology cleanup: replaced prose 'super time' with 'Dirac clock generator' and added explicit distinction among intra-aeon Reeb clock (modular time), discrete process time (T-steps), and trans-aeon aeon time (epoch parameter). All stable identifiers (label def:super-time, defines ['super-time'], title, lean.ref QOU.QuantumGroup.SuperTime.dirac, and .jsonld) preserved intact.",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
  ],
});
