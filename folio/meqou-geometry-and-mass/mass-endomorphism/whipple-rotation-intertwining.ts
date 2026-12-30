import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:whipple-rotation-intertwining",
  title:
    "Whipple–rotation intertwining: the channel rotation acts on the toroidal family as the degree–order (winding) exchange",
  lean: {
    ref: "qou:QOU.MassEndomorphism.WhippleRotationIntertwining",
  },
  uses: ["meqou-foundations:prop:hoefsmit-toroidal-ladder-locus"],
  cites: ["whipple1917", "ismail-masson1994"],
  computation: {
    engine: "python",
    script:
      "computations/substrate/whipple_rotation_involution_probe.py",
    witness:
      "computations/substrate/whipple-rotation-involution-probe.witness.json",
    status: "verified",
  },
  tags: [
    "whipple-transformation",
    "channel-rotation",
    "toroidal-harmonics",
    "winding-exchange",
    "bar-involution",
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; KNOWN-THEOREM (analytic part).** `WhippleRotationIntertwining` is over a free `WindingLadderData`; rot = id with μ = ν satisfies it. The 50-digit constant C(ν,μ) = √(2/π)e^{−iπν}/Γ(ν+μ+½) is Whipple's formula for Legendre functions (Whipple 1917; DLMF §14.9), a theorem, not numerical evidence. The open identification (channel rotation = Whipple exchange) is a modelling statement with no precise form. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling\naxiomatises exactly this as a primary conjecture class\n: the rotation swaps\n\ngradings and is involutive on ladder data. Both fields are\nparameter-quantified in the shape of the claim; no instance is provided\n(the conjecture is open).\n\n*derived from* the class (provable modulo it, no\ninstance):\n\nThe grading-swap field is moreover *not primitive*: `channelIndexed_swaps_windings`\n**derives** it from\n\n proves. A `ChannelIndexedLadder` carries the two\n\nThis does not close the conjecture (no instance is produced): it" },
  ],
});
