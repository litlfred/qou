import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:b1-hyperbolic-rows-theorem",
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a class assuming the per-row claim over opaque propositions, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz." },
  ],
  tracking: ["qou-c6tz"],
  title:
    "The depth correspondence conditionally reduces to the Volume Conjecture at Borromean rings, the Whitehead link, and twist knots",
  uses: ["conj:b1-torus-knot-rows-theorem"],
  cites: [
    "murakami-murakami2001",
    "bloch2000",
    "suslin1991",
    "thurston1978",
  ],
  tags: [
    "B1-discharge",
    "borromean-rings",
    "whitehead-link",
    "twist-knots",
    "volume-conjecture-discharged",
    "van-der-veen",
    "graded-mikusinski",
  ],
});
