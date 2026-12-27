import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-word-selection",
  title: "Selection criteria for the Borromean braid word",
  interprets: "thm:borromean-character-fibre",
  uses: [
    "thm:borromean-word-minimal",
    "prop:neutral-braids-from-borromean",
    "def:crossing-energy",
    "def:f-bor-borromean-observable",
  ],
  cites: ["kassel2008", "bogopolski-sviridov2008"],
  tags: ["borromean", "selection-rule", "crossing-energy"],
});
