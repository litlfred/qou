import { conjecture } from "../../schema/builders";

/**
 * Bridge A as one postulate (owner card 2026-12-14 "Add both, list them on the rows"): the
 * Hecke tower behind every Markov-trace row is the monodromy of a factorizable local system.
 * The Lean class `BridgeAFactorizableAction` HAS an instance on the aether colimit
 * (`BridgeAAetherInstance.aetherFactorizable`, PR #14306): every field is built on
 * TL_∞ = colim TL_{n+1}(q+q⁻¹) with Γ = B_∞, and Artin + Levelt–Deligne are proved there.
 * What stays conjectural is NOT a class field: it is the identification "the action ℒ_q's
 * n-body sector IS level n of this tower" (one-postulate audit §4), which the class cannot state.
 */
export default conjecture({
  label: "conj:bridge-a-factorizable-action",
  title: "Bridge A: the action's $n$-body sector is a factorizable local system on configuration space",
  lean: { ref: "qou:QOU.MassTheory.BridgeAAssembly.BridgeAFactorizableAction" },
  cites: [
    "kohno1987", "drinfeld1990", "deligne1970", "kassel1995", "jones1987",
    "etingof-ostrik2004", "kazhdanwenzl1993", "podles1995",
    "belkale-fakhruddin-mukhopadhyay2023", "toledano-laredo2000", "etingof-geer2006", "brochier-jordan-snyder2018",
  ],
  uses: ["conj:hecke-monodromy-step-two", "thm:hecke-quadratic-generic-loop"],
  tags: ["tier:keystone", "hecke-quadratic", "monodromy", "kz-connection", "axiom-class", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Tracked by bean qou-xp08: what proves, refutes or supersedes this conjecture. Audits docs/audits/2026-12-07-bridge-a-one-postulate.md, 2026-12-07-bridge-a-pair-local-residue.md, 2026-12-07-bridge-a-hecke-from-local-residue.md.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Correction: the class is instantiated on the aether colimit (QOU.MassTheory.BridgeAAetherInstance.aetherFactorizable, an instance; aether_levelt and braidInf_artin discharge both cited hypotheses; aether_heckeMonodromy follows). The nucleon weight-space Jimbo matrices A_i, B_i (NucleonWeightSpaceTraces) are the images of monodromyInf(σ_i) through level 2 of the tower under the TL fibre representations e_i ↦ q − A_i, q − B_i (QOU.MassTheory.NucleonAetherLink.nucleon_on_aether, borromean_on_aether). Open: that the action's n-body sector is this tower (one-postulate audit §4); this is not a field of the class.",
    },
  ],
});
