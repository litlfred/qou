import { identification } from "../../schema/builders";

export default identification({
  label: "ident:annulus-index-generation-count",
  title: "Candidate identification: a charged-lepton generation is an orientation-annulus index class",
  tags: ["generation", "leptons", "annulus", "conjectural-framing", "three-generations"],
  uses: [
    "def:orientation-annulus-index",
    "prop:annulus-index-classification",
    "prop:lepton-ladder-annulus-index",
    "rem:knot-particle-dictionary",
  ],
  tracking: ["qou-zqp4"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Post hoc. The index was found by searching for an invariant that separates the three words after the ladder was ruled, so the fit of the ladder to its three classes is not independent evidence. What the index adds that the ladder does not is the bound: the index has three values on every two-component three-braid closure, so it allows no fourth class.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Not connected to the Prym count $h^0(K + \\mathcal{L}) = g - 1 = 3$ on Bring's curve, which holds for every nontrivial degree-zero line bundle; no map from the three index classes to a basis of those sections was found. The symmetric group $S_4$ and the $S_5$ action on Bring's surface play no role. Two alternatives fail: the linking number modulo $3$ separates the ladder only with the braid orientation, and the order of the image in $\\mathrm{PSL}(2,5)$ under the reduced Burau representation at $t = -1$ modulo $5$ gives $2, 3, 2$, identifying $e$ and $\\tau$. Audit: `docs/audits/2026-10-10-generation-count-two-independent-countings.md`, addendum 2026-11-28 (b).",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "The selection of the tau needs primality: the composite closure of $\\sigma_0^3\\sigma_1^2$ (Hopf link with a trefoil summed on one component) has five crossings and index 2, the same as the Whitehead link.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Confinement check (owner card 2026-11-28, option C then A): within each index class, take the fewest-crossing three-strand word whose $\\chi_{(2,1)}$ is non-negative at the proton $q_0$ (reading 3, convention D). The selected link types match the ladder: Hopf (length 3), $T(2,4)$ (length 5), Whitehead (length 5). Three things do not match. The ruled muon word $\\sigma_0^4\\sigma_1^{-1}$ fails, with $\\chi_{(2,1)} = -(q-1)(q+1)(q^2-q+1)(q^2+q+1)(q^4-q^2+1)/q^5 \\approx -0.664$; its mirror $\\sigma_0^{-4}\\sigma_1$ passes, and by the knot-notation convention the mirror is the antimuon. The electron word sits on the boundary, $\\chi_{(2,1)} = 0$ exactly. In class 2 the Whitehead link ties with Hopf $\\#$ trefoil at length 5, so confinement does not do the work primality does. Owner chose to record this and keep the ladder; the muon word is not changed. Probe: exact sympy characters, mpmath at 80 dps; SnapPy volume is used only to sort words into link types.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card 2026-11-28, \"Split it: theorem + your call\": this block carries only the identification of a generation with an index class, which is a modelling choice and cannot be proved. The mathematics it rests on is in the two conditional propositions (classification under H1–H3, ladder values under H4). Awaiting the owner's ruling on adoption (PR #10137, stacked on #10129).",
      see: "https://github.com/litlfred/qou/pull/10137",
    },
  ],
});
