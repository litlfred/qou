import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:aether-classical-limit-canonical-ring",
  title: "The classical limit of the aether algebra is the canonical ring of Bring's curve, with Gorenstein duality",
  tags: ["classical-limit", "bring-curve", "canonical-ring", "gorenstein", "serre-duality"],
  uses: ["def:classical-limit-functor", "thm:quantum-gap-collapse", "rem:quantum-gap-collapse-serre-duality"],
  cites: ["edge1978", "hartshorne-1977", "goto-watanabe-1978"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Tracked by work item qou-3fxj." },
    { kind: "status", date: "2026-12-22", body: "Filed as a conjecture on the owner's card \"How should the last two cited items, classical limit and Garoufalidis–Lê, close?\" (tap 17:28:37Z, option \"Conjecture + start q-holonomic layer\", thread \"Define and report the T3 braid conjectures\"). It states the expectation that thm:quantum-gap-collapse and rem:quantum-gap-collapse-serre-duality already set outside the theorem." },
  ],
});
