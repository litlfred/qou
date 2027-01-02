import { remark } from "../../schema/builders";

export default remark({
  label: "rem:level-sufficiency-interprets",
  uses: [
    "prop:confinement-topological",
    "prop:confinement-sdp",
    "def:dressed-particle",
  ],
  title:
    "Physical interpretation of level sufficiency: default coarse, unfold on witness",
  tags: [
    "confinement",
    "nucleon",
    "atom",
    "compound-atom",
    "computational-strategy",
    "magic-numbers",
    "sdp",
  ],
  interprets: "prop:level-sufficiency",
});
