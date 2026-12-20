import { remark } from "../../schema/builders";

export default remark({
  label: "rem:borromean-closure-position-symmetry",
  title: "The closed proton and neutron do not depend on the placement of the quark labels",
  interprets: "prop:categorical-proton-unique",
  uses: ["prop:categorical-proton-unique", "prop:categorical-neutron-unique", "def:categorical-proton", "def:categorical-neutron"],
  tags: ["borromean", "isotopy", "proton", "neutron", "symmetry"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"which is not formalised in Lean\" (the symmetry of the Borromean rings)." },
    { kind: "status", date: "2026-12-11", body: "Moved from the uniqueness propositions of the categorical proton and neutron under the result-completeness standing rule (3): uniqueness up to isotopy of the closure rests on the symmetry group of the Borromean rings, which has no Lean proof." },
  ],
});
