import { proof } from "../../schema/builders";

export default proof({
  label: "prf:macdonald-hook-telescope",
  title: "Proof of the Macdonald hook-content telescope for $Z_n$",
  uses: [
    "prop:macdonald-hook-telescope",
    "prop:y-lambda-closed-form-wenzl-bridge",
  ],
  cites: ["macdonald1995", "stanley1999"],
});
