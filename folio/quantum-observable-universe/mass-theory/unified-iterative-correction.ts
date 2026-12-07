import { remark } from "../../schema/builders";

export default remark({
  label: "rem:unified-iterative-correction",
  renamedFrom: ["prop:unified-iterative-correction"],
  title:
    "Unified iterative LP-dual correction: per-step Wedderburn " +
    "projection over all partitions $\\lambda \\vdash k$ for " +
    "$k = 2, \\ldots, K$, starting at $A = 1$ (no special cases)",
  lean: { ref: "qou:QOU.Archimedean.ConfinedKnotBinding.Unified.unified_iterative_correction",
    validation: "not_checked",
  },
  uses: [
    "rem:wigner-np-pairing",
    "conj:mass-coefficient-shadow-price",
    "def:q-resolvent",
  ],
  cites: [
    "kerov1996",
    "feray-meliot2012",
    "satula1997",
    "ame2020",
  ],
  tags: [
    "wigner-energy",
    "iterative-correction",
    "partition-22",
    "q-hook-walk",
    "binding",
    "restartable-witness",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from proposition to remark (owner card, group B statement fixes): the block defines the unified correction and its support beyond the u_lambda >= 0 inequality is a comparison with AME2020. Label changed prop: -> rem: (the remark builder requires it); every in-paper reference was retargeted. The former proof block prf:unified-iterative-correction was retired to fsh-guts; its one proved part, the minimality of the subtrahend 1/[k]_q!, is now an argument inside this remark. The Lean unified_iterative_correction (telescoping for the single partition (2,2)) is unchanged and covers only that special case." },
    { kind: "note", date: "2026-11-30", body: "Removed `conj:mass-endomorphism-tower` (formerly prop:mass-endomorphism-tower) from `uses[]`: neither the statement nor the proof uses the tower formula, so the edge was a citation, not a premise. That block became a conjecture on 2026-11-30 (owner: \"be honest in paper. if needs to be a conj. make it so\"), and the propagation rule (qou-lean-rules §3b) applies only to premises. Front F9." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration unified_iterative_correction proves that the step increments telescope to $\\Delta_{22}\\,w_{22}\\,(L_A - 2)$ for the single partition $(2,2)$; the per-partition formula $B_\\lambda(Z, N)$ for general $\\lambda$ and the vanishing of $u_\\lambda$ on one-dimensional blocks are not formalised.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Both are recorded in `QOU.MassTheory.UICFunctionalSelection`." },
    {
      kind: "refined-framing",
      body: "Earlier formulations restricted the sum to blocks with tr ≤ 0. That restriction was asserted, not derived — it was what the accumulator computed — and was removed on that ground.",
    },
    { kind: "caveat", date: "2026-10-11", body: "Two inconsistent definitions of $C_\\lambda$ (bean `qou-wg3c`). `prf:unified-iterative-correction` states $C_\\lambda = m_e\\,H_q(\\lambda)$ (the $q$-hook product), while `conj:mass-coefficient-shadow-price` carries $C_\\lambda = w_\\lambda\\,h/2$ as the class field `C_eq`. At $(2,2)$ these give $6.2893$ MeV and $m_e w h/2 = 0.00887$ MeV; no stated map relates them. Neither is derived: the hook value is asserted universal and fails for six of the seven mass-formula coefficients (`qou-orjl`), and the factorisation $u^*_\\lambda = C_\\lambda S_\\lambda(Z,N,A)$ is a class field the stated LP cannot produce, since its dual constraints carry no $(Z,N)$." },
    {
      kind: "status",
      date: "2026-09-12",
      body:
        "**Statement re-aligned to the producer under the owner's ruling of " +
        "2026-09-12** — verbatim, *\"resolve functionals ... what lean provable\"*. " +
        "PR #7230 measured that this block and " +
        "`hecke_core_legacy.unified_iterative_correction` described different " +
        "functionals and deliberately left the choice open. Three divergences " +
        "were resolved against the block, each on a corpus artifact rather than " +
        "on a residual: (i) `u_λ` was called *\"its Frobenius positivity LP " +
        "shadow price\"* — refuted by `QOU.ParticleInteractions." +
        "y_0_eq_zero_of_radical` (sorry-free) and by " +
        "`conj:mass-coefficient-shadow-price`, corrected 2026-08-25 / 2026-09-05; " +
        "(ii) the q-Laplacian resolvent `ρ_λ(s_*)` the producer applies was " +
        "absent — deleting it moves the total by 4.12× at A=2 and 9.87× at A=4, " +
        "so it is not a rounding; (iii) *\"strictly over all λ\"* did not " +
        "describe the gated sum the producer computed at the time, a factor " +
        "1.93 / 1.95 apart at the production truncation k_exact = 11 (4.60 / " +
        "3.40 at k_exact = 4 — quote the tier). The criterion's discriminator is `QOU.MassTheory." +
        "UICFunctionalSelection.gate_not_a_function_of_displayed_data`: the " +
        "displayed summand is even in the trace, so the gate reads a sign the " +
        "formula has already discarded and the old text could not denote the " +
        "producer at all. **SUPERSEDED on divergence (iii) by PR #7253**, which " +
        "dropped the Pass-2 gate from the producer on the same day (owner " +
        "ruling, bean `qou-21oc`), after PR #7251 refuted its " +
        "complementary-slackness justification sorry-free. The producer now " +
        "sums over every enumerated λ, so this block's unrestricted reading " +
        "and the producer agree and (iii) is closed — not by re-aligning the " +
        "text to the gate, but by the gate going. Dropping it is NOT an " +
        "accuracy gain: both totals are wrong-signed against AME2020 and the " +
        "ungated one is further out. Beans `qou-sv7h`, `qou-brng`, `qou-21oc`.",
      see: "docs/audits/2026-09-12-uic-functional-resolution.md",
    },
  ],
});
