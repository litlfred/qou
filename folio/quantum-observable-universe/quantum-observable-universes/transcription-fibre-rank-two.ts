import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transcription-fibre-rank-two",
  title: "Unitarity forces the transcription functor to have rank two",
  lean: { ref: "qou:QOU.MTower.SuqStatesUpstream.unitary_rank_two", validation: "validated" },
  uses: ["def:quantum-observable-universe", "lem:su2-emergence-dagger-unitarity"],
  cites: ["bichon-de-rijdt-vaes2006", "bichon2003"],
  tags: ["fibre-functor", "unitarity"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Owner ruling 2026-12-01 (relayed by the M_tower lead): rank τ(V₁) = 2 is DERIVED from unitarity plus BDV (F20, PR #10667, merged); this replaces the named open premise of the earlier draft (owner card \"Named open premise (Rec.)\"). Lean `QOU/MassTheory/MTower/SuqStatesUpstream.lean`, ported from F20 `computations/probes/mtower/f12n_trace_classification.lean`: `n_le_sum_of_prod_one`, `even_of_neg_pow_pos`, `unitary_rank_two`, `q0_qtwo_lt_four`, `classical_dim_of_unitary`; also `volume_summand_one`, `rank_two_not_from_states_alone`. lean-direct exit 0, standard axioms only, no sorry. The BDV classification is cited, not formalised. F20 also proves no braided fibre functor exists at q⁴ ≠ 1 (`braided_fibre_forces`), so braiding is not the route. Memo docs/audits/2026-12-01-mtower-f12m-upstream-states.md; F20 docs/audits/2026-12-01-mtower-f12n-trace-classification.md. Owner rule #10648." },
  ],
});
