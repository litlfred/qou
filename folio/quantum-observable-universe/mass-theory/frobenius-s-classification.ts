import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:frobenius-s-classification",
  title: "Frobenius S-eigenvalue classification of the 3-term mass formula",
  lean: {
    ref: "qou:QOU.WedderburnMass.frobenius_s_classification",
    validation: "not_checked",
  },
  uses: ["thm:wedderburn-mass-formula", "prop:confined-knot-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Hypothesis named (owner card, group B statement fixes): the statement now assumes the chain products are chains of the nucleon crossing primitives sigma, sigma - h_A, sigma - h_A/2 (bar-homogeneous), which is what the proof of the Phi_3 eigenvalue uses; it fails for sigma + 1. The Lean frobenius_s_classification works on an enumerated type of eigenvalue tags and carries no such hypothesis; a formalisation should state the scope." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `frobenius_s_classification` checks the products of $S$-eigenvalue tags $(+1)(+1)$, $(+1)(+1)$ and $(+1)(-1)$ on an enumerated type; that $\\Phi_2$, $\\Phi_3$ and $\\Phi_1^{+}$ have these eigenvalues under the antipode $S\\colon\\sigma \\leftrightarrow \\sigma^{-1}$ is not formalised by it." },
    {
      kind: "refined-framing",
      date: "2026-10-10",
      body:
        "**Restated (owner ruling 2026-10-10, bean `qou-fd2u`).** The statement previously " +
        "said that exactly one of the three terms is `S`-anti-invariant (the chirality term) " +
        "and that `S`-symmetric blends cannot capture chirality. Under convention D the raw " +
        "`Φ₁` is not an `S`-eigenvector, so `m(Sβ) − m(β) = −2α(Φ₁⁻ + h²Φ₃)` has two " +
        "`S`-odd channels; at the proton pin `Φ₁⁻ ≈ 0.0526` against `h²Φ₃ ≈ 0.00912` " +
        "(`computations/probes/frobenius_s_parity_convention_d_probe.py`). The formula keeps " +
        "the raw `Φ₁`; the claim is restated. Lean: `mass_S_difference`, " +
        "`chirality_sole_S_odd_channel_iff`, `s_invariant_ansatz_captures_S_odd_iff`; the " +
        "former `chirality_is_unique_S_odd` was removed.",
    },
  ],
});
