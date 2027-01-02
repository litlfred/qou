# Proton charge radius on the Cloudy Bag route: centre-of-mass and ρ-dressing premises (bean qou-mhrp)

## Question
The scored r_E^p (`nucleon_cloudy_bag_radii_probe.py`, Borromean bag R_Bor, m_q = M_p/3, N+Δ effective-mass cloud, KSRF vector-meson dressing) is the midpoint of two f_π readings. At the f_π fixed by CAL-3 (the pion decay width, measured f_π ≈ 92.07 MeV), the route gives r_E^p = 0.84992 fm, which is +1.08 % above CREMA's 0.84087(39) fm. This probe asks what the model's own premises say about two structural choices on the route. It does not tune anything to the radius.

## Premises and what they imply (fixed before running)
1. **Centre of mass.** The bag core is three quarks of equal mass m_q = M_p/3 in independent cavity orbitals about the bag centre. For N independent equal-mass particles, the charge radius measured from the centre of mass is
   ⟨(r_i − R)²⟩ = ⟨r²⟩(1 − 1/N),
   because ⟨R²⟩ = ⟨r²⟩/N and ⟨r_i·R⟩ = ⟨r²⟩/N. With N = 3, the bag-core term is multiplied by 2/3. The pion cloud is measured from the bag centre. Its recoil correction is of order (m_π/M_p)², about 2 %, applied to the cloud term only; it is left out and stated as such.
   The factor is the nonrelativistic independent-particle result. For Dirac cavity quarks the projection is not unique (Lu–Thomas–Williams 1998 use Peierls–Yoccoz; library/arxiv-nucl-th-9706019v2), so this is a premise-level estimate, not the unique relativistic answer.
2. **ρ dressing.** The cloud term uses point pions (`r2E_pi_N = R² · r2E_pi_over_R2`, a pion-field distribution with no pion form factor). The route already uses ρ universality with KSRF g_ρ = 2π. Under universality the photon couples to every point charge only through the ρ pole (complete ρ dominance, β = 1 in the Iachello–Jackson–Lande form). Applying 6(ħc/m_ρ)² once to the whole charge distribution is then not double counting: it is the form factor of the point quarks and the point pions. Premise 2 therefore keeps the existing term unchanged. Double counting would arise only if the cloud carried the ππ continuum, which a one-pion cloud does not.

## Predictions (stated before the run)
Prior knowledge: bean qou-mhrp (17:55Z) already gives the term sizes: bag 0.2723, cloud 0.1010 and VMD 0.3491 fm² at f_π = 92.07 MeV. It also estimates the bare 2/3 factor at −0.091 fm². This run is therefore a confirmation with the cloud weights done properly, not a blind test.
- P1: with premise 1 applied (bag core × 2/3 inside the z₂-weighted mixture) and premise 2 as is, at f_π = 92.07 MeV: r_E^p = 0.80 ± 0.01 fm, that is −4 % to −6 % against CREMA. Falsified if r_E^p > 0.82 fm.
- P2: the same correction at the two model f_π readings moves r_E^p by the same −0.04 to −0.05 fm. The bracket shifts as a whole; it does not narrow.
- P3 (consequence): the corrected route is further from CREMA than the uncorrected one. If P1 holds, the uncorrected route's +1.1 % comes from leaving the centre-of-mass correction out, offset by other terms. The route does not support scoring muonic hydrogen at 2.3 μeV.

## What is not done
No parameter is adjusted. f_π is the CAL-3 value, not a fit to the radius. Nothing is wired. Any scorecard change goes to the owner on a card.

## Result (run 2026-12-27 after the commit above; predictions not edited)
Run on a throwaway copy of `nucleon_cloudy_bag_radii_probe.py` (mpmath at the producer's 95 dps). Premise 1 was applied to the bag core inside the z₂-weighted N+Δ mixture, with the core r² replaced by (2/3)·r²_bag in both the core and the cloud-minus-core terms. Premise 2 was left as is. The copy was deleted and the committed witness restored. Nothing is wired.

| f_π (MeV) | r_E^p static (fm) | r_E^p with centre of mass (fm) | shift (fm) |
|---|---|---|---|
| 92.97 (ħ_q M_p) | 0.84528 | 0.79612 | −0.0492 |
| 94.50 (GT) | 0.83758 | 0.78781 | −0.0498 |
| **92.07 (CAL-3)** | **0.84992** | **0.80111** | **−0.0488** |
| 91.22 / 92.92 (f_π band) | 0.85440 / 0.84552 | 0.80594 / 0.79637 | — |

- **P1 held:** 0.80111 fm, inside 0.80 ± 0.01. That is −4.73 % against CREMA 0.84087(39) fm, −102σ on the radius. The μH Lamb shift becomes 206.0668 − 5.2275 r² = 202.712 meV, +148σ against 202.3706(23).
- **P2 held:** the shift is −0.049 to −0.050 fm at every f_π. The bracket moves as a whole and does not narrow.
- **P3 held:** with the centre-of-mass premise applied, the route is 4.7 % low instead of 1.1 % high.

**Reading, scope (a).** On the model's own premises (three equal-mass independent quarks, a point-pion cloud, complete ρ dominance under KSRF universality), the uncorrected route's agreement comes from leaving the centre-of-mass correction out. That omission is worth +0.10 fm² in r². Applied, the route undershoots CREMA by 4.7 %. This does not refute any term. It says the route, as built, is not a derivation of r_E^p at the percent level, let alone at CREMA's 0.05 %. What a derived radius would need is not on the route: a bag size fixed independently of the radius, and a relativistic centre-of-mass projection. Bean qou-mhrp.
