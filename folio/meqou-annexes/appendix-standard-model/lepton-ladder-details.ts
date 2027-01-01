import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-ladder-details",
  title: "The lepton ladder: what is proved and what is read",
  tags: ["appendix", "standard-model", "named-choice"],
  uses: ["meqou-standard-model:def:charged-lepton-braids", "meqou-standard-model:thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order", "meqou-standard-model:prop:koide-fibre-generation-weight", "rem:lepton-word-gauge-ledger", "meqou-standard-model:def:photon", "meqou-foundations:prop:transcription-fibre-rank-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Sentence on one braid-trace rule added on the owner's card tap (coordinator session, relayed; verbatim \"A Add it (Recommended)\", after \"A Test one trace rule (Recommended)\" and \"A Land, then test log (Recommended)\"). Linear readouts: QOU/StandardModel/N5SingleTraceRuleKoideObstruction.lean (hecke_sq_sq, linear_readout_recurrence, no_linear_readout_koide; PR 22285). Logarithm of the parameter-free rank-two Markov trace: QOU/StandardModel/N5LogTraceRuleKoideObstruction.lean (ladder_cube_bound, no_log_readout_koide; PR 22303). Both preregistered: computations/probes/n5_single_trace_rule/. Scope (a): a no for these two classes only; logarithms of traces with free weights, other Markov parameters and rules that differ between generations are not covered. Bean qou-mqag." },
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The text below the first paragraph is the former row N5 of the named choices, moved here word for word." },
  ],
});
