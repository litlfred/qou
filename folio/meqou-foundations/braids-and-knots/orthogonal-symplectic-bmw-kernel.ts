import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:orthogonal-symplectic-bmw-kernel",
  title: "The kernel of the orthogonal and symplectic actions of the Birman–Murakami–Wenzl algebra contains the others",
  lean: { ref: "qou:QOU.KohnoBCD.BMWTensor.so_ker_le" },
  proofs: ["prf:orthogonal-symplectic-bmw-kernel"],
  uses: ["prop:birman-murakami-wenzl-relations-on-a-self-dual-strand", "prop:quantum-schur-weyl-duality"],
  cites: ["faddeev-reshetikhin-takhtajan1988", "turaev1988", "wenzl1990", "hu-xiao2010", "lehrer-zhang2015"],
  tags: ["birman-murakami-wenzl-algebra", "orthogonal-group", "symplectic-group", "positive-form"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 5). Lean: BraidKnotOctonion. Part 1 is so_ker_le and sp_ker_le (BMWVectorKernel.lean), which use PosRep.ker_le (BMWPositivity.lean) and the closure exists_close (BMWClosure.lean). Part 2 is so_linearIndependent and sp_linearIndependent, part 3 so_ker_le_baseChange and sp_ker_le_baseChange (BMWBaseChange.lean). The representation is soRep and spRep (BMWTensorRepresentation.lean), the commuting quantum group generators are so_commute_multiCop and sp_commute_multiCop (BMWMultiCoproduct.lean). The algebra of Lean with index n + 1 is the one on n + 2 strands, and its k is p - 1. Not in Lean: that the operators of the e_i commute with the quantum group (Lean has it for the R-matrix), the example, and the two remarks after part 3 (rho satisfies (1), and (1) is needed). The comparison with the monodromy of the KZ equation, for which these files were written, is not on this page." },
  ],
});
