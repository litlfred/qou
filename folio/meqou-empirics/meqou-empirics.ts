import { paper, chapterRef } from "../schema/builders";
import { paperIdentity } from "../meqou-foundations/identity";

/**
 * MEQOU Volume 3: Empirics — paper manifest.
 *
 * One of the five MEQOU papers (owner rulings 2026-12-29, epic bean qou-mvsp):
 * 0 Foundations, 1 Geometry and Mass, 2 The Standard Model and Matter,
 * 3 Empirics, and Annexes. The volume map is ../meqou-foundations/meqou-volumes.ts;
 * labels in another MEQOU paper are cited as `paper-dir:label`.
 */
export default paper({
  title: `${paperIdentity.title}, Volume 3: Empirics`,
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: paperIdentity.date,
  abstract:
    "Volume 3: Empirics of *Models and Empirics of Quantum Observable Universes*. " +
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
    chapterRef({
      dir: "predicted-spectra",
      partSummary: "Sets the model's results beside experimental data, taking $R = \\mathbb{R}$; each comparison cites the lemma or definition that defines the model and shows the result.",
    }), // [NEW Ch 13 — Phase 5] Predicted spectra: fundamental fermions, mesons/nucleons, atomic shells, EM coupling — split from archimedean-universe
    chapterRef({ dir: "observations" }), // Ch 14 Physical observations / CODATA
    chapterRef({ dir: "standard-model-comparisons" }), // Measured values moved from the Volume II guides (owner tap 2027-01-01 21:40:14Z)
    chapterRef({ dir: "predictions-and-falsifiers" }), // Ch 15 Pre-Registered Predictions and Falsifiers (Issue #19175)
  ],
});
