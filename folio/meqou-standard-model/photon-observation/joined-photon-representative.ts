import { example } from "../../schema/builders";

export default example({
  label: "ex:joined-photon-representative",
  title: "A joined photon depends on its representative",
  tags: ["photon", "observation", "pairing", "electron"],
  lean: { ref: "qou:MathlibExt.HeckePlaneReading.representative_matters", validation: "not_checked" },
  uses: ["prop:photon-seen-by-some-reading", "def:electron-knot", "def:particle-conjugacy-class", "prop:photon-observation-four-terms"],
});
