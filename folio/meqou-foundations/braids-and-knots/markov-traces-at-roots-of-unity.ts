import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-traces-at-roots-of-unity",
  title: "At a root of unity only finitely many Markov traces are positive",
  lean: { ref: "qou:QOU.WenzlPath.Alcove.wenzl_theorem_3_6_b" },
  proofs: ["prf:markov-traces-at-roots-of-unity"],
  uses: ["thm:markov-trace-ring-level-unique", "meqou-geometry-and-mass:prop:markov-trace-positive-window"],
  cites: ["wenzl1988", "jones1983"],
  tags: ["markov-trace", "root-of-unity", "hecke-algebra", "positivity", "alcove"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 7). Lean: BraidKnotOctonion/WenzlPath. Parts 1 to 3 are wenzl_theorem_3_6_b (RootOfUnityTraces.lean) together with exists_sqrt_of_nonneg for the complex numbers (RootOfUnityComplex.lean). Lean allows every commutative ring with an involution and a compatible order in which non-negative elements have self-adjoint square roots and there are no zero divisors, and every u with u* = 1/u, u^2 a primitive e-th root of unity and [d] at least 0 for 0 < d < e. The representation is piRep (the operators piRep_projGen, the involution piRep_ustar, the star representation alcStarRep), the trace alcTr, the necessity exists_eq_coeff_of_factors (TraceParameters.lean). Lean lets the couplings s_d be any numbers with s_d s_(-d) = a_d a_(-d) that are self-adjoint, even and zero on the walls. Not in Lean: part 4 in the direction from positive to the list, which is proved on the proof page from part 1, the examples, which a script checks, and the comparison with the two sequences for real q. That u = exp(i pi / e) satisfies the conditions is rootOfUnity_exp in QOU.Transcendental.BraidKnotOctonion.WenzlPath.RootOfUnity." },
  ],
});
