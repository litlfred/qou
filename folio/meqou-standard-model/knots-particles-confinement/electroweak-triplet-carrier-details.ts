import { remark } from "../../schema/builders";

export default remark({
  label: "rem:electroweak-triplet-carrier-details",
  title: "What is proved about the three electroweak torus links",
  interprets: "ident:electroweak-higgs-torus-link-triplet",
  uses: [
    "ident:electroweak-higgs-torus-link-triplet",
    "thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order",
    "prop:even-twist-action-convexity",
    "prop:higgs-doublet-one-strand",
    "def:beta-decay-skein",
  ],
  tags: ["electroweak", "torus-link", "named-choice", "identification"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Text moved from row N12 of the named choices. Owner card tap by Carl 2026-12-29 19:23:00Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM3MPCXv7ZrPVhgqo7WbUMMz), verbatim option \"Yes, mark it as identification\" on \"Mark N12 as a physical identification, with a shorter row?\". New here: the paragraph on the list, which says that exactly two components is needed. Strand-count uniqueness: Lean QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock." },
  ],
});
