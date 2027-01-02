import { definition } from "../../schema/builders";

export default definition({
  label: "def:weight-two-dilogarithm-model",
  defines: ["weight-two-dilogarithm-model"],
  title: "Weight-two dilogarithm model over a commutative ring",
  lean: { ref: "qou:MathlibExt.DepthTwoModel", validation: "not_checked" },
  uses: [],
  cites: ["suslin1991"],
  tags: ["bloch-suslin", "dilogarithm", "coproduct", "graded-mikusinski"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean names: products `DepthTwoModel.products`, class of the dilogarithm `DepthTwoModel.liClass`, cobracket `DepthTwoModel.cobracket`, primitive part `DepthTwoModel.primitive`, only five-term relations `DepthTwoModel.OnlyFiveTerm`." },
  ],
});
