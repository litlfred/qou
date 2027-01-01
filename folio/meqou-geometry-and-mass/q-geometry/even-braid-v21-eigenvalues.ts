import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:even-braid-v21-eigenvalues",
  title: "Determinant-$1$ eigenvalues of even three-strand braids on $V_{(2,1)}$ and the Borromean trace",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.unit_modulus_eigenvalue_package",
    validation: "leanok",
  },
  uses: [
    "prop:borromean-markov-trace-closed-form",
    "meqou-foundations:prop:hoefsmit-binding-amplitude",
  ],
  proofs: ["prf:even-braid-v21-eigenvalues"],
  tags: ["eigenvalue", "unit-modulus", "borromean", "wedderburn", "standard-rep"],
});
