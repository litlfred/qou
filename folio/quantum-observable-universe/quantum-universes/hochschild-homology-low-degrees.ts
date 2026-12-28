import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hochschild-homology-low-degrees",
  title: "Hochschild homology in degrees zero and one, and for a linear category",
  interprets: "def:hochschild-homology",
  tags: ["hochschild-homology", "trace", "cocenter", "kahler-differentials"],
  cites: ["loday-1998", "witherspoon2019"],
  uses: ["def:hochschild-homology"],
  lean: { ref: "qou:QOU.QuantumUniverses.HochschildLowDegrees.low_degrees_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxf. Lean: CompactQuantumMetrics/HochschildLowDegrees.lean and MathlibExt/HochschildCategoryZero.lean, over every commutative ring. The HKR theorem in higher degrees is cited. Corrected: the relation ab = b nu(a) is that of the bimodule with right multiplication through nu, written 1_A_nu as in prop:frobenius-dual-twisted-bimodule; for the left-twisted bimodule nu_A the Haar state would need q^4 = 1." },
    { kind: "status", date: "2026-12-25", body: "Split from def:hochschild-homology (bean cldt, clarity-defn-tight): the degree-zero, degree-one and category-version paragraphs, unchanged." },
  ],
});
