import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observable-mtc-modular",
  title: "The truncated category at $q = e^{i\\pi/N}$ is modular with $N - 1$ simple objects",
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLGluedBraided.observable_mtc_modular",
    validation: "leanok",
  },
  proofs: ["prf:observable-mtc-modular"],
  uses: ["def:observable-mtc"],
  cites: ["turaev1994", "kauffman-lins1994"],
  tags: ["modular-tensor-category", "root-of-unity", "temperley-lieb", "jones-wenzl", "s-matrix"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, including the second twist, in lean/HeckeTemperleyLieb/TLModularStatements.lean (general lemma: lean/MathlibExt/RibbonScaledTwist.lean); no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean (bean hkmt), with $k = N - 2$ and $q = -A^2$: `isModularFamily` is the statement over a commutative ring under the unit conditions, `isModularFamily_of_cyclotomic` the case, over every commutative ring, of a root $-A^2$ of the cyclotomic polynomial of order $2N$ with $2N$ a unit, `isModularFamily_of_isPrimitiveRoot` its form in a domain, for a primitive $2N$-th root of unity, and `exists_isModularCategory` an example over the cyclotomic field of order $8N$ for every $N \\ge 3$. `MathlibExt.IsModularFamily` is the definition of Turaev 1994, II.1.4. Item 1: its field `simple` and `IsModularFamily.hom_eq_zero`. Item 2: `nonempty_dual`, `dimR_obj`. Item 3: `id_mem_factoring_all`. Item 4: `sR_obj`, `sum_S`. Item 5: `braiding_sq_ne`. Lean writes the matrix as $(-1)^{ij}[(i+1)(j+1)]$ in the quantum integers of $A^2 = -q$, which is $(-1)^{i+j}[(i+1)(j+1)]_q$. The hypothesis of a Markov trace is met over a field by the quantum trace of the spin chain (`spinMarkovTower`) and over every commutative ring by Jones's trace of cell characters (`aetherMarkovTower`).",
    },
  ],
});
