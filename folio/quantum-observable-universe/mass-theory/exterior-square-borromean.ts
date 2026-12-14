import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved elsewhere: the decomposition is cited to Fulton–Harris (Prop. 3.12 and Ex. 4.6). The Lean reference checks only the dimension count $9 + 36 = \\binom{10}{2}$.",
    },
  ],
  title: "$45 = \\dim_q \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  lean: {
    ref: "qou:QOU.WedderburnMass.exterior_square_decomposition",
  },
  cites: ["fulton-harris1991"],
  provedIn: {
    cite: "fulton-harris1991",
    locator:
      "Lecture 3, §3.2, Prop. 3.12 (each exterior power Λ^k V of the standard representation V of S_d is irreducible) and Lecture 4, Ex. 4.6 (Λ^k V is the hook representation V_{(d-k,1^k)}); with C^d = 1 ⊕ V this gives Λ²C^10 ≅ V_{(9,1)} ⊕ V_{(8,1,1)}",
  },
  tracking: ["qou-oarv"],
  uses: [
    "rem:borromean-baryon-interpretation",
    "prop:spectral-sequence-collapse",
  ],
});
