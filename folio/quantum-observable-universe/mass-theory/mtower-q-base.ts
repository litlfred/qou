import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mtower-q-base",
  title: "The $q$-base expansion of $\\mathrm{Li}_2^q$, the radial weights and the convention-D Markov parameter",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.Backing.MtowerQBase.mtower_q_base", validation: "validated" },
  uses: ["conj:quantum-dilogarithm"],
  tags: ["mass-tower", "markov-trace"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean (no sorry; axioms propext, Classical.choice, Quot.sound): (1) `QCalculus/BraidKnot/QDilogCoeffHasSum.lean` (`hasSum_coeff`); (2), (3) `QCalculus/BraidKnot/MTowerPrefactor.lean` (`radial_weights_hasSum`, `markov_param_convD`). Claim table: `computations/probes/mtower/f9_claim_table.md`. The product form of −Li_2^q(−x) is identified with the series by the uniqueness statement of prop:mtower-radial-trace-log.",
    },
  ],
});
