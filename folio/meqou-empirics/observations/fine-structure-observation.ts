import { remark } from "../../schema/builders";

export default remark({
  label: "rem:fine-structure-observation",
  title: "Fine structure constant: CODATA comparison",
  interprets: "meqou-standard-model:prop:em-coupling-projection",
  tags: [
    "fine-structure-constant",
    "electromagnetic",
    "CODATA",
    "observation",
    "coupling",
    "q-integer",
  ],
  uses: [
    "sec:mass-predictions-data",
    "rem:half-life-as-q-probe",
    "rem:mass-comparison-table",
  ],
  // The +0.313 ppb figure and the 137.035999127 fixed point come from the
  // Schwinger cubic, not from this block's own arithmetic; pinned so the
  // numbers are traceable rather than transcribed. The companion q-inversion
  // (q_alpha = 1.10997858..., 0.245 ppb from the proton pin, 11.8 ppb from the
  // muon pin) is alpha-em-anchor-preference.witness.json.
  computation: {
    engine: "python",
    script: "computations/alpha_em_schwinger_ladder_probe.py",
    witness: "computations/alpha-em-schwinger-ladder.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 integration of PR #22011 (QOU.StandardModel.QuasarManyMultipletH2CoupledQVariationBridge; " +
        "witness quasar-many-multiplet-h2-coupled-q-variation.witness.json): rigid coupled ratio " +
        "R_QOU = kappa_mu / kappa_alpha = +3.0727, VLT/ESPRESSO + H_2/CH_3OH bound |Delta q/q_0| " +
        "< 5.13e-9 (1,071x tighter than JWST), and 55x-201x molecular falsification of the " +
        "historical Webb/King spatial dipole.",
    },
  ],
});
