import { remark } from "../../schema/builders";

export default remark({
  label: "rem:clock-huygens-open",
  title: "What Huygens' principle for the clock leaves open",
  interprets: "prop:clock-huygens",
  uses: [
    "prop:clock-huygens",
    "def:categorical-time",
    "def:categorical-dirac-operator",
    "rem:wavefront-propagation",
  ],
  cites: ["huygens1690", "huygens1673"],
  tags: ["time", "twist", "wavefront", "huygens", "q-spiral"],
  tracking: ["qou-duyb"],
});
