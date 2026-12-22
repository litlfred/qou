import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cosimplicial-crossed-groupoid",
  title: "Partial argument for the cosimplicial crossed groupoid",
  uses: [
    "conj:cosimplicial-crossed-groupoid",
    "def:ccg-cosimplicial-identities",
    "lem:ccg-crossed-module-structure",
    "def:yekutieli-triple",
    "prop:tangent-cosimplicial-group",
    "prop:twisted-cocycle-lift",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Centrality of the scalars at higher levels is argued in prose only; the lift itself is prop:twisted-cocycle-lift." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.LiftingDescent.cosimplicial_crossed_groupoid_exists` shows only that the structure `CosimplicialCrossedGroupoid` is inhabited, by a degenerate witness with trivial crossed modules and constant morphisms; gerbes, the \u010cech nerve, jet prolongation and descent do not enter it." },
  ],
});
