import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-connection",
  defines: ["categorical-connection"],
  title: "Categorical connection and curvature",
  lean: { ref: "qou:QOU.LeibnizConnection",
    validation: "not_checked",
  },
  uses: ["def:higher-forms"],
  examples: ["ex:categorical-connection-su2"],
  tags: ["connection", "curvature"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Curvature formalised (owner card 2026-12-25, option 'Both, Ω¹ any first-order calculus'; prose unchanged). QOU.LeibnizConnection.curvature is ∇ ≫ ∇₁, with ∇₁(s ⊗ ω) = ∇(s) ∧ ω + s ⊗ δω for a wedge w : Ω¹ ⊗ Ω¹ → Ω² and δ : Ω¹ → Ω² (lean/QOU/Core/LeibnizConnectionCurvature.lean). QOU.LeibnizConnection.curvature_linear: for a flat Leibniz connection d with braiding-antisymmetric wedge, the curvature of every module connection relative to d is A-linear (generic proof MathlibExt.ModuleConnection.curvature_linear, no unit or associativity law used). Ω¹(A) is any first-order calculus: QOU.CategoricalConnection.UniversalCalculus.FirstOrderCalculus, a quotient of ker μ (prop:categorical-connection-exists-braided). Axioms propext, Classical.choice, Quot.sound." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-connection-0.svg", blockIndex: 0, hash: "36d70138d58f" },
    { mime: "image/svg+xml", url: "rendered/categorical-connection-1.svg", blockIndex: 1, hash: "8f8ed636851b" },
  ],

});
