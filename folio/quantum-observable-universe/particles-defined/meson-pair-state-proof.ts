import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-pair-state",
  title: "Proof that the charged pion and the charged kaon have the same state",
  uses: ["prop:meson-pair-state"],
});
