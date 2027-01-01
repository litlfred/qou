import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:partition-content-zero-stratified-split",
  renamedFrom: ["prop:chirality-residue-mass-term", "conj:chirality-residue-mass-term"],
  title: "Canonical zero-content split and transpose closure of partition-stratified sums",
  lean: {
    ref: "qou:QOU.MassTheory.ContentSplit.content_split",
    validation: "leanok",
  },
  uses: ["prop:orthogonal-idempotent-stratified-functional"],
  proofs: ["prf:partition-content-zero-stratified-split"],
  tags: ["partition", "cell-content", "stratified-functional", "transpose"],
});
