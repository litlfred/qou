import { remark } from "../../schema/builders";

export default remark({
  label: "rem:descent-cocycle-deviation-computation",
  title: "Conditions for the cocycle deviation recursion",
  uses: ["rem:descent-cocycle-deviation", "prop:descent-condition"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Formerly the proof block `prf:descent-cocycle-deviation`; it became this remark when the lemma it proved was reclassified as `rem:descent-cocycle-deviation` (owner: \"Fix all as proposed\", 2026-12-07)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.LiftingDescent.descent_cocycle_deviation` returns the field `twisted_condition` of the structure `TwistedTwoCocycle`, which records a relation of a different shape, $\\mathrm{coboundary}(p) = a(p)\\, \\mathrm{dev}(p)\\, a(p)^{-1}$ without \u010cech indices; it assumes rather than derives its content." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/descent-cocycle-deviation-proof-0.svg", blockIndex: 0, hash: "ccbae81ac0a1" },
  ],

});
