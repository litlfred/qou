import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-reflection-parity",
  title: "Proof of the reflection parity of the harmonics of Bring's surface",
  uses: ["prop:bring-reflection-parity"],
  citedSteps: [{ cite: "riera-rodriguez-1992" }],
});
