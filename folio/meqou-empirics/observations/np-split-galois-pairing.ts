import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:conj:decay-energy-scale",
  label: "rem:np-split-galois-pairing",
  title: "The nucleon split as the Galois-odd half of the weight sectors",
  tags: ["beta-decay", "quadratic-extension", "interpretation"],
  uses: ["meqou-standard-model:conj:decay-energy-scale", "meqou-standard-model:def:sector-labelled-mass"],
  cites: ["koelink1996lectures", "garoufalidis-scholze-wheeler-zagier2024"],
  lean: { ref: "qou:QOU.Nuclear.NPSplitGaloisPairing.different_cancels" },
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Owner card 2026-12-18 \"Draft PR: Lean, audit, refs\". Tower pairing: the self-pairing is forced once q > 0 and the dagger is positive (QOU.Nuclear.NPSelfPairingForced.involution_trivial_of_nonneg_norm, galois_norm_neg, self_pairing_unit_iff); algebra alone allows both. T lies in no Habiro ring while T⁻¹ does (QOU.Nuclear.NPElectronCountHabiro). Audit docs/audits/2026-12-18-np-conditional-attacks.md." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The Lean file proves the ring identities behind each step, taking the four sector traces as hypotheses.\"" },
    { kind: "note", date: "2026-12-14", body: "Owner card 2026-12-14 20:14Z \"PR and write it into the paper\". Audit docs/audits/2026-12-14-np-split-options-1-4.md; probe computations/probes/np_c3_proof/probe_split_options_1_4.py (preregistered af5919ddb)." },
    { kind: "note", date: "2026-12-14", body: "Owner card 2026-12-14 21:05Z \"PR and extend the remark\": electron paragraph. Audit docs/audits/2026-12-14-np-premise-e-galois.md; Lean QOU.Nuclear.NPElectronGaloisPairing.shared_different; probe probe_premise_e_galois.py (preregistered 5055a714a)." },
    { kind: "note", date: "2026-12-14", body: "Owner card 2026-12-14 21:10Z \"PR and extend the remark\": tower paragraph. Audit docs/audits/2026-12-14-np-premise-n-galois.md; Lean QOU.Nuclear.NPTowerFraming; probes probe_premise_n_galois.py (preregistered d528c04f6), probe_tower_framing.py (preregistered 800102456)." },
  ],
});
