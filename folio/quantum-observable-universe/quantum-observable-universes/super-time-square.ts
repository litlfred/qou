import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:super-time-square",
  title: "The square of super time is the Casimir plus one",
  lean: {
    ref: "qou:QOU.QuantumGroup.SuperTime.super_time_square",
    validation: "not_checked",
  },
  uses: [
    "def:super-time",
  ],
  cites: ["kostant1999"],
  proofs: ["prf:super-time-square"],
  tags: ["time", "dirac", "twist", "casimir", "sl2"],
});
