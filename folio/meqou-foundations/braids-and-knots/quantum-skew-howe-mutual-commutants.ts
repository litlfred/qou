import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-skew-howe-mutual-commutants",
  title: "Quantum skew Howe duality: two quantum groups that are each other's commutants",
  lean: { ref: "qou:QOU.SkewHowe.theorem_4_2_2" },
  proofs: ["prf:quantum-skew-howe-mutual-commutants"],
  uses: ["prop:quantum-skew-howe-duality", "prop:quantum-schur-weyl-duality", "prop:hecke-semisimple-criterion"],
  cites: ["cautis-kamnitzer-morrison2014", "berenstein-zwicknagl2008"],
  tags: ["quantum-exterior-algebra", "skew-howe-duality", "commutant", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 5). Lean: BraidKnotOctonion/SkewHowe. All four parts are theorem_4_2_2 (CautisKamnitzerMorrison.lean). The mutual commutants are commutants (MutualCommutants.lean), the kernel of the product map is ker_prodMap (Degree.lean). Lean numbers the indices from 0. Parts 2 to 4 are there for every q with q^k not 1 for all k > 0, in a field of any characteristic. The written proof of part 3 cites du1995weyl and Young's rule, the Lean proof does not use them. The dimensions in the examples are checked by a script, not in Lean. That the character determines the module is not claimed in positive characteristic." },
  ],
});
