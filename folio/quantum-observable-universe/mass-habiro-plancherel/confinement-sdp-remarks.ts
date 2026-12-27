import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:confinement-sdp",
  label: "rem:confinement-sdp-remarks",
  title: "Remarks on the confinement SDP",
  uses: ["prop:confinement-sdp"],
});
