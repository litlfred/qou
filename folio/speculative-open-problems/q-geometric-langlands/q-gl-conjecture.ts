import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-geometric-langlands",
  lean: { ref: "qou:QOU.QGeometricLanglands.QGeometricLanglandsConjecture", validation: "not_checked" },
  title: "$q$-Geometric Langlands correspondence",
  uses: [
    "def:q-hecke-eigensheaf",
    "def:q-langlands-dual",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-03", body: "The Lean carrier `QGeometricLanglandsConjecture` does not encode this conjecture: `langlandsFunctor := fun es => es.eigenvalue` satisfies all three fields (`hecke_compatible` is the structure field `tensor_compatible`, `recovers_eigenvalue` is `rfl`, `oper_injective` returns its hypothesis), so the class is inhabited for every type. The statement also uses QCoh on the spectral side, which is false at q = 1 (Arinkin–Gaitsgory 2015); see the chapter introduction. Moved to the speculations paper, issue #11011." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([classical limit](#conj:q-gl-classical-limit))" },
  ],
  cites: ["frenkel2007", "aganagic2018", "arinkin-gaitsgory2015", "gaitsgory-raskin2024-glc1"],
  tags: ["tier:keystone", "geometric-langlands", "q-deformation", "main-conjecture"],
});
