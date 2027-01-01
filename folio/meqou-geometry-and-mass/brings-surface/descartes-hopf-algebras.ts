import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:descartes-hopf-algebras",
  title: "The Descartes theorem over any Hopf algebra",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.UniversesOverHopfAlgebras.universes_over_hopf_algebras",
  },
  uses: ["thm:descartes", "meqou-foundations:prop:quantum-gauge-group-maximal-torus"],
  cites: ["bichon2003"],
  proofs: ["prf:descartes-hopf-algebras"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Bean qou-54xz. Lean: `MathlibExt.FundamentalComoduleMaps` (maps that cover an isomorphism, points, conjugation, `covers_conj_iff`), `MathlibExt.GaugeTerminal` (items 1 to 3), `CompactQuantumMetrics.OqSLFundamentalMaps` and `CompactQuantumMetrics.OqSLGaugeRigid` (item 4), `MathlibExt.TensorBialgebra` (the universal bialgebra that preserves any family of tensors on a finitely generated projective module) and `MathlibExt.BilinearFormHopf` (item 5; `hopfAlgebra` is the Hopf structure on $\\mathcal{B}(E)$, `carries_coaction_iff` and `sum_form_dual` give the relations for matrices), `MathlibExt.TorusGaugeCounterexample` (item 6). Everything is over an arbitrary commutative ring and an arbitrary category of bases; the comodule is any $R$-module in items 1 to 3. `QOU.BringsSurface.DescartesTheorem.isTerminal_universe_iff` applies item 2 to the curves of genus 4 with a faithful $S_5$-action, given by their function fields as in thm:descartes. That such a curve exists (Bring's curve) is not constructed in Lean.",
    },
  ],
  tags: ["terminal-object", "brings-surface", "hopf-algebra", "gauge-equivalence"],
});
