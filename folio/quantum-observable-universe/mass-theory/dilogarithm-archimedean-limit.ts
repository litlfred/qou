import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:dilogarithm-archimedean-limit",
  title:
    "$(1{-}q)\\,\\log\\Phi_n(x; q) \\to \\mathrm{Li}_2(x)$ under $\\tau_{\\mathrm{arch}}$",
  lean: {
    ref: "qou:QPochhammer.ArchimedeanLimit",
    validation: "not_checked",
  },
  uses: [
    "def:q-pochhammer-partial-product",
    "conj:quantum-dilogarithm",
    "def:archimedean-realization-functor",
    "rem:kashaev-as-archimedean-realization",
  ],
  cites: ["faddeev1994", "kashaev1997", "zagier1986"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Part A is proved sorry-free: `archimedeanLimit_Ioo` in `QOU.Archimedean.DilogPartAConvergence` inhabits `ArchimedeanLimit x` for x ∈ (0,1), via `riemann_error_bound`, `tail_bound`, `integral_zero_one_eq_LiTwo` and `pow_le_exp_neg_mul`; `partialProduct_to_LiTwo_Ioo` is the consumer form. The open content is Part B: the continuation q → 1⁺ and the x → 1⁻ cross-cusp uniformity.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Part B is not more of the same estimate: for q > 1 the factors 1 − xq^k change sign, so the poles of Φ_n approach the Li_2 branch cut and the Frobenius-pairing pole cancellation must do real work. The full Faddeev/Kashaev cross-cusp statement is open.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Supporting lemmas in `QOU.Archimedean.DilogReflection` (sorry-free): `hasDerivAt_LiTwo` (d/dx Li_2 = −log(1−x)/x), `LiTwo_eq_integral` (Li_2(x) = ∫_0^x −log(1−t)/t dt) and the Euler reflection `LiTwo_reflection'`.",
    },
  ],
  tags: [
    "tier:keystone",
    "q-pochhammer",
    "dilogarithm",
    "bloch-wigner",
    "archimedean",
    "saddle-point",
    "open-problem",
  ],
});
