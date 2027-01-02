import { paper, chapterRef } from "../schema/builders";
import { paperIdentity } from "../meqou-foundations/identity";

/**
 * MEQOU Volume 2: The Standard Model and Matter — paper manifest.
 *
 * One of the five MEQOU papers (owner rulings 2026-12-29, epic bean qou-mvsp):
 * 0 Foundations, 1 Geometry and Mass, 2 The Standard Model and Matter,
 * 3 Empirics, and Annexes. The volume map is ../meqou-foundations/meqou-volumes.ts;
 * labels in another MEQOU paper are cited as `paper-dir:label`.
 */
export default paper({
  title: `${paperIdentity.title}, Volume 2: The Standard Model and Matter`,
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: paperIdentity.date,
  abstract:
    "Volume 2: The Standard Model and Matter of *Models and Empirics of Quantum Observable Universes*. " +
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
      dir: "particles-defined",
      partSummary: "Opens with definitions of the photon, hadron, electron, neutron and the rest, then explains the Standard Model and the eightfold way for a reader with only a passing acquaintance with them; nuclei, molecules and organic chemistry follow, and gravity, fluids, stochastic mechanics and information close it.",
    }), // Particles: every particle definition with a plain-words paragraph (owner tap 2026-12-18)
    chapterRef({ dir: "photon-observation" }), // Observation: the pairing of a particle with a photon (owner card 2026-12-28 17:26Z)
    chapterRef({ dir: "pair-production" }), // Two photons make a particle pair (owner 2026-12-28)
    chapterRef({ dir: "sm-forces-and-charges" }), // SM guide 1: forces, gauge groups, charges, handedness (owner 2026-12-18)
    chapterRef({ dir: "sm-qed" }), // SM guide 2: light and charge, QED
    chapterRef({ dir: "sm-qcd" }), // SM guide 3: colour, gluons, confinement, QCD
    chapterRef({ dir: "sm-weak-force" }), // SM guide 4: W, Z, handedness, Higgs mechanism
    chapterRef({ dir: "sm-one-generation" }), // SM guide 5: sixteen states, hypercharge, charges balance
    chapterRef({ dir: "sm-pieces" }), // Each section of "One strand of any degree" applied to V, W and L (owner tap 2027-01-01 20:28:30Z)
    chapterRef({ dir: "knots-particles-confinement" }), // Knots, Particles, and Confinement: particle definitions, hadron algebra, Borromean nucleons, electroweak torus-link triplet, confinement/shell hierarchy
    chapterRef({ dir: "eightfold-way" }), // The Eightfold Way and Flavor Structure: A₂ from 3-strand braiding, SU(3) flavor multiplets, U-spin, octonionic color algebra, q-deformation
    chapterRef({ dir: "mass-theory" }), // 12A Mass Analysis: pre-Archimedean Wedderburn, transfer and skein spine
    chapterRef({ dir: "mass-habiro-plancherel" }), // 12B Habiro completion, Plancherel–Wenzl measure and the crystal tower
    chapterRef({ dir: "mass-archimedean-realisation" }), // 12C post-wall Archimedean period and three-calibration realisation
    chapterRef({ dir: "nuclear-interactions" }), // Nuclear Interactions and Binding: Gröbner–Shirshov reduction, LP/SDP operator selection, beta decay, atomic braid mass, Q-values
    chapterRef({ dir: "molecular-construction" }), // Molecular braids: H₂ → benzene
    chapterRef({ dir: "organic-chemistry" }), // Organic chemistry (covalent / Hopf-ring)
    chapterRef({ dir: "gravity-spacetime" }), // Gravity emergence: contact geometry + geodesic Madelung
    chapterRef({ dir: "stochastic-mechanics" }), // [NEW Ch 18 — Phase 6 scaffold] Markov-trace stochastic dynamics, Nelson, Itô
    chapterRef({ dir: "information-theory" }), // Information-theoretic perspectives
  ],
});
