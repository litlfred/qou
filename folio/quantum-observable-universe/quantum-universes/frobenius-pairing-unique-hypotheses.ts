import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-pairing-unique-hypotheses",
  title: "Both hypotheses of Frobenius-pairing uniqueness are needed",
  interprets: "prop:frobenius-pairing-unique",
  uses: ["prop:frobenius-pairing-unique"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Moved out of prop:frobenius-pairing-unique (its last paragraph, with the one-line justification from the end of its proof) under the owner standing rule of 2026-12-11, case (3): the counterexamples have no Lean, so they are a remark, not part of the proved statement. The examples are unchanged; the conditions $n \\geq 2$, $R \\neq 0$ and the two short checks are spelt out. Not formalised in Lean." },
  ],
  tags: ["uniqueness", "frobenius-pairing", "counterexample"],
});
