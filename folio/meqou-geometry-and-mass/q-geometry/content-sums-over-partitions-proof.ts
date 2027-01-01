import { proof } from "../../schema/builders";

export default proof({
  label: "prf:content-sums-over-partitions",
  of: "prop:content-sums-over-partitions",
  title: "Proof: Sums of contents over all partitions of a number",
  uses: ["prop:content-sums-over-partitions", "lem:piece-a-hook-content-identity"],
  cites: ["frobenius-schur1906", "jucys1974"],
  lean: { ref: "qou:QOU.Mass.JMClassSums.jm_class_sums" },
});
