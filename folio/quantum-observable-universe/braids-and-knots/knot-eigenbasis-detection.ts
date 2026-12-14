import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-eigenbasis-detection",
  title: "Every tensor-tower summand is detected by a braid closure",
  tracking: ["qou-eocf"],
  cites: ["alexander1923", "jones1987"],
  uses: ["prop:knot-eigenbasis-complete"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-eigenbasis-complete on owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Tracking bean qou-eocf.",
    },
  ],
  tags: ["hecke-algebra", "schur-weyl", "tensor-tower"],
});
