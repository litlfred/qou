import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-axial-cabibbo-consequences",
  title: "The axial and Cabibbo values imply the skein excess, two-generation unitarity and a $q$-free sum rule",
  lean: { ref: "qou:QOU.StandardModel.WeakAxialCabibboCayleyStructure.q_free_sum_rule" },
  proofs: ["prf:weak-axial-cabibbo-consequences"],
  tags: ["weak-interaction", "axial-coupling", "cabibbo"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:weak-axial-cabibbo-cayley by the one-rule ruling of 2027-01-01 (owner card tap 18:23:13Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3zGKXcaDhR2xb3mQuP3bnB, \"Yes, the eight, one PR each\"). Item 1 is weak_axial_and_cabibbo_derived (WeakDecayKMSPassivityAndCouplings.lean), item 2 is q_free_sum_rule (WeakAxialCabibboCayleyStructure.lean), both on main. Bean qou-wk5c. No number changes." },
  ],
});
