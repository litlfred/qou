import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:double-magic-delta-i-bound",
  title:
    "Empirical double-magic isotopes satisfy $|\\Delta i| \\leq 1$ across Bring shell indices",
  lean: {
    ref: "qou:QOU.Interactions.DoubleMagicDeltaI.DeltaIBoundConjecture",
    validation: "not_checked",
  },
  uses: ["rem:torus-knot-shell-binding"],
  computation: {
    engine: "python",
    script: "computations/optimised_magic_verifier.py",
    witness:
      "computations/optimised-magic-verifier.witness.json",
    status: "verified",
  },
  cites: [
    "mathas1999",
    "kassel1995",
  ],
  tags: [
    "tier:E",
    "double-magic",
    "bring-shell",
    "delta-i",
    "compatibility",
    "open-problem",
    "axiom-class",
  ],
  authorNotes: [
    {
      kind: "refined-framing",
      date: "2026-12-23",
      body: "The statement now reads $\\Delta i \\in \\{-1, 0, 1\\}$, with no doubly-magic isotope at $|\\Delta i| \\geq 2$, and the table lists ${}^{48}\\mathrm{Ni}$ (owner card 2026-12-23, \"Correct both, merge when green\"). The text and the Lean class now agree.",
    },
    {
      kind: "deprecated",
      date: "2026-11-28",
      body: "(Superseded 2026-12-23.) Conjecture audit 2026-11-28 (chunk C): **FALSE as written; EMPIRICAL-IN-STATEMENT; INTENT-MISMATCH.** \"Every empirically observed doubly-magic isotope has Δi ∈ {0,1}\" fails for ⁴⁸Ni (Z = 28, N = 20, observed 2000, Blank et al., PRL 84, 1116): Δi = −1. The table omits it. The Lean carrier uses |Δi| ≤ 1, which ⁴⁸Ni satisfies, so md and Lean disagree. Either way it is a statement about observed data. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The conjecture is axiomatised as a Lean class. The algebraic-primality verifier ([`sdp-primality-verifier-spec.md`](../../../computations/sdp-primality-verifier-spec.md)). Empirical tests on small-$n$ pairs via `optimised_magic_verifier.py` measure an approximate $16\\times$ speedup." },
  ],
});
