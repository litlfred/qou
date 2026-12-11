import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-elliptic",
  title: "Proof of Color cubic and its elliptic curves",
  uses: ["prop:color-elliptic"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Restored \"six distinct zeros\" (owner card tap 2026-12-11, \"All 9 (Recommended)\"): Bézout certificate $A D + B D' = 16000$ for separability; item 2 rewritten ring-first from the Weierstrass invariants ($\\Delta = -16D(z,1)$, $c_4 = -16(2z^2+z+2)$, $j \\cdot D = 256(2z^2+z+2)^3$ without division)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration named by the result defines the cubic and proves that every $X\\neq z$ with $P(X)=P(z)$ satisfies it; the isomorphism with 50a1 is checked separately in Lean, while smoothness, the discriminant, the $j$-invariant of $\\mathcal{E}_z$ and the monodromy are not formalised." },
  ],
});
