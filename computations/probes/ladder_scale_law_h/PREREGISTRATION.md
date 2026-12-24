# Preregistration: the Pauli-ladder scale from the Law H density (2026-12-07)

Written and committed before the probe is run. Scope (a), nothing wired. Owner card 2026-12-07 00:50Z: *"A: record +
derive shared density"*. Bean qou-8d6i. Coordination: the Coulomb thread ("Rework Coulomb as Conditional and fix its
shape") owns the Coulomb radius; this probe changes no Coulomb number.

## Corpus and literature read first
- `docs/audits/2026-12-05-one-radius-law-two-moments.md` (Law H, bean qou-fcct, `OneRadiusLawMoments.lean`). There is one
  density per nucleus: a uniform core of radius R0 = c_fcc λ_π A^(1/3), with c_fcc = (3/(4π√2))^(1/3)·(3/2) = 0.8290,
  folded with a Gaussian of width σ. The width is fixed by the corpus anchor c_eq(3) = q0², which gives
  5σ²/λ_π² = 3^(2/3)(q0⁴ − c_fcc²), so σ = 0.5879 λ_π. The Coulomb radius is the rms-equivalent moment, and the FCC
  density is the core. Literature cited there: Helm 1956, Friedrich–Voegler 1982, Myers 1973.
- The local-density kinetic symmetry energy (standard; e.g. Myers–Swiatecki 1969 droplet model, Danielewicz–Lee 2009
  held in PR 12541, both comparison only). At uniform asymmetry δ, E_sym,kin = ∫ (1/3) ε_F(ρ(r)) ρ(r) δ² d³r with
  ε_F ∝ ρ^(2/3). So a_eff(A) = a_kin(ρ_core) · g(A), where g(A) = (1/A) ∫ ρ (ρ/ρ_core)^(2/3) d³r.
- `docs/audits/2026-12-07-sector-share-symmetry-term.md` §7: the fixed densities score K2 sphere 8.02 (best, not blind),
  then K3 Coulomb cell 5.29, K4 band 4.79, and K1 FCC continuum 11.67.

## The candidate (no free parameter)
L_H: the ladder step of each row times a_eff(A)/11.6732 = g(A). Here g is computed for the Helm density
ρ(r) = ρ_core·{½[erf((R0−r)/(√2σ)) + erf((R0+r)/(√2σ))] + (σ/(√(2π) r))[e^(−(R0+r)²/2σ²) − e^(−(R0−r)²/2σ²)]},
with ρ_core = 3A/(4π R0³), which integrates to A exactly. R0 and σ are as above, and a_kin(ρ_core) = 11.6732 is the
ruled FCC value. Nothing is chosen with reference to the data.

## Predictions
H1: 0 < g(A) < 1 on every row, and g increases with A (the surface lowers the mean density).
H2: the mean of a_eff over the 1009 rows lies in [7, 10] MeV.
H3: L_H has a smaller SSE on r0 = need − model than K1 (ruled FCC continuum).
H4: L_H does NOT beat K2 (sphere 8.02, the post-hoc winner). This is stated so that a pass would be informative.
H5: L_H beats at least 95 % of the same 2000 log-uniform fixed-scale decoys as §7.

## Falsifiers
Each failure is reported. Nothing is wired. Any proposal goes to the owner on a card.
