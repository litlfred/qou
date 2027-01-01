import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-bundle-cross-symmetry-single-norm",
  renamedFrom: ["prf:one-more-strand-symmetry"],
  of: "prop:split-bundle-cross-symmetry-single-norm",
  title: "Proof: one cross-block permutation fixes a single bilinear norm on $V_0$",
  uses: ["prop:split-bundle-cross-symmetry-single-norm"],
});
