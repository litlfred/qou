import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-universe-model",
  defines: ["quantum-universe-model"],
  title: "Model of a Quantum Universe",
  tags: ["category-theory", "quantum", "transcription-functor"],
  lean: { ref: "qou:QOU.Core.FunctorialModels.QUModel",
    validation: "not_checked",
  },
  uses: ["def:quantum-universe"],
  cites: ["lawvere1963", "lack2004", "cooper-long1997", "bigelow1999"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Split out of `def:quantum-universe` by owner card tap 2026-12-18 (\"Split into two blocks\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMULMyZNk2DDPHSBh6ASWr66). Text moved verbatim, apart from the opening clause, which now defines the term here. Plan: Vol I work plan \"Dynamics of the vacuum\".",
    },
  ],
});
