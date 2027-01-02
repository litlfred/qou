import { remark } from "../../schema/builders";

export default remark({
  label: "rem:photon-ir-zero-mode-bring",
  renamedFrom: ["conj:photon-ir-zero-mode-bring", "prop:photon-ir-zero-mode-bring"],
  title:
    "Reading: the photon IR zero-mode on Bring's surface, $\\delta(1/\\alpha_{EM})_{\\mathrm{IR}} = b_1/\\mathrm{Area} = 2g/(4\\pi(g-1))$",
  lean: { ref: "qou:QOU.Electromagnetism.ZeroModeReadingFree.zero_mode_reading_free" },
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
    "def:em-coupling-bring-zero-mode",
    "meqou-standard-model:prop:force-carrier-bring-uniqueness",
    "meqou-geometry-and-mass:prop:jet-sw-tau-decomposition",
    "meqou-foundations:prop:alpha-em-habiro-bar-involution",
    "meqou-standard-model:prop:archimedean-functor-uniqueness",
  ],
  tags: [
    "alpha-em",
    "bring-surface",
    "hodge",
    "gauss-bonnet",
    "photon-zero-mode",
    "harmonic-forms",
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap by Carl 2027-01-02 10:12:37Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHGnuBXVTqwL2qwgwE7APT2), option verbatim \"Relabel all three, choices as clauses\" on \"The three α conjectures are a reading and two choices; relabel them?\"; consequence on the card: \"IR zero mode becomes a remark; Bring zero mode joins the Form B definition; two-loop becomes the Form C definition with c₂ as its choice. Count and numbers unchanged. One PR.\" Kind conjecture -> remark marked as a reading, under the one rule of 2027-01-01 (a reading or an undefined statement becomes a remark). The paper defines no quantity delta(1/alpha)_IR, so the statement had no truth value; the arithmetic b_1/Area is prop:hyperbolic-surface-harmonic-area-ratio. New Lean QOU.Electromagnetism.ZeroModeReadingFree (zero_mode_reading_free, densities_differ, count_injective, euler_density_iff, surface_product_agree): the 1-form reading is one of six canonical readings, each giving a different number. The proof sketch prf:photon-ir-zero-mode-bring-sketch went to the Recycle Bin. Old text: fsh-guts/retired-blocks/one-rule-2027-01-02-em-relabel/. Audit docs/audits/2027-01-02-em-conjectures-drain.md. No number changes." },
    { kind: "status", date: "2026-12-27", body: "The arithmetic b_1/Area = 2g/(4 pi (g-1)) and its Lean reference moved to prop:bring-harmonic-area-ratio (owner card 2026-12-27 19:46Z, \"All three as proposed\"; bean qou-prop3b). This conjecture keeps only the identification of that ratio with the photon infrared correction to 1/alpha_EM, which has no Lean statement: the correction is not defined in Lean." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-u977): the Lean photonZeroModeShiftP_eq unfolds the definitions betti1 g := 2g and areaP p g := 4p(g-1), so it restates its own definitions; the claim that the photon IR zero-mode contribution to 1/alpha_EM is dim H^1/Area is a physical identification, conditional on conj:archimedean-functor-uniqueness as the statement says. The classical inputs (b_1 = 2g by Hodge theory, Area = 4 pi (g-1) by Gauss-Bonnet) are not in doubt. The argument is kept as prf:photon-ir-zero-mode-bring-sketch." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Lean sibling: `QOU.Archimedean.PhotonIRZeroMode`." },
    {
      kind: "status",
      body: "The topological/geometric core — Betti number $b_1=2g$, Gauss–Bonnet area, the ratio $2g/(4\\pi(g-1))$, and the strict surface-over-naive dominance — is **proven sorry-free** in Lean (`QOU.Archimedean.PhotonIRZeroMode`). The single cited input is the standard heat-kernel identity (zero-mode contribution $= b_1/\\operatorname{Vol}$). The upstream archimedean uniqueness — that $\\tau_{\\mathrm{arch}}$ lands the substrate state-sum on this Hodge datum ([`conj:archimedean-functor-uniqueness`](#conj:archimedean-functor-uniqueness)) — remains the named conditional input. This proposition resolves the **mechanism** (which manifold, which operator) that [`def:em-coupling-bring-zero-mode`](#def:em-coupling-bring-zero-mode) left open, replacing the failed $M\\times S^1$ guess with the surface harmonic zero-mode. Witness: [`photon_ir_zero_mode_bring.py`](../../computations/photon_ir_zero_mode_bring.py).",
    },
  ],
});
