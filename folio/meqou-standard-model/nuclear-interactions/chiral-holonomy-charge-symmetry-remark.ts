import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chiral-holonomy-charge-symmetry",
  interprets: "prop:chiral-holonomy-charge-symmetry",
  title: "Handedness and charge-symmetry breaking",
  uses: ["prop:chiral-holonomy-charge-symmetry", "prop:beta-stability"],
  cites: ["kassel2008"],
  tags: ["isospin", "charge-symmetry", "chirality", "mirror-nuclei"],
});
