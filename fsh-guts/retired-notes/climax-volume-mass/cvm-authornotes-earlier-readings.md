# Retired authorNotes: earlier readings in climax-volume-mass

Earlier mathematical readings removed from the authorNotes of `prop:vertex-algebra-relations` and `prf:jones-mobius-diagonal` (owner ruling 2026-12-07: construction history leaves paper blocks). Verbatim note source below.

## vertex-algebra-relations.ts

```ts
    { kind: "note", date: "2026-12-07", body: "QUO-2 restated (owner card, group B statement fixes): conjugation-invariant elements are central, not scalar. The Lean hypothesis class `HeckeObservability` in `vertex-algebra-relations.lean` still states the old conclusion `f = c · 1`, which is false for n >= 2 (sigma_1 is central in H_2(q)); the formaliser should restate it as centrality, or as scalar action on each Wedderburn block. The inline proof moved to `prf:vertex-algebra-relations`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): — [`MarkovGramDegenerate.lean`](../lean/QOU/QBeta/MarkovGramDegenerate.lean)" },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "QUO-3a withdrawn (owner decision, PR #8005, bean qou-078y). It read $\\sum_{i=1}^{n-1} \\mathrm{tr}_M(\\sigma_i - \\sigma_i^{-1}) = 0$, glossed as $c_1(\\mathrm{Ad}(A)) = 0$, with Lean sibling `axiom first_chern_vanishes`. The Hecke relation gives $\\sigma_i^{-1} = \\sigma_i - (q - q^{-1})$, so the left side is $(n-1)(q - q^{-1})\\mathrm{tr}_M(1)$, nonzero for $q^2 \\neq 1$. The axiom is replaced by the proved `trace_sub_trace_inv` / `trace_ne_trace_inv`. The relation count goes from 26 to 25. The line defining $\\mathrm{wr}(a)$ as a trace sum is replaced by the abelianisation writhe. A $c_1$ functional on $\\mathrm{Ad}(A)$ is an open research item.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Re-scoped 2026-11-15 (owner decision, PR #7747, bean qou-lx8f): the previous text read: \"**Perpetual obstruction** (C-5a): When $\\chi(A) = -6$,\n\n$$\n  \\kappa_n  \\neq  0\n  \\qquad \\forall n \\geq 0.\n$$\n\nIn Hecke generators: at every brane level, there exist braid words $\\beta_{n+1} \\in H_{n+1}(q)$ that cannot be expressed as $L_{-1}(\\mathcal{B}_n)$ for any $\\mathcal{B}_n \\in H_n(R, q)$. The jet corrections and the base obstruction occupy complementary subgroups; cancellation is impossible.\"",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([vertex operator](#def:vertex-operator))" },
    {
      kind: "note",
      date: "2026-11-23",
      body:
        "C-5a Lean & cross-reference pointers relocated from prose: the torsion-free vanishing and jet-image vanishing (cf. JC-4 in `prop:vertex-algebra-jet-relations`) are proved in `QOU.KummerObstruction` and `QOU.JetObstruction` (`MathlibExt/KummerObstruction.lean`), and the trace-of-identity Kummer identification is `kummerObstruction_eq_trace_id_mod`.",
    },
```

## jones-mobius-diagonal-proof.ts

```ts
    { kind: "caveat", date: "2026-12-07", body: "Proof rewritten to state C(rho) = tr_M(rho(beta_K)) as a hypothesis and derive the rest by rearrangement, matching Lean `markov_eq_mobius_contact` (fields `contact_is_markov`, `renormalization`; sorry-free). The proof records that the hypothesis forces T_reg - E_cat to be isotopy invariant. The statement now names the identification as its contact hypothesis." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): whose $N \\to \\infty$ logarithmic\ngrowth rate is the hyperbolic volume\n([Kashaev volume–density](#rem:kashaev-volume-density))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Surreal reading.** Under the surreal lift\n([Möbius renormalization](#rem:mobius-surreal-renormalization)) the regularized\ntwo-point $I_1$ and the contact term $I_2$ are both infinite surreals of\n$\\mathrm{ord}_\\omega = +1$ with the *same* leading coefficient; the shared\n$\\omega^{+1}$ divergence **is** this contact / self-energy, and $E_{\\mathrm{cat}}\n= \\mathrm{std}(I_1 - I_2)$ is the appreciable remainder. The lemma\nidentifies that shared divergence with $J_K(q)$." },
```
