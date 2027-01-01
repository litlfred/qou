import { example } from "../../schema/builders";

export default example({
  label: "ex:birthday-grading-aether",
  renamedFrom: ["ex:birthday-grading-substrate"],
  title:
    "Birthday of the aether deformation parameters $c_q$, $\\hbar_q$, $d_H(q)$ at $q = 1 + \\varepsilon$",
  interprets: "meqou-foundations:def:surreal-birthday-grading",
  tags: [
    "surreal-numbers",
    "birthday",
    "substrate",
    "infinitesimal",
  ],
  uses: [
    "meqou-foundations:def:surreal-birthday-grading",
  ],
});
