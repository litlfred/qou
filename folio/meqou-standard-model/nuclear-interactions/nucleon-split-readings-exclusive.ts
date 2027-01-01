import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nucleon-split-readings-exclusive",
  title: "The two readings of the decay scale exclude each other unless the electron is massless",
  lean: { ref: "qou:QOU.Nuclear.SplitScale.r1_r2_conflict" },
  uses: ["def:decay-energy-scale"],
  proofs: ["prf:nucleon-split-readings-exclusive"],
  tags: ["beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:decay-energy-scale by the one-rule ruling of 2027-01-01 (owner card tap 16:52:05Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE, \"Yes, all five, one PR each\"). The statement and its Lean (r1_r2_conflict, QOU/Nuclear/NucleonSplitScale.lean) were already on main. Bean qou-tcnr. No number changes." },
  ],
});
