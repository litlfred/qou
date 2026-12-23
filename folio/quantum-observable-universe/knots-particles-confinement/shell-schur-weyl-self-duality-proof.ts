import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-schur-weyl-self-duality",
  title: "Proof of Schur-Weyl justification of shell-operator self-duality",
  uses: ["prop:shell-schur-weyl-self-duality", "thm:explicit-central-idempotent-cross-checks", "prop:hecke-separable-quantum-integers"],
  cites: ["mathas1999"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Step 2 is now over a commutative ring in which the quantum integers are units, with the additive Jucys-Murphy elements, so $q = 1$ is included. Lean: `hash_jm_mul`, `hash_jm_apply`, `hash_unit`, `hash_blockIdem`, `linearIndependent_blockIdem`." },
    { kind: "note", date: "2026-11-20", body: "Lean: steps 1 and 3 are proved in the sibling file; step 2 was cited until 2026-12-23 and is now proved there too." },
  ],
});
