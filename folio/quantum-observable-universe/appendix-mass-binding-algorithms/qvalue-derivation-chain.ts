import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qvalue-derivation-chain",
  title:
    "Q-value derivation chain: from $q$ to $\\beta$-decay predictions",
  tags: [
    "q-value",
    "beta-decay",
    "transfer-matrix",
    "derivation-chain",
    "zero-parameters",
  ],
  interprets: "prop:beta-decay-transfer-matrix",
  uses: [
    "def:stable-nucleus",
    "def:mass-identity",
    "prop:shell-closure-normal-form",
    "prop:rj-canonical-inner-product",
  ],
});
