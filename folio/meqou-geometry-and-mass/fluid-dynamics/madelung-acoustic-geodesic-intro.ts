import { prose } from "../../schema/builders";

export default prose({
  label: "prose:madelung-acoustic-geodesic-intro",
  uses: [],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21836 (QOU.StandardModel.A4StarFluidIsotropyAndEnsembleNSViscosityBridge; witness computations/standard_model/a4star-fluid-isotropy-and-ensemble-ns-viscosity-bridge.witness.json) and PR #21862 (QOU.StandardModel.AetherFluidSolitonsBreathersAndKelvinModesBridge; witness computations/standard_model/aether-fluid-solitons-breathers-and-kelvin-modes.witness.json): exact A4* D4Q31 (cs^2=1/6) and D3Q19 (cs^2=1/3) 4th-rank isotropy, standing-wave zero modes ker(C_q), 3-regime q->1+ viscosity separation (leaving classical 3D NS smoothness explicitly open), Madelung-GP dark/gray solitons, rational Peregrine breather (3x amplitude / 9x density), Hirota elastic two-soliton phase shift, and q-independent healing ratio xi_GP/a_0 = sqrt(6) (D4Q31) / sqrt(3) (D3Q19). Vol 2 prose kept strictly particle-free.",
    },
  ],
});
