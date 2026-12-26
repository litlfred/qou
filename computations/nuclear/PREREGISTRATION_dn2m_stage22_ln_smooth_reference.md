# Preregistration: dn2m stage 22, a density-following reference for the LN pairing correction

Written 2026-12-26, before any stage-22 number was computed. Follows stage 21 (outcome N: the window has no limit
under the uniform-ladder renormalisation), whose next premise was the reference itself. The coordinator asked for
this test (2026-12-26 09:31Z, relaying Carl's "Keep draining"). It is a test only. The ±10 window stays the named
constant in production, and any adoption goes to Carl on a card. Bean qou-11j1.

## Literature

- Möller and Nix, Nucl. Phys. A 536 (1992) 20, §2.4, eq. (24). G comes from the average-gap integral with the
  Strutinsky-smoothed density taken at the Fermi surface. So the density is held constant across the window. That is
  the continuum form of the uniform ladder that production and c1bP use. About 5 % window dependence remains.
- Brack, Damgaard, Jensen, Pauli, Strutinsky and Wong, Rev. Mod. Phys. 44 (1972) 320 (as we read it). The smooth pairing energy
  is also evaluated at the constant smoothed density g̃(λ̃).
- We know of no version that lets the reference density vary across the window. The variant below is ours, built only
  from objects already in the model: the same order-0 Gaussian smoothing (same width) that production uses for g̃.

## Diagnosis being tested

δP = −(E_corr(discrete) − E_corr(reference)). In the uniform-ladder reference the spacing is fixed at d̃ = 1/g̃(λ̃).
Away from the Fermi surface the real level density differs from g̃(λ̃), so the discrete and reference levels drift
apart, and their contributions to the two correlation energies stop cancelling. Stage 21 saw exactly that: δP moves
by a median of 0.02–0.04 Δ̄ for every widening, and does not settle.

## The density-following reference (arm Q)

Let Ñ(e) = Σ_k ½(1 + erf((e − ε_k)/γ)) be the smoothed doublet-counting function: the same Gaussian, with the same
width γ, as g̃ = dÑ/de. The reference levels are its quantiles, Ñ(e_j) = j + ½, for j = 0, 1, …. When the density is
uniform these levels are exactly the uniform ladder. Otherwise they follow the smoothed density.

- **Reference spectrum.** The window [lo, hi) uses the same doublet indices on both sides. The reference energies are
  e_j − λ̃, with λ̃ = ½(e_{jf−1} + e_{jf}).
- **G.** It is renormalised on the reference spectrum by 1/G = ½ Σ_{j=lo}^{hi−1} 1/√((e_j − λ̃)² + Δ̄²). On the
  uniform ladder this reduces to the current formula Σ_{m=1}^{mw} 1/√(((m − ½)d̃)² + Δ̄²).
- **Everything else is unchanged.** LN runs at its fixed point, the window clipping is stage 21's, the discrete side
  is as before, and the scorer is unchanged.

The switch is the environment variable DN2M_LN_REF=quantile. It is read by `deformed_oscillator_dn2.py` (c1bP) and by
the stage-20 probe (production arm_4, at 95 digits). Without it, every output stays byte-identical.

## Arms

mw = 10, 16, 24, 32, 40, 48 and 98 (every level of production's table; for c1bP, the widest window stage 21 ran).
Both arm_4 and c1bP (Thomas set, stage-19 domain).

## Measures

The stage-21 set: B 2548, Q_α 1051, Q_α A < 150, Q_β⁻ 1009 two-mass, and Q_β⁻ on the 452-transition domain. Also
c1bP's δP change between successive mw (median, 95th percentile and max, in Δ̄ units, M ≥ 48).

## Outcomes, fixed now

- (L) Limit: between mw = 40, 48 and 98, every median changes by ≤ 0.01 points, and the median δP change is
  ≤ 0.01 Δ̄. Then the window-free δP is the derived replacement for the ±10 window. Adopting it changes numbers of
  record, so it goes to Carl on a card. Its score is reported, and plays no part in that decision.
- (P) Partial: the successive δP changes shrink by at least half compared with stage 21 at the same steps, but miss
  (L). This is reported as support for the diagnosis, and nothing is adopted.
- (N) No improvement: the δP changes do not shrink by half. The density-variation diagnosis is then refuted, and that
  is reported.

The comparison is between window widths only. A smaller miss against data never decides between Q and the uniform
ladder.
