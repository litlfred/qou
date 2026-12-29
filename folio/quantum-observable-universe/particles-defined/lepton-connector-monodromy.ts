import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-connector-monodromy",
  title: "The lepton connectors share one conjugator; the tau connector is conjugate to R³L",
  lean: { ref: "qou:QOU.Observations.TauConnectorMonodromy.rho_tauR_einv_isConj_R3L" },
  uses: ["def:muon", "def:tau-lepton", "prop:sigma-power-connector-monodromy"],
  tags: ["muon", "tau", "punctured-torus-bundle", "braid-group", "ring-first", "key-result"],
  proofs: ["prf:lepton-connector-monodromy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15, \"Record the tau bound, then search\" (thread \"Restate the muon premise pre-archimedean\"). Lean `QOU/Observations/TauConnectorMonodromy.lean`: lean-direct exit 0, sorry-free, axioms propext, Classical.choice, Quot.sound. Uses the ruled tau word σ₀⁶σ₁⁻¹; `ConnectorVol41Chain.lean` still carries the older word σ₀²σ₁⁻¹σ₀σ₁⁻¹. The volume bound and the comparison with the measured tau mass are in docs/audits/2026-12-15-tau-connector-bound.md, not here.",
    },
  ],
});
