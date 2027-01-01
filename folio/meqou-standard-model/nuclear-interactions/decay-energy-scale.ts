import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:decay-energy-scale",
  title: "C3: the nucleon mass-split scale",
  lean: { ref: "qou:QOU.Nuclear.SplitScale.NucleonSplitScale" },
  tags: ["beta-decay"],
  uses: ["def:sector-labelled-mass", "prop:no-free-scale"],
  cites: ["gasser-rusetsky-scimemi2003", "geer-patureau-mirand-virelizier2011"],
  authorNotes: [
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
