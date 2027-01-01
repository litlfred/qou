import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:borel-zagier-qou-volumes",
  title:
    "Rational linear independence of QOU hyperbolic volumes (Borel--Zagier)",
  lean: { ref: "qou:QOU.Transcendental.Volumes.QOUVolumesLinIndep", validation: "stub" },
  tags: [
    "tier:famous",
    "borel-regulator",
    "zagier-conjecture",
    "linear-independence",
    "hyperbolic-volume",
    "K-theory",
    "open-problem",
  ],
  uses: ["conj:single-volume-irrationality"],
  cites: ["borel1986", "borel1974"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Correction (owner card 2026-12-27): linear independence over ℚ does not imply that each volume is irrational, and so this statement is not known to be as hard as the irrationality of G, as the caveat of 2026-11-28 says. It only excludes two rational volumes (`LinearIndependent.not_two_algebraMap`). The class `BorelZagierQouVolumes` and `borelZagierQouVolumesOfGPC` are retired to fsh-guts at `retired-lean/borel-zagier-qou-volumes-2026-12-27/`.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Transcendental.Volumes.{FigureEightBorromeanLinIndep,QOUVolumesLinIndep,QOUVolumesLinIndep.twoVolumes}" },
    {
      kind: "note",
      date: "2026-12-04",
      body: "Lean carrier re-pointed 2026-12-04 (conjecture audit chunk C follow-up): `lean.ref` was `QOU.MassTheory.BorelZagierQouVolumes`, a class over free real fields that √2-type numbers inhabit. The other carrier with this label, `QOU.Archimedean.SingleVolumeIrrational` / `BorelZagierQOU` in `HyperbolicVolumeTranscendence.lean`, uses decimal literals for Vol(4₁) and Vol(5₂); decimals are rational, so neither class can hold (`QOU.Audit.ChunkC.not_singleVolumeIrrational`, `not_borelZagierQOU`). It is now `QOU.Transcendental.Volumes.QOUVolumesLinIndep` in `QOU/Transcendental/MassTheory/VolumeIrrationalityStatements.lean`, stated for the explicit numbers 2·Cl₂(π/3), 3·D(z) with z the upper-half-plane root of z³ − z² + 1, and 8G (G Catalan's constant).",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **KNOWN-CONJECTURE (misattributed); VACUOUS-LEAN → formalized (two volumes).** The quoted general statement (\"pairwise non-commensurable ⇒ ℚ-independent volumes\") is not a known conjecture in that form. The specific claim is open and at least as hard as the irrationality of Catalan's constant G (Vol(𝓑₃) = 8G). The stated reason for non-commensurability (cusp geometry) is wrong; the correct reason is distinct invariant trace fields ℚ(√−3), cubic, ℚ(i) (𝓑₃ is arithmetic). Old Lean took free reals. New: `FigureEightBorromeanLinIndep`. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `lean/QOU/Archimedean/BorelZagierQouVolumes.lean` " +
        "states ℚ-linear independence of the hyperbolic volumes `vol(4₁)`, `vol(5₂)`, `vol(𝓑)` — a transcendence statement about real numbers. " +
        "The `ℝ` is therefore forced by the statement itself rather than " +
        "chosen, so the block sits on the archimedean side of the §7c wall " +
        "by construction.",
    },
  ],

});
