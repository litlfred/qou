import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hopf-algebra-with-two-different-traces",
  title: "A Hopf algebra with two different traces",
  lean: { ref: "qou:QOU.BraidsAndKnots.BarrettWestburyBorel.example_3_5" },
  proofs: ["prf:hopf-algebra-with-two-different-traces"],
  uses: ["meqou-annexes:rem:glossary-pivotal-category"],
  cites: ["barrett1993", "barrett-westbury1993"],
  tags: ["hopf-algebra", "spherical-category", "quantum-trace", "roots-of-unity", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 11). Lean: BraidKnotOctonion/BarrettWestburyBorel.lean. The statement is example_3_5; the remark on domains is example_3_5_primitiveRoot (one direction: a primitive 2r-th root of unity is a root of the cyclotomic polynomial, and 4r is not zero); the modules of rank 1 are trace_condition_fails_of_root. In Lean theta and the module are inside an existence statement; the values 4r and 0 are in its proof. In the same way the values zeta^2 and zeta^-2 are in the proof of trace_condition_fails_of_root, which only says that the traces differ. The assumption on 4r is used only for the last claim. Not in Lean: the description of B as a quotient of a quantum group. The page does not say that the X^i K^j are linearly independent, and Lean does not prove it." },
  ],
});
