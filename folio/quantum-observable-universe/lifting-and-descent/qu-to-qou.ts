import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qu-to-qou",
  lean: { ref: "qou:QOU.Torsion.qu_to_qou", validation: "not_checked" },
  title: "Quantum universe with observability and categorical lifting is a QOU",
  tags: ["main-theorem", "qou", "yekutieli", "descent"],
  examples: ["ex:qu-to-qou-su2"],
  uses: [
    "prop:yekutieli-lifting",
    "prop:fiber-adjoint-involution",
  ],
  proofs: ["prf:qu-to-qou"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "Item 1 made conditional (owner: \"Fix all as proposed\", 2026-12-07): the strict drop in Krull dimension and the finiteness of $d_0$ are now hypotheses, since observability does not by itself supply them. The previous text read: \"*Descent terminates.* The geometric descent tower has finite length, bounded by $\\mathrm{Krulldim} Z(\\mathrm{End}_{\\mathbf{C}}(A))$. Observability ensures each step is a strict reduction because the $G_q$-action is faithful.\" The Lean field `BranchData.riemann_hurwitz` was corrected the same day from $R_{\\mathrm{tot}} = 2d + |\\chi|$ to $R_{\\mathrm{tot}} = 2d - \\chi(S)$, matching item 4." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qu_to_qou proves only that the Euler characteristic of the tower stays 2 − 2g, from the stability field of EulerCharStability; termination of descent, the Euler-class obstruction, Kummer persistence and the branch-point formula are not formalised." },
    {
      kind: "refined-framing",
      date: "2026-10-12",
      body: "Items 2 and 3 restated (owner decision). Item 2 now names the extension ℤ → ℝ → U(1) and gives κ₀ = c₁(ξ) = e(ξ) = χ(S). Item 3, perpetual obstruction in the jet tower, is retracted on closed surfaces and replaced by Kummer persistence: the obstruction to an n-th root is χ mod n in H²(S, μₙ). Item 6 (lifting criterion) is new and proved in Lean (CentralExtension.PresheafCentralExtension.exists_lift_iff). The jet tower is discussed in rem:jet-tower-splitting-bring. The lean.ref target qu_to_qou proves only Euler-characteristic stability and encodes none of items 2, 3 or 6. Evidence: docs/audits/2026-10-12-jet-tower-band-construction.md, docs/audits/2026-10-12-atiyah-jet-classes-bring.md.",
      see: "prf:qu-to-qou",
    },
  ],
});
