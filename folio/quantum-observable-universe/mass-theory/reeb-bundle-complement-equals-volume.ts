import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:reeb-bundle-complement-equals-volume",
  renamedFrom: ["prop:reeb-bundle-complement-equals-volume"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ReebBundleComplementEqualsVolume",
    validation: "not_checked",
  },
  title:
    "Reeb-bundle complement is the JSJ-graded volume sum (Reeb-bundle face of mass-volume)",
  tags: [
    "knot-complement",
    "hyperbolic-volume",
    "jsj-decomposition",
    "reeb-bundle",
    "mass-volume",
    "markov-trace",
  ],
  uses: [
    "prop:six-canonical-knot-operators",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "`conj:mass-volume-factorization`, which this block was conditional on, was retired to the Recycle Bin (fsh-guts, `retired-blocks/mass-theory/2026-12-07/`) on the owner's card of 2026-12-07 15:40Z (\"Retire it to fsh-guts\"; bean `qou-z4ti`), because it rests on the superseded scalar density. The link is replaced by a plain-text statement of the condition; the statement of this block is unchanged.",
    },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:mass-volume-factorization` (owner: propagation runs both ways). The statement is conditional on it and is not proved; the Lean `ReebBundleComplementEqualsVolume` is the identity as a predicate, not a theorem taking `MassVolumeFactorization` as a hypothesis. Flip back when `conj:mass-volume-factorization` is proved." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "`MassVolumeFactorization` types `markov_trace` and " +
        "`jsj_volume_sum` over `ℝ`. The geometric side is a JSJ-graded " +
        "*hyperbolic volume* — a transcendental quantity with no " +
        "generic-ring form — so the bridge identity is necessarily stated " +
        "post-wall. The conditional-class packaging (§3b-cond) is " +
        "orthogonal to the base-ring question.",
    },
  ],
});
