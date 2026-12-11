import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nine-strand-scale-window",
  interprets: "prop:nine-strand-conditional-discharge",
  title: "Numerical scale window for the nine-strand reduction",
  uses: ["prop:nine-strand-conditional-discharge", "def:aether-parameter"],
  tags: ["nine-strand", "beta-decay", "numerical-evaluation"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Fix round after independent review rv-vol56: the window inequalities are proved in Lean, QOU.Nuclear.NineStrandConditionalDischarge.c9_lambda_scale_hierarchy_rat (NineStrandConditionalDischarge.lean), over Q for every q in [11099/10000, 11100/10000], with borromeanLeibnizLo3 / borromeanLeibnizHi3 as V_lo / V_hi. The earlier sentence saying the remark had no Lean proof was wrong." },
  ],
});
