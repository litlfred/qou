import { remark } from "../../schema/builders";

export default remark({
  label: "rem:em-spectral-singlet-unit-object",
  title: "The singlet summand $V_-$ and the unit object",
  interprets: "thm:em-spectral-completeness",
  uses: ["thm:em-spectral-completeness"],
  tags: ["spectral-completeness", "singlet", "two-strand", "open-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Moved here from item 2 and item 3 of `thm:em-spectral-completeness` by the result-completeness drain (owner standing rule 2026-12-11, rule 3: an unproved trailing claim moves to a remark). The identification $V_- \\cong \\mathbf{1}$ is not proved in this paper; blocks that use it (`prf:em-coupling-projection`, `prf:gauge-coupling-uniqueness`) say so." },
  ],
});
