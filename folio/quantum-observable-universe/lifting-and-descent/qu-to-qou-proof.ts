import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qu-to-qou",
  title: "Proof of QU with observability and categorical lifting is a QOU",
  uses: ["thm:qu-to-qou", "lem:unit-tangent-euler-number", "lem:riemann-hurwitz", "def:yekutieli-lifting-condition"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11 (\"Split: prove, cite, remark\"): item (1) now explains the counting argument of QOU.LiftingDescent.QuToQou.descent_terminates; item (3) separates the cohomological identification from the arithmetic proved in kummer_arithmetic; items (2) and (4) cite lem:unit-tangent-euler-number and lem:riemann-hurwitz; the terminal-fibre paragraph moved to rem:qu-to-qou-terminal-fibre; the lifting criterion is now item (5). The former Poincaré–Hopf attribution to hatcher2002 was replaced by the Milnor–Stasheff citation." },
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): earlier versions of this theorem asserted a perpetual obstruction $\\kappa_n \\neq 0$ at every level of the jet-prolongation tower via a complementary-subgroup decomposition in $H^2(\\mathcal{S}, \\mathcal{B})$; that claim does not hold on closed surfaces." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): This is proved in Lean as `CentralExtension.PresheafCentralExtension.exists_lift_iff`, for a central extension of presheaves of groups that is exact and central on every section group, and a cocycle with a local lift on overlaps." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean record `DescentTower` carries `strict_descent` and termination as fields; item (6) is proved as `CentralExtension.PresheafCentralExtension.exists_lift_iff`; `QOU.Torsion.qu_to_qou` proves constancy of $2 - 2g$ from `EulerCharStability`, while items (1)-(5) are recorded as fields of `QuToQou` (`BranchData.riemann_hurwitz` for item 4)." },
  ],
});
