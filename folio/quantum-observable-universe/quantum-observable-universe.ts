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
    "The work is in six volumes and appendices.  " +
    "Volume~0, the Prologue, says where the results and key formulas are and " +
    "gives reading paths for physicists and for mathematicians.  " +
    "Volume~I, Braided Monoidal Foundations, states the categorical axioms of " +
    "quantum universes and quantum observable universes, builds electrical " +
    "networks and their Kron reduction from categorical steps, and constructs the " +
    "quantum lifting and descent tower.  " +
    "Volume~II, Transcription, carries the category to physics along the five-step " +
    "arc: braid and Hecke representations with the Jones--Markov trace, the " +
    "categorical mass endomorphism, $q$-hyperbolic geometry, and Bring's surface.  " +
    "Volume~III, The Gauge Category and its Standard-Model Representations (in preparation), " +
    "treats " +
    "crossings, exchange and chirality, hypercharge, flavour multiplets, couplings " +
    "and mixing as algebraic structure, before any value is evaluated.  " +
    "Volume~IV, Particles, Matter and Dynamics, develops the knot--particle and " +
    "confinement hierarchy, the Eightfold Way, the mass pipeline, nuclear binding, " +
    "molecular and organic chemistry, brane fluid dynamics, Markov-trace stochastic " +
    "mechanics, information theory, measurement, and contact-geometric gravity.  " +
    "Volume~V, Empirical Comparisons, sets the predicted spectra against " +
    "experimental data.  " +
    "The appendices hold reference tables, algorithms, the Standard-Model " +
    "parameter ledger, surreal and non-Archimedean extensions, notes on the Lean " +
    "formalisation, the notation register, and classical results used by reference.",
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
    // Chapter order and Part banners follow the MEQOU volume map
    // (./meqou-volumes.ts; owner, 2026-12-10, docs/coordination/owner-rulings.md):
    // one structure for the PDF Parts and the volume map. Each `partTitle`
    // renders as a \part{...} banner before its chapter; LaTeX supplies the
    // "Part N" prefix, so the value is the bare title. Later chapters belong to
    // the same Part until the next `partTitle`. scripts/check-meqou-volumes.ts
    // checks that this list and the map agree.

    // ── Volume 0, Prologue (front matter: no Part banner; the chapters
    //    before the first Part are the front matter in the PDF and the site) ──
    chapterRef({ dir: "introduction" }),
    chapterRef({ dir: "authors-note" }),

    // ── Volume I: Braided Monoidal Foundations ───────────────────────
    chapterRef({
      dir: "quantum-universes",
      partTitle: "Braided Monoidal Foundations",
    }),                                                       // QU axioms
    chapterRef({ dir: "quantum-observable-universes" }),       // QOU axioms, q-operators, substrate parameter, Reeb derivation
    chapterRef({ dir: "quantum-networks-and-entanglement" }),  // Electrical networks, Kron reduction (Schur complement), Kron-exact Kennelly refinement, network towers
    chapterRef({ dir: "lifting-and-descent" }),                // Yekutieli tower / brane tower (descent, jets, Gröbner-Shirshov filtration)

    // ── Volume II: Transcription ─────────────────────────────────────
    chapterRef({
      dir: "models-of-qous",
      partTitle: "Transcription",
    }),                                                       // Models of QOUs: the five-step arc (Cat→Alg→Geom→Arch→Phys), model gallery, Bring's basics
    chapterRef({ dir: "braids-and-knots" }),                   // Braids, knots, Hecke quotient, Jones-Markov trace, quantum groups
    chapterRef({ dir: "mass-endomorphism" }),                  // Categorical mass identity, topological mass decomposition, complex volume, Markov-trace endomorphism, χ-character closed forms
    chapterRef({ dir: "climax-volume-mass" }),                 // q-Hyperbolic geometry: Möbius energy, crossing energy & skein asymmetry, Lagrange resolvents, knot-operator energy, spectral filter
    chapterRef({ dir: "brings-surface" }),                     // Bring's surface: χ = −6, S_5/A_5 action, cohomological defect

    // ── Volume III: The Gauge Category and its Standard-Model
    //    Representations ──────────────────────────────────────────────
    chapterRef({
      dir: "sm-crossings-gauge",
      partTitle: "The Gauge Category and its Standard-Model Representations",
    }),                                                       // Crossing data and Hecke realisation of the gauge groupoid
    chapterRef({ dir: "sm-strands-chirality" }),               // Exchange channels, generations from strand counts
    chapterRef({ dir: "sm-hypercharge-orientation" }),         // Hypercharge sign as the orientation of Bring's surface
    chapterRef({ dir: "sm-flavour-generations" }),             // Flavour multiplets and generations
    chapterRef({ dir: "sm-couplings-mixing" }),                // Couplings and mixing as algebraic structure

    // ── Volume IV: Particles, Matter and Dynamics ────────────────────
    chapterRef({
      dir: "knots-particles-confinement",
      partTitle: "Particles, Matter and Dynamics",
    }),                                                       // Particle definitions, hadron algebra, Borromean nucleons, electroweak torus-link triplet, confinement/shell hierarchy
    chapterRef({ dir: "eightfold-way" }),                      // A₂ from 3-strand braiding, SU(3) flavor multiplets, U-spin, octonionic color algebra, q-deformation
    chapterRef({ dir: "mass-theory" }),                        // Mass analysis: geometric face, archimedean face, elementary particle, gauge, and nuclear mass pipeline
    chapterRef({ dir: "nuclear-interactions" }),               // Gröbner–Shirshov reduction, LP/SDP operator selection, beta decay, atomic braid mass, Q-values
    chapterRef({ dir: "molecular-construction" }),             // Molecular braids: H₂ → benzene
    chapterRef({ dir: "organic-chemistry" }),                  // Organic chemistry (covalent / Hopf-ring)
    chapterRef({ dir: "fluid-dynamics" }),                     // Fluid dynamics of the brane
    chapterRef({ dir: "stochastic-mechanics" }),               // Markov-trace stochastic dynamics, Nelson, Itô
    chapterRef({ dir: "information-theory" }),                 // Information-theoretic perspectives
    chapterRef({ dir: "measurement-observation" }),            // Quantum measurement as fibre-functor behaviour
    chapterRef({ dir: "gravity-spacetime" }),                  // Gravity emergence: contact geometry + geodesic Madelung

    // ── Volume V: Empirical Comparisons (comparison chapters) ────────
    chapterRef({
      dir: "predicted-spectra",
      partTitle: "Empirical Comparisons",
    }),                                                       // Predicted spectra: fundamental fermions, mesons/nucleons, atomic shells, EM coupling
    chapterRef({ dir: "observations" }),                       // Physical observations / CODATA

    // ── Appendices (lettered A–G; a separate part after Volume V) ────
    // Each annex chapter carries a `tabLabel`, so the PDF build compiles it
    // as a standalone appendix PDF and leaves it out of main.tex; the banner
    // below therefore renders on the site, not in the main PDF.
    chapterRef({
      dir: "appendix-knot-periodic-table",
      partTitle: "Appendices",
    }),                                                       // Annex A: Master Braid-Operator, Particle, Nuclear, and Molecular Reference Atlas (80-dps Jacobian Tables A.1–A.5)
    chapterRef({ dir: "appendix-mass-binding-algorithms" }),   // Annex B: L_0..L_4 Computational, Dual-Certificate, and Transfer-Matrix Algorithms
    chapterRef({ dir: "appendix-standard-model" }),            // Annex C: Standard Model Parameter and Categorical Gauge Ledger
    chapterRef({ dir: "appendix-surreals" }),                  // Annex D: Surreal and Non-Archimedean Substrate Lift and Continuum Boundary
    chapterRef({ dir: "appendix-formalisation-notes" }),       // Annex E: Lean 4 Formalization Architecture and Reusable Community Libraries (qou-lanx)
    chapterRef({ dir: "notation" }),                           // Annex F: Notation Register, Categorical Glossary, and Index of Definitions
    chapterRef({ dir: "appendix-classical-results" }),         // Annex G: Classical Results Used by Reference
  ],
});
