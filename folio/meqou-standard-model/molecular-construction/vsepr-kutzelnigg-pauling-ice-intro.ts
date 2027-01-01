import { prose } from "../../schema/builders";

export default prose({
  label: "prose:vsepr-kutzelnigg-pauling-ice-intro",
  uses: ["def:h2o-molecular-braid", "prop:h2o-bond-angle-shift"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21835 (QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge; witness computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json): coupled core-valence Koszul kappa_p(n, q) = (n - 2)[3]_q achieves 0.215 deg MAE across all 8 Row 2-5 bent/pyramidal hydrides with 0 fitted parameters, Schur l=1 perp l=2 refutes 3d [5]_q contamination by 7.17x on H2Se, and K4 network cooperativity yields 4.76x water L_vap scaling via [2]_q - 1 while keeping the liquid-water thermal residual explicitly open.",
    },
  ],
});
