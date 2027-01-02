import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-geometric-langlands",
  title: "$q$-Geometric Langlands correspondence",
  uses: [
    "def:q-hecke-eigensheaf",
    "def:q-langlands-dual",
    "def:dq-module-bun-g",
    "prop:dq-module-support",
    "def:q-hecke-operator",
    "prop:normalised-linear-equivalence",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-03", body: "The Lean carrier `QGeometricLanglandsConjecture` does not encode this conjecture: `langlandsFunctor := fun es => es.eigenvalue` satisfies all three fields (`hecke_compatible` is the structure field `tensor_compatible`, `recovers_eigenvalue` is `rfl`, `oper_injective` returns its hypothesis), so the class was inhabited for every type. It was removed with its two projection theorems, and this block now carries no Lean reference. The statement also uses QCoh on the spectral side, which is false at q = 1 (Arinkin–Gaitsgory 2015); see the chapter introduction. Moved to the speculations paper, issue #11011." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([classical limit](#conj:q-gl-classical-limit))" },
  ],
  cites: ["frenkel2007", "aganagic2018", "arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1", "finkelberg-lysenko2010-twisted-satake", "gaitsgory-lysenko2018-metaplectic", "benzvi-nadler2016-betti", "bogdanova2026-quantum-betti"],
  tags: ["tier:keystone", "geometric-langlands", "q-deformation", "main-conjecture"],
});
