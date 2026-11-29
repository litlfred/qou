import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration QResolvent.exists proves only that the resolvent structure is inhabited, with the witness $\\widehat{\\Delta_q} = R = \\mathrm{id}$; existence of $(s + \\widehat{\\Delta_q})^{-1}$ for $s$ outside the categorical spectrum is not formalised." },
  ],
  label: "prop:q-resolvent-exists",
  title: "Existence of the $q$-resolvent",
  lean: { ref: "qou:QOU.QResolvent.exists",
    validation: "not_checked",
  },
  uses: [
    "def:q-resolvent",
    "prop:categorical-laplace-exists",
  ],
  proofs: ["prf:q-resolvent-exists"],
  tags: ["existence", "resolvent"],
});
