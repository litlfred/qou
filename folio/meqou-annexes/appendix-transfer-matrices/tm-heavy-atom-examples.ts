import { prose } from "../../schema/builders";

export default prose({
  label: "tm-heavy-atom-examples",
  title: "Heavy-atom worked examples",
  uses: ["meqou-foundations:prop:ordered-hecke-word-transfer-factorisation", "meqou-empirics:rem:shell-construction-rules", "meqou-standard-model:def:transfer-matrix-operator"],
  authorNotes: [
    { kind: "note", date: "2026-12-25", body: "Recomputed (owner card 2026-12-25, \"Yes, recompute and fix in one PR\"): canonical Markov parameter z = q^3/(q^2+1), derived weak vertex W = q^2(q^12+q^8-1)/(q^2+1)^2 (withdrawn 0.7036 / -3.370 removed), bare chain as in Table A.3. Producer: computations/nuclear/shell_algorithm_qvalue.py (witness shell-algorithm-qvalue.witness.json)." },
  ],
  tags: [
    "transfer-matrix",
    "worked-example",
    "heavy-atom",
    "shell-correction",
    "magic-number",
    "cobalt",
    "carbon-14",
    "bismuth",
    "appendix",
  ],
});
