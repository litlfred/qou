import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:two-channel-symmetric-vanishing-functional-uniqueness",
  title: "Uniqueness of linear functionals vanishing on the symmetric channel of a two-idempotent split algebra",
  lean: {
    ref: "qou:QOU.Archimedean.gauge_coupling_uniqueness",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:two-channel-symmetric-vanishing-functional-uniqueness"],
  tags: ["two-strand", "symmetric-channel", "exclusion-channel", "functional-uniqueness"],
});
