import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-tower-convergence",
  title:
    "Geometric-series tail bound for the $\\hbar_q^2$ brane-tower sum",
  lean: { ref: "qou:QOU.MassEndomorphism.jet_tower_convergence",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The depth count is now the division-free condition $E_0\\Delta_{\\max}\\hbar_q^{2(N+1)} \\le \\varepsilon_B(1-\\hbar_q^2)$ instead of a logarithmic ceiling; Lean `jet_tower_convergence` proves summability, the tail bound and the precision step (`precision_of_tail_bound`, over any ordered commutative ring). Owner card answer \"Apply all 9\" (2026-12-08)." },
    { kind: "note", date: "2026-11-30", body: "Removed `ident:mass-endomorphism-tower` (formerly prop:mass-endomorphism-tower) from `uses[]`. The italic statement is a self-contained tail bound under its stated hypotheses (0 < ħ_q² < 1, |Δ⁽ⁿ⁾| ≤ Δ_max) and does not use the tower formula; the prose link that sets the context stays. That block became a conjecture on 2026-11-30 (owner: \"be honest in paper. if needs to be a conj. make it so\"). Front F9." },
  ],
  uses: ["meqou-geometry-and-mass:prop:confinement-sdp", "rem:mass-endomorphism-jet-tower"],
  cites: ["leitner2026"],
});
