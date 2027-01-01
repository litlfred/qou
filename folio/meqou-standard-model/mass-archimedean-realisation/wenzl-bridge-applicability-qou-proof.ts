import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wenzl-bridge-applicability-qou",
  of: "prop:wenzl-bridge-applicability-qou",
  renamedFrom: ["prf:wenzl-bridge-applicability-qou-sketch", "rem:wenzl-bridge-applicability-qou-argument"],
  title: "Proof that the Markov trace of a quantum observable universe is Wenzl's trace at rank two",
  uses: ["meqou-foundations:thm:crossing-from-loop-value", "prop:wenzl-bridge-jimbo-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof (beans qou-skf0, qou-11n7). It replaces a sketch by Schur-Weyl duality and Tannaka-Krein reconstruction, which assumed the surjection onto the centraliser." },
  ],
});
