import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-not-from-so3-frame",
  title: "Proof that spin one half is not produced by the SO(3) frame action",
  uses: ["prop:spin-not-from-so3-frame"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: (Lean `neg_one_conj`) … This step is the Lean theorem `equivariant_zero_of_central_sign`, stated for modules over any commutative ring with the $2$-torsion hypothesis explicit. … **What the Lean covers.** Steps 1 and 4 are formalised. Steps 2 and 3 are the standard description of the two actions, stated here in prose. In the Lean lemma they enter as hypotheses: $z$ acts as the identity on the target, and as $-1$ on the source." },
  ],
});
