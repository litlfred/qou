import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dirac-power-expansion",
  title: "Proof of the powers of the Dirac operator",
  uses: ["prop:dirac-power-expansion"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Items 1 and 2 are also proved directly in an $R$-linear preadditive monoidal category, for the corpus's `CategoricalDiracOperator`, as `QOU.CategoricalLagrangianTwoTermBridge.dirac_sq_three_term_expansion` and `trace_dirac_sq_three_term_expansion`; those state item 2 before the cyclic collapse $t(XY + YX) = 2t(XY)$. Items 2 to 5 are checked in `QOU.DiracPowerExpansion` over a generic commutative ring $R$ and a generic $R$-algebra." },
  ],
});
