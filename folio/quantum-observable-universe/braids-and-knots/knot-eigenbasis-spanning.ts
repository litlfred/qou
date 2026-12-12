import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-eigenbasis-spanning",
  title: "The tensor-tower summands span the physical state space",
  tracking: ["qou-lxvm"],
  cites: [],
  uses: ["prop:knot-eigenbasis-complete"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-eigenbasis-complete on owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Tracking bean qou-lxvm.",
    },
  ],
  tags: ["hecke-algebra", "schur-weyl", "tensor-tower"],
});
