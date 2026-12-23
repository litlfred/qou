import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "lean.ref moved from the group-level `lift_iff` to `yekutieli_gerbe_tower_lift_iff` (`lean/QOU/LiftingDescent/YekutieliGerbeTower.lean`): for a tower of central extensions of gerbes over a site, an object lifts if and only if its Čech obstruction class vanishes, and persistence of a nonzero class forbids a lift at every level. The covering hypotheses are now in the statement. Not formalised: the gerbe and banding hypotheses for the stacks of Hopf lifts (assumed in the statement, tracked by qou-plof) and the vanishing $H^2(M, \\mathcal{O}_M^\\times) = 0$ on a closed surface (qou-x2ob). The caveat of 2026-11-29 describes the earlier target." },
    { kind: "refined-framing", date: "2026-12-07", body: "Gerbe hypothesis made explicit (owner: \"Fix all as proposed\", 2026-12-07). The previous text read: \"The [jet prolongation](#prop:jet-prolongation) produces central extensions of gerbes: $1 \\to \\mathcal{B} \\to \\mathfrak{G}_{n+1} \\to \\mathfrak{G}_n \\to 1$. [...] Suppose this stack is a gerbe banded by $\\mathcal{B}$.\" The jet prolongation supplies the Hopf algebra $T(A)$ and its splitting; that the stacks of Hopf lifts are $\\mathcal{B}$-banded gerbes forming central extensions is now an assumption of the statement." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `lift_iff` proves the group-level reduction: in a tower of central group extensions a homomorphism lifts if and only if its obstruction class is trivial; the gerbe extensions $1 \\to \\mathcal{B} \\to \\mathfrak{G}_{n+1} \\to \\mathfrak{G}_n \\to 1$, the lifting of the Frobenius–Hopf object, and the vanishing $H^2(M,\\mathcal{O}_M^\\times) = 0$ on a closed surface are not formalised." },
  ],
  label: "prop:yekutieli-lifting",
  lean: { ref: "qou:QOU.LiftingDescent.yekutieli_gerbe_tower_lift_iff", validation: "not_checked" },
  title: "Categorical lifting condition holds in the brane tower",
  tags: ["yekutieli", "lifting", "brane-tower"],
  examples: ["ex:yekutieli-lifting-su2"],
  uses: ["def:quantum-characteristic-classes"],
  provedIn: { cite: "yekutieli2010", locator: "Theorem 4.17, for the lifting criterion; its Čech form is proved in Lean here" },
  tracking: ["qou-plof", "qou-x2ob"],
  proofs: ["prf:yekutieli-lifting"],
});
