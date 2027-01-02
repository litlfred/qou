import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutral-braids-from-borromean",
  title: "The Borromean braid builds every zero-linking pure three-braid",
  lean: { ref: "qou:QOU.BringsSurface.NeutralTiles.commutator_twists" },
  uses: ["def:f-bor-borromean-observable"],
  proofs: ["prf:neutral-braids-from-borromean"],
  cites: ["kassel2008"],
  tags: ["borromean", "braid-word", "pure-braid", "commutator", "lean-proved"],
});
