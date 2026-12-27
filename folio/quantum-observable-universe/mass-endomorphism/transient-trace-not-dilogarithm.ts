import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transient-trace-not-dilogarithm",
  title: "The transient trace is not a quantum dilogarithm",
  uses: [
    "prop:topological-mass-upper-bound",
    "prop:topological-mass-jet-level",
    "def:quantum-dilogarithm-disambiguation",
  ],
  lean: { ref: "qou:QOU.Torsion.JetLevelTrace.transient_trace_not_dilog" },
  tags: ["mass", "topological-decomposition", "quantum-dilogarithm"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body: "Bean qou-tm3c, first part. The dilogarithm half is QOU/LiftingDescent/TransientTraceNotDilog.lean, the traces are in JetLevelTrace.lean. Lean works over any ordered commutative ring; a value of the infinite series or product is any element that the partial ones approach (Approaches). Series: series_pos, series_strictMono, for coefficients 1/(n a_n) with a_n increasing (isDilogCoeff_of_monotone, qInteger_mono covers both q-integers). Product: prod_pos, prod_strictMono. The coordinates of the mass tower lie in (0, 1). Literature: the argument is elementary and no source was needed; the product is the function of Faddeev and Kashaev (1994). In this corpus prop:topological-mass-jet-level already gives the transient trace as a multiple of the descended trace.",
    },
  ],
});
