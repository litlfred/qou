import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:hilbert-series-vertex-weight",
  tracking: ["qou-a026"],
  title:
    "The one-sided vertex weight as the graded Hilbert series of $\\mathrm{Sym}(V_2)$ for $U_q(\\mathfrak{sl}_2)$",
  lean: {
    ref: "qou:QOU.QuantumObservableUniverses.HilbertSeriesVertexWeight",
  },
  uses: ["def:hyperbolic-coordinate-o"],
  tags: ["hilbert-series", "molien", "quantum-dimension", "one-sided-weight", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-06",
      body: "**Conditional, never Derived; not wired.** Owner-approved follow-up 2026-12-06. The generating-function identity, the factorisation `1+[2]o+o^2=(1+qo)(1+o/q)`, the classical limit `(1+o)^-2` and the equivalence of the coefficient form with the Molien product form are proved sorry-free (lean-direct, axioms propext/Classical.choice/Quot.sound). What is conjectural is the identification of the one-sided weak-vertex weight with this series; the Lean class `HilbertSeriesVertexWeight` carries it as a coefficientwise hypothesis and has no asserted instance. No value is computed or wired from this block, and no measured value selected the candidate (it was derived from the Hilbert series, see `computations/probes/fgl/H_PREREGISTRATION.md`, which discloses that the neutron target was seen first). Broader replacement candidates and decoys are preregistered in `docs/audits/2026-12-06-q-replacement-principle-preregistration.md`.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean statement of the conjecture is the class `HilbertSeriesVertexWeight`, whose field `coeff_weight` asserts the coefficient formula for each $n$. The conditional theorems derive the closed form $w = (1 + [2]\\,o + o^2)^{-1}$ and the product form under that hypothesis; no instance of the class is asserted." },
  ],
});
