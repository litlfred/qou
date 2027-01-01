import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-residue-ground-state",
  of: "prop:baryon-residue-ground-state",
  title: "Leaving one baryon inside the residue class costs at least n - 1 baryons",
  uses: ["prop:baryon-residue-ground-state"],
  lean: { ref: "qou:QOU.StandardModel.BaryonSector.baryonMod_of_floor", validation: "leanok" },
});
