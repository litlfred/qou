import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dq-squared",
  title: "Proof of $d_q^2$ does not vanish",
  uses: ["prop:dq-squared"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/dq-squared-proof-0.svg", blockIndex: 0, hash: "4b6d1699abb9" },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean declarations: `dq_squared_operator` for the formula and `dq_squared_operator_converse` for the converse." },
  ],
});
