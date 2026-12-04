import { remark } from "../../schema/builders";

export default remark({
  label: "rem:rh-char-p-gamma",
  title: "Rohrlich–Lang in characteristic p, and a speculative model for the q-side",
  interprets: "conj:classical-riemann-hypothesis",
  uses: [
    "conj:classical-riemann-hypothesis",
    "rem:rh-where-analysis-enters",
  ],
  lean: {
    ref: "qou:QOU.MathlibExt.FunctionField.thakurPi_reflection",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Owner request \"do char p\" (thread on Rohrlich–Lang, 2026-12-04): formalise the function-field analogue of Rohrlich–Lang as the model for the q-side. Proved: Carlitz factorial and recursion, finite-level distribution and reflection for Thakur's Γ (MathlibExt/FunctionField). Cited, not proved: Anderson–Brownawell–Papanikolas (class AndersonBrownawellPapanikolas). The q-side paragraph is speculation." },
  ],
  cites: ["carlitz1935", "goss1996", "thakur1991", "anderson-brownawell-papanikolas2004", "lang1978-distributions"],
  tags: ["riemann-hypothesis", "gamma-function", "function-field", "speculative"],
});
