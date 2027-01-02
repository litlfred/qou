import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-gl-torus-case",
  proofs: ["prf:q-gl-torus-case"],
  title: "The $q$-Langlands statement for a torus",
  lean: {
    ref: "qou:QOU.QGeometricLanglands.TorusCase.char_eq_of_commute",
    validation: "leanok",
  },
  uses: ["thm:q-gl-betti-torus", "prop:dq-module-support", "def:dq-module-bun-g", "conj:q-geometric-langlands"],
  cites: ["benzvi-nadler2016-betti"],
  tags: ["geometric-langlands", "quantum-torus", "betti", "normalisation"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean: `QOU/QGeometricLanglands/TorusCase.lean`. Item 2: the automorphism is `twist` (`twist_inv_comp`, `twist_comp_inv`; it fixes scalars, `twist_algebraMap`). Item 3: `char_eq_of_commute` (only if) and `commute_basis` (if). Item 4: `sign_char_not_inner` and `char_eq_one_of_commute_one`. Item 1 and item 5 are `MathlibExt.BettiTorus.betti_correspondence` and `spectral_shift`. The step from an isomorphism of functors to the element u (evaluate at the structure sheaf, use naturality for right multiplications) the corepresentability in item 1, and that restriction along `twist` is a functor on the `IsSpectral` subcategory commuting with the shift are argued in the text and are not Lean theorems. The passage from D_q-modules to the automorphic side is the torus case of prop:dq-module-support, under its Chern-class assumption. Ordinary categories, not derived ones." },
  ],
});
