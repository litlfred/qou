import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-bundle-reflection-single-norm",
  renamedFrom: ["prf:left-right-one-coupling"],
  of: "prop:split-bundle-reflection-single-norm",
  title: "Proof: cross-block permutation with rank-$2$ reflection collapses a full $R^5$ bilinear form",
  uses: ["prop:split-bundle-reflection-single-norm", "prop:split-bundle-cross-symmetry-single-norm"],
});
