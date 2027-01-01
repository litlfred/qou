import { definition } from "../../schema/builders";

export default definition({
  label: "def:lepton-equipartition",
  renamedFrom: ["conj:lepton-equipartition"],
  title: "Lepton equipartition",
  lean: { ref: "qou:QOU.MassTheory.LeptonReading.KoideBalance" },
  uses: ["meqou-standard-model:prop:koide-fibre-generation-weight", "def:muon-lepton-relation", "prop:equipartition-chooses-the-tau", "prop:equipartition-not-from-symmetry"],
  cites: ["koide1983prd"],
  tags: ["koide", "tau-lepton"],
  tracking: ["qou-kbeq"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:15Z, \"Yes, add both to PR 22591\": the sentence on the permutation symmetry and its proposition were added. No predicted value changed. Bean qou-kbeq." },
    { kind: "status", date: "2027-01-01", body: "Kind conjecture -> definition on the owner's card tap of 2027-01-01 18:04Z, \"Split it and open the PR\", under the one-rule relabelling of the same day. The proved part is prop:equipartition-chooses-the-tau. The Lean predicate `KoideBalance` is kept as the formal statement. No predicted value changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-lepton-equipartition/`. Bean qou-kbeq." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Premise K-b of the tau row. Added on the owner card of 2026-12-23 15:55Z, option \"Lean, note and conjecture\". Lean: `KoideBalance` in `QOU/MassTheory/LeptonEquipartitionIndependence.lean`; independence is `balance_independent` and `balance_independent_real`; the irrationality is `muon_rule_and_koide_tau_not_rational` in `QOU/MassTheory/Backing/KoideRationalNoGo.lean`. Audit: docs/audits/2026-12-23-tau-equipartition-independence.md. Bean qou-kbeq.",
    },
  ],
});
