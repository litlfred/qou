import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-factor-of-borromean-core",
  title: "The normalised colour trace of the Borromean core",
  lean: { ref: "qou:QOU.QBeta.ColourFactorDeligne.colourFactorV3_eq" },
  proofs: ["prf:colour-factor-of-borromean-core"],
  uses: ["prop:nucleon-word-sector-trace", "prop:colour-factor-nucleon-blind"],
  tags: ["colour", "borromean", "quantum-trace", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, mean crossings, mirror traces and colour cluster). Lean, sorry-free, in `ColourFactorDeligne`: `chi21_V3`, `chiTriv_V3`, `chiSign_V3` (the three characters), `weyl_sum`, `qn_pm_one`, `colourFactorV3_eq` (the closed form, where the trace is defined as the sum over the three partitions with a = q^N a free variable), `colourFactorV3_lt_one` (for real 1 < q < a; the other real q are on paper), `trace_kronecker_mul`, `framing_drops` (for the two-dimensional representation). That the trace on the coloured strands is this sum is the quantum Schur–Weyl duality and is not in Lean, and neither is the action on the singlet." },
  ],
});
