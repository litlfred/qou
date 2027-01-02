import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hawking-radiation",
  title: "Hawking radiation as degree $\\geq 1$ leakage",
  tags: [
    "hawking-radiation", "jet-horizon", "event-horizon",
    "black-hole", "thermal-radiation",
  ],
  interprets: "meqou-geometry-and-mass:def:jet-horizon",
  uses: [
    "meqou-geometry-and-mass:def:jet-horizon",
    "meqou-geometry-and-mass:def:operational-entropy",
  ],
  cites: ["hawking1975", "bekenstein1973"],
});
