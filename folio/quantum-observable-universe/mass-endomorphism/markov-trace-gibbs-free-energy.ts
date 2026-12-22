import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-mass-markov",
  label: "rem:markov-trace-gibbs-free-energy",
  title:
    "Binding as a free-energy difference: the Markov trace in the partition-function slot",
  tags: [
    "markov-trace",
    "gibbs-state",
    "free-energy",
    "information",
    "channel-entropy",
  ],
  uses: ["prop:categorical-mass-markov", "def:mass-identity"],
  cites: ["jones1987", "orellana1998"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Bean qou-unqc (partial): for a nondegenerate trace the only KMS twist is the identity, and a tracial Gibbs density against a nondegenerate trace is central. Lean: QOU.BraidsAndKnots.MarkovTraceKMS (kms_twist_eq_id, gibbs_density_central). Not proved: that the Markov trace on H_n(q) is nondegenerate (bean qou-s7z2), and the passage from a one-parameter group Ad(e^{itH}) to its twist. The level-2 trace is degenerate on H_n(q)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): `QOU.Mass.FreeEnergyReadingIsSigned`;\n`the_free_energy_reading_has_no_energy_spectrum_probe.py`. The identification" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): At the opposite end, the per-crossing information rate is bounded by the operational entropy $\\eta_q$ of the [fibre channel capacity](#rem:fibre-channel-capacity). Thus, a braid's information content (and the free energy available to channel reweighting) grows at most linearly in its crossing number." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): See [the free-energy reading](#rem:bond-log-ratio-is-a-free-energy)." },
  ],
});
