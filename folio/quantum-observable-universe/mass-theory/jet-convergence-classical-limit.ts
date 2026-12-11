import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:jet-convergence-classical-limit",
  tracking: ["qou-963q"],
  title:
    "Jet-filtered knot invariant converges to classical dimension-weighted average",
  uses: [],
  tags: [
    "convergence",
    "classical-limit",
    "branching-rule",
    "wedderburn",
    "jet-filtration",
    "fitted-input",
  ],
  cites: [
    "ivanov-olshanski2003",
    "feray-meliot2012",
    "kerov1996",
    "fulman2003",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a class over a free sequence and limit, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-963q. The supporting q-Wedderburn and branching lemmas in BraidKnotOctonion/jet_convergence_classical_limit.lean stay." },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "Fitted input (owner ruling 2026-12-04, \"Label as fitted; derive later\"): the constant C_q ≈ 0.088 in the SkewSYT `ConvergenceBound` docstring, and the cumulative 2.83 × C_q ≈ 0.25 MeV that follows from it, are sized to data, not derived. For the coherent Kerov / Féray–Méliot weights the fraction is exact and needs no C_q (`CoherentBranchingFraction.lean`). Derivation or retirement of C_q for the d_q²/[k]_q! weight is tracked in bean `qou-alds`.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict VACUOUS-LEAN. a and a_infty are free fields and a_k is never defined; the md claims an O(1/sqrt k) rate stronger than what is proved at q = 1.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation verification (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` (`HandAdjudicated7`) certifies `ConvergenceBound` (`SkewSYT`) and `QIntRatioBoundSmall` (`QHookBound`) are non-vacuous and refutable.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/BraidKnot/jet_convergence_classical_limit.lean` uses " +
        "`Filter.Tendsto`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
  ],
});
