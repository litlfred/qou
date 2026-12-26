# Preregistration: can the ρ mass be derived, and which rows need it? (2026-12-26)

Request (owner, 2026-12-26): "Derive those values that were taken from observation". This probe covers the
ρ mass, which enters as PDG 775.26 MeV through `g_rho_KSRF1 = m_rho / (sqrt(2) f_pi)`.

## Known before registering

These numbers were already on main, or follow in one line from a formula read beforehand. They are recorded
here so that nobody reads their agreement or disagreement with PDG as a test.

| candidate | m_ρ/f_π fixed by | m_ρ (MeV) | where |
|---|---|---:|---|
| K0 | measured | 775.26 | `vector_meson_leptonic_radiative_and_ksrf_probe.py` |
| K1 | premise m_a1 = 4π f_π | 826.07 | `qou_substrate_metrology_and_chiral_continuum_bridge_probe.py` |
| K2 | m_ρ = sqrt(2/3) m_p (strand count) | 766.10 | `cottingham_*_probe.py` |
| K3 | g_ρ² = 8π (Sakurai rows) with KSRF | about 659 | `vector_meson_leptonic_radiative_and_ksrf_probe.py` |
| K4 | large-N_c duality, m_ρ² = (sqrt 6/5)(4π f_π)² | about 818 | Golterman–Peris, hep-ph/9908252 eq. II.15 |

## Decision rule (fixed now, independent of any miss)

A candidate counts as **derived** only if every premise it uses is a statement proved in the paper from the
axioms and CAL-1/2/3. If a premise is an outside effective-theory assumption the candidate is at most
**Conditional** on it, named. No candidate is adopted because it lies near 775.26, and none is dropped because
it does not. If no candidate is derived, the result is "not derived", with the missing datum named.

## Tests not yet run

- **T1 (algebra).** The two Weinberg sum rules, m_a1² = 2 m_ρ², KSRF and g_ρ F_V = m_ρ hold for every value of
  g_ρ at fixed f_π. Expected: yes, so they leave exactly one number free. Refuted if any of them fixes g_ρ.
- **T2 (algebra).** K1 is compatible with the dimension-six sum rule used in K4. Expected: no.
- **T3 (N47 mechanism B).** For the converged FCC sum (200 shells), record u* = d*/λ̄_π for every candidate and
  over the scan g_ρ in [1, 40]. Expected: u* < 3/2 at K0–K4. If u* < 3/2 on the whole scan, the
  mechanism's failure does not need the ρ mass. If u* = 3/2 at some g_ρ, that g_ρ is reported and **not** adopted.
- **T4 (other N44/N47 probes).** Rerun each with g_ρ replaced by each candidate. Record which outputs do not
  change at all (the coupling cancels) and which pass/fail verdicts change. No expectation is registered.

## Fixed inputs

q₀ (proton pin), m_p, m_π, g_A and f_π = ħ_q m_p from the witnesses on main cf4308e26. f_π = ħ_q m_p is itself
a reading with alternatives on main (m_p/[9]_q, g_A m_p/(4π)); it is held fixed here and flagged in the report.

## Literature

- Golterman, Peris, *The 7/11 rule: an estimate of m_ρ/f_π*, hep-ph/9908252.
- Peris, Perrottet, de Rafael, *Matching long and short distances in large-N_c QCD*, hep-ph/9805442: §5.1 lists
  f_π and M_V as the independent variables once the sum rules and form-factor constraints are imposed (eq. 5.29).
- Kawarabayashi, Suzuki, PRL 16 (1966) 255; Riazuddin, Fayyazuddin, Phys. Rev. 147 (1966) 1071.
- Weinberg, PRL 18 (1967) 507.
