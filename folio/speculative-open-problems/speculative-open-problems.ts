import { paper, chapterRef } from "../schema/builders";

/**
 * Speculative Formulations of Classical Open Problems in the Quantum Observable Universe.
 *
 * Companion document recording the six-rung relational obstruction hierarchy,
 * interpretive dictionary identifications, and classical bridge walls connecting
 * the proved algebra of Models and Empirics of Quantum Observable Universes
 * to the Collatz, P versus NP, Riemann, Birch--Swinnerton-Dyer, figure-eight
 * transcendence, q-geometric Langlands, Yang--Mills, and Navier--Stokes problems.
 */
export default paper({
  title:
    "Speculative Formulations of Classical Open Problems in the Quantum Observable Universe",
  authors: ["Frederick Leitner"],
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: "2026-12-16",
  abstract:
    "This companion paper organises the speculative formulations of classical open " +
    "problems within the Quantum Observable Universe (QOU) framework into a six-rung " +
    "relational obstruction hierarchy ordered by functor boundary stage, Hochschild " +
    "and profinite cohomological degree, and arithmetical complexity: Rung 0 (causal " +
    "writhe well-foundedness, finite-stage Tarski decidability, Lawvere diagonalisation, " +
    "and stratified Gödel consistency reflection across accuracy stages), Rung 1a " +
    "(Collatz Laurent orbit reachability and valuation-descent obstructions), Rung 1b " +
    "(P versus NP split between Hochschild cocenter traces and root-of-unity outer " +
    "derivations), Rung 2a (Riemann hypothesis profinite divided-power towers, integral " +
    "Kummer derived limits, and archimedean Weil polarisation positivity), Rung 2b " +
    "(Birch and Swinnerton-Dyer central-point evaluation of Bring's H¹ factor versus " +
    "Galois Selmer torsors), together with figure-eight period transcendence and " +
    "speculative q-geometric Langlands duality, Rung 3a (Yang--Mills mass gap, where " +
    "the Clay problem assumes a classical q = 1 translation-invariant continuum on ℝ⁴ " +
    "for every compact simple Lie group G whereas QOU derives a position-dependent " +
    "local gap from n >= 2 Madelung bulk quantum pressure across spatially varying " +
    "q(x) > 1 patches), and Rung 3b (the continuum degeneration bridge to the main " +
    "monograph's q-Navier--Stokes model). None of these formulations proves, settles, " +
    "or reduces the corresponding classical problem; each chapter separates proved " +
    "commutative-ring algebra and obstruction theorems from interpretive identifications " +
    "and named classical bridge walls.",
  macros: {
    nn:    { tex: "\\mathfrak{n}",  unicode: "$\\mathfrak{n}$" },
    frakr: { tex: "\\mathfrak{r}",  unicode: "𝔯" },
    frakg: { tex: "\\mathfrak{g}",  unicode: "𝔤" },
    frakb: { tex: "\\mathfrak{b}",  unicode: "𝔟" },
    frakI: { tex: "\\mathfrak{I}",  unicode: "ℑ" },
    frakK: { tex: "\\mathfrak{K}",  unicode: "𝔎" },
    frakP: { tex: "\\mathfrak{P}",  unicode: "𝔓" },
    ordw:  { tex: "{\\mathrm{ord}_{\\omega}}",  unicode: "ord_ω" },
  },
  chapters: [
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "collatz-framing" }),
    chapterRef({ dir: "p-vs-np-framing" }),
    chapterRef({ dir: "riemann-hypothesis-framing" }),
    chapterRef({ dir: "birch-swinnerton-dyer-framing" }),
    chapterRef({ dir: "vol41-transcendence-framing" }),
    chapterRef({ dir: "q-geometric-langlands" }),
    chapterRef({ dir: "exceptional-divisor-framing" }),
    chapterRef({ dir: "yang-mills-framing" }),
    chapterRef({ dir: "solitons-framing" }),
    chapterRef({ dir: "confinement-phases" }),
    chapterRef({ dir: "nuclear-questions" }),
    chapterRef({ dir: "dark-sector-questions" }),
    chapterRef({ dir: "genus-two-quintic" }),
    chapterRef({ dir: "cross-problem-unification" }),
  ],
});
