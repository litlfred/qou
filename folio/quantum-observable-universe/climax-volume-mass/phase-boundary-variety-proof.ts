import { proof } from "../../schema/builders";

export default proof({
  label: "prf:phase-boundary-variety",
  title: "Proof that the phase-boundary variety is finite, Zariski-closed and measure-zero",
  uses: ["prop:phase-boundary-variety", "prop:shadow-price-continuity"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `PhaseBoundaryVariety` / `phaseBoundaryLocus_eq_zeroSet` (sorry-free) prove only that one pairwise locus is the zero set of y1^2 - y2^2 over a commutative ring; they do not use rationality, finiteness, the exclusion of identically tied pairs and identically zero prices, or measure zero. The narrative proves the restated real statement." },
  ],
  lean: { ref: "qou:QOU.BraidKnot.PhaseBoundaryVariety",
    validation: "not_checked",
  },
});
