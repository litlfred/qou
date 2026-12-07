import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-beta-q-eq-one-shadow-gate",
  title:
    "$\\mathfrak{Q}_\\beta$ precision-ladder $\\S 4(c)$ formalize-first gate — any candidate Habiro element $F(q)$ must reproduce the canonical integer shadows at $q = 1$: $c_2 \\to -1$ (the structural N=2 anchor) and $c_3 \\to J_{\\text{Hopf}}(1) = -2$ (registry anchor); a candidate failing either is structurally REFUTED",
  lean: {
    ref: "qou:QOU.QBeta.QOneShadowGate.qbeta_q_eq_one_shadow_anchors",
    validation: "not_checked",
  },
  uses: [
    "prop:q-beta-bar-even-kernel-invariant",
    "prop:q-beta-c-2-eq-neg-one-structural",
    "conj:q-beta-c-k-recursion-from-habiro-q-difference",
  ],
  cites: ["jones1987", "wenzl1988", "habiro2004"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/qbeta/qbeta_q_eq_one_shadow_gate_probe.py",
    witness:
      "computations/qbeta/qbeta-q-eq-one-shadow-gate-probe.witness.json",
    status: "verified",
  },
  tags: [
    "q-beta",
    "precision-ladder",
    "structural",
    "formalize-first",
    "classical-limit-shadow",
    "kernel-invariant",
    "no-fit",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean matches the statement: qbeta_q_eq_one_shadow_anchors takes (H2) (the $N=2$ factor $1 + c_2 u^2 = 1 - b^2\\hbar_q^4$ near $q=1$) and (H3) ($c_3 \\to J_{\\mathrm{Hopf}}(1)$) as hypotheses, with the ladder variable $u = b\\hbar_q^2$ nonzero near $q = 1$, and proves $c_2 \\to -1$ and $c_3 \\to -2$; $J_{\\mathrm{Hopf}}(1) = -2$ is computed from $V_{\\mathrm{Hopf}} = -t^{1/2} - t^{5/2}$, and qbeta_shadow_refutes_c2 gives the refutation of a candidate with $\\lim c_2 \\neq -1$." },
    {
      kind: "status",
      body:
        "**Theorem (this proposition).** Sorry-free Lean proof " +
        "(`q-beta-q-eq-one-shadow-gate.lean`) — the limits $c_2 \\to -1$, " +
        "$c_3 \\to -2$ are derived from the hypotheses (H2), (H3), plus a " +
        "refutation lemma. **Compute (sympy + " +
        "mpmath):** verified in `qbeta_q_eq_one_shadow_gate_probe.py` " +
        "(witness `qbeta-q-eq-one-shadow-gate-probe.witness.json`) — verifies " +
        "$c_2 \\to -1$, $c_3 \\to -2$ and the gate on passing / failing " +
        "rational candidates.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** The gate is " +
        "stated over `ℝ`. The specialisation is intrinsic to what the gate " +
        "*is*: it evaluates a candidate Habiro element $F(q)$ at the " +
        "classical limit $q = 1$ and compares the resulting shadows against " +
        "the integer anchors $c_2 \\to -1$, $c_3 \\to -2$. That evaluation is " +
        "an archimedean specialisation of a fibre-level object — per the " +
        "AGENTS.md Im(q) framing, the $c_k$ live in the fibre (formal, " +
        "possibly complex $q$) while the gate reads them at a real anchor. " +
        "The generic-`R` markers in the file belong to the candidate's " +
        "coefficient ring, not to the gate.",
    },
  ],
});
