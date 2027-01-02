import { remark } from "../../schema/builders";

export default remark({
  label: "rem:motivic-perpetual-obstruction-euler",
  renamedFrom: ["conj:motivic-perpetual-obstruction-euler"],
  lean: { ref: "qou:MathlibExt.cyclotomic_two_endo_eq_id" },
  title: "The Euler number does not fix the exceptional places of the Galois character",
  tags: ["motivic-galois", "perpetuity", "yekutieli", "kummer-tower", "frobenius"],
  uses: [
    "def:motivic-galois-character",
    "rem:kummer-tower",
    "thm:motivic-perpetual-obstruction",
    "thm:qu-to-qou",
  ],
  cites: ["yekutieli2010"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Was conj:motivic-perpetual-obstruction-euler (bean qou-8yp3), which is false: at p = 2, k = 1 the local component acts on Z[q]/Phi_2(q) = Z and is trivial for every A, also when chi(A) is odd (Lean cyclotomic_two_endo_eq_id); and when p^k > 2 it is non-trivial for every A, also when p divides chi(A). What is true about chi(A) is item 3 of thm:qu-to-qou." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.MotivicPerpetualObstructionEulerClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `exists_unbounded_nonvanishing_euler_primes`." },
    { kind: "status", date: "2026-12-07", body: "Not proved: the Lean (`motivic_perpetual_obstruction_frobenius`) takes the trace-growth bound as a hypothesis and does not relate the Frobenius trace to $\\chi(A)$, so neither the exceptional set $\\{p \\mid \\chi(A)\\}$ nor the Galois-cohomology clause is derived." },
  ],
});
