import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polarization-line-real-structures",
  of: "prop:polarization-line-real-structures",
  title: "Proof of on the cone the Reeb j is a quaternionic structure with no real circle, while every unit cj plus dk gives a real structure, and the dictionaries for different phases differ by a rotation",
  lean: { ref: "qou:QOU.Tetraplectic.hopf_dict_rotate" },
  uses: ["prop:polarization-line-real-structures"],
});
