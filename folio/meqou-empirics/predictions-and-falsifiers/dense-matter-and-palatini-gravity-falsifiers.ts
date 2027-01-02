import { prose } from "../../schema/builders";

export default prose({
  label: "prose:dense-matter-and-palatini-gravity-falsifiers",
  title: "Dense nuclear matter causality, neutron skins, and central-metric Palatini gravity",
  authorNotes: [
    {
      kind: "note",
      date: "2027-01-02",
      body: "The opening claimed global causality at every density for every relativistic mean-field equation, with the limit 1/3. The computation goes to 8 n_0 (n47-n44-nuclear-eos-causality-and-skin.witness.json: 0.894, 0.382, 0.374; neutron-star-rmf-eos-tov-gw170817.witness.json, exponential and bag branch in beta equilibrium: 0.613, 0.607 at 8 n_0). In Lean, relativistic_rmf_global_causality_and_conformal_window proves the inequality for the vector part and assumes it for the kinetic and the scalar part. In the linear model the limit is 1, not 1/3.",
    },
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
