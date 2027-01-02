import { remark } from "../../schema/builders";

export default remark({
  label: "rem:shell-construction-rules",
  title:
    "Construction rules for nuclear shells from the torus knot hierarchy",
  tags: [
    "shell-construction",
    "torus-knot",
    "magic-numbers",
    "groebner-normal-form",
    "borromean",
    "construction-rules",
  ],
  interprets: "meqou-standard-model:cor:spectral-decomposition-qvalue",
  uses: ["meqou-standard-model:cor:spectral-decomposition-qvalue", "ex:hadron-half-life-verification"],
  authorNotes: [
    { kind: "note", date: "2026-12-25", body: "Recomputed (owner card 2026-12-25, \"Yes, recompute and fix in one PR\"): canonical Markov parameter z = q^3/(q^2+1), derived weak vertex W = q^2(q^12+q^8-1)/(q^2+1)^2 (withdrawn 0.7036 / -3.370 removed), bare chain as in Table A.3. Producer: computations/nuclear/shell_algorithm_qvalue.py (witness shell-algorithm-qvalue.witness.json)." },
  ],
});
