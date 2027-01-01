import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:harmonic-modes-flat-twist",
  title: "A flat twist cannot remove the undamped modes on a surface of negative Euler characteristic",
  lean: { ref: "qou:QOU.FluidDynamics.TwistedHarmonic.bring_twisted_H1_pos" },
  proofs: ["prf:harmonic-modes-flat-twist"],
  uses: ["prop:discrete-energy-circulation", "meqou-foundations:def:brings-surface"],
  tags: ["harmonic-forms", "euler-characteristic", "flat-connection", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `TwistedHarmonicBound` (`finrank_H1_lower`, `bring_twisted_H1_pos`). The inequality does not use d1 d0 = 0. The harmonic representative is the finite-dimensional Hodge decomposition over an ordered field and is stated only in the discussion." },
  ],
});
