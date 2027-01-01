import { remark } from "../../schema/builders";

export default remark({
  label: "rem:information-theoretic-time-properties",
  interprets: "meqou-geometry-and-mass:def:information-theoretic-time",
  title: "Step count, phase, and the continuous limit",
  tags: [
    "information-theory",
    "planck-time",
    "discrete-time",
    "statistical-mechanics",
    "reeb-flow",
    "julia-set",
  ],
  uses: [
    "meqou-geometry-and-mass:def:information-theoretic-time",
    "meqou-geometry-and-mass:prop:reeb-operations-per-planck",
    "prop:local-aether-q",
    "meqou-geometry-and-mass:def:planck-time",
    "meqou-foundations:def:categorical-time",
    "rem:jet-planck-steps",
    "meqou-geometry-and-mass:rem:information-theoretic-time-arrow",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Time clean-up (issue #21231, owner card 06:10Z, verbatim: All four, in order). Merges sec:time-info, rem:statistical-mechanical-time and its table into this remark. The letter s is the phase (circuits) and the step count is written T; the heat equation keeps t for the step count. The statement that sums of about ten steps obey a central limit theorem was not carried over, since the steps are iterates of one map and are not independent. Earlier texts: fsh-guts/retired-blocks/time-wording-2026-12-28." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): One treats its microscopic Julia-set dynamics ([Julia-set iteration as the microscopic theory](#rem:information-theoretic-time-julia-microscopic)) and its arrow of time ([arrow of time from the braiding order](#rem:information-theoretic-time-arrow)) separately." },
  ],
});
