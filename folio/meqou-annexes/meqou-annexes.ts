import { paper, chapterRef } from "../schema/builders";
import { paperIdentity } from "../meqou-foundations/identity";

/**
 * MEQOU Annexes — paper manifest.
 *
 * One of the five MEQOU papers (owner rulings 2026-12-29, epic bean qou-mvsp):
 * 0 Foundations, 1 Geometry and Mass, 2 The Standard Model and Matter,
 * 3 Empirics, and Annexes. The volume map is ../meqou-foundations/meqou-volumes.ts;
 * labels in another MEQOU paper are cited as `paper-dir:label`.
 */
export default paper({
  title: `${paperIdentity.title}, Annexes`,
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: paperIdentity.date,
  abstract:
    "Annexes of *Models and Empirics of Quantum Observable Universes*. " +
    "The five papers are read in order: 0 Foundations, 1 Geometry and Mass, " +
    "2 The Standard Model and Matter, 3 Empirics, and the Annexes.",
  macros: {
    // NOTE: `\pp` is intentionally NOT defined here. The shared preamble
    // (latex/preamble.tex) defines `\pp` = `p` (the p-adic / finite-field
    // prime), and all content uses it that way ($\mathbb{F}_\pp$,
    // $\mathbb{Q}_\pp$, $v_\pp$). Re-emitting `\newcommand{\pp}{\mathfrak{p}}`
    // here both contradicts AGENTS.md §7aa (proton is `\mathfrak{p}`, never
    // `\pp`) and triggered a fatal "Command \pp already defined" in the
    // pdflatex compile. The proton is written `\mathfrak{p}` directly.
    nn:    { tex: "\\mathfrak{n}",  unicode: "$\\mathfrak{n}$" },
    frakr: { tex: "\\mathfrak{r}",  unicode: "𝔯" },
    frakg: { tex: "\\mathfrak{g}",  unicode: "𝔤" },
    frakb: { tex: "\\mathfrak{b}",  unicode: "𝔟" },
    frakI: { tex: "\\mathfrak{I}",  unicode: "ℑ" },
    frakK: { tex: "\\mathfrak{K}",  unicode: "𝔎" },
    frakP: { tex: "\\mathfrak{P}",  unicode: "𝔓" },
    // The empty strand, the unit for ⊗, and the unknot. Content writes these two
    // names, so each symbol is chosen here once. Diagrams drawn with tikz and block
    // titles write the glyph itself. The empty set stays \varnothing or \emptyset.
    emptystrand: { tex: "\\varnothing", unicode: "∅" },
    unknot: { tex: "{\\bigcirc}", unicode: "◯" },
    // ω-adic order (leading exponent in Conway normal form).
    // Direct analogue of p-adic ord_p; used in the surreal-numbers
    // appendix as the surreal replacement for classical Big-O.
    // See: app:surreals/rem:conway-normal-form.
    // Braced so a place-subscript composes: `\ordw_v` / `\ordw_{\mathbb{A}}`
    // would otherwise be `\mathrm{ord}_{\omega}_v` → "! Double subscript".
    ordw:  { tex: "{\\mathrm{ord}_{\\omega}}",  unicode: "ord_ω" },
  },
  chapters: [
    chapterRef({ dir: "appendix-knot-periodic-table" }),       // Annex A: Master Braid-Operator, Particle, Nuclear, and Molecular Reference Atlas (80-dps Jacobian Tables A.1–A.5)
    chapterRef({ dir: "appendix-mass-binding-algorithms" }),   // Annex B: L_0..L_4 Computational and Dual-Certificate Algorithms
    chapterRef({ dir: "appendix-standard-model" }),            // Annex C: Standard Model Parameter and Categorical Gauge Ledger
    chapterRef({ dir: "appendix-surreals" }),                  // Annex D: Surreal and Non-Archimedean Substrate Lift and Continuum Boundary
    chapterRef({ dir: "appendix-formalisation-notes" }),       // Annex E: Lean 4 Formalization Architecture and Reusable Community Libraries (qou-lanx)
    chapterRef({ dir: "notation" }),                           // Annex F: Notation Register, Categorical Glossary, and Index of Definitions
    chapterRef({ dir: "appendix-classical-results" }),         // Annex G: Classical Results Used by Reference (owner #10666 item 3)
    chapterRef({ dir: "appendix-knot-stokes-data" }),          // Annex H: q-Series Stokes Data of 4_1 and 5_2 (companion to Annex A; qou-mba8 split, owner 2026-12-27)
    chapterRef({ dir: "appendix-finite-duality" }),            // Annex I: Finite Duality over Ordered Rings (qou-mba8 split)
    chapterRef({ dir: "appendix-transfer-matrices" }),         // Annex J: Transfer Matrices, Interaction Matrices and Pauli Witnesses (qou-mba8 split)
    chapterRef({ dir: "appendix-closed-access-index" }),       // Annex K: Index of Closed-Access References (moved from the Author's Note, referee critique 2026-12-29)
  ],
});
