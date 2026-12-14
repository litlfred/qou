import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bn-mtc-action",
  of: "prop:bn-mtc-action",
  title: "Proof of Braid group action on $\\mathbf{V}^{\\otimes n}$ does not factor through $S_n$",
  uses: ["prop:bn-mtc-action", "def:observable-mtc", "def:braid-group"],
  lean: { ref: "qou:QOU.bnAction" },
});
