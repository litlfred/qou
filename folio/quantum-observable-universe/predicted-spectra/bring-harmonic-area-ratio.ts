import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-harmonic-area-ratio",
  title:
    "Harmonic $1$-forms per unit area on a hyperbolic surface: $b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  proofs: ["prf:bring-harmonic-area-ratio"],
  uses: ["def:brings-surface"],
  lean: {
    ref: "qou:QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/photon_ir_zero_mode_bring.py",
    witness: ["computations/photon-ir-zero-mode-bring.witness.json"],
  },
  tags: ["bring-surface", "hodge", "gauss-bonnet", "harmonic-forms"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "Split from conj:photon-ir-zero-mode-bring (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This block is the classical arithmetic, which the Lean proves over a commutative ring with a symbol p for pi. The conjecture keeps the physical identification of this ratio with the photon infrared correction to 1/alpha_EM.",
    },
  ],
});
