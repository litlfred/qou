import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:type-b-fold-not-parity",
  title: "The diagram fold of the Hecke algebra cannot take the place of parity in CPT",
  proofs: ["prf:type-b-fold-not-parity"],
  uses: [
    "meqou-foundations:prop:coxeter-diagram-involution-fixed-subgroup",
    "meqou-foundations:prop:hecke-diagram-fold-half-twist",
    "meqou-foundations:prop:hecke-braid-inversion-markov-trace-law",
    "meqou-foundations:prop:braid-crossing-mirror-markov-shift",
    "meqou-geometry-and-mass:prop:t-from-trace-cyclicity",
    "rem:breit-wheeler-vertex",
  ],
  cites: ["lusztig2003"],
  lean: {
    ref: "qou:QOU.QuarkState.TypeBFoldNotParity.fold_composite_ne_cpt",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-29",
      body: "Replaces conj:type-b-folding-cpt, which read the diagram fold as the parity factor of CPT (owner card \"Replace it, merge when checks pass\", 2026-12-29). The retired page and its Lean carrier are in the Recycle Bin at retired-blocks/type-b-folding-cpt. Lean, no sorry, no hypothesis class: type-b-fold-not-parity.lean (algHom_Pp, Pp_ne_Pm, no_algHom_exchanges_lines, fold_fixes_electron, fold_not_parity_on_electron, composite_with_fold, composite_with_parity, fold_composite_ne_cpt). The instance of the old carrier class, TypeBFold.instTypeBFoldingCpt, was about the fold itself and is kept in substance by prop:type-b-folding-half-twist and prop:diagram-fold-fixed-subgroup.",
    },
  ],
  tags: ["type-b-folding", "cpt", "parity", "hecke-algebra", "chirality", "negative-result"],
});
