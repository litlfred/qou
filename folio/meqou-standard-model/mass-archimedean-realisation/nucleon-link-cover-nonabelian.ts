import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-link-cover-nonabelian",
  title: "Each nucleon link has a core colouring whose quotients do not commute",
  lean: {
    ref: "qou:QOU.MassTheory.NucleonCover.nucleon_coloring",
    sorryFree: true,
    validation: "not_checked",
  },
  proofs: ["prf:nucleon-link-cover-nonabelian"],
  uses: ["def:canonical-braid-interface-composition"],
  cites: ["wada1992"],
  tags: ["mass-theory", "knot-theory", "core-group", "branched-cover", "lean-formalised"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "New: the group theory behind the lower bound in prop:canonical-closure-torus-chain. Lean QOU/MassTheory/NucleonCover.lean; axioms propext, Classical.choice, Quot.sound (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed." },
  ],
});
