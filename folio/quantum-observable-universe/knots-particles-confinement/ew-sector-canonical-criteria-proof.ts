import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-sector-canonical-criteria",
  of: "prop:ew-sector-canonical-criteria",
  title: "Proof of the canonical tests of the electroweak sector assignment",
  uses: ["prop:ew-sector-canonical-criteria"],
  lean: { ref: "qou:QOU.StandardModel.ElectroweakSectorCanonicalCriteriaN12.carrier_is_involution_quotient_iff" },
});
