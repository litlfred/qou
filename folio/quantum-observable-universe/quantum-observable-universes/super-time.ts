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
});
