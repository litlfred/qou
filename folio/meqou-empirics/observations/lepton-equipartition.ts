import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:lepton-equipartition",
  title: "Lepton equipartition",
  lean: { ref: "qou:QOU.MassTheory.LeptonReading.KoideBalance" },
  uses: ["meqou-standard-model:prop:koide-fibre-generation-weight", "conj:muon-lepton-relation"],
  tags: ["koide", "tau-lepton"],
  tracking: ["qou-kbeq"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Premise K-b of the tau row. Added on the owner card of 2026-12-23 15:55Z, option \"Lean, note and conjecture\". Lean: `KoideBalance` in `QOU/MassTheory/LeptonEquipartitionIndependence.lean`; independence is `balance_independent` and `balance_independent_real`; the irrationality is `muon_rule_and_koide_tau_not_rational` in `QOU/MassTheory/Backing/KoideRationalNoGo.lean`. Audit: docs/audits/2026-12-23-tau-equipartition-independence.md. Bean qou-kbeq.",
    },
  ],
});
