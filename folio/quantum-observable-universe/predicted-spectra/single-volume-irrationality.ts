import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:single-volume-irrationality",
  title: "Irrationality of a single hyperbolic knot volume",
  lean: { ref: "qou:QOU.MassTheory.SingleVolumeIrrationality", validation: "stub" },
  tags: [
    "tier:famous",
    "irrationality",
    "hyperbolic-volume",
    "bloch-wigner",
    "clausen-function",
    "open-problem",
  ],
  uses: [
    "conj:hyperbolic-volume-transcendence",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **KNOWN-CONJECTURE (open); VACUOUS-LEAN → formalized; error in remark.** Open: Vol(𝓑₃) = 8G, so this includes the irrationality of Catalan's constant. Old Lean took free reals (√2 inhabits it). New: `BorromeanVolumeIrrational` (↔ Irrational G, proved), `FigureEightVolumeIrrational` (↔ Irrational Cl₂(π/3)), series shown summable. The remark's \"ζ(3) equals one quarter of the regular ideal tetrahedron volume\" is false (1.01494… vs 4ζ(3) = 4.808…). Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/Archimedean/SingleVolumeIrrationality.lean` " +
        "states irrationality of a hyperbolic volume — a transcendence statement about a real number. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
