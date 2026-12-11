import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-ir-zero-mode-bring",
  title:
    "Photon IR zero-mode on Bring's surface: $\\delta(1/\\alpha_{EM})_{\\mathrm{IR}} = b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  lean: {
    ref: "qou:QOU.Archimedean.PhotonIRZeroMode.photonZeroModeShiftP_eq",
    validation: "not_checked",
  },
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/photon_ir_zero_mode_bring.py",
    witness: [
      "computations/photon-ir-zero-mode-bring.witness.json",
    ],
  },
  uses: [
    "prop:em-coupling-bring-zero-mode",
    "prop:force-carrier-bring-uniqueness",
    "prop:jet-sw-tau-decomposition",
    "prop:alpha-em-habiro-bar-involution",
    "prop:archimedean-functor-uniqueness",
    "conj:dilogarithm-archimedean-limit",
  ],
  tags: [
    "alpha-em",
    "bring-surface",
    "hodge",
    "gauss-bonnet",
    "photon-zero-mode",
    "harmonic-forms",
    "from-lagrangian",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Lean sibling: `QOU.Archimedean.PhotonIRZeroMode`." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the statement assumes prop:archimedean-functor-uniqueness (itself conditional on conj:dilogarithm-archimedean-limit) and the heat-kernel zero-mode identification. What Lean proves (QOU.Archimedean.PhotonIRZeroMode) is the arithmetic: with b_1 defined as 2g and the area as 4p(g-1), the ratio is 2g/(4p(g-1)), equal to 2/(3p) at g = 4 for p != 0. Hodge's theorem, Gauss-Bonnet and the physical identification are not formalised. This proposition supplies the mechanism (which manifold, which operator) left open by prop:em-coupling-bring-zero-mode, replacing the M x S^1 guess with the surface harmonic zero-mode. Witness: computations/photon_ir_zero_mode_bring.py.",
    },
  ],
});
