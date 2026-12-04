import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:borel-zagier-qou-volumes",
  title:
    "Rational linear independence of QOU hyperbolic volumes (Borel--Zagier)",
  lean: { ref: "qou:QOU.MassTheory.BorelZagierQouVolumes", validation: "stub" },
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
