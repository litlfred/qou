import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gravity-spectral-prefactor",
  renamedFrom: ["conj:gravity-spectral-prefactor"],
  proofs: ["prf:gravity-spectral-prefactor"],
  title: "The prefactor of the deep tail is not the Borromean energy scale",
  lean: {
    ref: "qou:QOU.MassTheory.TailPrefactor.tail_prefactor_ne",
    validation: "leanok",
  },
  uses: ["def:binding-scale-catalan", "meqou-foundations:prop:orthogonal-idempotent-stratified-functional", "prop:molien-weight-probability", "def:deep-block-trace-mass", "prop:plancherel-term-7-rescaling", "thm:borromean-complement"],
  tags: [
    "catalan-constant",
    "borromean-volume",
    "universal-residue",
    "plancherel",
    "macroscopic-stratum",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Decides the former conjecture, that the prefactor of the deep tail is m_e * 8G, in the negative for both readings of the tail that the paper has (bean qou-skf0, qou-yy58). The energy scale m_e * 8G keeps its definition (def:binding-scale-catalan) as a choice of unit, and no computed value changes. Lean: item 1 for n = 4, item 2 and item 3, with the bounds on G as hypotheses; n >= 5 is `plancherel_term_7_rescaling`." },
    { kind: "status", date: "2026-12-27", body: "`conj:binding-scale-catalan` is now the definition `def:binding-scale-catalan`, so the hypothesis of this block is stated here: the tail prefactor is that scale. Still a conjecture (bean qou-yy58)." },
    { kind: "caveat", date: "2026-12-26", body: "The prefactor alpha is defined by the tail identity m^{>=4} = alpha * sum_{k>=4} Phi_k. With m^{>=4} the log of the deep-block trace (def:deep-block-trace-mass), rescaling forces the prefactor to be 1/W_{>=4} and no constant exists for n >= 5 (prop:plancherel-term-7-rescaling), so the statement presupposes another reading of the tail; the corpus states none. The stated value alpha = m_e * 8G is unchanged. Tracked by qou-yy58 and qou-j4cz." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-yy58: what proves, refutes or supersedes this conjecture.",
    },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:binding-scale-catalan` (owner: propagation runs both ways). Flip back when `conj:binding-scale-catalan` is proved." },
    {
      kind: "refined-framing",
      date: "2026-11-21",
      body:
        "Made conditional. The statement asserted the prefactor $\\alpha = m_e \\cdot 8G$ " +
        "outright while that formula is the content of " +
        "`conj:binding-scale-catalan`, which was not in `uses[]` (a conjectural-" +
        "propagation gap found in the sidecar review). The conjecture is now in " +
        "`uses[]` and the identification $G_q = G$ is stated as following from it. " +
        "The Lean already carries the hypothesis explicitly: " +
        "`tailSpectralRatio_eq_of_borromean` takes `h : α = m_e · 8 · c` as an " +
        "argument, and `gravity_spectral_prefactor` is unconditional. No class " +
        "axiomatisation of the conjecture was added.",
    },
    {
      kind: "deprecated",
      date: "2026-09-14",
      body:
        "**The Newton reading is withdrawn.** This block previously stated " +
        "$G$ to be Newton's gravitational constant in Planck units " +
        "($G_{\\mathrm{Planck}} = 1$), asserting the same formula " +
        "$\\alpha = m_e \\cdot 8G$ that " +
        "[`conj:binding-scale-catalan`](../mass-theory/binding-scale-catalan.md) " +
        "states with $G$ = Catalan's constant. The two readings give " +
        "$3.744459659941610$ MeV and $4.087991605520000$ MeV; the corpus's own " +
        "quoted value is $3.7445$ MeV, so the Catalan reading is the one " +
        "every consuming block uses, and the Newton reading was a glyph " +
        "collision rather than a second result. Newton's constant does not " +
        "appear anywhere in this repository: there is no witness, no producer, " +
        "and no CODATA comparison.",
      see: "def:binding-scale-catalan",
    },
    {
      kind: "note",
      date: "2026-09-14",
      body:
        "The three critical `da-*` verdicts standing against this block since " +
        "2026-07-07 (`da-hidden-dof`, `da-empirical-fragility`, " +
        "`da-physical-implausibility`) read \"the factor of 8 appears " +
        "fitted\". Under the Catalan reading the 8 is **derived**: " +
        "$\\mathrm{Vol}(\\mathcal{B}_3)$ decomposes into two regular ideal " +
        "octahedra of volume $4G$ each. The watcher was right that " +
        "\"Newton's $G$, times 8\" was unmotivated, and the motivation it " +
        "could not see is hyperbolic geometry rather than a fit. Re-queue " +
        "those three criteria against this revision.",
    },
  ],
});
