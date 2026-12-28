import { proof } from "../../schema/builders";

export default proof({
  label: "prf:macdonald-hook-telescope",
  title: "Proof of the Macdonald hook-content telescope for $Z_n$",
  lean: { ref: "qou:QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item" },
  uses: [
    "prop:macdonald-hook-telescope",
    "prop:y-lambda-closed-form-wenzl-bridge",
  ],
  cites: ["stanley1999"],
});
