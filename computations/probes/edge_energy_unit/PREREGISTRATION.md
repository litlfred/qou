# Preregistration: the edge-energy unit k_N of the orbit–spin Dirac edge (bean qou-frso)

Written 2026-12-05 10:05Z, before `edge_energy_unit_probe.py` exists. Follows
`docs/audits/2026-12-04-spin-orbit-strength-from-twist.md` part 2 (PR #11272, merged), where the
orbit–spin Dirac edge (Reading R-D, ξ-abs, word σ², E_j = −ln d_j "in units of the edge energy")
gives C = −τ(2 + 2τ), D = −τ², μ = 0.0945, and the gap test reaches 6/7 only for
k_N ∈ [0.075, 0.085]; with the edge energy taken as ħω, k_N = τ(1 + τ) = 0.1152 gives 4/7.
Open item: what sets the edge-energy unit.

## Literature (read first)

- Nilsson (1955); Bohr–Mottelson vol. I §2-4: the spin-orbit strength is κħω̊ with κ fitted
  (≈ 0.05–0.08). The Thomas term from the central potential is ~20–30× too small.
- Relativistic mean field (Serot & Walecka, Adv. Nucl. Phys. 16 (1986); Sulaksono, Mart, Bahri,
  nucl-th/0502014): the strength comes from the Dirac scalar and vector potentials, a scale
  separate from the oscillator quantum.
- Dirac oscillator (Moshinsky & Szczepaniak, J. Phys. A 22 (1989) L817): oscillator and
  spin-orbit come from one Dirac operator and share one unit ħω, with l·s coefficient −2ħω,
  far too strong for nuclei.
- Raychev et al., J. Phys. G 24 (1998) 1931: the u_q(3) oscillator energy is ħω times q-forms;
  its rotational term at O(τ) is ħω·(−ln θ_l) (this repo's Test A, sympy, passes).

## The premise tested (named, not derived)

**U-uniform.** Every log ribbon/Dirac eigenvalue on the strand system converts to energy with one
unit. Test A already fixes that unit for the orbital twist: the q-oscillator's orbit-orbit term is
ħω·(−ln θ_l). Under U-uniform the orbit–spin edge energy is ħω·(−ln d_j), so k_N is not a free
knob: it is τ(1 + τ) at O(τ²). The alternative (a second unit for the edge only) would need a
ratio 0.65–0.74 of ħω to reach the 6/7 window; that is a selection and is not tested.

## Schemes (q = q₀ proton pin, exact q-forms, nothing chosen)

- **S1.** Undeformed oscillator n + 3/2 plus the exact Dirac edge −ln d_j (ξ-abs, k = 2), in ħω.
- **S2.** The u_q(3) oscillator at q₀ (Raychev exact form, orbital term on l only) plus the same
  exact Dirac edge, in ħω. This is what U-uniform gives if the oscillator is the corpus q-oscillator.
- Symbolic: effective μ = D/(C/2) of S2 to O(τ²), with D the l(l+1) coefficient (oscillator +
  Dirac) and C the l·s coefficient.

Gap criterion as part 1/2 (`gap_score`: 7 largest gaps for cumulative filling ≤ 184; hits and
false positives against 2, 8, 20, 28, 50, 82, 126). MHO ²⁰⁸Pb literature point re-run as the
machinery check (comparison only).

## Predictions

- **P-U1.** S1 reaches at most 4 of 7 (as the k_N = τ(1 + τ) point in part 2).
- **P-U2.** S2's effective μ is 1 at leading order (μ → 1 as τ → 0, the R-J ratio of part 1),
  and S2 reaches at most 5 of 7 at q₀.
- If both hold: under U-uniform the edge unit is ħω and fixed, and R-D with the minimal even word
  fails the gap test with either oscillator. Scope (a), crude gap criterion. Nothing is wired.
