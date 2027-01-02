import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-pair-hopf-link",
  title: "Two photon pairs close to the electron's link",
  interprets: "prop:photon-pair-words",
  uses: ["prop:photon-pair-words", "def:photon", "def:electron-knot"],
  tags: ["pair-production", "photon", "electron", "hopf-link"],
});
