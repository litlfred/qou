import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to the neutron definition later in the chapter; the block word is given in place; original wording: \"the [neutron](#def:categorical-neutron) $\\\\mathcal{B}_3(\\\\mathfrak{u},\\\\mathfrak{d},\\\\mathfrak{d})$\"." },
  ],
  label: "def:nuclide",
  title: "Nuclide",
  tags: ["nuclide", "nucleus", "isotope", "isobar", "isotone", "borromean"],
  defines: ["nuclide", "isotope", "isobar", "isotone"],
  lean: { ref: "qou:QOU.StandardModel.Particles.Nucleus", validation: "not_checked" },
  uses: ["def:categorical-proton", "def:categorical-neutron"],
});
