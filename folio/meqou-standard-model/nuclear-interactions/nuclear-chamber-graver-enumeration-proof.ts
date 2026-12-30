import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:nuclear-chamber-graver-enumeration",
  title:
    "Coordinate ranges for the Graver basis, the Graver test set, and a sign split over the Graver hyperplanes",
  of: "prop:nuclear-chamber-graver-enumeration",
  lean: {
    ref: "qou:QOU.MathlibInfra.NuclearChamberGraver.nuclear_chamber_graver_enumeration_statement",
    validation: "not_checked",
  },
  uses: ["prop:nuclear-chamber-graver-enumeration", "prop:nuclear-chamber-groebner-basis"],
  cites: ["graver1975", "sturmfels-thomas1997"],
  tags: ["toric-ideal", "groebner-fan", "graver-basis", "nuclear-binding"],
});
