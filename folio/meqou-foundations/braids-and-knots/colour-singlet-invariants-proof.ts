import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-singlet-invariants",
  title: "Proof that the colour singlets of V⊗3 are the U_q(gl_3)-invariants",
  lean: { ref: "qou:QOU.Braiding.JimboGl3Invariants.singlet_every_item" },
  uses: ["prop:colour-singlet-invariants", "prop:colour-singlet-flavour-generator"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: In Lean (`BraidKnotOctonion/JimboGl3Invariants.lean`, over a commutative ring with $q^{-1}$ carried as $q_i$, $q\\,q_i = 1$) the invariance of $\\varepsilon_q$ is `eps_invariant`, the elimination is `invariant_unique`, with each step a single annihilation equation and the relation $q\\,q_i = 1$, and the equivalence is `invariants_eq_line`." },
  ],
});
