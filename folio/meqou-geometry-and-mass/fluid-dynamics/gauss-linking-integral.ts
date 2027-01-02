import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gauss-linking-integral",
  title: "Gauss's linking integral is an integer, an invariant, and a crossing count",
  proofs: ["prf:gauss-linking-integral"],
  lean: { ref: "qou:MathlibExt.GaussLinking.gauss_linking", validation: "leanok" },
  uses: [],
  tags: ["linking-number", "gauss-integral"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean: `QOU/Transcendental/MathlibExt/GaussLinking/` (`GaussTheorem.lean`). `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
