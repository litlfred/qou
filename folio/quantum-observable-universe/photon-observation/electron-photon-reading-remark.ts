import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electron-photon-reading",
  title: "What the electron does not see",
  tags: ["photon", "observation", "pairing", "electron"],
  interprets: "prop:electron-photon-reading",
  uses: ["prop:electron-photon-reading", "prop:electron-reading-values"],
});
