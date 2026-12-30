import { proof } from "../../schema/builders";

export default proof({
  label: "prf:skein-generation",
  title: "Proof of Skein generation",
  uses: ["prop:skein-generation", "meqou-foundations:prop:alexander-theorem", "meqou-foundations:prop:markov-theorem"],
  cites: ["lickorish1997"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-22",
      body: "Spanning is now proved through the Hecke algebra, as in the Lean (`QOU.LinkCarrier.IsSkein.mem_span_unknot`). The previous argument by descending diagrams read: \"Fix a diagram of $L$ with base points on each component and order the crossings. Changing a crossing replaces $L_\\pm$ by $L_\\mp$ at the cost of a multiple of $L_0$, which has one fewer crossing; after finitely many changes the diagram is a stack of unknotted, unlinked components (a descending diagram), which is an unlink. Induction on the number of crossings, then on the number of crossings that must be changed, writes $[L]$ as an $R$-combination of unlinks. For the unlink of $c$ components, apply the relation to a one-crossing kink of one component.\"",
    },
  ],
});
