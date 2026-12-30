import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` names one theorem for the whole statement: `hoefsmit_seminormal_form` (`lean/BraidKnotOctonion/HoefsmitSeminormalForm.lean`). Part (i): in an explicit rescaling of the tableau basis the representations of `seminormal_irreducibles` act by Hoefsmit's formula, and they are irreducible, pairwise non-isomorphic and complete, for every $n$. Parts (ii) and (iii): the symmetric block satisfies the Hecke relation for every axial distance, and the matrices at $n = 3$ satisfy the braid relation. The ring is commutative, with $q$ and every $1 - q^m$, $m \\neq 0$, units and the blocks separated by unit differences of central power sums; for real $q > 1$, and over any field of characteristic $0$ with $q \\neq 0$ not a root of unity, the separation is `contentPowSum_separates`. `provedIn` is removed.",
    },
    {
      kind: "note",
      date: "2026-12-22",
      body: "Irreducibility and completeness in part (i) are now proved in Lean (bean qou-jyax, owner card 2026-12-22): `QOU.SchurWeyl.seminormal_irreducibles` (`BraidKnotOctonion/SeminormalIrreducibles.lean`). Over a commutative ring with $q$ and every $q^{2k} - 1$ ($k \\neq 0$) invertible and the blocks separated by a unit difference of central Murphy power sums, it proves three things. Each $\\rho_\\lambda$ maps onto $\\mathrm{End}(V_\\lambda)$. For $\\lambda \\neq \\lambda'$ no linear isomorphism conjugates $\\rho_\\lambda$ into $\\rho_{\\lambda'}$. And $x \\mapsto (\\rho_\\lambda(x))_\\lambda$ is an algebra isomorphism $H_{n+1}(q) \\cong \\prod_\\lambda \\mathrm{End}(V_\\lambda)$. Over a field of characteristic zero with $q$ not a root of unity the separation hypothesis is `contentPowSum_separates`. Axioms propext, Classical.choice, Quot.sound only.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "The representation half of (i) is now one theorem (bean qou-kaz0): `QOU.BraidKnot.SeminormalGeneral.hoefsmit_seminormal_form_rep` gives, for every shape and every $n$, an algebra map $H_n(q) \\to \\mathrm{End}_R(R^{\\mathrm{SYT}})$ on the presentation `QOU.SchurWeyl.Hecke`, acting on basis vectors by Hoefsmit's formula, over any commutative ring with $q$ and every $q^{2k} - 1$, $k \\neq 0$, invertible (`HeckeTemperleyLieb/SeminormalHeckeRep.lean`; axioms propext, Classical.choice, Quot.sound only).",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Part (i), the representation: the Hecke, braid and far-commutation relations for every shape $\\lambda$ are proved ring-first in `QOU.BraidKnot.SeminormalGeneral` (`gen_sq`, `gen_braid`, `gen_comm`; the operator on basis vectors is `gen_vec`), over any commutative ring whose scalars satisfy `SeminormalData`, with `hoefsmitData` showing Hoefsmit's $a_\\rho$, $c_\\rho = q^{-1} + a_\\rho$ meet them whenever $q$ and every $q^{2k} - 1$, $k \\neq 0$, are invertible (`ratData`: $q = 2$ over $\\mathbb{Q}$). The irreducibility and completeness half of (i) stays cited (`provedIn`, Ram 1997 Thm. 3.23; Hoefsmit §2.3), tracked by `qou-jyax`. Parts (ii) and (iii) are proved in the block's Lean sibling (`QOU.BraidKnot.HoefsmitH3`). An earlier matrix-valued proof of the relations over a field is `QOU.SchurWeyl.SeminormalRep.genMat_braid_of_isUnit`.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:hoefsmit-seminormal-form",
  title:
    "Hoefsmit's seminormal representations of $H_n(q)$",
  lean: { ref: "qou:QOU.SchurWeyl.HoefsmitForm.hoefsmit_seminormal_form",
    validation: "leanok",
  },
  uses: [
  ],
  cites: ["hoefsmit1974", "ram1997", "wenzl1988", "jimbo1986",
    "rutherford1948",
    "young1901",
  ],
  tags: [
    "hoefsmit",
    "seminormal",
    "r-matrix",
    "wedderburn-artin",
    "young-tableaux",
    "representation-theory",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/hoefsmit_seminormal_form_probe.py",
    witness: "computations/probes/hoefsmit-seminormal-form-probe.witness.json",
    status: "verified",
  },
});
