import { definition } from "../../schema/builders";

export default definition({
  label: "def:local-q-zeta-function",
  renamedFrom: ["speculative-open-problems:def:local-q-zeta-function"],
  title: "Local $q$-zeta function of Bring's curve",
  lean: { ref: "qou:QOU.BringsSurface.LocalQZetaFunction",
    validation: "not_checked",
  },
  uses: ["def:brings-coordinate-ring", "def:aether-parameter-planck"],
  defines: ["local-q-zeta-function"],
  tags: [
    "zeta-function",
    "local",
    "brings-curve",
    "characteristic-polynomial",
    "frobenius-endomorphism",
  ],
});
