import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:photon-ir-zero-mode-bring",
  renamedFrom: ["prop:photon-ir-zero-mode-bring"],
  tracking: ["qou-u977"],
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
    "conj:em-coupling-bring-zero-mode",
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
    {
      kind: "status",
      date: "2026-12-11",
      body: "Made conditional (owner card 2026-12-11, \"Apply all\"): the statement assumes prop:archimedean-functor-uniqueness (itself conditional on conj:dilogarithm-archimedean-limit) and the heat-kernel zero-mode identification. What Lean proves (QOU.Archimedean.PhotonIRZeroMode) is the arithmetic: with b_1 defined as 2g and the area as 4p(g-1), the ratio is 2g/(4p(g-1)), equal to 2/(3p) at g = 4 for p != 0. Hodge's theorem, Gauss-Bonnet and the physical identification are not formalised. This proposition supplies the mechanism (which manifold, which operator) left open by prop:em-coupling-bring-zero-mode, replacing the M x S^1 guess with the surface harmonic zero-mode. Witness: computations/photon_ir_zero_mode_bring.py.",
    },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-u977): the Lean photonZeroModeShiftP_eq unfolds the definitions betti1 g := 2g and areaP p g := 4p(g-1), so it restates its own definitions; the claim that the photon IR zero-mode contribution to 1/alpha_EM is dim H^1/Area is a physical identification, conditional on conj:archimedean-functor-uniqueness as the statement says. The classical inputs (b_1 = 2g by Hodge theory, Area = 4 pi (g-1) by Gauss-Bonnet) are not in doubt. The argument is kept as rem:photon-ir-zero-mode-bring-argument." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Lean sibling: `QOU.Archimedean.PhotonIRZeroMode`." },
    {
      kind: "status",
      body: "The topological/geometric core — Betti number $b_1=2g$, Gauss–Bonnet area, the ratio $2g/(4\\pi(g-1))$, and the strict surface-over-naive dominance — is **proven sorry-free** in Lean (`QOU.Archimedean.PhotonIRZeroMode`). The single cited input is the standard heat-kernel identity (zero-mode contribution $= b_1/\\operatorname{Vol}$). The upstream archimedean uniqueness — that $\\tau_{\\mathrm{arch}}$ lands the aether state-sum on this Hodge datum ([`conj:archimedean-functor-uniqueness`](#conj:archimedean-functor-uniqueness)) — remains the named conditional input. This proposition resolves the **mechanism** (which manifold, which operator) that [`conj:em-coupling-bring-zero-mode`](#conj:em-coupling-bring-zero-mode) left open, replacing the failed $M\\times S^1$ guess with the surface harmonic zero-mode. Witness: [`photon_ir_zero_mode_bring.py`](../../computations/photon_ir_zero_mode_bring.py).",
    },
  ],
});
