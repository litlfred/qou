import { definition } from "../../schema/builders";

export default definition({
  label: "def:nuclide",
  title: "Nuclide",
  tags: ["nuclide", "nucleus", "isotope", "isobar", "isotone", "borromean"],
  defines: ["nuclide", "isotope", "isobar", "isotone"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Nucleus", validation: "not_checked" },
  uses: ["def:categorical-proton", "def:categorical-neutron"],
});
