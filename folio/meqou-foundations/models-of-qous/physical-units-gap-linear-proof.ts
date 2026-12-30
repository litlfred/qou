import { proof } from "../../schema/builders";

export default proof({
  label: "prf:physical-units-gap-linear",
  title: "Proof of the physically normalised gap vanishes linearly at $q = 1$",
  lean: { ref: "qou:QOU.physical_units_gap_every_item" },
  uses: ["prop:physical-units-gap-linear"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The remainder of $\\Delta_q$ after $h^3$ is exact. Lean: `crossingGap_jet` in `QOU/Core/ExactJetRemainders.lean`, over a commutative ring and cleared of denominators." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): witness [`q1-mass-gap-probe.witness.json`](../../../computations/q1-mass-gap-probe.witness.json)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.physical_units_gap_linear` checks the identity." },
  ],
});
