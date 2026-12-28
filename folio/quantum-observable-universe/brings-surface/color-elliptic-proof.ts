import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-elliptic",
  title: "Proof of Color cubic and its elliptic curves",
  lean: { ref: "qou:QOU.BraidKnotOctonion.ColourCurve.color_elliptic_every_item" },
  uses: ["prop:color-elliptic"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration named by the result defines the cubic and proves that every $X\\neq z$ with $P(X)=P(z)$ satisfies it; the isomorphism with 50a1 is checked separately in Lean, while smoothness, the discriminant, the $j$-invariant of $\\mathcal{E}_z$ and the monodromy are not formalised." },
  ],
  citedSteps: [{ cite: "hartshorne-1977" }],
});
