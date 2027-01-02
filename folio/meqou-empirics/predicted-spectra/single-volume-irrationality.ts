import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:single-volume-irrationality",
  title: "Irrationality of a single hyperbolic knot volume",
  lean: { ref: "qou:QOU.Transcendental.Volumes.QOUVolumesIrrational", validation: "stub" },
  tags: [
    "tier:famous",
    "irrationality",
    "hyperbolic-volume",
    "bloch-wigner",
    "clausen-function",
    "open-problem",
  ],
  uses: [
    "meqou-standard-model:conj:hyperbolic-volume-transcendence",
  ],
  cites: ["calegari-dimitrov-tang2024"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Transcendental.Volumes.{BorromeanVolumeIrrational,FigureEightVolumeIrrational,FiveTwoVolumeIrrational,QOUVolumesIrrational,volFiveTwoBloch}" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`borromeanVolumeIrrational_iff`)" },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Open conjecture, tracked by bean qou-jvt1 (prove, cite as proved elsewhere, refute, or retire with the owner's consent).",
    },
    {
      kind: "note",
      date: "2026-12-04",
      body: "Lean carrier re-pointed 2026-12-04 (conjecture audit chunk C follow-up): `lean.ref` was `QOU.MassTheory.SingleVolumeIrrationality`, a class over free real fields that √2-type numbers inhabit. The other carrier with this label, `QOU.Archimedean.SingleVolumeIrrational` / `BorelZagierQOU` in `HyperbolicVolumeTranscendence.lean`, uses decimal literals for Vol(4₁) and Vol(5₂); decimals are rational, so neither class can hold (`QOU.Audit.ChunkC.not_singleVolumeIrrational`, `not_borelZagierQOU`). It is now `QOU.Transcendental.Volumes.QOUVolumesIrrational` in `QOU/Transcendental/MassTheory/VolumeIrrationalityStatements.lean`, stated for the explicit numbers 2·Cl₂(π/3), 3·D(z) with z the upper-half-plane root of z³ − z² + 1, and 8G (G Catalan's constant).",
    },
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
