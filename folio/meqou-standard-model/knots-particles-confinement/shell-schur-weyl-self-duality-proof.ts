import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-schur-weyl-self-duality",
  title: "Proof of Schur-Weyl justification of shell-operator self-duality",
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "prop:shell-schur-weyl-self-duality", "meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks"],
  cites: ["mathas1999"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Lean: steps 1 and 3 are proved in the sibling file; step 2 was cited until 2026-12-23 and is now proved there too." },
  ],
});
