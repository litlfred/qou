import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fcc-site-sum-ball-limit-conjectures",
  title: "The FCC site-sum limit and the nuclear charge conjectures",
  interprets: "prop:fcc-site-sum-ball-limit",
  uses: [
    "prop:fcc-site-sum-ball-limit",
    "conj:uniform-sphere-fcc-charge",
    "conj:site-packed-charge",
  ],
  tags: ["coulomb", "nuclear-radius", "fcc", "lattice-sum"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-19",
      body: "Split from `prop:fcc-site-sum-ball-limit` (Volume III pullback, owner: \"Can you split those conjecure/props at all?\"): the proposition and its proof moved to Volume II (nuclear-interactions); this paragraph, which reads the limit against the two nuclear charge conjectures, stays in Volume III. Text unchanged except the opening clause, which names the proposition it follows from.",
    },
  ],
});
