import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qu-to-qou",
  title: "Proof of QU with observability and categorical lifting is a QOU",
  uses: ["thm:qu-to-qou", "prop:fiber-adjoint-involution", "def:yekutieli-lifting-condition"],
  authorNotes: [
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): earlier versions of this theorem asserted a perpetual obstruction $\\kappa_n \\neq 0$ at every level of the jet-prolongation tower via a complementary-subgroup decomposition in $H^2(\\mathcal{S}, \\mathcal{B})$; that claim does not hold on closed surfaces." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): This is proved in Lean as `CentralExtension.PresheafCentralExtension.exists_lift_iff`, for a central extension of presheaves of groups that is exact and central on every section group, and a cocycle with a local lift on overlaps." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean record `DescentTower` carries `strict_descent` and termination as fields; item (6) is proved as `CentralExtension.PresheafCentralExtension.exists_lift_iff`; `QOU.Torsion.qu_to_qou` proves constancy of $2 - 2g$ from `EulerCharStability`, while items (1)-(5) are recorded as fields of `QuToQou` (`BranchData.riemann_hurwitz` for item 4)." },
  ],
});
