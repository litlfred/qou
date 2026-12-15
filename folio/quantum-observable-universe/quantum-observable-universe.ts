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
    "This monograph asks whether matter and its interactions can be rebuilt from how " +
    "processes fit together, one after another and side by side, once ordinary symmetry is " +
    "bent by a single number, the aether parameter $q$.  A quantum observable universe is a " +
    "rigid braided monoidal category $\\mathbf{C}$ of processes, a Frobenius--Hopf object $A " +
    "\\in \\mathbf{C}$ (the aether, shared by every observer), and a transcription functor " +
    "$\\tau \\colon \\mathbf{C} \\to R\\text{-}\\mathbf{Mod}$ that writes processes down over any " +
    "commutative ring $R$.  The quantum group is not put in by hand.  Under one named " +
    "assumption on how state spaces grow, the fundamental state space has rank two, and its " +
    "rigidity then forces the Temperley--Lieb relations of the representations of " +
    "$\\mathrm{SU}_q(2)$; the remaining inputs are named in the text.\n\n" +
    "The dynamics is one endomorphism of $A$.  Every object $X$ carries a frame coaction $X " +
    "\\to A \\otimes X$ through the aether, and the first-order jet of that coaction is a " +
    "connection $\\nabla$, canonical on modules that are free over $A$.  The categorical Dirac " +
    "operator $\\mathcal{D}_\\nabla = q^{-1}\\nabla + (1 - q^{-1})\\,\\iota_\\xi\\nabla \\colon A \\to " +
    "A$ weighs $\\nabla$ against its part along the internal time flow $\\xi$.  With a state " +
    "$\\psi \\colon \\mathbf{1} \\to A$ it gives the categorical Lagrangian " +
    "$\\mathcal{L}_q(\\nabla, \\psi) = \\mathcal{D}_\\nabla^{2} + \\psi^{\\ast} \\otimes " +
    "\\mathcal{D}_\\nabla\\psi \\in \\mathrm{End}_{\\mathbf{C}}(A)$, and the action $\\mathfrak{S}_q " +
    "= \\mathrm{tr}(\\mathcal{L}_q)$ is proved to be its categorical trace.\n\n" +
    "Particles are braids: elements of the braid groups $B_n$, read in their Hecke algebras " +
    "$H_n(q)$, which interact on Bring's surface of genus four.  The electron is the " +
    "three-strand braid $\\sigma_0\\sigma_1\\sigma_0$, the nucleons are Borromean " +
    "three-strand braids, and the photon is the conjugacy class of a four-term element of " +
    "the three-strand Hecke algebra.  Interactions are " +
    "written with explicit vertex operators on this tower of Hecke algebras, whose " +
    "modes are the braid operator and the conditional expectation of the Jones--Markov trace. " +
    "A mass is the Jones--Markov trace of a braid.  Three exact tools turn such traces into " +
    "numbers.  A Gröbner--Shirshov normal form, which needs only the quadratic Hecke rule, " +
    "reduces the product of a nucleus's crossing factors, one for each crossing of two " +
    "nucleons, to an exact normal form whose trace gives the mass, and with it the binding " +
    "energy of the nucleus; this is not the separately defined crossing energy of a braid.  A simplicial non-abelian " +
    "Stokes theorem writes each loop holonomy as an ordered product of face curvatures; that " +
    "the action is evaluated through this product is a reading, not yet a theorem.  A " +
    "$q$-tetrahedral network geometry gives the binding values and rests on named " +
    "conjectures.  Results come in exact closed form, most often a rational number or a " +
    "rational function of $q$, and are evaluated numerically only when they meet a " +
    "measurement.  Each prediction is a self-contained module whose exact computation runs on " +
    "an ordinary desktop computer.\n\n" +
    "The shape of the Standard Model follows from five strands: colour on three and the weak " +
    "force on two, one generation as the sixteen even states, hypercharges forced by anomaly " +
    "cancellation, and $27$ interaction terms matching the Standard Model with massive " +
    "neutrinos; the inputs these steps rest on are named in the text.  The numbers use three " +
    "measured calibrations and one fitted whole number, the $12$ in the proton identity that " +
    "fixes $q$ at $q_0 \\approx 1.10998$.  With these, the tau-to-electron mass ratio is " +
    "derived within its experimental error bar.  The fine-structure constant, the electroweak " +
    "scale, the electron's magnetic anomaly $\\alpha/2\\pi$ and nuclear binding energies across " +
    "the chart of nuclides follow conditionally on named premises.  For the fine-structure " +
    "constant the conjectured form is the two-loop fixed-point equation $\\alpha^{-1} = " +
    "q[9]_q[10]_q + \\tfrac{2}{3\\pi} + \\alpha H_q(1 - h^2\\alpha) + c_2\\alpha^2$ on Bring's " +
    "surface, with $h = q - q^{-1}$, $H_q$ the Habiro norm and $c_2$ a weight-three Bloch " +
    "defect; the index $9$ and the prefactor $q$ in it are chosen, not derived.  Negative " +
    "results are reported beside the positive ones: the $12$ is not yet derived, and giving " +
    "each lepton the hyperbolic volume of its braid caps the tau far below its measured mass. " +
    "Every agreement and every gap is reported as calculated, and the results are formalised " +
    "in Lean 4 alongside the text.",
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
