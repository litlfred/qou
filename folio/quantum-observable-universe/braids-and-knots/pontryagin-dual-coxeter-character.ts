import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `pontryagin_dual_coxeter_character_structural` proves, for every $n \\geq 2$, that an additive endomorphism of $\\mathbb{Z}/2$ is determined by its value at $1$ and that the transposition $(0\\,1)$ has sign $-1$; the identification $\\mathrm{Hom}(\\mathbb{Z}/2, \\mathbb{C}^\\times) \\cong \\mathbb{Z}/2$, the isomorphism $S_n^{\\mathrm{ab}} \\cong \\mathbb{Z}/2$, and the link to the bar involution are not formalised." },
  ],
  label: "thm:pontryagin-dual-coxeter-character",
  title:
    "Pontryagin self-duality on abelianised Coxeter group $S_n^{\\mathrm{ab}} \\cong \\mathbb{Z}/2$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.pontryagin_dual_coxeter_character_structural",
    validation: "not_checked",
  },
  uses: [
    "def:hecke-normal-form",
    "def:bar-involution",
  ],
  cites: [
    "pontryagin1934",
    "hewitt-ross1979",
  ],
  tags: [
    "pontryagin",
    "duality-d20",
    "abelianised-coxeter",
    "character-measure",
    "low-priority",
    "non-abelian-restriction",
    "closure-tier-a",
    "phase-1-discharge",
  ],
});
