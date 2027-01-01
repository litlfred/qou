import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-positive-basis-for-bond-letter",
  title: "No basis with nonnegative characters expands the letter $\\sigma_1\\sigma_2^{-1}$ with nonnegative coefficients",
  lean: { ref: "qou:QOU.Nuclear.BondLetterPositiveBasisNoGo.V_not_in_cone" },
  proofs: ["prf:no-positive-basis-for-bond-letter"],
  uses: ["prop:nucleon-word-sector-trace"],
  tags: ["nucleon-word", "temperley-lieb", "kazhdan-lusztig", "positivity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, bond-network cluster). Lean, sorry-free: `BondLetterPositiveBasisNoGo.det_V`, `trace_V`, `trace_V_eq_neg`, `trace_V_neg` (part a), `V_not_in_cone`, `V_not_TL_positive`, `V_not_KL_positive` (b), `trace_V_cube`, `trace_V_cube_pos` (c). The relation t = 1 + tr V^3 with prop:nucleon-word-sector-trace is used in the text only." },
  ],
});
