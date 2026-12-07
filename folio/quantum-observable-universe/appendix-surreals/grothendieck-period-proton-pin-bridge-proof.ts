import { proof } from "../../schema/builders";

export default proof({
  label: "prf:grothendieck-period-proton-pin-bridge",
  of: "thm:grothendieck-period-proton-pin-bridge",
  title: "Proof of the transcendence transfer and the conditional period discharge",
  uses: ["thm:grothendieck-period-proton-pin-bridge", "prop:habiro-tail-archimedean-action"],
});
