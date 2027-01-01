import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:photon-ir-zero-mode-bring",
  proofs: ["prf:photon-ir-zero-mode-bring-sketch"],
  renamedFrom: ["prop:photon-ir-zero-mode-bring"],
  tracking: ["qou-u977"],
  title:
    "Photon IR zero-mode on Bring's surface: $\\delta(1/\\alpha_{EM})_{\\mathrm{IR}} = b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  computation: {
    engine: "python",
    status: "verified",
    script: "computations/photon_ir_zero_mode_bring.py",
    witness: [
      "computations/photon-ir-zero-mode-bring.witness.json",
    ],
  },
  uses: [
    "meqou-geometry-and-mass:prop:hyperbolic-surface-harmonic-area-ratio",
    "conj:em-coupling-bring-zero-mode",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "meqou-geometry-and-mass:prop:jet-sw-tau-decomposition",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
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
    { kind: "status", date: "2026-12-27", body: "The arithmetic b_1/Area = 2g/(4 pi (g-1)) and its Lean reference moved to prop:bring-harmonic-area-ratio (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This conjecture keeps only the identification of that ratio with the photon infrared correction to 1/alpha_EM, which has no Lean statement: the correction is not defined in Lean." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-u977): the Lean photonZeroModeShiftP_eq unfolds the definitions betti1 g := 2g and areaP p g := 4p(g-1), so it restates its own definitions; the claim that the photon IR zero-mode contribution to 1/alpha_EM is dim H^1/Area is a physical identification, conditional on conj:archimedean-functor-uniqueness as the statement says. The classical inputs (b_1 = 2g by Hodge theory, Area = 4 pi (g-1) by Gauss-Bonnet) are not in doubt. The argument is kept as prf:photon-ir-zero-mode-bring-sketch." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Lean sibling: `QOU.Archimedean.PhotonIRZeroMode`." },
    {
      kind: "status",
      body: "The topological/geometric core — Betti number $b_1=2g$, Gauss–Bonnet area, the ratio $2g/(4\\pi(g-1))$, and the strict surface-over-naive dominance — is **proven sorry-free** in Lean (`QOU.Archimedean.PhotonIRZeroMode`). The single cited input is the standard heat-kernel identity (zero-mode contribution $= b_1/\\operatorname{Vol}$). The upstream archimedean uniqueness — that $\\tau_{\\mathrm{arch}}$ lands the substrate state-sum on this Hodge datum ([`conj:archimedean-functor-uniqueness`](#conj:archimedean-functor-uniqueness)) — remains the named conditional input. This proposition resolves the **mechanism** (which manifold, which operator) that [`conj:em-coupling-bring-zero-mode`](#conj:em-coupling-bring-zero-mode) left open, replacing the failed $M\\times S^1$ guess with the surface harmonic zero-mode. Witness: [`photon_ir_zero_mode_bring.py`](../../computations/photon_ir_zero_mode_bring.py).",
    },
  ],
});
