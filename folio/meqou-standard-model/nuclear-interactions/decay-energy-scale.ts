import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:decay-energy-scale",
  renamedFrom: ["conj:decay-energy-scale"],
  title: "C3: the nucleon mass-split scale (a choice of the model)",
  lean: { ref: "qou:QOU.Nuclear.SplitScale.NucleonSplitScale" },
  tags: ["beta-decay"],
  uses: ["def:sector-labelled-mass", "prop:no-free-scale"],
  cites: ["gasser-rusetsky-scimemi2003", "geer-patureau-mirand-virelizier2011"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner, 2027-01-02, \"yes to all\" (relayed by the swarm manager): \"Premise H, taken literally\" becomes \"Premise H, applied to the electron's whole framing-corrected form\", because literal H compares class masses and $[4]/q^3$ is not the class mass. Wording only." },
    { kind: "status", date: "2027-01-02", body: "Owner, 2027-01-02, \"yes to all recommnded\" (relayed by the swarm manager): the electron's $\\kappa[4]q^{-3}$ is called its framing-corrected form, before the division by the vacuum loops, not its class mass. [def:mass-identity](#meqou-geometry-and-mass:def:mass-identity) divides by one $[2]$ per component, so the class mass of the Hopf link is $[4]q^{-3}/[2]^2$. Formula and Lean unchanged. With the class mass the same steps give $q^{-2} = -1$, also impossible for $q > 0$ (by hand, not in Lean)." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 22:06:50Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMCPPr9d4eEtzY2rq9pRPtWM), option \"Name channel-wise H\": the text names the one reading the number rests on (premise H read channel-wise) and links prop:decay-scale-channel-wise (Lean QOU.Nuclear.DecayScaleLiteralH.c3_contradicts_literal_H). No number changes." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 16:52:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE), option \"Yes, all five, one PR each\", applying the one-rule ruling of 2027-01-01 (a choice becomes a definition; a proved fact becomes a proposition). Was conj:decay-energy-scale. The block said \"The scale is posited, not derived\": it is a choice, so it is a definition, and the accuracy rows that rest on it (q_beta_free_neutron, m_n, delta_m_np) are Selected (rule of 2026-12-10). The proved incompatibility of readings R1 and R2 is now prop:nucleon-split-readings-exclusive. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (8ae21e643d). Bean qou-tcnr. No number changes." },
    { kind: "note", date: "2026-12-18", body: "Owner card 2026-12-18 \"Draft PR: Lean, audit, refs\". Electron count: the skein split [4]/q³ = m_rw + q⁻⁴[2]² makes [2]² the free two-unknot channel; uniform per-state axioms give 4, the quantum-dimension ruling gives [2]² (QOU.Nuclear.NPElectronCountHabiro). The strong/EM split of m_n − m_p is scheme data (Gasser–Rusetsky–Scimemi); QOU states the total. Audit docs/audits/2026-12-18-np-conditional-attacks.md." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Reading R2: \"owner 2026-12-07\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): class DecayEnergyScale in QOU/Nuclear/DecayConjectures.lean" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`qbeta_eq_of_split`) | (`r1_r2_conflict`) | Lean: class `NucleonSplitScale` in [`NucleonSplitScale.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/NucleonSplitScale.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-tcnr: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
