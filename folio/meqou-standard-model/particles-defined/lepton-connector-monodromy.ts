import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-connector-monodromy",
  title: "The lepton connectors share one conjugator; the tau connector is conjugate to R³L",
  lean: { ref: "qou:QOU.Observations.TauConnectorMonodromy.lepton_connector_every_item" },
  uses: ["def:muon", "def:tau-lepton", "rem:vol41-from-connector"],
  tags: ["muon", "tau", "punctured-torus-bundle", "braid-group", "ring-first", "key-result"],
  proofs: ["prf:lepton-connector-monodromy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Observations.TauConnectorMonodromy.lepton_connector_every_item (QOU/Observations/LeptonConnectorEveryItem.lean); before, it named rho_tauR_einv_isConj_R3L only. The seven items were proved in separate lemmas. The geometric facts of the last paragraph stay cited; the theorem has the implication from the volume bounds to the mass bound. Axioms propext, Classical.choice, Quot.sound at most. Issue #21388." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15, \"Record the tau bound, then search\" (thread \"Restate the muon premise pre-archimedean\"). Lean `QOU/Observations/TauConnectorMonodromy.lean`: lean-direct exit 0, sorry-free, axioms propext, Classical.choice, Quot.sound. Uses the ruled tau word σ₀⁶σ₁⁻¹; `ConnectorVol41Chain.lean` still carries the older word σ₀²σ₁⁻¹σ₀σ₁⁻¹. The volume bound and the comparison with the measured tau mass are in docs/audits/2026-12-15-tau-connector-bound.md, not here.",
    },
  ],
});
