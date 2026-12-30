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
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.SequentialCapture.sequential_capture_every_item (sequential-capture-variance-factor.lean); before, it named sequential_capture_variance_factor only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21345." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "(Superseded 2026-12-28.) Proved in Lean, over any commutative ring: `towerTr_sq_sub_sq` (tr(σ²) − tr(σ)² = 1 + hz − z² on the tower; the H₂ case is `ocneanuTrace_mul_defect`), `towerTr_mul_of_variance_zero` (the trace is multiplicative when z² = hz + 1) and `productDefect_eq_zero_of_variance_zero`; `pairCumulant_local` and `pairCumulant_local_above` prove the pair cumulant is unchanged by an untouched block of strands below or above the bonds, for words that split into disjoint blocks (locality for an appended nucleon; locality across an untouched intermediate nucleon is measured exactly at A ≤ 4 in `sequential_capture_locality_probe.py`; its algebraic half is proved: `rangeWord_mul_twH` and `transportedBond_comm` show a transported bond Q·V↑·Q⁻¹ commutes with the untouched block it crosses, and the Markov move that slides that block out is proved, for strands passing over the block and for strands passing under it: `insHom h t p` opens a gap of n + 1 strands above strand p for any `GapTransport` t, sending every crossing over the gap to its transported form P·σ·P⁻¹, and `towerTr_insHom_mul` proves tr(insHom Z · M↑ᵖ⁺¹) = tr Z · tr M for every Z and every M in H_n (via the decomposition H_{k+1} = H_k + H_k σ_k H_k, `twH_succ_le_ocSpan`); `towerTr_insHom_over_mul` and `towerTr_insHom_under_mul` instantiate it with P = σ_p⋯σ_{p+n} and P = σ_p⁻¹⋯σ_{p+n}⁻¹. The word identity is proved too: `insHom_overBond` and `insHom_underBond` show that a bond word (transport run, core V, reverse run; `bondWord`) of length j + k maps to the bond of length j + (n + 1) + k when the gap opens at p = a + j, and `towerTr_overBond_block` / `towerTr_underBond_block` give tr(long bond · block) = tr(short bond) · tr(block). That the production words of `hecke_flint.bond` have this shape is a reading of the code (gens 3i+2 … 3j−2, core at 3j−1), not a Lean statement). Not in Lean: the polynomial divisibility of the defect by 1 + hz − z², and the leading coefficient m·h⁶ of the quotient; both are exact checks in `sequential_capture_variance_probe.py`. No bound on the quotient at all orders is claimed.",
    },
  ],
  proofs: ["prf:sequential-capture-variance-factor"],
  uses: ["prop:markov-trace-hecke-functional", "prop:light-nuclei-a2-bond-tail"],
  cites: ["jones1987"],
  computation: {
    engine: "python",
    script: "computations/probes/light_nuclei_a2_a3/sequential_capture_variance_probe.py",
    witness: ["computations/probes/light_nuclei_a2_a3/sequential-capture-variance.witness.json"],
    status: "verified",
    requires: ["python-flint"],
  },
  lean: {
    ref: "qou:QOU.SequentialCapture.sequential_capture_every_item",
    validation: "not_checked",
  },
  tags: ["markov-trace", "light-nuclei", "gamma-gamma-bond", "binding", "product-rule"],
});
