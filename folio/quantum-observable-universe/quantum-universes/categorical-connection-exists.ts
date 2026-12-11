import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-connection-exists",
  title: "Existence of categorical connections",
  lean: { ref: "qou:QOU.CategoricalConnection.exists_kaehler_universal",
    validation: "not_checked",
  },
  uses: ["def:categorical-connection"],
  proofs: ["prf:categorical-connection-exists"],
  tags: ["existence", "connection", "kaehler-differentials", "universal-derivation"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 1 and 4). The review found the old Lean witness vacuous: CategoricalConnection.exists sets Ω¹ := 𝟙 and leibniz_rhs := fh.mul ≫ ∇, so leibniz := rfl, and exists_kaehler only asserted that some derivation exists (the zero derivation would do). The statement is narrowed to the commutative (module) model, where it is proved with content: d = KaehlerDifferential.D satisfies Leibniz, is universal among derivations, and its image spans Ω¹. New lean.ref QOU.CategoricalConnection.exists_kaehler_universal; sorry-free, axioms propext, Classical.choice, Quot.sound. The braided, non-commutative statement became conj:categorical-connection-exists-braided (bean qou-wsqv). Downstream: prop:categorical-connection-unique uses this block for non-emptiness of the space of connections, which now holds as stated in the commutative model." },
    { kind: "note", date: "2026-12-11", body: "Reviewer follow-up: item 1 no longer calls d a categorical connection outright; it states the Leibniz rule (what exists_kaehler_universal proves) and calls ∇₀ = d the module-model form of a categorical connection, with A ⊗_A Ω¹(A) = Ω¹(A) in place of A ⊗ Ω¹(A). The docstring of the vacuous CategoricalConnection.exists in the sibling .lean now says its witness is the inverse right unitor with leibniz := rfl (not the de Rham differential) and that it is superseded by exists_kaehler_universal. lean.ref unchanged; axioms propext, Classical.choice, Quot.sound." },
  ],
});
