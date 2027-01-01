import { proof } from "../../schema/builders";

export default proof({
  label: "prf:link-complement-first-homology",
  title: "Proof of the first homology of the complement of a closed braid",
  of: "prop:link-complement-first-homology",
  uses: ["prop:link-complement-first-homology", "meqou-foundations:prop:artin-faithful-action"],
  lean: { ref: "qou:BraidKnotOctonion.ClosedBraidPlane.link_complement_first_homology" },
});
