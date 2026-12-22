import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-22",
      body: "Irreducibility and completeness in part (i) are now proved in Lean (bean qou-jyax, owner card 2026-12-22): `QOU.SchurWeyl.seminormal_irreducibles` (`BraidKnotOctonion/SeminormalIrreducibles.lean`). Over a commutative ring with $q$ and every $q^{2k} - 1$ ($k \\neq 0$) invertible and the blocks separated by a unit difference of central Murphy power sums, it proves three things. Each $\\rho_\\lambda$ maps onto $\\mathrm{End}(V_\\lambda)$. For $\\lambda \\neq \\lambda'$ no linear isomorphism conjugates $\\rho_\\lambda$ into $\\rho_{\\lambda'}$. And $x \\mapsto (\\rho_\\lambda(x))_\\lambda$ is an algebra isomorphism $H_{n+1}(q) \\cong \\prod_\\lambda \\mathrm{End}(V_\\lambda)$. Over a field of characteristic zero with $q$ not a root of unity the separation hypothesis is `contentPowSum_separates`. Axioms propext, Classical.choice, Quot.sound only. Ram Thm 3.23 stays the citation of record.",
    },
    {
      kind: "note",
      date: "2026-12-15",
      body: "The representation half of (i) is now one theorem (bean qou-kaz0): `QOU.BraidKnot.SeminormalGeneral.hoefsmit_seminormal_form_rep` gives, for every shape and every $n$, an algebra map $H_n(q) \\to \\mathrm{End}_R(R^{\\mathrm{SYT}})$ on the presentation `QOU.SchurWeyl.Hecke`, acting on basis vectors by Hoefsmit's formula, over any commutative ring with $q$ and every $q^{2k} - 1$, $k \\neq 0$, invertible (`HeckeTemperleyLieb/SeminormalHeckeRep.lean`; axioms propext, Classical.choice, Quot.sound only). Irreducibility and completeness stay cited (qou-jyax).",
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
  lean: { ref: "qou:QOU.BraidKnot.SeminormalGeneral.hoefsmit_seminormal_form_rep",
    validation: "leanok",
  },
  uses: [
  ],
  cites: ["hoefsmit1974", "ram1997", "wenzl1988", "jimbo1986",
    "rutherford1948",
    "young1901",
  ],
  provedIn: {
    cite: "ram1997",
    locator:
      "§3 (Type A_{n-1}, the symmetric group S_n; Iwahori–Hecke algebras), Thm. 3.22 (Hoefsmit's seminormal action T_i v_L = (T_i)_{LL} v_L + (q^{-1} + (T_i)_{LL}) v_{s_i L}, with (T_i)_{LL} from (3.21)) and Thm. 3.23 (the V^λ, |λ| = n, are a complete set of non-isomorphic irreducibles); arXiv:math/9511223v1 numbering. Original source: hoefsmit1974, §2.3, Thm. (2.3.1). Cited only for the irreducibility and completeness of the V^λ in part (i); the relations of part (i), and parts (ii) and (iii), are proved in Lean.",
  },
  tracking: ["qou-jyax"],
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
