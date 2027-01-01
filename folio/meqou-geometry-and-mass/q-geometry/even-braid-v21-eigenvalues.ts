import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-braid-v21-eigenvalues",
  renamedFrom: ["prop:unit-modulus-eigenvalue"],
  title: "Eigenvalues of even braids on $V_{(2,1)}$ and the Borromean trace",
  uses: [
    "prop:borromean-markov-trace-closed-form",
    "meqou-foundations:prop:hoefsmit-binding-amplitude",
  ],
  proofs: ["prf:even-braid-v21-eigenvalues"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.unit_modulus_eigenvalue_package",
    validation: "leanok",
  },
  tags: ["eigenvalue", "unit-modulus", "borromean", "wedderburn", "standard-rep"],
});
