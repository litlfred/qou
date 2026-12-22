import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:qu-to-qou",
  lean: { ref: "qou:QOU.LiftingDescent.QuToQou.qu_to_qou", validation: "not_checked" },
  title: "Quantum universe with observability and categorical lifting is a QOU",
  tags: ["main-theorem", "qou", "yekutieli", "descent"],
  examples: ["ex:qu-to-qou-su2"],
  uses: ["def:quantum-universe-model", "prop:yekutieli-lifting",
    "lem:unit-tangent-euler-number",
    "lem:riemann-hurwitz",
  ],
  tracking: ["qou-tx5g"],
  proofs: ["prf:qu-to-qou"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Item 3 now names its hypothesis: S is closed, connected and oriented, and the n-th root criterion is n ∣ e for the Euler number e of ξ. The previous text used χ(S) for every ξ, which is false when ξ is not the unit tangent bundle: the Hopf bundle over the sphere has e = ±1 and no square root, although 2 ∣ χ = 2. Lean (bean qou-tx5g): lean.ref now points at QuToQou.qu_to_qou, which bundles items 1, 2, 3 and 5; item 4 is cited. Item 2: over a paracompact Hausdorff space, every class in Ȟ²(X; ℤ) is the Chern class of exactly one class of continuous circle bundles. Items 2 and 3 on a closed connected oriented triangulated surface: the tangent circle bundle has degree V − E + F; Ȟ²(S; μₙ) is in bijection with ℤ/n so that ℤ → μₙ is reduction mod n; for a continuous circle bundle given by a cocycle with chosen real logarithms on the overlaps, the obstruction to an n-th root is e mod n, and a root exists on some refinement of the cover iff n ∣ e. Item 5 is the class in the colimit Ȟ² over a directed system of covers. Scope of the Lean: continuous functions, not smooth ones; the degree is the one built from the triangulation (its isomorphism Ȟ²(S; ℤ) ≅ ℤ), taken here as evaluation on [S]; that a smooth surface has a triangulation, that the tangent cocycle of the triangulation is the smooth unit tangent bundle, and that V − E + F is its Euler characteristic, are standard facts not in Lean." },
    { kind: "caveat", date: "2026-12-11", body: "Split per owner card 2026-12-11 (\"Split: prove, cite, remark\"; verbatim: \"Keep item 6 (proved), prove item 1 and item 3's arithmetic in Lean, cite items 2 and 4 (Euler class, Riemann–Hurwitz), move vague item 5 to a remark.\"). lean.ref is now QOU.LiftingDescent.QuToQou.qu_to_qou_items, which proves item 1 (descent_terminates: a strictly dropping ℕ-valued dimension reaches 0 at a first step m ≤ d₀), the arithmetic of item 3 (kummer_arithmetic: χ ∈ nℤ ⇔ χ = 0 in ℤ/n ⇔ n ∣ χ, and finitely many such n when χ ≠ 0) and item 5, formerly item 6 (CentralExtension.PresheafCentralExtension.exists_lift_iff). Item 2's identity ⟨e(ξ),[S]⟩ = χ(S) is cited to lem:unit-tangent-euler-number (Milnor–Stasheff Cor. 11.12; Lean bean qou-n0wz) and item 4 to lem:riemann-hurwitz (Forster Thm. 17.14; Lean bean qou-vfmg), now stated for a holomorphic map of compact Riemann surfaces so that the citation applies. The former item 5 (terminal fibre data) is rem:qu-to-qou-terminal-fibre; items are renumbered, the lifting criterion is item 5. Not in Lean: the sheaf-cohomology identifications of items 2 and 3 (κ₀ = c₁(ξ) as the connecting map of the exponential sequence, H²(S, μₙ) ≅ ℤ/n from the Kummer sequence), proved in the narrative only; formalisation tracked by bean qou-tx5g. The former lean.ref QOU.Torsion.qu_to_qou (Euler-characteristic stability) stays in the library and is no longer the target." },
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
