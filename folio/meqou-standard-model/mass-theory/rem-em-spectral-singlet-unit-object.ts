import { remark } from "../../schema/builders";

export default remark({
  label: "rem:em-spectral-singlet-unit-object",
  title: "The singlet summand $V_-$ and the unit object",
  interprets: "thm:em-spectral-completeness",
  uses: ["meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace", "thm:em-spectral-completeness", "meqou-foundations:def:quantum-observable-universe"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2SingletUnitObject.trace_singlet_eq_one",
    validation: "leanok",
  },
  tags: ["spectral-completeness", "singlet", "two-strand", "unit-object"],
  authorNotes: [
    { kind: "status", date: "2026-12-21", body: "Owner card tap 2026-12-21 21:37:55Z, option verbatim \"Reword all three\" on \"Reword the paper where these premises are now proved?\" (thread \"Close N-table gaps with Reeb/Wick results\"). The identification $V_- \\cong \\mathbf{1}$ is now argued from condition 5 (the volume pairing is antisymmetric) and item 2 of the theorem: $e_- = \\mathrm{coev}\\circ\\mathrm{ev}/[2]_q$. Lean: `QOU.PreTranscription.T2SingletUnitObject` (`singlet_absorbs_cup`, `singlet_eq_cup`, `trace_singlet_eq_one`, `cup_symmetric_alternative`), PR #16965. Premise left in the Lean as hypotheses: $\\mathrm{ev}_A$ is the volume quotient map, and the braiding acts on the cup and the cap by $-q^{-1/2}$." },
    { kind: "status", date: "2026-12-11", body: "Moved here from item 2 and item 3 of `thm:em-spectral-completeness` by the result-completeness drain (owner standing rule 2026-12-11, rule 3: an unproved trailing claim moves to a remark). The identification $V_- \\cong \\mathbf{1}$ is not proved in this paper; blocks that use it (`prf:em-coupling-projection`, `prf:gauge-coupling-uniqueness`) say so." },
  ],
});
