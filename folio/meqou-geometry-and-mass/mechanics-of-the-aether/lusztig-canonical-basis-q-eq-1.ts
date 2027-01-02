import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lusztig-canonical-basis-q-eq-1",
  renamedFrom: ["meqou-standard-model:conj:lusztig-canonical-basis-q-eq-1"],
  title: "The Kazhdan–Lusztig basis of the Hecke algebra and its value at $q = 1$",
  proofs: ["prf:lusztig-canonical-basis-q-eq-1"],
  lean: {
    ref: "qou:QOU.SchurWeyl.KazhdanLusztigSn.kazhdanLusztig_basis",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-standard-basis", "meqou-foundations:def:bar-involution"],
  cites: ["kazhdan-lusztig1979", "lusztig1990"],
  tags: [
    "lusztig-canonical-basis",
    "duality-d24",
    "kazhdan-lusztig",
    "classical-limit",
    "hecke-algebra",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Was `conj:lusztig-canonical-basis-q-eq-1`, stated over a class `LusztigCanonicalBasisQEq1` whose data (crystal, normal forms, multiplicities) were free, so its fields were false for some data (bean qou-ptah). Now the Kazhdan–Lusztig theorem for $S_n$, proved in Lean over every commutative ring (`BraidKnotOctonion/KazhdanLusztigBasisSn.lean`, `MathlibExt/TriangularBarBasis.lean`; Lean writes $H_{n+1}$ for $n \\ge 0$). The claim that every canonical-basis element has statistic $\\pm 1$ at $q = 1$ is dropped: it is false for the sign character, which kills $1 + s$. Text only, not in Lean: the relation $p_{y,w} = q^{\\ell(y)-\\ell(w)} P_{y,w}(q^2)$ to the polynomials of Kazhdan and Lusztig, the sentence that bar-invariance determines $C_w$ from its value at $q = \\infty$, and the example for $n = 2$ with the sign character. Positivity of the coefficients is a theorem in the literature and is not claimed here. The relation to the crystal at $q \\to 0$ stays in `conj:kazhdan-lusztig-classical-limit`.",
    },
  ],
});
