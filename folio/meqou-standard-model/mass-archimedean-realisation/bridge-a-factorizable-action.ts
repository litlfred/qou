import { definition } from "../../schema/builders";

export default definition({
  label: "def:bridge-a-factorizable-action",
  renamedFrom: ["conj:bridge-a-factorizable-action"],
  title: "Bridge A: the $n$-body sector of the action",
  lean: { ref: "qou:QOU.MassTheory.BridgeAHeckeNStrand.crossN", validation: "not_checked" },
  cites: ["artin1925", "kohno1987", "drinfeld1990"],
  uses: ["meqou-foundations:def:quantum-observable-universe", "def:aether-connection-three-strands"],
  tags: ["tier:keystone", "selected", "monodromy", "kz-connection", "braiding"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture to definition and proposition. On the tensor powers of the fundamental object the Hecke relations are a theorem for every n (prop:action-sector-hecke-relations, QOU.MassTheory.BridgeATensorPowerSector.sector). That the n-body sector of the action is this tensor power cannot be read off from the action (QOU.MassTheory.BridgeAFactorizableDischarge.qou_bridge_a_irreducible_obstructions), so it is a choice: Selected. The accuracy rows that named the conjecture are already Selected. (owner card tap 2027-01-02 15:48:21Z, \"Yes, all four and the pull request\", card cmsg_01CLiYvjTLE97k3bqmy2GDQM5aHWVJ8GyTSqefnXKmRzDP; verdicts in docs/audits/2027-01-02-six-open-archimedean-conjectures.md). No number changed. Old text in fsh-guts/retired-blocks/open-mass-conjectures-2027-01-02/." },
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
    {
      kind: "status",
      date: "2026-12-31",
      body: "Field-by-field algebraic discharge and minimal-leaf factorization proved in QOU.MassTheory.BridgeAFactorizableDischarge (audit docs/audits/2026-12-31-bridge-a-factorizable-action-discharge.md, zero sorry, zero custom axioms, ring-first over CommRing): (1) bridge_a_factorizable_iff_hecke_monodromy proves exact equivalence between HeckeMonodromy and BridgeAFactorizableAction + LeveltDeligneNormalForm over K x K whenever [2]_q is invertible; (2) bridge_a_factorizable_of_action_sector_leaf and hecke_monodromy_of_action_sector_leaf discharge all 7 fields plus Artin and Levelt-Deligne from the single minimal leaf ActionSectorIdentificationLeaf (intentionally not an instance); (3) for every chiral QuantumObservableUniverse with loopScalar^2 - 4 regular, qou_levelt_deligne_normal_form discharges LeveltDeligneNormalForm purely algebraically when loopScalar is a unit, and qou_tl_rep_n / qou_tl_rep_n_hecke_gen construct canonical n-strand algebra homomorphisms TLFin(delta_q) -> End(V^{tensor(n+2)}) intertwining heckeGen with writhe-normalized crossings for all n; (4) qou_bridge_a_irreducible_obstructions certifies irreducibility of the two remaining leaves (scalar non-degeneracy and action-sector tower identification).",
    },
  ],
});
