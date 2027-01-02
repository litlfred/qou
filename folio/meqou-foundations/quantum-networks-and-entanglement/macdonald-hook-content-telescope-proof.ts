import { proof } from "../../schema/builders";

export default proof({
  label: "prf:macdonald-hook-content-telescope",
  renamedFrom: ["prf:macdonald-hook-telescope"],
  of: "prop:macdonald-hook-content-telescope",
  title: "Proof of the Macdonald hook-content telescope for $Z_n$",
  uses: ["prop:macdonald-hook-content-telescope"],
  cites: ["stanley1999"],
  lean: { ref: "qou:QOU.SchurWeyl.HookContentTelescope.macdonald_hook_telescope_every_item" },
});
