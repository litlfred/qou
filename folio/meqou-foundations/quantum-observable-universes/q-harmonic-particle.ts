import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:q-harmonic-form",
  label: "rem:q-harmonic-particle",
  title: "Particles as eigenforms of the $q$-Laplacian: the logical chain",
  uses: ["rem:hodge-laplacian-relation", "prop:harmonic-forms-weight-zero"],
  tags: ["particle", "harmonic", "pedagogy"],
});
