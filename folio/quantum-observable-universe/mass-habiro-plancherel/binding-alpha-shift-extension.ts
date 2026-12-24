import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-alpha-shift-extension",
  title: "Binding A≥3 via per-rep Reeb phase at a force-carrier torus knot",
  cites: ["jones1987", "wenzl1988"],
  uses: [],
  defines: [],
  tags: ["normalization", "no-fitting", "uniqueness", "binding", "alpha-shift"],
  lean: { ref: "qou:QOU.BraidKnot.binding_unique_via_alpha_shift" },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): *formula (`prop:alpha-shift-torus-knot`).*\n\nrationale, the Lean structure, and the remaining open math" },
    {
      kind: "deprecated",
      date: "2026-09-05",
      body: "Retired as a knot-selection route by owner ruling 2026-09-05 (kept for the historical record, not as a live binding route; editorial status banner relocated from prose on 2026-11-28 per `s8ho` / one-voice rules). See docs/audits/2026-09-05-binding-route-consolidation-no-knot-selection.md.",
    },
    {
      kind: "status",
      body: "This proposition is **proved conditional on the\n`BindingPerRepReebPhase` + `BindingForceCarrierKnot` class\ninstances**.  The per-rep Reeb phase axiom is the substrate identity\n(audit-confirmed); the force-carrier knot identification per A is\nthe genuine open math.  Sorry-free Lean conditional on both classes.\n\nCloses the $A\\ge3$ binding entry in\n[`docs/uniqueness-theorems-backlog.md`](../../../docs/uniqueness-theorems-backlog.md)\nas a structurally identified item, parallel to the meson + lepton\nα_shift specialisations.",
    },
    {
      kind: "note",
      body: "Provenance: the deuteron T(2, 3) candidate identification in the Phase-3 status table was pursued in PR #1485 (the table cell formerly read \"open (#1485)\").",
    },
  ],
});
