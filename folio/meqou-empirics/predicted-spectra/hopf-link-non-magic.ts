import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hopf-link-non-magic",
  title:
    "Basic facts about the Hopf link",
  interprets: "meqou-standard-model:prop:knot-operator-selection",
  uses: ["rem:torus-knot-shell-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qou-lrf1: the page asserted, without a derivation, that the Hopf link lives in the E_∞^{0,*} slot of a brane-tower spectral sequence, that non-magic shells are \"Hopf-decomposable\", and that magic shells need E_∞^{p,q≥1}. The second and third depend on the withdrawn shell-size rule. The facts about the Hopf link stay. Former text from the first removed heading on: **Cohomological location in the framework.**\nThe Hopf link lives entirely in the $E_\\infty^{0, *}$ slot of the\nbrane-tower spectral sequence\n([the mass-endomorphism conjecture](#conj:mass-endomorphism)) — the\n*descended Markov-trace* piece.\n\n**Non-magic shells use the Hopf link.**\nAt non-magic $n$ at :refterm[aether]{#aether} $q_0$, the SDP optimum\n$T^*(n, q_0)$ is **Hopf-decomposable**, expressible as a tensor\nproduct of Hopf links and trivial ribbons. It lives entirely in\n$E_\\infty^{0, *}$ (the descended Markov-trace piece per\n[Mass endomorphism conjecture](#conj:mass-endomorphism)).\n\n**Magic shells require higher-cohomology operators.**\nAt magic $n$, the SDP optimum requires non-trivial contribution\nfrom $E_\\infty^{p, q \\geq 1}$ — operators NOT Hopf-decomposable.\nThe [withdrawn torus-knot shell-binding proposal](#rem:torus-knot-shell-binding)\nproposed that the active operator at each magic $n$ is one of the six\nBring-embeddable torus knots\n$\\{T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}, T_{3,4}, T_{3,5}\\}$, none of\nwhich is Hopf-decomposable. Its shell-size rule $T_{2,n_s}$ is withdrawn,\nso that proposal does not establish which\noperator is active at a magic $n$.\n\n**Operational reading of the magic predicate.**\nSelection of the active knot operator at strand count $n$ is a\n**topological-class** decision:\n\n| $n$ class | Active knot operator | Cohomological grading |\n|---|---|---|\n| non-magic | Hopf-decomposable (e.g. $T_{2,2}^{\\otimes k}$) | $E_\\infty^{0, *}$ |\n| magic | non-Hopf Bring torus knot ($T_{p, q}$ with $q \\geq 3$, $p \\in \\{2, 3\\}$) | $E_\\infty^{p \\geq 1, q \\geq 1}$ |\n\nThis matches the empirical mass-decomposition observation\n([the mass-endomorphism conjecture](#conj:mass-endomorphism)) that descended\n$\\mathrm{tr}_M$ contributes $\\lesssim 0.5\\%$ of magic-shell binding;\nthe rest is brane-tower (= higher-cohomological) contribution.\n" },
    { kind: "note", date: "2026-11-21", body: "The withdrawal of the T(2,n_s) shell-size rule is an owner ruling of 2026-11-21 (docs/coordination/owner-rulings.md). The ruling attribution was moved here from the prose on QA review of #8837." },
    { kind: "note", date: "2026-11-21", body: "Owner ruling 2026-11-21: the nuclear Regime-I shell-size rule T(2,n_s) is withdrawn. The citation of the torus-knot shell-binding block now says so instead of using it as a result." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): It contributes only the $E^{0, *}$\ncomponent of the SDP optimum\n([prop:knot-operator-selection](#prop:knot-operator-selection))." },
  ],
  tags: [
    "hopf-link",
    "knot-operator",
    "cohomology",
    "non-magic",
    "torus-knot",
    "spectral-sequence",
  ],
});
