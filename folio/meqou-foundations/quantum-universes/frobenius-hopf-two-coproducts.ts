import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-hopf-two-coproducts",
  title: "One coproduct or two",
  interprets: "def:frobenius-hopf-aether",
  uses: ["def:frobenius-hopf-aether"],
  lean: { ref: "qou:QOU.Core.RadfordAntipode.antipode_eq_integral_formula",
    validation: "not_checked",
  },
  tags: ["frobenius", "hopf-algebra", "antipode", "integral", "aether"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «Lean: `QOU.Core.RadfordAntipode.antipode_eq_integral_formula`, `antipode_tmul_one_mul_comul_integral`.»" },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/frobenius-hopf-two-coproducts-0.svg", blockIndex: 0, hash: "aa2d9f6485b4" },
  ],

});
