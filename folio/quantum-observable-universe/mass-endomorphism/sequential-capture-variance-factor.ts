import { proposition } from "../../schema/builders";

/**
 * Sequential capture: the product-rule defect of same-receiver bonds vanishes where the
 * Markov trace is a character, i.e. it carries the generator variance 1 + hz − z².
 * Lean: this block's `.lean` sibling, namespace `QOU.SequentialCapture`.
 */
export default proposition({
  label: "prop:sequential-capture-variance-factor",
  title: "The product-rule defect of sequential capture carries the generator variance",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "Proved in Lean, over any commutative ring: `towerTr_sq_sub_sq` (tr(σ²) − tr(σ)² = 1 + hz − z² on the tower; the H₂ case is `ocneanuTrace_mul_defect`), `towerTr_mul_of_variance_zero` (the trace is multiplicative when z² = hz + 1) and `productDefect_eq_zero_of_variance_zero`; `pairCumulant_local` and `pairCumulant_local_above` prove the pair cumulant is unchanged by an untouched block of strands below or above the bonds, for words that split into disjoint blocks (locality for an appended nucleon; locality across an untouched intermediate nucleon is measured exactly at A ≤ 4 in `sequential_capture_locality_probe.py`; its algebraic half is proved: `rangeWord_mul_twH` and `transportedBond_comm` show a transported bond Q·V↑·Q⁻¹ commutes with the untouched block it crosses, but the trace factorization still needs a Markov move that slides that block out, which is not proved). Not in Lean: the polynomial divisibility of the defect by 1 + hz − z², and the leading coefficient m·h⁶ of the quotient; both are exact checks in `sequential_capture_variance_probe.py`. No bound on the quotient at all orders is claimed. Issue #11084.",
    },
  ],
  uses: ["prop:markov-trace-hecke-functional", "prop:light-nuclei-a2-bond-tail"],
  cites: ["jones1987"],
  computation: {
    engine: "python-flint",
    script: "computations/probes/light_nuclei_a2_a3/sequential_capture_variance_probe.py",
    witness: ["computations/probes/light_nuclei_a2_a3/sequential-capture-variance.witness.json"],
    status: "verified",
    requires: ["python-flint"],
  },
  lean: {
    ref: "qou:QOU.SequentialCapture.towerTr_mul_of_variance_zero",
    validation: "not_checked",
  },
  tags: ["markov-trace", "light-nuclei", "gamma-gamma-bond", "binding", "product-rule"],
});
