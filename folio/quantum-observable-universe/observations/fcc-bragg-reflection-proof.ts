import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-bragg-reflection",
  of: "prop:fcc-bragg-reflection",
  title: "Proof of Bragg reflection from the face-centred cubic lattice",
  uses: ["prop:fcc-bragg-reflection"],
  lean: {
    ref: "qou:QOU.Core.FccBragg.laueAmp_fcc",
  },
});
