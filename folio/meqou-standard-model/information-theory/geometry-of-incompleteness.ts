import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:geometry-of-incompleteness",
  title:
    "The geometry of incompleteness: inaccessible degree-0 data exist",
  lean: {
    ref: "qou:QOU.Information.horizon_nonempty_of_physical",
    validation: "not_checked",
  },
  tags: [
    "incompleteness",
    "physical-intractability",
    "jet-horizon",
    "godel",
    "turing-complete",
    "degree-zero",
    "information-theory",
  ],
  uses: ["def:computational-boundary", "meqou-geometry-and-mass:def:information-bandwidth", "prop:flip-amplitude-and-part"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Narrowed by the result-completeness drain (standing rule 2026-12-11). Rule 2: the reading hypothesis on the device (bandwidth B, reads all 3^{3n} leaves) and the Goedel hypotheses (consistent, recursively axiomatised theory interpreting arithmetic; unprovability assumed, as in Lean hgodel) are now in the statement. Rule 4: the statement keeps what Lean proves, the existence of inaccessible degree-0 data (horizon_nonempty_of_physical; inaccessible_of_unprovable). The identification with a nonempty jet horizon V(h), Gamma(H, A_0) = 0, and with an event horizon moved to rem:geometry-of-incompleteness-horizon-reading. Dependents (thm:graded-observational-completeness) use only the inaccessible-datum notion." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved to QOU.Information.horizon_nonempty_of_physical, which proves the non-emptiness from the physical witness alone, for any provability predicate: a boundary datum whose bandwidth-$B$ extractor reads the full $3^{3n}$ tree is inaccessible. Its only hypothesis is that reading model of the device, as in the statement's scope. QOU.Information.geometry_of_incompleteness, which also uses the Gödel witness, takes the unprovability as a hypothesis (Gödel's theorem is cited, not formalised). Both are sorry-free. The statement's parenthetical now claims Gödel-expressiveness through universal Toffoli gates only at $q = 1$ (cited [toffoli1980, bennett1973]), in agreement with prop:q-game-of-life item 2 (owner card 2026-12-07)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (the physical-intractability theorem `QOU.Information.qou_physical_intractability_unconditional`)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean structure\n\nThe end of the chain is `QOU.Information.geometry_of_incompleteness`: from a Gödel datum with $\\neg\\,\\text{formallyProvable}$ and a boundary datum whose bandwidth-$B$ extractor reads the full $3^{3n}$ tree, both are `Inaccessible`, and `horizon_nonempty` derives $\\exists\\, d,\\ \\text{Inaccessible}\\ d$. The physical leg is discharged by `qou_physical_intractability_unconditional`; the exponential-domination fact it rests on is proved (`superPoly_two_pow`)." },
    {
      kind: "note",
      body:
        "Scope: an **existence** statement about substrate structure (a nonempty jet horizon), NOT a claim of $\\mathrm{P} \\neq \\mathrm{NP}$ (which needs the separate, open counting$\\to$decision transfer). The physical-intractability witness is *derived* (`qou_physical_intractability_unconditional`, from the $3^{3n}$ resolution tree + the Bekenstein bandwidth bound); the formal witness is Gödel incompleteness, taken as the hypothesis $\\neg\\,\\text{formallyProvable}$.",
    },
  ],
});
