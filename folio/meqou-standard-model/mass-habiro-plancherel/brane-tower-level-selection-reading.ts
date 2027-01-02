import { remark } from "../../schema/builders";

export default remark({
  label: "rem:brane-tower-level-selection-reading",
  interprets: "prop:quantum-dilogarithm-not-z-habiro",
  title: "A level-selection rule $n_\\star$ for the brane tower (a reading)",
  uses: [
    "prop:quantum-dilogarithm-not-z-habiro",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
  ],
  cites: ["ame2020", "ame2020tables"],
  tracking: ["qou-cj03"],
  tags: [
    "brane-tower",
    "level-selection",
    "reading",
    "partial-refutation-six-families",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from conj:brane-tower-z-habiro (clause 2) by the b9cj knot relabels under the Jan 1 rule (ruling PR #22398), owner card tap 2027-01-01 17:48Z, verbatim option \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF). The level-selection rule n_star has no referent at generic z and its criterion is agreement with measured binding energies, so it is a reading. The Phi_q(0.989) paragraph, the probed families, the falsifiability protocol and the structural findings moved here with it, unchanged in their numbers. Pre-edit text in fsh-guts retired-text/b9cj-knot-relabels-2027-01-01." },
  ],
});
