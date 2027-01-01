import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tl-relations-from-self-dual-strand",
  title: "A self-dual strand satisfies the Temperley–Lieb relations",
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.TLStrand.tl_relations" },
  uses: ["def:snake-identity", "ex:universal-temperley-lieb-vacuum-ring"],
  cites: ["kauffman-lins1994", "turaev1994"],
  tags: ["temperley-lieb", "self-dual", "snake-identity", "universality"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "lean.ref now names tl_relations, which states the three relations together (bean qou-sdpr)." },
    { kind: "status", date: "2026-12-18", body: "Lean (sibling `.lean`, no sorry, axioms propext, Quot.sound): in any monoidal category, for ev : V ⊗ V ⟶ 𝟙 and coev : 𝟙 ⟶ V ⊗ V with both snake identities, e = ev ≫ coev satisfies e_sq (e ≫ e = ev ≫ δ ≫ coev) and the Jones relations e₁_e₂_e₁, e₂_e₁_e₂ on (V ⊗ V) ⊗ V, associators included. This is the direction TL(δ) → End(V^{⊗n}) of Temperley–Lieb universality on generators; the converse (a braided functor out of TL(δ) is determined by its strand) is not formalised. Vol I plan, new-math item 2." },
  ],
});
