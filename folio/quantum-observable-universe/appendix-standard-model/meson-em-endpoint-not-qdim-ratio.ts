import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-em-endpoint-not-qdim-ratio",
  title: "The meson electromagnetic endpoint 1 + ħ_q is not a ratio of quantum dimensions",
  lean: { ref: "qou:QOU.EightfoldWay.MesonEmEndpointNotQDim.endpoint_ne_monomial_qdim_ratio" },
  uses: ["rem:meson-em-sinh-ratio-reading", "prop:meson-h4-strand-pair-and-uv-gate"],
  tags: ["standard-model", "meson", "kaon", "electromagnetic", "uv-endpoint", "exclusion", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 3). Covers MesonEmEndpointNotQDim (`endpoint_ne_monomial_qdim_ratio`, `endpoint_ne_monomial_qdim_ratio_rat`). Inputs flagged: the endpoint 1 + ħ_q is a selected premise (bean qou-mkem) and stays selected; only the monomial-times-sl2-quantum-dimension-ratio reading is excluded; the α/π scale is the premise class MesonEmScaleReading (MesonQuotientGenusReading), which has no instance and is not touched here. Sorry-free; strictly ordered commutative ring with a positive unit q and q⁻¹ = 2, concrete case ℚ, q = 1/2." },
  ],
});
