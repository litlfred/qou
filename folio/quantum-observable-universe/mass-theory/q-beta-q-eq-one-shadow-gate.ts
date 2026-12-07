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
    "prop:q-beta-c-k-recursion-from-habiro-q-difference",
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
    { kind: "note", date: "2026-12-07", body: "Statement restated (owner-approved) to name its hypotheses (H2) the $N=2$ factor $1 - b^2\\hbar_q^4$ and (H3) the $N=3$ classical limit $J_{\\mathrm{Hopf}}(1)$. In Lean these correspond to the two field hypotheses of QOneShadowGateClass (the anchors themselves), not to (H2) and (H3) as stated." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qbeta_q_eq_one_shadow_anchors returns the two shadow values $c_2(1) = -1$, $c_3(1) = -2$, which are fields of its class, and companion lemmas show the class is uninhabited when a shadow fails; that every Habiro element generating the ladder satisfies the shadows is not formalised." },
    {
      kind: "status",
      body:
        "**Theorem (this proposition).** Sorry-free Lean proof " +
        "(`q-beta-q-eq-one-shadow-gate.lean`) — §3b-cond conditional class " +
        "`QOneShadowGateClass` with two field hypotheses (the $c_2$ and $c_3$ " +
        "classical-limit anchors) plus a rejection lemma. **Compute (sympy + " +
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
