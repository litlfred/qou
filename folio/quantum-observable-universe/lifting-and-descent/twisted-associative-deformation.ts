import { definition } from "../../schema/builders";

export default definition({
  label: "def:twisted-associative-deformation",
  defines: ["twisted-associative-deformation"],
  lean: { ref: "qou:QOU.LiftingDescent.TwistedData", validation: "leanok" },
  title: "Associative and twisted deformations of a sheaf of algebras",
  tags: ["yekutieli", "deformation", "gerbe"],
  uses: [],
  cites: ["yekutieli2015-twisted-dq"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "New block (bean qou-glgn), so that prop:global-gluing can be stated and proved here for a general parameter algebra and all open covers. Lean: `SheafDeformation` (associative deformation), `SheafDeformation.Iso` (gauge equivalence), `TwistedData` (twisted deformation), `TwistedGaugeEquiv` and `TwistedData.Rel` (twisted gauge equivalence, on one cover and over all covers), `SheafDeformation.toData` (the twisted deformation of a deformation), in `QOU/LiftingDescent/`. Yekutieli defines a twisted deformation as a functor on its gauge gerbe; the block uses the description by an open cover. The undeformed example $\\mathcal{O}[[X]]$ is `SheafDeformation.series`, and `IsFormalDeformation.isAdicDeformation` shows that star products over $k[[\\hbar]]$ satisfy the conditions." },
  ],
});
