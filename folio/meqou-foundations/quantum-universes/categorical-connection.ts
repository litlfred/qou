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
    { kind: "status", date: "2026-12-25", body: "Curvature formalised (owner card 2026-12-25, option 'Both, Ω¹ any first-order calculus'; prose unchanged). QOU.LeibnizConnection.curvature is ∇ ≫ ∇₁, with ∇₁(s ⊗ ω) = ∇(s) ∧ ω + s ⊗ δω for a wedge w : Ω¹ ⊗ Ω¹ → Ω² and δ : Ω¹ → Ω² (lean/QOU/Core/LeibnizConnectionCurvature.lean). QOU.LeibnizConnection.curvature_linear: for a flat Leibniz connection d with braiding-antisymmetric wedge, the curvature of every module connection relative to d is A-linear (generic proof MathlibExt.ModuleConnection.curvature_linear, no unit or associativity law used). Scope: the curvature uses free A-valued forms A ⊗ Ω¹ with the right action fixed by the braiding, and Ω², w, δ are free parameters; antisymmetry β ≫ w = −w is a real restriction when the braiding is not symmetric. Separately, Ω¹(A) as any first-order calculus is formalised as QOU.CategoricalConnection.UniversalCalculus.FirstOrderCalculus, an epimorphic image of ker μ (prop:categorical-connection-exists-braided); partial bridge, free calculi only: A ⊗ Ω¹ is a bimodule (freeBimod, right action through the braiding), the braided Leibniz rule equals the bimodule one (isDerivation_free_iff), and a Leibniz connection whose forms a·∇b span A ⊗ Ω¹ is a first-order calculus (QOU.LeibnizConnection.toFirstOrderCalculus). Free forms capture only calculi whose constant forms braided-commute with A (classical de Rham on parallelizable spaces; not ker μ, not bicovariant calculi in Vect). Curvature is not defined for a general first-order calculus, and Ω² is still not tied to ∧²_A Ω¹(A). Axioms propext, Classical.choice, Quot.sound." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-connection-0.svg", blockIndex: 0, hash: "36d70138d58f" },
    { mime: "image/svg+xml", url: "rendered/categorical-connection-1.svg", blockIndex: 1, hash: "8f8ed636851b" },
  ],

});
