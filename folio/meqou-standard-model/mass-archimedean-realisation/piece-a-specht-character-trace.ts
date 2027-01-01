import { lemma } from "../../schema/builders";

/**
 * The central element C₂ = Σ_i L_i² (sum of squared Jucys–Murphy elements)
 * traced on a Specht module and on the regular representation.
 *
 * This is the representation-theoretic half of the Piece A arc: it produces
 * the content-square sum Σ_□ c(□)² as a SPECTRUM rather than a combinatorial
 * sum, which is what lets the Plancherel average of that quantity (Piece B)
 * be read off the identity coefficient of ℂ[S_n].
 */
export default lemma({
  label: "lem:piece-a-specht-character-trace",
  title:
    "Trace of the central element $C_2 = \\sum_i L_i^2$ on $S^\\mu$ and on the regular representation",
  lean: {
    ref: "qou:QOU.BraidKnot.PieceA.centralC2_trace_specht_and_regular",
    validation: "leanok",
  },
  uses: ["meqou-foundations:lem:jucys-murphy-c2-specht-regular-trace", "prop:jucys-murphy-central-elements-qou"],
  cites: ["macdonald1995", "jucys1974", "murphy1992", "sagan2001", "serre1977"],
  tags: [
    "piece-a",
    "jucys-murphy",
    "central-element",
    "specht-module",
    "regular-representation",
    "artin-wedderburn",
    "cell-content",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Proved here, where it was cited to Jucys 1974 before. `lean.ref` now points at `QOU.BraidKnot.PieceA.centralC2_trace_specht_and_regular` (`BraidKnotOctonion/PieceASpechtCharacter.lean`), over any field of characteristic $0$: $C_2$ is central in $k[S_n]$; its trace on the Specht module $S^\\mu$, the span of the polytabloids, is $\\dim S^\\mu \\cdot \\sum_{\\square \\in \\mu} c(\\square)^2$; its trace on $k[S_n]$ by left multiplication is the displayed sum over $\\mu \\vdash n$. Axioms: propext, Classical.choice, Quot.sound. The earlier reference (next note) proves the two sums over tableaux but does not mention the module $S^\\mu$ or the operator $C_2$ on it. Bean qou-qmji.",
    },
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-9k9a`, `qou-pcit`): `QOU.EightfoldWay.jucys_specht_and_regular_centralC2_trace` (paired with `QOU.EightfoldWay.young_seminormal_jm_step_commRing`) formalises Jucys's Specht and regular-representation $C_2 = \\sum_i L_i^2$ trace identities at Stage T2 over any `[CommRing R]` (`0` `[Field]`, `0` `[CharZero]`): (i) division-free Young seminormal $2 \\times 2$ and $1 \\times 1$ inductive Jucys–Murphy step $L_{k+1} = s_k L_k s_k + s_k$ swapping axial contents $(a, b)$ and shifting $1 \\times 1$ row/column blocks by $a \\pm 1$; (ii) per-tableau content-square constancy $\\sum_{i=1}^n c(T(i))^2 = \\sum_{\\square \\in \\mu} c(\\square)^2$ across every standard bijection `Fin n ≃ μ.cells`; (iii) Specht trace $\\mathrm{Tr}_{S^\\mu}(C_2) = \\dim(S^\\mu) \\cdot \\sum_{\\square \\in \\mu} c(\\square)^2$ and Artin–Wedderburn block trace $\\sum_{\\mu \\vdash n} (\\sum_{\\square \\in \\mu} c(\\square)^2) \\dim(S^\\mu)^2$; and (iv) explicit left-regular permutation trace on $R[S_n]$ (`Equiv.Perm (Fin n)`) evaluating to $n! \\binom{n}{2}$. Axioms: propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The Jucys–Murphy content spectrum on Specht modules $S^\\mu$ and the Artin–Wedderburn regular-representation trace decomposition are cited (`provedIn`) to Jucys (1974) and Sagan Ch. 1–2; `PieceASpechtCharacter.lean` formalises the linear-algebraic trace aggregation from those representation-theoretic inputs.",
    },
    {
      kind: "note",
      date: "2026-08-24",
      body:
        "**\u00a77c base-ring adjudication: the field is essential.** " +
        "`wall-base-ring-minimal` flags `[Field k] [CharZero k]` in " +
        "`PieceASpechtCharacter.lean` as possibly restatable over " +
        "\u2124[q,q\u207b\u00b9]. It is not: the statement is about " +
        "`LinearMap.trace` and `Module.finrank` of a submodule, both of " +
        "which need a field to have the meaning used here, and `CharZero` " +
        "is what keeps `dim S^\u03bc` from collapsing in the regular-" +
        "representation decomposition. The advisory is adjudicated, not " +
        "outstanding.",
    },
    {
      kind: "caveat",
      date: "2026-08-24",
      body:
        "**This route supplies the content side, not the whole of Piece A.** " +
        "Both traces here are sorry-free in " +
        "`lean/QOU/BraidKnot/PieceASpechtCharacter.lean`. The file's third " +
        "declaration, `pieceA_hook_sq_eq_content_sq_add_n_sq`, states Piece A " +
        "itself — but its Lean proof **delegates** to the combinatorial " +
        "theorem `IdentityI.sumSqHooks_eq_sumSqContents_add_sq`. So the " +
        "hook side is not obtained representation-theoretically anywhere in " +
        "the corpus; closing that gap would need the class-function " +
        "evaluation on transposition cycle type, which is not written.",
    },
  ],
});
