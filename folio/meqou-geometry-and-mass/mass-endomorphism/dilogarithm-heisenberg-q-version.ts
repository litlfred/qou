import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dilogarithm-heisenberg-q-version",
  title: "The q-version of the Heisenberg simplex integral",
  interprets: "prop:dilogarithm-heisenberg-simplex-integral",
  uses: [
    "prop:dilogarithm-heisenberg-simplex-integral",
    "prop:symmetric-dilogarithm-log-product",
    "def:quantum-dilogarithm-disambiguation",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Added with prop:dilogarithm-heisenberg-simplex-integral on the owner's card of 2026-12-31 (\"A Replace it\"). The two series identities are proved; the multiplicative-integral reading of the mixed Jackson/ordinary sum is an analogy. Lean: the first identity is the content of `QOU.Transcendental.MassTheory.Li2qLogProduct.li2q_log_product` (prop:symmetric-dilogarithm-log-product, part 1); the second, as formal power series, is `derivative_negLi2qNeg` with `constantCoeff_negLi2qNeg` in `QOU/MassTheory/SketchSpecialCases.lean`. Bean qou-8p6w." },
  ],
  tags: ["q-dilogarithm", "jackson-integral", "heisenberg-group"],
});
