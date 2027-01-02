import { remark } from "../../schema/builders";

export default remark({
  label: "rem:binding-manybody-eq-jet-filtration",
  renamedFrom: ["conj:binding-manybody-eq-jet-filtration"],
  title: "The many-body binding series as a jet-order filtration (a reading)",
  lean: {
    ref: "qou:QOU.Mass.BindingManyBodyJetFiltration",
    validation: "validated",
  },
  uses: [
    "prop:binding-series-one-body-order",
    "meqou-geometry-and-mass:prop:sw-period-residue-sum",
    "meqou-geometry-and-mass:prop:mi-sw-abelianisation",
    "rem:magic-A-binding-formula",
  ],
  tags: [
    "reading",
    "binding",
    "many-body",
    "jet-order-filtration",
    "seiberg-witten",
    "q-difference",
    "step-9b",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 10:12Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-readings-2027-01-02): conjecture to remark, marked as a reading. The body-order weights leave one free parameter, so the equality holds for suitable weights and tests nothing. The Lean on the residue-sum form of each term stays cited." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): That finiteness is unattainable in the scalar form. The $q$-Borel-normalized\ncarrier is the rank-$2$ module $\\mathcal{K}$ of\n[The q-difference kernel R is the jet-prolongation symbol, carried by the binding q-lift module](#conj:qdifference-kernel-prolongation-symbol),\nwhich is **irreducible** — its Newton slope $\\tfrac12$ is not an integer, while\nevery rank-1 $q$-difference module has integer slope — so no scalar\n$R(q,x)\\in K(x)$ acts on it at all, at any depth. The kernel that closes this\nconjecture must be a $2\\times2$ **matrix**, and a rank-$2$ recursion needs two\nbase cases, so the $n=3$ term is required as an independent input rather than\nproduced by the recursion. This is consistent with, and independent of, the\none-free-parameter count recorded above." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): [`binding_n3_forcing_probe.py`](../../../computations/binding_n3_forcing_probe.py);\n\ngeometry-dependent: at the canonical *derived* $r_0 = \\hbar c/m_\\pi$ of\n`coulomb_energy.py` the correction\n\n$(q-1)^2\\Phi_3$ deviation, formalized in\n[`QOU.Mass.BindingEigenfunctionTwoTier`](../../quantum-observable-universe/lean/QOU/Mass/BindingEigenfunctionTwoTier.lean))\n\n$B_2 \\neq 0$ the map $\\{r_k\\} \\leftrightarrow \\{B_n\\}$ is a **bijection**\n([`QOU.Mass.BindingScalarKernelParityExclusion.kernel_coeff_existsUnique`](../../quantum-observable-universe/lean/QOU/Mass/BindingScalarKernelParityExclusion.lean))." },
  ],
});
