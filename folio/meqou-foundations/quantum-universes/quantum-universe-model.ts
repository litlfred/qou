import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-universe-model",
  defines: ["quantum-universe-model", "transcription-functor", "observable-quotient"],
  title: "Model of a Quantum Universe",
  tags: ["category-theory", "quantum", "transcription-functor"],
  lean: { ref: "qou:QOU.Core.FunctorialModels.UniverseModel",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe"],
  cites: ["lawvere1963", "lack2004", "birkhoff1937", "johnstone2002", "cooper-long1997", "bigelow1999", "milne2013"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Lean: UniverseModel (CompactQuantumMetrics/UniverseModels.lean) is the model of a quantum universe with universal frame and no integral; condition (3) is the separate structure CausalDescent. QUModel is the version with a chosen frame and a normalised integral." },
    { kind: "status", date: "2026-12-29", body: "Condition (3) now carries the presheaf of closed diagrams, moved here from the former axiom (4) of def:quantum-universe (owner card tap 2026-12-29 10:16:52Z, \"Three axioms: time, frame, Haar\"). The conditions on a model are unchanged. The Lean structure QUModel keeps the underlying pair as a RingFreeQuantumUniverse; that the pair satisfies the three axioms is proved separately for the group algebra (exists_three_axioms) and for the comodules of O_q(SU(2)) (three_axioms)." },
    {
      kind: "note",
      date: "2026-12-13",
      body: "Condition (3), causal chirality descent, added on the owner's card \"QU site, QU-model axioms\" (2026-12-13, PR 14117) in `def:quantum-universe`; moved here with the models when the block was split. Lean: `QOU.PreTranscription.T2CausalChiralitySheaf.VacuumPresheaf` with `ChiralityDescent`, attached as `QUModel.CausalChirality` in `QOU/Core/QUModelCausalChirality.lean`.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Split out of `def:quantum-universe` by owner card tap 2026-12-18 (\"Split into two blocks\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMULMyZNk2DDPHSBh6ASWr66). Text moved verbatim, apart from the opening clause, which now defines the term here. Plan: Vol I work plan \"Dynamics of the vacuum\".",
    },
  ],
});
