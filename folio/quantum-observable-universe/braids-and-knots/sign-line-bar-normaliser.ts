import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sign-line-bar-normaliser",
  title: "The bar-invariant generator of the colour-singlet line has normaliser $[3]_q!$",
  lean: { ref: "qou:QOU.SchurWeyl.SignLineBar.sign_line_every_item" },
  proofs: ["prf:sign-line-bar-normaliser"],
  uses: ["def:f-bor-borromean-observable", "def:bar-involution"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["proton", "schur-element", "kazhdan-lusztig", "bar-involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.SignLineBar.sign_line_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
  ],
});
