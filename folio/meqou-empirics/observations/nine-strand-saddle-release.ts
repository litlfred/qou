import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nine-strand-saddle-release",
  title: "The KMS release of the nine-strand saddle under pinned and under uniform weights",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.pinned_release" },
  proofs: ["prf:nine-strand-saddle-release"],
  tags: ["beta-decay", "nine-strand", "neutron"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:nine-strand-saddle-factorises by the one-rule ruling of 2027-01-01 (owner card tap 18:23:13Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB, \"Yes, the eight, one PR each\"). Items 1 and 2 are pinned_release and uniform_release_eq_lepton_ratio in QOU/Nuclear/NineStrandBetaAmplitude.lean, already on main. Bean qou-8mrf. No number changes." },
  ],
});
