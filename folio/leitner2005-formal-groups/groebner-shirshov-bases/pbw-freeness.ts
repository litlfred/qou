import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pbw-freeness",
  title: "Remark (Freeness is necessary)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.PBWFreeness.iota_not_injective", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.PBWFreeness` proves that $z$ maps to zero in Mathlib's `UniversalEnvelopingAlgebra` (`iota_witness_eq_zero`) and that $z \\ne 0$ (`witness_ne_zero`). Only the failure of injectivity is claimed, not that $U\\mathfrak{g}$ and $S\\mathfrak{g}$ are non-isomorphic as abstract $k$-modules. The remark is not in the thesis." },
  ],
  tags: ["pbw", "counterexample"],
  uses: ["cor:pbw"],
  cites: ["cohn1963"],
});
