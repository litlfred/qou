import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-three-strand-wedderburn",
  renamedFrom: ["prop:three-parameters-wedderburn"],
  title: "Ring-first Wedderburn--Artin decomposition of $H_3(q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeWedderburn3Ring.three_parameters_wedderburn_ring",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:hecke-three-strand-wedderburn"],
  cites: ["geckpfeiffer2000"],
  tags: ["wedderburn", "irrep", "hecke-algebra", "ring-first"],
});
