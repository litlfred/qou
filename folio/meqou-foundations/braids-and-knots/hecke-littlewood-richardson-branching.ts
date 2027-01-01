import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-littlewood-richardson-branching",
  renamedFrom: ["prop:lr-coefficient-hecke"],
  title: "Littlewood--Richardson branching multiplicities $c^\\lambda_{\\mu\\nu}$ for semisimple Iwahori--Hecke algebras",
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeLR.lr_coefficient_hecke",
    validation: "leanok",
  },
  uses: ["prop:hecke-semisimple-criterion"],
  proofs: ["prf:hecke-littlewood-richardson-branching"],
  cites: ["wenzl1988", "ariki1996", "ram1991", "macdonald1995", "geckpfeiffer2000", "stanley1999"],
  tags: ["littlewood-richardson", "branching", "hecke-algebra", "wedderburn"],
});
