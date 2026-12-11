import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shell-closure-tight-blocks",
  interprets: "prop:shell-closure-stability",
  title: "Primal reading and tight blocks at closures",
  uses: ["prop:shell-closure-stability", "prop:confinement-sdp"],
  tags: ["shell-closure", "frobenius-stability", "sdp-duality"],
});
