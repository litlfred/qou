import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-schur-weyl-self-duality",
  title: "Proof of Schur-Weyl justification of shell-operator self-duality",
  uses: ["prop:shell-schur-weyl-self-duality"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Lean: steps 1 and 3 are proved in the sibling file; step 2 is cited." },
  ],
});
