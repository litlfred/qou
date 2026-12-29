import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tau-dressing-and-mirror-asymmetry-scope",
  title: "A dressed tau mass and a mirror asymmetry: identities and open inputs",
  lean: { ref: "qou:QOU.EightfoldWay.TauHeckeChainHiggsT28LevelAndPhaseInvariance.muon_anchored_tau_hecke_chain_cleared" },
  uses: ["prose:sm-params-lepton-masses", "prop:odd-torus-character-bend-strip"],
  tags: ["standard-model", "lepton", "tau", "mirror", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers the chain of Section 1 and Section 3 of TauHeckeChainHiggsT28LevelAndPhaseInvariance. TauHeckeEnergyFactorPremise and BarEvenMassFactorAndCpReadingPremise have no instance. Sorry-free." },
  ],
});
