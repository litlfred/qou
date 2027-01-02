import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weyl-balanced-mode-bar-even",
  title: "Each harmonic mode of the Weyl-balanced quantum dilogarithm is even under $q \\leftrightarrow q^{-1}$",
  lean: { ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.weyl_balanced_gq_sinh_bar_even_commRing" },
  proofs: ["prf:weyl-balanced-mode-bar-even"],
  tags: ["beta-decay", "nine-strand", "quantum-dilogarithm"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:weyl-balanced-finite-qdilog-scale by the one-rule ruling of 2027-01-01 (owner card tap 18:23:13Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB, \"Yes, the eight, one PR each\"). The Lean (weyl_balanced_gq_sinh_bar_even_commRing) was already on main. Bean qou-xl24. No number changes." },
  ],
});
