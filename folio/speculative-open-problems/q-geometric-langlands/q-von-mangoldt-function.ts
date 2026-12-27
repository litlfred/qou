import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-von-mangoldt-function",
  title: "The $q$-von Mangoldt function",
  lean: { ref: "qou:QOU.BringsSurface.QVonMangoldtFunction",
    validation: "not_checked",
  },
  uses: ["quantum-observable-universe:def:brings-coordinate-ring", "quantum-observable-universe:prop:brings-coordinate-ring-collapse", "quantum-observable-universe:def:aether-parameter-planck"],
  defines: ["q-von-mangoldt-function"],
  tags: [
    "von-mangoldt",
    "q-deformation",
    "arithmetic-function",
    "prime-counting",
  ],
});
