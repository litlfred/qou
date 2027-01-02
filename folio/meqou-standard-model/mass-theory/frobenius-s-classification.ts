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
    { kind: "note", date: "2026-12-07", body: "Lean matches the statement: frobenius_s_classification takes the scope hypothesis hscope (every factor of the chain is a nucleon crossing primitive $\\sigma$, $\\sigma - h_{\\mathrm{A}}$, $\\sigma - h_{\\mathrm{A}}/2$ or the unit, NucleonPrimitive) and proves, for the antipode $S$ given by a field automorphism with $q \\mapsto q^{-1}$, that $\\chi_{\\mathrm{sym}}\\chi_{\\mathrm{alt}}$ is $S$-invariant and $\\chi_{\\mathrm{sym}}/\\chi_{\\mathrm{alt}}$ is inverted; phi_parities turns these into $\\Phi_2 \\circ S = \\Phi_2$, $\\Phi_3 \\circ S = -\\Phi_3$; markov_bar_equivariant_zD and mass_S_difference give the $\\Phi_1$ behaviour and the two $S$-odd channels; sigma_plus_one_ratio_not_inverted shows the scope is needed ($\\sigma + 1$, characteristic $\\neq 2$, $q^2 \\neq -1$). The tag bookkeeping of the tables is frobenius_s_classification_tags." },
    { kind: "refined-framing", date: "2026-10-10", body: "Under convention D the raw `Φ₁` is not an `S`-eigenvector, so `m(Sβ) − m(β) = −2α(Φ₁⁻ + h²Φ₃)` has two `S`-odd channels; the formula keeps the raw `Φ₁`. Lean: `mass_S_difference`, `chirality_sole_S_odd_channel_iff`, `s_invariant_ansatz_captures_S_odd_iff`." },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/frobenius-s-classification-0.svg", blockIndex: 0, hash: "f523faf652ea" },
  ],

});
