import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-selberg-zeta-formal",
  lean: { ref: "qou:QOU.BringSelbergZetaFormal.bring_selberg_zeta_formal" },
  title: "Proof that Bring's Selberg zeta obeys the shift and logarithm identities",
  uses: ["prop:bring-selberg-zeta-formal"],
});
