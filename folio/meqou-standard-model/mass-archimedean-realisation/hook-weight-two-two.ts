import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hook-weight-two-two",
  title: "Quantum dimension and weight of the partition $[2,2]$",
  lean: { ref: "qou:QOU.EightfoldWay.HookWeightTwoTwo.weight_two_two", validation: "leanok" },
  uses: [],
  tags: ["hook-length", "quantum-dimension", "hecke-algebra"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Split off from conj:hook-weight-derivation (conjecture backlog, epic qou-cj90; audit docs/audits/2027-01-01-conjecture-backlog-filtration-lot.md): the computable part of that conjecture, stated and proved on its own. Waits on the owner's card." },
  ],
});
