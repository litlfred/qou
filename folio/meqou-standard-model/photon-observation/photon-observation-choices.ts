import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-observation-choices",
  title: "What is chosen",
  tags: ["photon", "observation", "pairing"],
  interprets: "def:photon-observation",
  uses: ["def:photon-observation", "prop:electron-photon-reading", "ex:joined-photon-representative", "def:tuned-receptor", "meqou-foundations:def:pilot-wave"],
});
