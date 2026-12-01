import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:koide-fibre-generation-weight",
  lean: {
    ref: "qou:QOU.StandardModel.KoideIdempotentRankProtectionAndWhiteheadBridge.UntwistedYukawaProjectorBridge",
    validation: "not_checked",
  },
  title: "The lepton generation weight is the fibre-functor trace (the Koide condition)",
  uses: ["prop:spin-labels", "lem:su2-emergence-dagger-unitarity"],
  cites: ["bichon-derijdt-vaes2006"],
  tags: ["koide", "tau-lepton", "fibre-functor", "conditional", "schur-weyl"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-01",
      body:
        "Owner card 2026-12-01 (after F12n, PR #10667): \"Stay Conditional, name it (Recommended)\". dim τ(V₁) = 2 is derived from the unitarity hypothesis of lem:su2-emergence-dagger-unitarity via Bichon–De Rijdt–Vaes (unitary fibre functors of SU_q(2) have even rank ≤ [2]_q; [2]_{q₀} < 4); Lean computations/probes/mtower/f12n_trace_classification.lean (unitary_rank_two, q0_qtwo_lt_four, koide_not_markov), the BDV theorem cited, not formalised. The single remaining premise is that the generation weight is taken after τ (fibre side). Owner, 2026-12-01: \"conditojnallyiy should be linked to conjeture/stmat/rmk in paper so people can easily see on what.\" This block is the single statement every conditional τ value links to. Front F3e (epic qou-mfx2). Lean: the hypothesis carrier is the zero-instance class `UntwistedYukawaProjectorBridge` (`QOU/StandardModel/KoideIdempotentRankProtectionAndWhiteheadBridge.lean`). The proved consequences are in `QOU/StandardModel/OpenStrandTraceUniqueness.lean` (`tracial_eq_smul_trace`, `pivotalK_tracial_forces`, `tracial_weight_balance`), `QOU/StandardModel/KoideQVersion.lean` (`koide_from_weights`, `koide_pivotal`, `koide_pivotal_split`, `pivotalK_8_at_one`, `koide_molien`, `uq_covariant_weight_is_pivotal`) and `QOU/StandardModel/KoideQVersionReal.lean` (`koide_pivotal_sech`: Q(q) = (1 + sech(2 ln q))/3, the block-equipartition exposition, owner-chosen lead 2026-12-01) and `QOU/StandardModel/KoideFibreDimension.lean` (`koide_from_dimension`, `koide_two_thirds_iff`, `koide_fibre_two`, `pivotal_weights_from_dimension`); all sorry-free. Audits: `docs/audits/2026-12-01-tau-tie-breaker-and-koide-bridge.md`, `docs/audits/2026-12-01-tau-open-strand-premise-memo.md`. Owner rulings 2026-12-01: \"Record reduction, stay Conditional\", \"Keep Conditional, record\", \"Wait for F12\" (whether dim τ(V) = 2 is forced is open, F12n).",
    },
  ],
});
