import { remark } from "../../schema/builders";

export default remark({
  label: "rem:kuperberg-a2-web-space-dimension-readings",
  title:
    "Classical dimension readings of the $A_2$ coend slices and the $n = 3, 4$ web endomorphism spaces",
  interprets: "thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge",
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge"],
  cites: ["kuperberg1996", "woronowicz1988", "jimbo1986", "temperley-lieb1971"],
  tags: ["eightfold-way", "color-algebra", "kuperberg-spiders", "coend"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Lean: `web_space_dimensions` (PR 18658, issue #18657) gives the ranks 6, 23, 5 and 14 of the commutants of $U_q(\\mathfrak{gl}_d)$ from quantum Schur–Weyl duality, and `span_webs` (PR 18692, issue #18685) shows that the webs span them, both over every commutative ring in which $q$ and the $1 - q^m$, $m \\neq 0$, are units. Still cited: linear independence of the non-elliptic webs for every $n$ (kuperberg1996) and the matrix coefficients of the coend (woronowicz1988). Text changed on the owner's card of 2026-12-24." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: the cited basis and duality theorems; the paper's Lean sibling checks only the integer sums." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Moved out of Item 3 of `thm:kuperberg-a2-spider-coend-and-qcd-scale-bridge` (restale re-review 2026-12-18, owner standing rule 2026-12-11 rule 3): the Lean sibling checks only the integer sums (`65`, `83`, `6`, `23`, `5`, `14`), not that they are the dimensions of the named spaces, so these readings are a remark, not part of the theorem. Promoting them back needs a verified `provedIn` locator (Kuperberg's basis theorem; quantum Schur–Weyl duality) and a Lean bean.",
    },
  ],
});
