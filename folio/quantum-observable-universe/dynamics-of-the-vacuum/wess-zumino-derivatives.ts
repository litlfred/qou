import { definition } from "../../schema/builders";

export default definition({
  label: "def:wess-zumino-derivatives",
  defines: ["wess-zumino-derivatives", "wess-zumino-dilatation"],
  title: "The Wess–Zumino derivatives on the quantum plane",
  tags: ["quantum-plane", "differential-calculus", "laplacian", "ring-first"],
  lean: { ref: "qou:QOU.QuantumGroup.QuantumPlaneWZ.du",
    validation: "not_checked",
  },
  uses: ["def:quantum-plane-covariant-action"],
  cites: ["wess-zumino1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Second-order consequence (Lean MathlibExt/NoncommMaximalProlongation.lean, prose unchanged): in the maximal prolongation of any first-order calculus satisfying the bimodule relations u du = q² du u, v du = q du v, v dv = q² dv v (those these derivatives encode with the convention df = du ∂_u f + dv ∂_v f), (1 + q²) du ∧ du = 0, (1 + q²) dv ∧ dv = 0 and dv ∧ du = −q du ∧ dv (forced_self, forced_swap). So du ∧ du = 0 is forced when 1 + q² is a unit; q² = −1 is not decided. Same file: maximal prolongation over any ring as one quotient of Ω ⊗_k Ω, two-sided Leibniz for d on one-forms, and left A-linearity of the curvature of any left connection (curvature_smul). The calculus itself is not constructed there; its relations are hypotheses. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-18", body: "Lean: `BraidKnotOctonion/QuantumPlaneWZCalculusEnd.lean` (`du`, `dv`, `du_u_mul`, `dv_u_mul`, `du_v_mul`, `dv_v_mul`, `dilat`), any commutative ring, no Matrix, no sorry. Owner card 2026-12-18 (\"PR plus vacuum-chapter blocks\", WZ follow-on)." },
    { kind: "status", date: "2026-12-25", body: "Lean, same file, last section: the first-order calculus as forms `du f + dv g` with the four bimodule relations (`lact_u_du`, …) and the Leibniz rule (`dd_mul`); at `q^2 = -1`, `du ∧ du` survives in the maximal prolongation, shown by an explicit balanced wedge into `A^3` that kills every relation `Σ da_i ⊗ db_i` with `Σ a_i db_i = 0` (`wedge_prolongation`) and sends `du ⊗ du` to `(1, 0, 0) ≠ 0` (`wedge_du_du`). Convention `df = du ∂_u f + dv ∂_v f`. Any commutative ring, no Matrix, no sorry, standard axioms. Not yet in the narrative; adding it needs the owner's card." },
  ],
});
