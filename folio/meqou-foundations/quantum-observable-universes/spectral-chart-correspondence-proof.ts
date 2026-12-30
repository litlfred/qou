import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spectral-chart-correspondence",
  title: "Proof of the spectral chart correspondence",
  lean: { ref: "qou:QOU.SpectralChartCorrespondence.spectral_chart_every_item" },
  uses: [
    "prop:spectral-chart-correspondence",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): In Lean, `spectral_chart_correspondence` is this computation, with the inverted relation as its intermediate step, and `spectral_chart_classical` is the specialisation to $q = 1$." },
  ],
});
