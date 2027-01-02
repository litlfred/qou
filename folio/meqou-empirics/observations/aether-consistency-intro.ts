import { prose } from "../../schema/builders";

/** Opening narrative (owner 2026-12-18: every chapter and section opens with an intro giving the thread of results). */
export default prose({
  label: "sec:aether-consistency-intro",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Integrated PR #21924 (QOU.StandardModel.StrongFieldHorizonDispersionAndQGradientBridge; witness computations/standard_model/strong-field-horizon-dispersion-and-q-gradient.witness.json: EHT M87*/Sgr A* 3,520x sharper |A_QP| < 4.115e4 m^-2, Double Pulsar < 0.0661 m^-2, G191-B2B |xi_q| < 0.1272, horizon-to-parsec k >= 8.75 & 141.4 xi_GP theorems) and PR #21925 (QOU.StandardModel.JwstInnerThroatHaloSubtractionBridge; witness computations/standard_model/jwst-inner-throat-halo-subtraction.witness.json: tau_Ha/tau_Hb = 7.249415 deblending, 25.4 sigma He I falsification, joint 0.01 pc inner-throat pure null hbar*Omega_QP_inner < 0.0930 eV).",
    },
  ],
});
