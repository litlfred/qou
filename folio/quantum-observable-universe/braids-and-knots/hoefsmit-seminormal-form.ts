import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Part (i), the general-$\\lambda$ seminormal representation and its irreducibility, is cited (`provedIn`) to Ram 1997 §3, Thms. 3.22–3.23 (verified 2026-12-14 against arXiv:math/9511223v1) and to Hoefsmit's thesis §2.3, Thm. (2.3.1) (verified 2026-12-14 against the UBC thesis text; Thm. (2.2.14) there is the type-$B_n$ result). Parts (ii) and (iii) are proved in the Lean sibling, namespace `QOU.BraidKnot.HoefsmitH3` and `QOU.Mass.HoefsmitAlgebraic.hoefsmitBlock_quadratic_and_intertwine`: `entries_hoefsmit`, `hoefsmit_block_trace`, `trace_block`, `hecke_sigma1`, `hecke_sigma2`, `braid`, `hecke_one_dim`, with `real_instance` showing the hypotheses are met over $\\mathbb{R}$. A Lean formalisation of the general-$\\lambda$ representation needs standard-tableau and content infrastructure not in Mathlib.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:hoefsmit-seminormal-form",
  title:
    "Hoefsmit's seminormal representations of $H_n(q)$, checked on $H_3(q)$",
  lean: { ref: "qou:QOU.BraidKnot.HoefsmitH3.braid",
    validation: "not_checked",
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
      "§3 (Type A_{n-1}, the symmetric group S_n; Iwahori–Hecke algebras), Thm. 3.22 (Hoefsmit's seminormal action T_i v_L = (T_i)_{LL} v_L + (q^{-1} + (T_i)_{LL}) v_{s_i L}, with (T_i)_{LL} from (3.21)) and Thm. 3.23 (the V^λ, |λ| = n, are a complete set of non-isomorphic irreducibles); arXiv:math/9511223v1 numbering. Original source: hoefsmit1974, §2.3, Thm. (2.3.1). Cited for part (i) only; parts (ii) and (iii) are proved in the Lean sibling.",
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
