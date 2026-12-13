# Preregistration: sodium's resistivity from α, m_e and m_p with Quantum ESPRESSO

Date: 2026-12-13. Written and committed **before** any calculation below runs.
Trigger: owner "add espreso" (17:02Z); run approval is on the card of 17:05Z. If the owner
picks "Cite only", this file is kept as withdrawn.
Parent: `docs/audits/2026-12-13-metallic-conductance-draft-review.md` §9–§10.

## What is tested

Whether the standard first-principles chain, fed only α, m_e and the ion mass, reproduces
sodium's room-temperature resistivity. This tests density-functional theory, not QOU. QOU's
part is the three numbers; its α differs from CODATA by −0.468 ppm, far below every
tolerance here, so the run is done in Rydberg atomic units, which contain α and m_e
implicitly. Nothing here enters a formal proof.

## No material data in

- Pseudopotential generated here with `ld1.x` from an all-electron Na atom (Z = 11),
  including the 2s2p semicore states. No downloaded or fitted pseudopotential.
- Exchange–correlation: PBE (declared now; no second functional will be tried after results).
- Ion mass: 23 m_p in the atomic-mass input (22.99 u would be the measured value; the 0.8 %
  difference enters only through √M in the phonon frequencies).
- Crystal: bcc, with the lattice constant found by minimising the DFT energy. The bcc
  structure itself is an input (the low-temperature martensitic phase of Na is ignored).

## Procedure

1. `ld1.x`: all-electron Na atom, PBE; generate a norm-conserving pseudopotential with the
   2s, 2p, 3s states in the valence.
2. `pw.x`: equation of state, bcc lattice constant a_DFT.
3. `ph.x`: phonons on a coarse q-grid; `q2r.x`/`matdyn.x` for the dispersion and Debye scale.
4. `epw.x`: Wannier interpolation of the electron–phonon coupling; transport spectral
   function α²F_tr and resistivity ρ(T) in the lowest-order variational (Ziman/Allen) form,
   which includes Umklapp and all phonon branches.
5. Report ρ(295 K) at a_DFT (no thermal expansion).

Grid sizes are set for convergence, with convergence checked by one refinement step;
they are not tuned against the comparison values.

## Comparison values (material data, used only here)

Textbook values, not re-checked against the sources: a(Na, low T) = 4.225 Å; Debye temperature
158 K; ρ(295 K) = 4.77 μΩ·cm.

## Pass criteria (fixed now)

| Quantity | Pass if |
|---|---|
| a_DFT | within 2 % of 4.225 Å |
| ρ(295 K) | within 25 % of 4.77 μΩ·cm |

Known bias, stated now: using the zero-temperature lattice at 295 K stiffens the phonons and
lowers ρ, likely by around 10 %. A failure is reported as a scope-(a) negative of this chain
alone.
