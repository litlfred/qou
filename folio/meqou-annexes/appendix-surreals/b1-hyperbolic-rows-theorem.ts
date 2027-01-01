import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:b1-hyperbolic-rows-theorem",
  title:
    "The depth correspondence conditionally reduces to the Volume Conjecture at Borromean rings, the Whitehead link, and twist knots",
  lean: {
    ref: "qou:QOU.AppendixSurreals.B1HyperbolicRowsTheorem.b1_hyperbolic_rows",
    validation: "not_checked",
  },
  uses: ["prop:b1-torus-knot-rows-theorem", "meqou-foundations:prop:positive-braid-genus"],
  cites: [
    "murakami-murakami2001",
    "bloch2000",
    "suslin1991",
    "thurston1978",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The genus of the twist knots is `QOU.MathlibExt.PL.GeomBraid.twistKnot_genus` (every twist knot, as a closed braid in space, has genus 1)." },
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
