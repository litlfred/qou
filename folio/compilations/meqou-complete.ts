import {
  compositePublication,
  compositePublicationPartRef,
} from "../schema/builders";
import { paperIdentity } from "../meqou-foundations/identity";

/**
 * Models and Empirics of Quantum Observable Universes — Complete Multi-Volume
 * Composite Publication manifest.
 *
 * Owner ruling 2026-12-30 (Option P2): assembles the five standalone MEQOU
 * papers (`meqou-foundations`, `meqou-geometry-and-mass`,
 * `meqou-standard-model`, `meqou-empirics`, `meqou-annexes`) into a formal
 * BIBO/FaBiO `CompositePublication` (`bibo:CollectedDocument` +
 * `bibo:MultiVolumeBook`) with ordered `dcterms:hasPart` / inverse
 * `dcterms:isPartOf` Knowledge Graph projection and a single unified LaTeX PDF.
 */
export default compositePublication({
  id: "meqou-complete",
  kind: "multi-volume-book",
  title: paperIdentity.title,
  subtitle: "Complete Edition: Volumes 0–3 and Annexes",
  authors: paperIdentity.authors,
  affiliations: [],
  emails: ["frederick.leitner@gmail.com"],
  urls: [
    "https://litlfred.github.io/qou/",
    "https://github.com/litlfred/qou",
  ],
  date: paperIdentity.date,
  citationKey: "leitner2026",
  description:
    "Unified multi-volume book edition of Models and Empirics of Quantum Observable Universes, " +
    "assembling Volume 0 (Foundations), Volume 1 (Geometry and Mass), " +
    "Volume 2 (The Standard Model and Matter), Volume 3 (Empirics), " +
    "and Annexes A–K into a single cross-referenced publication.",
  tags: [
    "quantum",
    "category-theory",
    "formalization",
    "meqou",
    "multi-volume-book",
  ],
  abstract:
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
    "bent by a single number, the aether deformation parameter $q$.  A quantum observable universe is a " +
    "rigid braided monoidal category $\\mathbf{C}$ of processes, a Frobenius--Hopf object $A " +
    "\\in \\mathbf{C}$ (the aether, shared by every observer), and a transcription functor " +
    "$\\tau \\colon \\mathbf{C} \\to R\\text{-}\\mathbf{Mod}$ that writes processes down over any " +
    "commutative ring $R$.  The quantum group is not put in by hand.  One observability " +
    "axiom, that the vacuum algebra is Noetherian, makes the fundamental state space rank two " +
    "through cited steps, and its " +
    "rigidity then forces the Temperley--Lieb relations of the representations of " +
    "$\\mathrm{SU}_q(2)$; the remaining inputs are named in the text.\n\n" +
    "The dynamics is one endomorphism of $A$.  Every object $X$ carries a frame coaction $X " +
    "\\to A \\otimes X$ through the aether, and the first-order jet of that coaction is a " +
    "connection $\\nabla$, canonical on modules that are free over $A$.  The categorical Dirac " +
    "operator $\\mathcal{D}_\\nabla = q^{-1}\\nabla + (1 - q^{-1})\\,\\iota_\\xi\\nabla \\colon A \\to " +
    "A$ weighs $\\nabla$ against its part along the internal time flow $\\xi$.  With a state " +
    "$\\psi \\colon \\emptystrand \\to A$ it gives the categorical Lagrangian " +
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
    "fixes $q$ at $q_0 \\approx 1.10998$.  No value on the accuracy scorecard is yet derived " +
    "from these alone: each comparison with experiment rests on a named conjecture, an " +
    "identification or a choice, and the scorecard is set out in those parts.  Conditionally " +
    "on named conjectures, the tau-to-electron mass ratio falls within its experimental error " +
    "bar, and the fine-structure constant, the electroweak scale, the electron's magnetic " +
    "anomaly $\\alpha/2\\pi$ and nuclear binding energies across the chart of nuclides " +
    "follow.  For the fine-structure " +
    "constant the conjectured form is the two-loop fixed-point equation $\\alpha^{-1} = " +
    "q[9]_q[10]_q + \\tfrac{2}{3\\pi} + \\alpha H_q(1 - h^2\\alpha) + c_2\\alpha^2$ on Bring's " +
    "surface, with $h = q - q^{-1}$, $H_q$ the Habiro norm and $c_2$ a weight-three Bloch " +
    "defect; the index $9$ and the prefactor $q$ in it are chosen, not derived.  Negative " +
    "results are reported beside the positive ones: the $12$ is not yet derived, and giving " +
    "each lepton the hyperbolic volume of its braid caps the tau far below its measured mass. " +
    "Every agreement and every gap is reported as calculated, and the results are formalised " +
    "in Lean 4 alongside the text.\n\n" +
    "This complete edition assembles the five parts of the monograph into a single " +
    "cross-referenced book: Volume 0 (Foundations), Volume 1 (Geometry and Mass), " +
    "Volume 2 (The Standard Model and Matter), Volume 3 (Empirics, where model " +
    "quantities meet experimental measurements over $R = \\mathbb{R}$), and Annexes A--K.",
  bibliographyMode: "unified",
  renderMode: "unified-latex",
  parts: [
    compositePublicationPartRef({
      dir: "meqou-foundations",
      volumeNumber: 0,
      title: "Foundations",
      summary:
        "The axioms: quantum universes, the vacuum, observable universes, models, lifting and descent, braids and knots, and quantum networks.",
    }),
    compositePublicationPartRef({
      dir: "meqou-geometry-and-mass",
      volumeNumber: 1,
      title: "Geometry and Mass",
      summary:
        "Quantum geometry, Bring's surface, the mass endomorphism, the aether and its fluid dynamics; no particle is named.",
    }),
    compositePublicationPartRef({
      dir: "meqou-standard-model",
      volumeNumber: 2,
      title: "The Standard Model and Matter",
      summary:
        "Particle definitions, the Standard Model and the eightfold way, mass, nuclei, molecules, and the emergence chapters.",
    }),
    compositePublicationPartRef({
      dir: "meqou-empirics",
      volumeNumber: 3,
      title: "Empirics",
      summary:
        "The model's results set beside experimental data, over the real numbers.",
    }),
    compositePublicationPartRef({
      dir: "meqou-annexes",
      partLabel: "Annexes",
      title: "Annexes",
      summary:
        "Reference atlas, algorithms, Standard Model ledger, surreal lift, formalisation notes, notation and classical results.",
    }),
  ],
});
