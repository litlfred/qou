import { prose } from "../../schema/builders";

export default prose({
  label: "prose:dense-matter-and-palatini-gravity-falsifiers",
  title: "Dense nuclear matter causality, neutron skins, and central-metric Palatini gravity",
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body: "Lean anchors: QOU.Nuclear.N47N44NuclearEosCausalityAndSkinBridge, QOU.Nuclear.NeutronStarRmfEosTovBridge, and QOU.Gravity.N28PalatiniPpnAndCentralSolderingBridge. Witnesses: computations/nuclear/n47-n44-nuclear-eos-causality-and-skin.witness.json, neutron-star-rmf-eos-tov-gw170817.witness.json, and computations/standard_model/n28-palatini-ppn-and-central-soldering.witness.json.",
    },
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21881 (QOU.StandardModel.KingPlotAPVAndNeutronSkinBridge; witness computations/standard_model/king-plot-apv-and-neutron-skin.witness.json): King-plot & 3-transition Generalized King-Plot linearity (Ca+, Yb+, Sr+), 48Ca CREX (+0.29 sigma), and heavy-atom APV (133Cs, 205Tl +0.017 sigma, 223Fr, Yb isotope-chain cancellation).",
    },
  ],
});
