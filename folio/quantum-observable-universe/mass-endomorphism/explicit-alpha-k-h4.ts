import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:explicit-alpha-k-h4",
  title:
    "Explicit $\\alpha_3$ at $H_4(R, q)$ via Wedderburn-orthogonal class-function $r_3$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.explicit_alpha_k_h4",
    validation: "leanok",
  },
  uses: [
  ],
  proofs: ["prf:explicit-alpha-k-h4"],
  tags: [
    "alpha-k",
    "h4",
    "wedderburn-orthogonal",
    "class-function-basis",
    "hoefsmit",
    "structural-derivation",
    "depth-3-stratum",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `rem:y-lambda-sign-pattern` from uses: the dual-basis table is proved unconditionally (Lean `explicit_alpha_k_h4`); the sign-pattern remark is a downstream observation, not an input, and it carries `conj:alpha-k-derivation-procedure` into the cone (owner: propagation runs both ways)." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:wedderburn-bratteli-recursion` from uses: the dual-basis statement holds for every trace and is derived from five explicit representations; the 2026-11-27 note already records the edge as citational." },
    {
      kind: "status",
      date: "2026-11-27",
      body: "**Promoted to `proposition` (2026-11-27, PR #9670 and its follow-up).** The table was already proved to be a dual basis. The remaining gap was that the $H_4$ characters were sympy input data. They are now derived in Lean (`charTableH4_derived`) from five explicit representations with entries in $\\mathbb{Z}[q^2]$, each checked against the Hecke, braid and far-commutation relations. The `uses` edge to `conj:wedderburn-bratteli-recursion` is citational, and the proof does not depend on it.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` records the `rankOneMarkov` witness for the retired `QOU.BraidsAndKnots.explicit_alpha_k_h4` context wrapper.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "**Table derived; floats removed (W8b, 2026-11-20, gap 2 of `qou-w8cg`).** The Lean sibling carried one row of the table as float literals and range-checked them by `norm_num`; the `lean.ref` name `explicit_alpha_k_h4` did not exist. It now carries the whole table exactly (denominators cleared, generic commutative ring) and proves, sorry-free, that it is a dual basis: $\\chi_\\mu(r_\\lambda) = \\delta_{\\lambda\\mu}\\kappa_\\lambda$ with $\\kappa_\\lambda \\neq 0$ at generic $q$, and that any Frobenius-basis trace gives $\\mathrm{tr}(r_\\lambda) = y_\\lambda\\kappa_\\lambda$. The $H_4$ characters are input data, computed from Young's seminormal form in sympy. Consequence: $\\alpha_3(H_4) = \\mathrm{tr}(r_{(1^4)}) = y_{(1^4)}\\kappa_{(1^4)}$, which is $0$ under convention D (three-row shapes carry weight $0$). The recorded $+0.003463$ was the convention-C value.",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "**Demoted to `conjecture` (owner, 2026-11-20, bean `qou-6qbv`; W8, full cascade).** `terms-2-6-higher-operations` and `spectral-sequence-h3-explicit` (formerly `prop:`) state open research claims (the Term 2/6 Wedderburn/residue identifications; the explicit $d_1, d_2$ on $H_3$) whose Lean siblings carried them on context-class fields any instance could satisfy. Both were demoted, and by the conjectural-propagation rule (AGENTS.md §3b) so was every provable block whose `uses[]` cone reaches them. The owner chose the full cascade over dropping citational edges. Label prefix changed to `conj:`. Nothing in the mathematics or the Lean of this block changed.",
    },
  ],
});
