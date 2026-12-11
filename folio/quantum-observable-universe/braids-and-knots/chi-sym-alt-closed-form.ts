import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chi-sym-alt-closed-form",
  proofs: ["prf:chi-sym-alt-closed-form"],
  title:
    "Closed form for $\\chi_{\\mathrm{sym}}(\\beta)\\,\\chi_{\\mathrm{alt}}(\\beta)$ " +
    "on words in $\\sigma + d$, with the non-averaged letters carried exactly",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ChiSymAltClosedForm.chi_sym_alt_closed_form",
  },
  uses: [],
  cites: [
    "jones1987",
    "kassel1995",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/chi_sym_alt_closed_form.py",
    witness: "computations/chi-sym-alt-closed-form.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-26",
      body:
        "The colour-blind specialisation was the form stated first, and it " +
        "carried a systematic $5.1139\\times10^{-9}$ discrepancy against the " +
        "canonical word on all four of D, T, $^3$He, $^4$He. The cause is the " +
        "substitution this block's statement avoids: raising the $ud$ factor " +
        "to the power $2A+1$ folds the colour-weighted p-n interface in as if " +
        "it were a $ud$ letter. Carrying it as itself takes the residual to " +
        "$1.2\\times10^{-14}$, which is the residual of the character " +
        "accumulation itself, not a property of the word's offsets: those are " +
        "exact.",
    },
    {
      kind: "note",
      date: "2026-08-26",
      body:
        "**Retracted, same day.** An earlier version of this note claimed both " +
        "constructors of the atomic word emit float64 interface offsets, " +
        "capping any character built from them at $\\sim10^{-15}$. That is " +
        "false. `atom_braid_word_3A` builds $h$ and $\\delta$ inside " +
        "`workdps(max(dps, 60))` from the 50-digit $q_0$ and " +
        "`flavor_split_leading`; measured against the closed form, its $ud$ " +
        "and p-n offsets have relative error exactly zero at 60 dps. The " +
        "float64 belonged to a since-deleted local rebuild in the H_12 " +
        "branching cone, and the error was attributing a one-sided difference " +
        "to both sides.",
    },
    {
      kind: "note",
      date: "2026-12-11",
      body:
        "Result-completeness drain (owner standing rule 2026-12-11, rules 3 and 4). New lean.ref " +
        "QOU.MassTheory.Backing.ChiSymAltClosedForm.chi_sym_alt_closed_form (was QOU.ChiSymAlt.chiPairProductC_eq, " +
        "whose per-letter values were hard-coded over R and whose multiplicativity was definitional). The new " +
        "theorem is over a CommRing with q * qi = 1 and the corpus Iwahori-Hecke algebra HeckeAlgebra R (q^2) M " +
        "(symmetric Coxeter matrix); chi_sym, chi_alt are the algebra maps indexRep / signRep, so multiplicativity " +
        "is AlgHom.map_list_prod. It proves sigma^2 = H_A sigma + 1, the character values q and -qi, " +
        "chi_sym(beta) chi_alt(beta) = prod f(d), stationarity 4 f(d) = (2d + H_A)^2 - H_A^2 - 4, the closed form " +
        "for any letter classification, and the colour-blind corollary. No fractions: the ud class is 2d + H_A = 0 " +
        "and the closed form is multiplied by 4^{n_ud}; the statement now says so, with the (1 + H_A^2/4) form " +
        "when 2 is a unit. Axioms: propext, Classical.choice, Quot.sound. The atomic-word specialisation (letter " +
        "counts of the compute code's word) moved to rem:chi-sym-alt-atomic-word.",
    },
  ],
  tags: [
    "hecke-character",
    "wedderburn",
    "atomic-braid-word",
    "colour-weighting",
    "closed-form",
    "categorical-derivation",
  ],
});
