import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:jones-mobius-diagonal",
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Lean `jones_eq_mobius_contact` proves the full statement, normalisation included: the contact hypothesis C(rho) = tr_M(rho(beta_K)) and the finite-part decomposition E_cat = T_reg - C are explicit hypotheses (the old context class is in fsh-guts/retired-lean/climax-volume-mass), and the J_K normalisation q^{-2e}[2]_q^{n-1} comes from composing with `QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing` over a commutative ring with q + q^{-1} a unit and q - q^{-1} not a zero divisor (stated in the block). The identification of the Hadamard contact coefficient with the Markov trace stays a hypothesis of the lemma, as stated." },
  ],
  lean: {
    ref: "qou:QOU.Braiding.JonesMobiusDiagonal.jones_eq_mobius_contact",
    validation: "leanok",
  },
  title: "Jones polynomial as the diagonal of the categorical Möbius kernel",
  uses: [
    "prop:mobius-energy",
    "lem:mobius-energy-frobenius-kernel",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-annexes:rem:mobius-surreal-renormalization",
  ],
  cites: ["freedman1994", "ohara1991"],
});
