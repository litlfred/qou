import { paper, chapterRef } from "../schema/builders";
import { paperIdentity } from "./identity";

/**
 * Quantum Observable Universe — Paper manifest.
 *
 * This is the authoritative source for document structure.
 * Each chapter is referenced by directory name; the pipeline resolves
 * `<dir>/<dir>.ts` by convention (or uses `uri` override).
 *
 * Title, authors and date come from `./identity`, which the self-citation
 * `leitner2026` in `folio/schema/references.ts` also reads.
 */
export default paper({
  title: paperIdentity.title,
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  date: paperIdentity.date,
  abstract:
    // The notice is set in the draft banner's maroon (#b3261e) and in bold.
    // This string is both LaTeX (the PDF title page, generate-main-tex.ts
    // abstractToLatex, which converts only Markdown links) and Markdown with
    // KaTeX (the site, build-document-site.ts frontMatter), so **…** would
    // print literally in the PDF. Mathematics passes through both unchanged:
    // KaTeX reads `b3261e` as a hex colour, and latex/macros.tex defines an
    // xcolor of that name. Each bold span is short, since inline mathematics
    // does not break across lines.
    "This is a $\\textcolor{b3261e}{\\textbf{work in progress}}$ " +
    "(see the [work plan](https://litlfred.github.io/qou/en/beans/)), with its " +
    "[source on GitHub](https://github.com/litlfred/qou).  " +
    "$\\textbf{All definitions are provisional}$, and " +
    "$\\textbf{the material is in a state of flux}$: " +
    "results, conventions and status labels may change between versions, and open " +
    "questions and known inconsistencies are flagged in the text.  " +
    "Meaningful contributions are welcome: " +
    "see the Authors' Note for the contribution policy, the open problems, and " +
    "a summary of how the model's mass, charge, $\\beta$-decay and binding values " +
    "compare with experiment.\n\n" +
    "This monograph develops the mathematical framework of the Quantum Observable " +
    "Universe (QOU): a rigid braided monoidal category $\\mathbf{C}$ equipped with a " +
    "Frobenius--Hopf object $A \\in \\mathbf{C}$ and a fibre functor " +
    "$\\tau \\colon \\mathbf{C} \\to R\\text{-}\\mathbf{Mod}$ whose differential " +
    "geometry is governed by a substrate parameter $q$.  The dynamics is carried by one " +
    "endomorphism of $A$, the categorical Lagrangian " +
    "$\\mathcal{L}_q(\\nabla, \\psi) = \\mathcal{D}_\\nabla^{2} + \\psi^{\\ast} \\otimes \\mathcal{D}_\\nabla\\psi \\in \\mathrm{End}_{\\mathbf{C}}(A)$, " +
    "built from the categorical Dirac operator " +
    "$\\mathcal{D}_\\nabla = q^{-1}\\nabla + (1 - q^{-1})\\,\\iota_\\xi\\nabla \\colon A \\to A$ " +
    "and a state $\\psi \\colon \\mathbf{1} \\to A$; the action is its trace " +
    "$\\mathfrak{S}_q = \\mathrm{tr}(\\mathcal{L}_q) \\in \\mathrm{End}_{\\mathbf{C}}(\\mathbf{1})$.  " +
    "Every observable passes through a five-step categorical trace pipeline: from " +
    "$\\mathfrak{S}_q$, to the Iwahori--Hecke quotient " +
    "$H_n(q)$ and its Jones--Markov trace, to hyperbolic knot complements embedded " +
    "in the genus-four Bring surface $\\Sigma_4$ ($\\chi = -6$), to Archimedean " +
    "period evaluations at the substrate parameter $q_0$, and finally to " +
    "dimensionless mass ratios, binding energies, and couplings.  " +
    "Part~I establishes the categorical axioms, the five-step framing arc across " +
    "Archimedean and non-Archimedean models, and the quantum lifting and descent " +
    "tower.  Part~II develops the structural mechanics: braid and Hecke " +
    "representations, the geometry of Bring's surface, the knot--particle and " +
    "confinement hierarchy, the Eightfold Way flavour and octonionic colour " +
    "structure, the categorical mass endomorphism and $q$-hyperbolic kinematics, " +
    "the elementary-particle and nuclear mass pipeline, many-body Gröbner--Shirshov " +
    "binding, and the emergence of contact-geometric gravity.  Part~III compares " +
    "the resulting spectra against experimental data and extends the braid " +
    "formalism to molecular and organic chemistry.  Part~IV treats brane fluid " +
    "dynamics, Markov-trace stochastic mechanics, information-theoretic complexity, " +
    "and internalised measurement.",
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
    // ω-adic order (leading exponent in Conway normal form).
    // Direct analogue of p-adic ord_p; used in the surreal-numbers
    // appendix as the surreal replacement for classical Big-O.
    // See: app:surreals/rem:conway-normal-form.
    // Braced so a place-subscript composes: `\ordw_v` / `\ordw_{\mathbb{A}}`
    // would otherwise be `\mathrm{ord}_{\omega}_v` → "! Double subscript".
    ordw:  { tex: "{\\mathrm{ord}_{\\omega}}",  unicode: "ord_ω" },
  },
  chapters: [
    // ── Front matter (intro only; notation register moved to appendix) ──
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "authors-note" }),

    // ── Part I: Foundations ──────────────────────────────────────────
    // The `partTitle` field renders as a \part{...} banner before this
    // chapter; LaTeX supplies the "Part N" prefix automatically, so
    // the value here is the bare title (no "Part I:" repetition).
    // Subsequent chapters belong to the same Part until the next
    // `partTitle` is set. Per chapter-reorg proposal §6 (E3 banner
    // approach).
    chapterRef({
      dir: "quantum-universes",
      partTitle: "Foundations",
    }),                                                       // QU axioms
    chapterRef({ dir: "quantum-observable-universes" }),       // QOU axioms, q-operators, substrate parameter, Reeb derivation
    chapterRef({ dir: "models-of-qous" }),                    // Models of QOUs — FRAMING CHAPTER: 5-step arc (Cat→Alg→Geom→Arch→Phys); also model gallery + Bring's basics. Forward refs allowed (preview chapter — see docs/chapter-restructure-2026-05-25.md). Moved from Part II 2026-05-25.
    chapterRef({ dir: "lifting-and-descent" }),                // Yekutieli tower / brane tower (descent, jets, Gröbner-Shirshov filtration)

    // ── Part II: Structural Mechanics ─────────────────────────────────
    // The structural mechanism: algebra → geometry → particles & flavor →
    // mass endomorphism & q-hyperbolic geometry → mass analysis →
    // nuclear interactions → gravity.
    chapterRef({
      dir: "braids-and-knots",
      partTitle: "Structural Mechanics",
    }),                                                       // Braids, knots, Hecke quotient, Jones-Markov trace, quantum groups
    chapterRef({ dir: "quantum-networks-and-entanglement" }),  // Quantum Networks and Entanglement: electrical networks, Kron reduction (Schur complement), Kron-exact Kennelly refinement, network towers (owner, 2026-11-30)
    chapterRef({ dir: "brings-surface" }),                     // Bring's surface (deep): χ = −6, S_5/A_5 action, cohomological defect
    chapterRef({ dir: "sm-crossings-gauge" }),                 // MEQOU Vol. IV.1: crossing data and Hecke realisation of the gauge groupoid
    chapterRef({ dir: "sm-strands-chirality" }),               // MEQOU Vol. IV.2: exchange channels, generations from strand counts
    chapterRef({ dir: "sm-hypercharge-orientation" }),         // MEQOU Vol. IV.3: hypercharge sign as the orientation of Bring's surface
    chapterRef({ dir: "sm-flavour-generations" }),             // MEQOU Vol. IV.4: flavour multiplets and generations
    chapterRef({ dir: "sm-couplings-mixing" }),                // MEQOU Vol. IV.5: couplings and mixing as algebraic structure
    chapterRef({ dir: "knots-particles-confinement" }),         // Knots, Particles, and Confinement: particle definitions, hadron algebra, Borromean nucleons, electroweak torus-link triplet, confinement/shell hierarchy
    chapterRef({ dir: "eightfold-way" }),                      // The Eightfold Way and Flavor Structure: A₂ from 3-strand braiding, SU(3) flavor multiplets, U-spin, octonionic color algebra, q-deformation
    chapterRef({ dir: "mass-endomorphism" }),                   // The Mass Endomorphism: categorical mass identity, topological mass decomposition, complex volume, Markov-trace endomorphism, χ-character closed forms
    chapterRef({ dir: "climax-volume-mass" }),                 // q-Hyperbolic Geometry: Möbius energy, crossing energy & skein asymmetry, Lagrange resolvents, knot-operator energy, spectral filter
    chapterRef({ dir: "mass-theory" }),                        // Mass Analysis: geometric face, archimedean face, elementary particle, gauge, and nuclear mass pipeline
    chapterRef({ dir: "nuclear-interactions" }),                // Nuclear Interactions and Binding: Gröbner–Shirshov reduction, LP/SDP operator selection, beta decay, atomic braid mass, Q-values
    chapterRef({ dir: "gravity-spacetime" }),                  // Gravity emergence: contact geometry + geodesic Madelung

    // ── Part III: Physical Realization ────────────────────────────────
    // Predictions, comparisons to CODATA, and extension to atomic /
    // molecular / organic chemistry. New Part introduced 2026-05-25 per
    // chapter-restructure plan.
    chapterRef({
      dir: "predicted-spectra",
      partTitle: "Physical Realization",
    }),                                                       // [NEW Ch 13 — Phase 5] Predicted spectra: fundamental fermions, mesons/nucleons, atomic shells, EM coupling — split from archimedean-universe
    chapterRef({ dir: "observations" }),                       // Ch 14 Physical observations / CODATA
    chapterRef({ dir: "molecular-construction" }),             // Molecular braids: H₂ → benzene
    chapterRef({ dir: "organic-chemistry" }),                  // Organic chemistry (covalent / Hopf-ring)

    // ── Part IV: Dynamics, Information, Emergence ─────────────────────
    // Dynamical and information-theoretic deepenings of the framework.
    // Renamed 2026-05-25 from "Further Machinery". Adds Stochastic
    // Mechanics + Measurement & Observation chapters as scaffolds.
    chapterRef({
      dir: "fluid-dynamics",
      partTitle: "Dynamics, Information, Emergence",
    }),                                                       // Fluid dynamics of the brane
    chapterRef({ dir: "stochastic-mechanics" }),               // [NEW Ch 18 — Phase 6 scaffold] Markov-trace stochastic dynamics, Nelson, Itô
    chapterRef({ dir: "information-theory" }),                 // Information-theoretic perspectives
    chapterRef({ dir: "measurement-observation" }),            // [NEW Ch 20 — Phase 6 scaffold] Quantum measurement as fibre-functor behaviour

    // ── Back matter (6 Consolidated Annexes A–F, beans qou-anx0 & qou-lanx) ──
    chapterRef({ dir: "appendix-knot-periodic-table" }),       // Annex A: Master Braid-Operator, Particle, Nuclear, and Molecular Reference Atlas (80-dps Jacobian Tables A.1–A.5)
    chapterRef({ dir: "appendix-mass-binding-algorithms" }),   // Annex B: L_0..L_4 Computational, Dual-Certificate, and Transfer-Matrix Algorithms
    chapterRef({ dir: "appendix-standard-model" }),            // Annex C: Standard Model Parameter and Categorical Gauge Ledger
    chapterRef({ dir: "appendix-surreals" }),                  // Annex D: Surreal and Non-Archimedean Substrate Lift and Continuum Boundary
    chapterRef({ dir: "appendix-formalisation-notes" }),       // Annex E: Lean 4 Formalization Architecture and Reusable Community Libraries (qou-lanx)
    chapterRef({ dir: "notation" }),                           // Annex F: Notation Register, Categorical Glossary, and Index of Definitions
    chapterRef({ dir: "appendix-classical-results" }),         // Annex G: Classical Results Used by Reference (owner #10666 item 3)
  ],
});
