import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", body: "The proved statement takes the quantum-plane relation $xy = q\\,yx$ as a hypothesis (`spectral_chart_correspondence`). Its derivation from the antisymmetric eigenline of the braiding is the Remark and is not formalised." },
  ],
  label: "prop:spectral-chart-correspondence",
  title:
    "Spectral--chart correspondence: the chart transition of $\\mathbb{P}_q(V)$",
  cites: ["kassel1995", "woronowicz1988"],
  tags: [
    "braiding",
    "eigenvalue",
    "affine-chart",
    "projective-line",
    "substrate-parameter",
    "categorical",
  ],
  proofs: ["prf:spectral-chart-correspondence"],
  lean: { ref: "qou:QOU.SpectralChartCorrespondence.spectral_chart_correspondence",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "prop:braiding-eigenvalue-extraction"],
});
