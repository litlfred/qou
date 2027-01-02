import { paper, chapterRef } from "../schema/builders";
import { paperIdentity } from "../meqou-foundations/identity";

/**
 * MEQOU Volume 1: Geometry and Mass — paper manifest.
 *
 * One of the five MEQOU papers (owner rulings 2026-12-29, epic bean qou-mvsp):
 * 0 Foundations, 1 Geometry and Mass, 2 The Standard Model and Matter,
 * 3 Empirics, and Annexes. The volume map is ../meqou-foundations/meqou-volumes.ts;
 * labels in another MEQOU paper are cited as `paper-dir:label`.
 */
export default paper({
  title: `${paperIdentity.title}, Volume 1: Geometry and Mass`,
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: paperIdentity.date,
  abstract:
    "Volume 1: Geometry and Mass of *Models and Empirics of Quantum Observable Universes*. " +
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
    chapterRef({ dir: "q-geometry" }), // q-Geometry: quantum integers, q-tetrahedra, q-geodesics, Podleś sphere, Bring's surface, ideal tetrahedra and knot volumes (owner card 2026-12-19)
    chapterRef({ dir: "knot-stokes-data" }), // The q-Series Stokes Data of 4_1 and 5_2: trace-field, saddle sum rule, unimodular Stokes matrices, Borel resurgence, tetrahedron index (promoted from Annex H, qou-axp1 Tranche A6a)
    chapterRef({ dir: "brings-surface" }), // Bring's surface (deep): χ = −6, S_5/A_5 action, cohomological defect
    chapterRef({ dir: "mass-endomorphism" }), // The Mass Endomorphism: categorical mass identity, topological mass decomposition, complex volume, Markov-trace endomorphism, χ-character closed forms
    chapterRef({ dir: "climax-volume-mass" }), // q-Hyperbolic Geometry: Möbius energy, crossing energy & skein asymmetry, Lagrange resolvents, knot-operator energy, spectral filter
    chapterRef({ dir: "mechanics-of-the-aether" }), // Mechanics of the Aether: emergence material that cites nothing in Vols II–III (pressure, q-NS and vortices so far; owner 2026-12-18)
    chapterRef({ dir: "fluid-dynamics" }), // Fluid dynamics of the brane (moved from Vol 2 to Vol 1, bean qou-v5c1)
    chapterRef({ dir: "information" }), // Information: horizons, derivations, incompleteness, entropy and channels, coordinate-free (owner 2026-12-28, DR-3662)
    chapterRef({ dir: "computation" }), // Computation: normal forms, confinement levels and programs, assembly of blocks, circuits, in the tile transcription (owner 2026-12-28, DR-3662)
  ],
});
