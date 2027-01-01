import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-k-derivation-procedure",
  renamedFrom: ["conj:alpha-k-derivation-procedure"],
  proofs: ["prf:alpha-k-derivation-procedure"],
  title:
    "The values of the Jones--Markov trace on the strata of $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.MassTheory.StratumTrace.alpha_k_derivation_procedure",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:prop:hecke-stratum-ideal-markov-values", "prop:jones-markov-weights-unique",
    "prop:wedderburn-bratteli-recursion",
  ],
  cites: ["jones1987"],
  tags: [
    "alpha-k",
    "jones-markov",
    "mass-tower",
    "wedderburn",
    "procedure",
    "parameterised",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "**Replaces the conjecture alpha_k = <tr_M, r_k> = sum over Lambda_k (bean qou-skf0).** The conjecture took r_k to be a representative of a depth-k class and its worked example on H_3 used the word sigma_1 sigma_2 for k = 2, with value z^2. That contradicts the second equality: the only shape of depth 2 is (1,1,1), whose weight is 0 (item 4). The second equality holds when r_k lies in the stratum ideal, and then the values are known exactly (items 1 to 3). Lean: trace_eq_sum_stratum, trace_values_stratum, alpha_k_derivation_procedure, over any nontrivial commutative ring with the units named. The old statement and its algorithm are in fsh-guts.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "**Split (owner card tap 2026-12-15T17:59:29Z, verbatim option \"Split: proposition plus conjecture\" on \"Choose how to record the proved part of the alpha-k procedure\").** The unique-weights half is now prop:jones-markov-weights-unique; this block kept only the alpha_k step. The old wording is in fsh-guts (superseded-wording/2026-12-15-braid-pullback-c).",
    },
  ],
});
