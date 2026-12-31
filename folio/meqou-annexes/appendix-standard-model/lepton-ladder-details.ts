import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-ladder-details",
  title: "The lepton ladder: what is proved and what is read",
  tags: ["appendix", "standard-model", "named-choice"],
  uses: ["meqou-standard-model:def:charged-lepton-braids", "meqou-standard-model:thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order", "meqou-standard-model:prop:koide-fibre-generation-weight", "rem:lepton-word-gauge-ledger", "meqou-standard-model:def:photon", "meqou-foundations:prop:transcription-fibre-rank-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card taps by Carl 2026-12-29: 20:12:40Z \"Yes, all six\" on \"Split rows N5, N18, N28, N47, N64 and N69 as drafted?\". The text below the first paragraph is the former row N5 of the named choices, moved here word for word." },
  ],
});
