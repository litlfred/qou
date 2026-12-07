import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:jones-mobius-diagonal",
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Contact hypothesis C(rho) = tr_M(rho(beta_K)) named in the statement (owner card, group B statement fixes). Lean `markov_eq_mobius_contact` takes it as the field `contact_is_markov`, which matches." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration markov_eq_mobius_contact proves only the rearrangement tr_M = T_reg − E_cat from the hypotheses E_cat = T_reg − C and C = tr_M; the identification of the Hadamard contact coefficient C(ϱ) of the Möbius kernel with the fundamental Markov trace is not formalised." },
  ],
  lean: {
    ref: "qou:QOU.Braiding.JonesMobiusDiagonal.markov_eq_mobius_contact",
    validation: "not_checked",
  },
  title: "Jones polynomial as the diagonal of the categorical Möbius kernel",
  uses: [
    "prop:mobius-energy",
    "lem:mobius-energy-frobenius-kernel",
    "thm:jones-markov-trace",
    "rem:mobius-surreal-renormalization",
  ],
  cites: ["freedman1994", "ohara1991"],
});
