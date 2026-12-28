import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-intent-energy",
  title: "Probe increments and the energetic cost of observation",
  tags: [
    "observation",
    "probe-increment",
    "energy",
    "crossing",
    "entropy",
  ],
  uses: [
    "def:probe-increment",
    "def:crossing-energy",
  ],
});
