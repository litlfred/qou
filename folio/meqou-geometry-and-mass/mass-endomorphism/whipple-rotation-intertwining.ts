import { remark } from "../../schema/builders";

export default remark({
  label: "rem:whipple-rotation-intertwining",
  renamedFrom: ["conj:whipple-rotation-intertwining"],
  title:
    "Reading: Whipple–rotation intertwining: the channel rotation acts on the toroidal family as the degree–order (winding) exchange",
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
  tags: ["reading", 
    "whipple-transformation",
    "channel-rotation",
    "toroidal-harmonics",
    "winding-exchange",
    "bar-involution",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to remark by the Jan 1 one-rule sort (owner card tap 2027-01-01 20:19:14Z, \"Yes, all four\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMS9zJpGnE5J4dB2HqDkxk2X): the open part is that the aether bar involution descends as the Whipple exchange on the vortex windings, a reading. The constant C(nu, mu) is Whipple's classical formula (whipple1917; DLMF 14.9.16-17), now cited as such. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-b9cj-cj04-cj06/." },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Algebraic core proved unconditionally over any `[CommRing R]` in Lean v4.35.0 (`QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.whipple_hyperbolic_involution_and_order4_descent` and `whipple_shift_compatibility_and_hoefsmit_mixing`, axioms `[propext, Quot.sound]`, `fake_retirements = 0`): proves the cleared Whipple hyperbolic identity & involutivity `(c/s)^2 - (1/s)^2 = 1`, exact order-4 vs order-2 descent (`R_4^2(x, q, q⁻¹) = (-x, q, q⁻¹)`, `R_4^4 = id`, while `R_4^2` fixes `x^2`), bar-evenness `[d]_{q⁻¹} = [d]_q`, cleared Whipple `Γ`-shift compatibility, and Hoefsmit mixing numerator `(d+1)(d-1) = d^2 - 1`. Physical identification of the Ismail–Masson rotation with the toroidal Whipple exchange remains open.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **VACUOUS-LEAN; KNOWN-THEOREM (analytic part).** `WhippleRotationIntertwining` is over a free `WindingLadderData`; rot = id with μ = ν satisfies it. The 50-digit constant C(ν,μ) = √(2/π)e^{−iπν}/Γ(ν+μ+½) is Whipple's formula for Legendre functions (Whipple 1917; DLMF §14.9), a theorem, not numerical evidence. The open identification (channel rotation = Whipple exchange) is a modelling statement with no precise form. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The Lean sibling\naxiomatises exactly this as a primary conjecture class\n: the rotation swaps\n\ngradings and is involutive on ladder data. Both fields are\nparameter-quantified in the shape of the claim; no instance is provided\n(the conjecture is open).\n\n*derived from* the class (provable modulo it, no\ninstance):\n\nThe grading-swap field is moreover *not primitive*: `channelIndexed_swaps_windings`\n**derives** it from\n\n proves. A `ChannelIndexedLadder` carries the two\n\nThis does not close the conjecture (no instance is produced): it" },
  ],
});
