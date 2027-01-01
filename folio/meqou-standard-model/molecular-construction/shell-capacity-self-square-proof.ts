import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shell-capacity-self-square",
  title: "Proof of Shell capacity $2n^2$ as the self-square of the angular $q$-dimension",
  uses: ["prop:shell-capacity-self-square", "def:electron-shell-braid-capacity"],
});
