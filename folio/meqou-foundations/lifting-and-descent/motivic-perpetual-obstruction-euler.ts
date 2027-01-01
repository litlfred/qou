import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:motivic-perpetual-obstruction-euler",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.MotivicPerpetualObstructionEulerClass",
    validation: "leanok",
  },
  title:
    "Motivic perpetual obstruction, Euler form: $\\chi^{\\mathrm{mot}}_A$ is non-trivial at every finite place $p \\nmid \\chi(A)$",
  tags: ["motivic-galois", "perpetuity", "yekutieli", "kummer-tower", "frobenius"],
  uses: [
    "def:motivic-galois-character",
    "rem:kummer-tower",
    "thm:motivic-perpetual-obstruction",
    "thm:qu-to-qou",
  ],
  cites: ["yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.MotivicPerpetualObstructionEulerClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `exists_unbounded_nonvanishing_euler_primes`." },
    { kind: "status", date: "2026-12-07", body: "Not proved: the Lean (`motivic_perpetual_obstruction_frobenius`) takes the trace-growth bound as a hypothesis and does not relate the Frobenius trace to $\\chi(A)$, so neither the exceptional set $\\{p \\mid \\chi(A)\\}$ nor the Galois-cohomology clause is derived." },
  ],
});
