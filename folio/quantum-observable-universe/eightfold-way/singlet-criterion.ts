import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:singlet-criterion",
  title: "The singlet criterion",
  proofs: ["prf:singlet-criterion"],
  lean: { ref: "qou:MathlibExt.MixedInvariants.singlet_criterion_every_item",
    validation: "not_checked",
  },
  uses: [],
  cites: ["fulton-harris1991"],
  tags: ["eightfold-way", "colour", "triality", "invariants"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.MixedInvariants.singlet_criterion_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    {
      kind: "status",
      date: "2026-12-27",
      body: "Proved over any nonzero commutative ring (bean qou-sgcr). Lean, in MathlibExt/MixedInvariants: item 1 is exists_invariant_iff (Criterion.lean), item 2 is exists_specialUnitary_invariant_iff (SpecialUnitary.lean), a case of exists_invariant_iff_of_scalar, which holds for every set of automorphisms of determinant one that contains a scalar of order N in a suitable sense. A form is given by its coefficients (Coeff, value, Invariant in Basic.lean).",
    },
  ],
});
