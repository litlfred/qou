import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-pure-lk-zero-trichotomy",
  of: "prop:three-strand-pure-lk-zero-trichotomy",
  title: "Proof of a pure three-strand braid word of length at most six with all linking numbers zero is trivial or has triple linking number plus or minus one",
  lean: { ref: "qou:QOU.StandardModel.ThreeStrandPureBraidMilnor.vertexCube_mu" },
  uses: ["prop:three-strand-pure-lk-zero-trichotomy"],
});
