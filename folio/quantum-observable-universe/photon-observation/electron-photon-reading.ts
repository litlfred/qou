import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:electron-photon-reading",
  title: "An electron reads two numbers of a photon",
  tags: ["photon", "observation", "pairing", "electron", "trace"],
  lean: { ref: "qou:MathlibExt.MarkovTraceReading.electron_reading_statement", validation: "not_checked" },
  uses: ["def:electron-knot", "def:photon"],
  proofs: ["prf:electron-photon-reading"],
});
