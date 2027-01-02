import { example } from "../../schema/builders";

export default example({
  interprets: "def:quantum-observable-universe",
  label: "ex:qou-su2",
  title: "$\\mathrm{SU}(2)$ satisfies every axiom except chirality",
  lean: { ref: "qou:QOU.Examples.su2Observable", validation: "not_checked" },
  tags: ["su2", "observable"],
  uses: [
    "def:quantum-observable-universe",
    "ex:quantum-universe-su2",
    "def:fundamental-object",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean declaration su2Observable records the dimensions 2, 3 and 1 of V, the adjoint representation and Λ²V. It does not prove the axioms." },
  ],
});
