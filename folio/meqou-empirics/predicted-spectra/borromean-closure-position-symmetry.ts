import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-closure-position-symmetry",
  title: "The closed proton and neutron do not depend on the placement of the quark labels",
  interprets: "meqou-standard-model:prop:categorical-proton-unique",
  uses: ["meqou-standard-model:prop:categorical-proton-unique", "meqou-standard-model:prop:categorical-neutron-unique", "meqou-standard-model:def:categorical-proton", "meqou-standard-model:def:categorical-neutron"],
  tags: ["borromean", "isotopy", "proton", "neutron", "symmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Proved in Lean: `BraidKnotOctonion.MilnorTriple.borromean_relabel_of_even` (the cyclic symmetry) and `borromean_relabel_of_not_injective` (with a repeated label all placements are equivalent), for closed braids with labelled components up to Markov moves; `borromean_relabel_iff` says that an odd permutation of three different labels is not possible with the directions kept. The earlier sentence, that the components can be permuted arbitrarily, holds only without directions (`borromean_relabel_reverse`). This supersedes the two notes below." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"which is not formalised in Lean\" (the symmetry of the Borromean rings)." },
    { kind: "status", date: "2026-12-11", body: "Moved from the uniqueness propositions of the categorical proton and neutron under the result-completeness standing rule (3): uniqueness up to isotopy of the closure rests on the symmetry group of the Borromean rings, which has no Lean proof." },
  ],
});
