# Preregistration: sodium's material inputs from α, m_e and m_p (stage 1)

Date: 2026-12-13. Written and committed **before** the probe below first runs.
Owner card (2026-12-13 16:50Z): "Probe r_s, m, phonons (cheap)".
Parent: `docs/audits/2026-12-13-metallic-conductance-draft-review.md`, PR #14135, issue #14134.

## Question

The Drude conductivity σ = n_e e² τ / m needs three material inputs. Can the cheap part —
the electron density (via r_s), the band mass, and the phonon scale — be obtained for a
simple metal from α, m_e and the nucleon mass alone, with no measured material data?

## What QOU supplies and what is imported

- From QOU: α (conditional on the fine-structure classes; −0.468 ppm vs CODATA, negligible
  here), m_e (CAL-1, the unit), m_p/m_e (the q₀ anchor ratio).
- Imported as standard physics, labelled as such: non-relativistic Coulomb quantum
  mechanics of electrons and ions (jellium, Bohm–Staver). QOU does not derive the Coulomb
  many-body Hamiltonian; nothing below enters a formal proof.
- Ion mass: M = 23 m_p. This ignores the neutron–proton difference and nuclear binding
  (about 0.8 %), declared now; it enters only as √M (≈ 0.4 %).

## Literature (checked first; none of it is in `library/`)

Ashcroft–Mermin, *Solid State Physics*, ch. 1, 17, 26 (jellium energy, Bohm–Staver);
Wigner 1934 (correlation interpolation); Bohm–Staver 1951; Kittel, *Introduction to Solid
State Physics* (Debye temperatures, thermal masses). Comparison values below are the
textbook values, not re-checked against the sources.

## Fixed procedure

All arithmetic in mpmath at 50 digits, atomic units (ħ = m_e = e² = 1).

**P1. Jellium r_s.** Energy per electron, in Rydberg:
E(r_s) = (3/5)(9π/4)^{2/3}/r_s² − (3/2π)(9π/4)^{1/3}/r_s + ε_c(r_s).
- Primary: Wigner correlation ε_c = −0.88/(r_s + 7.8).
- Secondary, reported only: Hartree–Fock (ε_c = 0).
r_s* is the minimiser. No other correlation form will be tried after seeing results.

**P2. Mass.** m* = m_e, declared as a model choice; not computed.

**P3. Phonon scale.** Bohm–Staver longitudinal sound speed
c_s = v_F √(Z m_e / (3M)), Z = 1, v_F = (9π/4)^{1/3}/r_s. Debye temperature
θ_D = ħ c_s k_D / k_B with k_D = (6π² n_ion)^{1/3}, n_ion = n_e. Using c_s for all three
branches is declared now; it is known to bias θ_D upward (transverse branches are slower).
Evaluated (a) at r_s* (fully parameter-free) and (b) at sodium's r_s = 3.93 (material
input, to isolate the phonon step).

## Pass criteria (fixed now)

| Test | Compared with | Pass if |
|---|---|---|
| P1 r_s* (Wigner) | Na r_s = 3.93 | within 10 % |
| P3a θ_D at r_s* | Na θ_D = 158 K | within 25 % |
| P3b θ_D at r_s = 3.93 | Na θ_D = 158 K | within 25 % |

P2 has no pass criterion; the textbook comparison (band mass ≈ 1.0, thermal mass ≈ 1.24)
is recorded.

## Known limits, stated in advance

Jellium has no element dependence: r_s* is one number for every monovalent metal, so a
pass for sodium would be partly a coincidence of where Na sits among the alkalis
(Li 3.25, Na 3.93, K 4.86, Rb 5.20, Cs 5.62). τ is out of scope (stage 2, not approved).
A failure is reported as a scope-(a) negative of this construction alone.

## Status: withdrawn before any run (2026-12-13 16:56Z)

The owner chose "Remark only" after a review showed the stage-1 outcome is predictable from
textbook physics and tests imported quantum mechanics, not QOU. No probe was written or run.
See the parent audit §9.
