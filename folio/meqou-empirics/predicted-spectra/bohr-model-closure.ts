import { remark } from "../../schema/builders";

/**
 * The gaps of the Bohr model in QOU: a programme and reading (remark since 2027-01-01, owner's one
 * rule; the former item (4) is in the Recycle Bin). Owner 2026-12-15: "derive what we
 * can.. formal state gaps." Epic qou-ktne.
 */
export default remark({
  label: "rem:bohr-model-closure",
  renamedFrom: ["conj:bohr-model-closure"],
  title: "Closure of the Bohr model: the open premises",
  tracking: ["qou-ezhl", "qou-5cni", "qou-okca", "qou-gle4", "qou-ktne"],
  uses: [
    "prop:bohr-model-from-scale-balance",
    "meqou-standard-model:prop:rydberg-scale-balance",
    "meqou-standard-model:prop:rydberg-content-ladder",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-standard-model:prop:em-coupling-projection",
    "meqou-standard-model:rem:em-coupling-ring-levels",
    "cor:bohr-kinetic-scale-from-dirac",
    "meqou-standard-model:def:three-calibration-discipline",
    "meqou-foundations:cor:vacuum-ring",
    "meqou-foundations:def:aether-parameter",
  ],
  tags: ["hydrogen", "bohr-model", "gap", "named-hypothesis", "open", "reading", "programme"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 18:37Z, verbatim option \"Apply all, one PR per group\" on \"Apply the verdicts for the Habiro-Plancherel, surreal and predicted-spectra conjectures?\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy), under the one rule of 2027-01-01 (ruling PR #22398): a programme or reading becomes a remark. Was conj:bohr-model-closure. Item (4) (the Coulomb scale kappa = e^2 = alpha_0 hbar_q c_q hbar c) and the paragraph showing it cannot hold as an identity of the vacuum ring went to the Recycle Bin; one sentence keeps the reason. Items (1)-(3) keep their links to the proved propositions and the named pressure-Green hypothesis. The Lean for the former item (4) (AetherQuadraticExtension.CoulombScaleGap, coulomb_vacuum_forces, CoulombReebReturn) is unchanged. Pre-edit text in fsh-guts retired-text/predicted-spectra-relabels-2027-01-01." },
    { kind: "status", date: "2026-12-22", body: "Item (4) restated as the charge premise (owner card 2026-12-22, \"Restate as charge premise\"): `CoulombReebReturn.coulombScaleGap_iff_chargeNormalisation` proves that, given kappa = e^2, `CoulombScaleGap` is equivalent to `ChargeNormalisation` (e^2 = alpha_0 hbar_q c_q hbar c). The size of e^2 is open, shared with item 3 of conj:e-hartree-categorical-derivation." },
    { kind: "status", date: "2026-12-15", body: "Items (3) and (4) are the fields `kinetic` and `coulomb` of `QOU.Observations.BohrModel.BohrScaleHypotheses`; items (1) and (2) are the open part of bean qou-ezhl (Lean so far: `RydbergScaleDegrees.reciprocal_forces_doubled_degree`, `RydbergPressureGreen.doubled_degree_iff_dim_three` under the named hypothesis `PressureGreenCoulomb`). Owner 2026-12-15: \"formal state gaps\"." },
    { kind: "status", date: "2026-12-15", body: "Restated after independent review: the old item (1) is split into the form of the balance (1) and its kinetic coefficient (2); positivity of tau and kappa is stated; the frequency rule is moved out of the conjecture into the closing remark, since the levels need only (1)-(4). Bean qou-gle4 still tracks it." },
    { kind: "status", date: "2026-12-21", body: "Item (3) reduced: `QOU.Observations.BohrKineticScale.kinetic_scale_of_dirac` derives 2mτ = ħ² from the Dirac inverse u(2mc²) = 1 (cor:bohr-kinetic-scale-from-dirac). Left in (3): the Dirac mass of the bound particle is m_e. Owner card 2026-12-21 (\"Revive 14740, then derive τ\"); bean qou-5cni." },
    { kind: "status", date: "2026-12-21", body: "Owner card 2026-12-21 (\"Mass is Cal_e; research κ\"): the Dirac mass of the bound electron is the calibration unit Cal_e, so item (3) holds; items (1), (2), (4) stay conjectural. κ = αħc (qou-okca) is to be attacked, preregistered and literature first." },
    { kind: "status", date: "2026-12-21", body: "Owner card tap 18:17:37Z, option verbatim \"Record and test both\" on \"Record the Coulomb no-go and test the round-trip reading?\". Added the no-go for item (4): κ = αħc cannot hold in the vacuum ring when ħc and δ are non-zero-divisors (Lean `QOU.Observations.AetherQuadraticExtension.coulomb_vacuum_forces`). Round-trip probe (project files bohr-kappa-2026-12-21/PREREG-roundtrip, RESULTS-roundtrip): κκ̄ = αᾱ(ħc)² is in k, αᾱ = ([9][10])⁻², and α²/(αᾱ) = q⁻² exactly; at the tree-level q fitting 1/α the factor is 1.23 (exploratory, measured value only in the probe)." },
    { kind: "status", date: "2026-12-21", body: "Owner 2026-12-21 18:21:07Z, verbatim: \"Formalize gap on lean so we can track.\" Item (4) is the named open Prop `QOU.Observations.AetherQuadraticExtension.CoulombScaleGap` (κ = αħc for aether-ring κ and vacuum-ring ħc), with `coulombScaleGap_not_vacuum` (a solution has κ outside k) and `alpha_sq_eq_qinv_sq_mul_norm` (α² = q⁻²·αᾱ). Next: routes 1 (a return step that cancels q², e.g. Reeb vs Wick) and 2 (α's q⁻¹ from the chiral element), owner \"1 2\" 18:20:57Z." },
    { kind: "status", date: "2026-12-21", body: "Owner 18:22:59Z, verbatim: \"These timescales are already related, so you should be able to prove it.\" Lean `QOU.Observations.CoulombReebReturn` (sorry-free): `alpha_bar_eq` (ᾱ = q²α), `thermalStep_weight_neg_one` and `wick_return_eq_thermal` (the bar/Wick return is one thermal step σ_q of def:reeb-thermal-circle applied to the Reeb return, for an exchange element of Reeb weight −1), `bar_ne_reeb_at_real_q`, `reeb_round_trip` (Reeb round trip α²(ħc)², no q²). Premise left: the exchange element carrying α has Reeb weight −1. Item (4) itself stays open (`CoulombScaleGap`)." },
    { kind: "status", date: "2026-12-21", body: "Owner 18:27:34Z, verbatim: \"Keep going. Try to prove all the assertions that you can\". Route 2 in Lean (CoulombReebReturn): singlet_eigen, singlet_full_twist (two same-direction crossings act on the singlet by q⁻¹, the numerator of α), singlet_round_trip (crossing then inverse acts by 1). chart_coordinate_thermal: the chart coordinate Z = y x⁻¹ (torus weights of thm:reeb-u1-chart-swap) has σ_q Z = q² Z, the weight the Wick return needs. Also alpha_norm_trace, markov_round_trip, half_twist_eigen_parity. Premises left: the Coulomb exchange is carried by Z; the quantum torus weights; tr(e₋) = 1." },
    { kind: "status", date: "2026-12-21", body: "Owner card tap 21:38:36Z, option verbatim \"Restate item 4\" on \"Restate the Coulomb premise as κ = α₀ · ħ_q c_q?\". Item (4) is now κ = α₀ ħ_q c_q ħc with α₀ = ([9][10])⁻¹ in the vacuum ring and ħ_q c_q = q⁻¹ (Lean `QOU.Observations.CoulombReebReturn.hbar_q_mul_c_q`, `alpha_eq_vacuum_mul_hbar_c_q`, `zigzag_gauge`; PR #16963). Still a conjecture: κ is not yet derived from the Green function." },
  ],
});
