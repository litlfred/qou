import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-exists-braided",
  renamedFrom: ["conj:categorical-connection-exists-braided"],
  title: "Existence and universality of the universal first-order calculus",
  lean: { ref: "qou:QOU.CategoricalConnection.UniversalCalculus.universal_calculus_every_item",
    validation: "not_checked",
  },
  uses: ["def:categorical-connection", "prop:categorical-connection-exists"],
  proofs: ["prf:categorical-connection-exists-braided"],
  cites: ["beggs-majid2020"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.CategoricalConnection.UniversalCalculus.universal_calculus_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-25", body: "Added first-order calculi (owner card 2026-12-25, option 'Both, Ω¹ any first-order calculus'; prose unchanged): FirstOrderCalculus (bimodule M, derivation δ, span map a ⊗ b ↦ a·δb epi), FirstOrderCalculus.quotient_of_universal (exactly one bimodule morphism ker μ → M carries d to δ, and it is epi; a quotient map when C is abelian), universalFirstOrder. A categorical form of the Ω¹(A) of def:higher-forms; partially connected (free calculi only) to the curvature of def:categorical-connection by the free-forms bridge (freeBimod, isDerivation_free_iff, FirstOrderCalculus.ofFree, QOU.LeibnizConnection.toFirstOrderCalculus): free forms A ⊗ Ω¹ spanned by a·∇b are a first-order calculus. Free forms need constant forms that braided-commute with A, so ker μ itself is not free. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:categorical-connection-exists (owner standing rule 2026-12-11, rule 1). The old statement claimed every quantum universe admits a categorical connection; its Lean witness (CategoricalConnection.exists: Ω¹ := 𝟙, leibniz := rfl) was vacuous because the QOU.CategoricalConnection structure takes the right side of the Leibniz rule as a free field, and a quantum universe imposes no additive structure in which the Leibniz sum can be written. The proposition keeps the commutative case, proved in Lean. This conjecture carries the braided, non-commutative case, with the additive hypotheses the Leibniz rule needs. Bean qou-wsqv: state the Leibniz triangle in Lean for an algebra object of an abelian monoidal category and construct the universal calculus." },
    { kind: "status", date: "2026-12-11", body: "Fill-lean (bean qou-wsqv): proved and upgraded from conj: to prop: (label kept, prefix changed). Lean QOU.CategoricalConnection.UniversalCalculus.universal_calculus (categorical-connection-exists-braided.lean), Mathlib MonObj / Bimod / kernels only, axioms propext, Classical.choice, Quot.sound. The statement is proved in more generality than the conjecture asked: C preadditive monoidal with ⊗ additive in each variable (MonoidalPreadditive) and ker μ existing; no braiding, no abelian structure and no exactness of ⊗ is used, so the abelian hypotheses are stated as a sufficient case. The Leibniz triangle is stated in its bimodule form μ ≫ δ = (A ◁ δ) ≫ act_L + (δ ▷ A) ≫ act_R (IsDerivation). The label keeps the word braided for link stability; the title no longer does." },
  ],
  tags: ["existence", "connection", "universal-calculus", "monoidal-category"],
});
