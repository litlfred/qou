import { definition } from "../../schema/builders";

export default definition({
  label: "def:derived-atom",
  defines: ["derived-atom"],
  title: "Derived atom $\\mathcal{A}^{\\mathrm{der}}(Z, N)$ from pair production",
  lean: {
    ref: "qou:QOU.Interactions.DerivedAtom",
    validation: "not_checked",
  },
  tags: [
    "atom",
    "derived",
    "pair-production",
    "nucleon",
    "confinement",
    "normal-form",
    "general",
  ],
  uses: ["def:quark-antiquark-production", "def:photon"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner card 2026-12-28 01:07:30Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqg16YvYCu1Sb8e6E9oMZQ6dE), option \"All six steps, on 3A+Z strands\" on \"Which strand count should the derived atom have?\". Bean qou-88te. The definition said H_A(q); steps 3-4 put each nucleon in H_3(q) and step 6 adds one strand per electron, so the element lies in H_{3A+Z}(q), with nuclear core B_K in H_{3A}(q) after step 5. The symbol is A^der(Z,N), since A is the A+Z atomic braid (notation register). Lean QOU.Interactions.DerivedAtom carries no strand count and is unchanged." },
    {
      kind: "note",
      date: "2026-11-21",
      body:
        "**Edge re-pointed.** This definition used `prop:four-term-pair-nucleon`, now the conjecture conj:four-term-pair-nucleon (owner card 2026-11-21). " +
        "The six steps name the γγ → qq̄ → 𝓑₃ construction, which needs the pair-production and photon definitions, not the conjectured nucleon net values; " +
        "the Lean `QOU.Interactions.DerivedAtom` does not import the nucleon file. Whether 𝓑₃ is the right confinement operator is a separate question, not settled by this edge.",
    },
  ],
});
