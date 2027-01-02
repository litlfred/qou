import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-von-mangoldt-function",
  title: "The $q$-von Mangoldt function",
  lean: { ref: "qou:QOU.BringsSurface.QVonMangoldtFunction",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:brings-coordinate-ring", "meqou-foundations:prop:brings-coordinate-ring-collapse", "meqou-foundations:def:aether-parameter-planck"],
  defines: ["q-von-mangoldt-function"],
  tags: [
    "von-mangoldt",
    "q-deformation",
    "arithmetic-function",
    "prime-counting",
  ],
});
