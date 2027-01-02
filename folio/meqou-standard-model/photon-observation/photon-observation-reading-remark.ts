import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-observation-reading",
  title: "What an observation from outside can report",
  tags: ["photon", "observation", "pairing"],
  interprets: "prop:photon-observation-four-terms",
  uses: ["prop:photon-observation-four-terms", "def:photon"],
});
