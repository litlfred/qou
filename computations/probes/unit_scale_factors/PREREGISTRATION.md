# Preregistration: peeling apart the corpus units and their scale factors (2026-12-12)

Written and committed before `probe.py` runs. Scope (a). Literature first: SI (2019) fixes k_B, h, c exactly, so a
step-unit to kelvin map needs exactly one energy per step, nothing else. Corpus first: `def:discrete-planck-step`,
`def:quantum-temperature`, `def:boltzmann-constant`, `g-q-closed-form`, `spacetime-length-distance-layers`,
audit 2026-07-11-planck-tick-disqualifier, 2026-12-07-nuclear-length-from-q0, `energy-scale-planck` (U-1).
Nothing is wired. Arithmetic is exact (Fractions, Decimal at 50 digits). Measured values appear only in the
comparison column, never in a derivation. q0 is the proton pin.

Primitives (read from the corpus, not derived here): hbar=(q-1)/q, c=1/(q-1), G=q^2/(q-1)^4, T=hbar, k_B=1,
t_I=1/hbar, l_I=1 (Layer I), l_G=sqrt(q), t_G=sqrt(q)(q-1), m_G=(q-1)^2/q^(3/2) (gravitational triple), E0=m_e c^2 hbar.

## Tests and predictions

**U1. Kinematic closure of each layer.** Check c = l/t, hbar = E t, E = m c^2 for Layer I and for the triple.
Prediction: the triple closes; Layer I fails c = l/t by the factor c/hbar = q/(q-1)^2, i.e. the two Planck times
are not the same clock.

**U2. Scale factors between layers.** Compute l_G/l_I, t_G/t_I, E_G/E_I, with E_I = hbar/t_I. Prediction: the time and
energy factors are equal and carry c^2 (t_I/t_G = sqrt(q) c^2), the length factor is sqrt(q).

**U3. Candidate step energies and the kelvin they imply.** E in {m_e, m_e c^2, E0, m_e c^2 hbar^2}. T_phys = T E/(k_B)
with k_B = 1 in step units. Prediction: every candidate gives 10^8 to 10^11 K, none gives room temperature.

**U4. Energy unit that would make T_q a laboratory temperature.** Solve E for T_phys = 300 K. Prediction: about
0.26 eV, about 5e-7 m_e, matching no candidate, so T_q is the aether's quantum temperature, not a gas temperature.

**U5. Gravity chart.** If one step mass M_step is set by m_e = x M_step and the same unit sets G_q = G_Newton, solve x.
Prediction: x is about 4e-25 (m_e/m_P times m_P^G), so no step unit satisfies both the weak (m_e) and the gravity chart:
this is CAL-4, excluded by the 2026-07-11 ruling, and is recorded as missing, not derived.

**U6. Reeb-step thermal energy.** From q = exp(-beta eps), beta = t_I: eps = hbar ln q, so eps/T = ln q. Prediction:
a pure number independent of any unit; it ties temperature to the step energy and adds no kelvin by itself.

**U7. Which unit combinations are unit-free.** For a gas of bond energy D in m_e units, the Boltzmann weight depends on
k T/D only. Prediction: the diatomic route needs no E_step, because the lab temperature enters as a state variable.

Backups, tried after the chosen route: (B1) Compton clock t_C = hbar/(m_e c^2) as the step time; (B2) pion range as the
step length (CAL-3); (B3) U-1 unit m_e/f. Each is reported with its U1 closure result.
