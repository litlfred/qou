import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-word-selection",
  title: "Selection criteria for the Borromean braid word",
  interprets: "thm:borromean-character-fibre",
  uses: [
    "thm:borromean-word-minimal",
    "thm:borromean-core-least-action",
    "thm:photon-vertex-least-action",
    "def:crossing-energy",
    "def:f-bor-borromean-observable",
  ],
  tags: ["borromean", "selection-rule", "crossing-energy"],
});
