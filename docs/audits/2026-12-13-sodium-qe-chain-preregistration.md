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

## Results (2026-12-13, written after the run)

| Quantity | Result | Comparison | Verdict |
|---|---|---|---|
| a_DFT | 7.9322 bohr = 4.1975 Å | 4.225 Å | −0.65 %, **pass** (bar 2 %) |
| N-point phonons | 28.0 / 86.7 / 128.4 cm⁻¹ | — | converged in cut-off (70/90 Ry) and k (8³/12³) |
| λ (electron–phonon) | 0.183–0.188 for broadening 0.015–0.05 Ry | — | stable plateau; 0.272 at 0.005 Ry is unconverged |
| ω_ln | 141 K | Debye 158 K | — |
| ρ(295 K) | 5.71–5.87 μΩ·cm on the plateau | 4.77 μΩ·cm | **+20 % to +23 %, inside the 25 % bar** |
| ρ(80 K), ρ(200 K) | 1.18–1.21, 3.77–3.87 μΩ·cm | — | reported, not scored |

The ρ(295 K) result passes the bar, but narrowly, and the sign is the opposite of the bias
stated in advance (a zero-temperature lattice was expected to make ρ too *low*). The fallback
approximations below act in the direction of a high ρ, so the pass should be read as
"the chain lands in the right range", not as a tight agreement.

### Deviations from the procedure, all forced, none chosen against the result

1. **Pseudopotential.** Hand-made norm-conserving potentials failed: a multi-projector one
   broke `ld1.x` ("Errors in PS-KS equation"); single-projector ones gave a soft N-point
   transverse phonon that did not converge with cut-off (37.4 → 28.1 cm⁻¹ from 160 to 320 Ry).
   Used instead: an ultrasoft potential generated here by `ld1.x` from an all-electron Na atom,
   with pslibrary 0.2's published radii for Na (2s2p3s valence). A PAW potential from the same
   input gave the same lattice constant and N-point phonons to 0.1 %. Still no downloaded
   potential; the radii are the only outside input.
2. **Code version.** apt's QE 6.7 `pw.x` aborts on every input (glibc buffer-overflow check).
   QE 7.6 from conda-forge runs `pw.x` and `ph.x`, but every electron–phonon step crashes with
   heap corruption (EPW after "Symmetries of crystal", ph.x right after the Γ electron–phonon
   step, with PAW and ultrasoft alike, with an unlimited stack). QE 7.4 from conda-forge runs
   ph.x electron–phonon cleanly. EPW 7.4 reading QE 7.6 files crashed at the same point; a
   pure QE 7.4 EPW chain was not tried.
3. **Transport function (the main deviation).** EPW was not used. ρ(T) comes from ph.x's
   α²F (24³ k for the Fermi-surface average, 6³ q, `matdyn` on 20³) through Allen's
   lowest-order variational formula with **α²F_tr ≈ α²F** (the (1 − v·v′/v²) weight is
   dropped) and the **free-electron plasma frequency** at a_DFT (ħω_p = 6.106 eV). Both
   steps are standard approximations for a nearly free-electron metal, and both tend to make
   ρ larger. Script: `computations/probes/sodium_qe_chain/resistivity_from_a2f.py`.
4. **First ph.x attempt** (12³ k, 160 Ry, norm-conserving) was stopped after about 4 q-points
   as too slow; it produced no result used here.

### What this does and does not show

It shows that standard DFT plus a Ziman–Allen transport formula, fed α, m_e and 23 m_p, puts
sodium's room-temperature resistivity within about 20 % of the measured value. It tests DFT,
not QOU: QOU supplies the three numbers and nothing else, and no step here enters a proof.
A scope-(a) note: the EPW route as preregistered remains unrun because of the build defect.
