import { proof } from "../../schema/builders";

export default proof({
  of: "cor:letters-of-degree-three",
  label: "prf:letters-of-degree-three",
  title: "Proof of three letters from degree three under N0 and N2",
  lean: {
    ref: "qou:MathlibExt.Noether.NoetherAxioms.letters_of_degree_three",
    validation: "leanok",
  },
  uses: [
    "cor:letters-of-degree-three",
    "prop:fundamental-strand-degree",
    "def:fundamental-object",
  ],
});
