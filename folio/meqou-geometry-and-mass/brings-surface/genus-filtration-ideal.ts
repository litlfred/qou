import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Archimedean.genus_filtration_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21301." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration `genus_filtration_ideal` is a definition of a proposition over an assumed context (genus $4$, rank $5$, exponent $5$, and the killing of $T_{2,p}$ for primes $p \\geq 11$), not a theorem; the sibling file proves the irreducible count $2 + 3 = 5$, the Chebyshev degree and leading-coefficient facts, and $(p-1)/2 > 4$ for $p \\geq 11$, while that $\\mathfrak{I}_4 = (u^5)$ kills $T_{2,p}$ is not formalised." },
  ],
  label: "prop:genus-filtration-ideal",
  title:
    "Genus-filtration ideal and the Chebyshev obstruction for $T_{2,p}$",
  tags: [
    "torus-knot",
    "ideal",
    "chebyshev",
    "yekutieli",
    "obstruction",
    "genus",
    "hecke-algebra",
    "completeness",
  ],
  lean: { ref: "qou:QOU.Archimedean.genus_filtration_every_item",
    validation: "not_checked",
  },
  uses: [
    "prop:cohomological-embedding",
    "meqou-foundations:prop:categorical-dq-squared",
  ],
  cites: ["yekutieli2010"],
  proofs: ["prf:genus-filtration-ideal"],
});
