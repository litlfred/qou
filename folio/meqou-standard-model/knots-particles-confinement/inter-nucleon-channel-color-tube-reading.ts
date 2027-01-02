import { remark } from "../../schema/builders";

export default remark({
  label: "rem:inter-nucleon-channel-color-tube-reading",
  title: "A reading of the colour-tube weights through Bring's colour tubes",
  interprets: "def:inter-nucleon-channel-color-tube",
  uses: ["def:inter-nucleon-channel-color-tube", "meqou-geometry-and-mass:def:color-tube-coordinates", "meqou-geometry-and-mass:def:color-tube-fibers", "meqou-geometry-and-mass:rem:color-tube-cubic"],
  cites: ["ame2020"],
  tags: ["color-tube", "channel-assignment", "inter-nucleon", "bring-surface"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Text moved out of the former conj:inter-nucleon-channel-color-tube when it became a definition (owner card tap 2027-01-01 19:27:13Z, \"Yes, seven; N46 one waits\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPyPu1Uriaj5NtVuDurG8f2), under the one-rule relabelling of the same day; old text in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-mass-loose/`). No number changed." },
  ],
});
