import { remark } from "../../schema/builders";

export default remark({
  label: "rem:active-pair-order",
  title: "What the order says about the nucleon",
  interprets: "prop:active-pair-order",
  uses: ["def:fixed-strand-q-ilp", "meqou-standard-model:def:gluon", "meqou-standard-model:def:quark-spin", "prop:pair-activation", "prop:active-pair-crossings", "prop:active-pair-emission-test", "prop:active-pair-order"],
  tags: ["inactive-pair", "gluon", "excited-state"],
});
