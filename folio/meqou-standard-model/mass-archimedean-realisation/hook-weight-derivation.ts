import { definition } from "../../schema/builders";

export default definition({
  label: "def:hook-weight-derivation",
  renamedFrom: ["conj:hook-weight-derivation"],
  title: "The hook coefficient $\\beta_4 = -\\tfrac{1}{2} w_{[2,2]}(4)$",
  lean: { ref: "qou:QOU.EightfoldWay.beta4_hook", validation: "not_checked" },
  uses: [
    "def:degree-two-baryon-weight",
    "rem:shell-transition-knot-interpretation",
    "prop:hook-weight-two-two",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to definition: the weight is computed in prop:hook-weight-two-two, and that minus one half of it is the coefficient of the hook invariant is a choice. The sketch prf:hook-weight-derivation-sketch is in the Recycle Bin (owner card tap 2027-01-02 10:11:57Z, \"Yes, apply all the verdicts\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM4mGEnYANhS3N9qbzbSZH32; verdicts in docs/audits/2027-01-02-archimedean-mass-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/one-rule-2027-01-02-mass-archimedean/." },
    { kind: "status", date: "2027-01-01", body: "The formula for the weight and its value at q = 1 moved to prop:hook-weight-two-two, proved in Lean over any commutative ring (QOU.EightfoldWay.HookWeightTwoTwo). The conjecture keeps only the reading of -w/2 as the coefficient of Phi_4 (conjecture backlog, epic qou-cj90)." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-6fc7 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    { kind: "status", body: "In the Lean, $\\beta_4 = -\\tfrac12 w_{[2,2]}(4)$ is the definition of $\\beta_4$. That this is the coefficient of $\\Phi_4$ in the four-channel mass formula is not derived. The weight $w_{[2,2]}(4) = ([4]_q/[2]_q)^2/[4]_q!$ is itself computable." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The `ℝ` in `lean/QOU/BaryonWeight/beta4_hook.lean` carries an " +
        "**empirical numerical value with a tolerance**: the class field " +
        "`w_22_approx : |w_22 - 0.166| < 0.01` records the Wedderburn-Artin " +
        "weight `w_{[2,2]}(4)` read off the `H₄(R, q)` decomposition at the " +
        "substrate, and the derived bound is `|β₄ + 0.083| < 0.005`. Decimal " +
        "literals with an experimental tolerance are the §7c \"experimental " +
        "value → `ℝ`\" row, so the `ℝ` is forced by the statement rather than " +
        "chosen.",
    },
  ],
});
