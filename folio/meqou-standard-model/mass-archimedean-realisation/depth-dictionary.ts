import { definition } from "../../schema/builders";

export default definition({
  label: "def:depth-dictionary",
  title: "The depth dictionary: quantum polylogarithms and weights of values",
  uses: [
    "prop:polylog-weight-filtration",
    "prop:polylog-weight-second-step",
    "conj:gb-depth-period-correspondence",
    "rem:figure-8-archimedean-illustration",
  ],
  cites: ["deligne-goncharov2005", "gangl2016-weight4", "lewin1981", "goncharov1995"],
  tags: ["iterated-integral-depth", "goncharov-periods", "polylogarithm"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the table of conj:gb-depth-period-correspondence, now that the conjecture is a statement about values only. The other pages that sort values by depth link here (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed." },
  ],
});
