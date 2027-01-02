import { proof } from "../../schema/builders";

export default proof({
  label: "prf:genus-ideal-characterisation",
  title: "Proof of the genus-filtration ideal characterisation",
  uses: ["lem:genus-ideal-characterisation", "lem:chebyshev-degree-genus"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration proves $\\ker\\pi_4=(u^5)$ by the general kernel-of-quotient lemma." },
  ],
});
