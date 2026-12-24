# Preregistration: four binding questions read with physics hints

**Date:** 2026-12-03 · **Issue:** #11121 · committed before the probe.
All four are **readings**. No measured value enters any computed quantity; AME/CODATA figures
appear only in labelled comparison columns. Nothing is wired.

## R1. Coulomb cell radius c

Production: `E_C ∝ s(A,Z)·Z(Z−1)/(c·A^{1/3})`, `c = q₀²` Conditional (`CellFibreSteps`).

- **R1a, Thomas–Fermi–Dirac (exchange-screened uniform ball).** Replace `Z(Z−1)` by
  `Z² − k Z^{4/3}`, `k = (5/4)(3/(2π))^{2/3}`. For a mirror pair Z → Z+1 this multiplies the
  split by `f(Z) = (2Z+1 − kΔZ^{4/3})/(2Z)`, shape factor held equal (uniform-ball reading).
  **Prediction:** f(Z) ∈ (0.90, 0.94) for Z = 1, 3, 5, 6, 7; spread of the required c across
  the five pairs changes by < 2 % (so it does not fix the A-drift); the ³H required c moves
  from q₀^{2.07} to below q₀^{1.5}.
- **R1b, touching-ball packing (PR #11085).** Nucleus = FCC packing of nucleon balls,
  η = π/(3√2). If the nucleon ball radius is q₀²·λ̄_π then the cell is `c = q₀²/η^{1/3}`.
  **Prediction:** c ≈ 1.36, ³H split below AME by 5–15 %.
- R1c, bar-even fork c = (q₀²+q₀⁻²)/2: listed for the card, split ≈ +21 %.

## R2. G5 by a small explicit isospin-breaking term

**Prediction (exact):** any breaking term built from strand charges with **equal pair weights**
(Coulomb in an s-shell, a quark-mass term) is a function of T_z only, so it is constant on every
T block of a T_z sector and cannot select T (checked as an identity over all charge
configurations for n = 3A strands, A = 1..14). Selection needs pair-dependent (exchange)
weights, i.e. gap A.

## R3. n−p strong unit

The forced flavour cell is 2E₀ ln q₀ per flipped strand (one-body). A two-body isovector term
`Σ_{a<b}(t_z^a + t_z^b) = (n−1)T_z` gives, at n = 3, **exactly ×2** (prediction). This reading
is **not blind**: the required band (×1.9–2.3) was known. Prediction: ×2 does not land in the
band for every EM candidate on record (−0.37, −0.61, −0.72 MeV).

## R4. Exchange sign from Pauli / Majorana

On s-wave two-nucleon states with Pauli antisymmetry, P_σ·P_τ = −1, so (S,T) ∈ {(1,0),(0,1)}.

- **R4a.** The strand swap on flavour gives r(T=0) = 1/3, r(T=1) = 5/9 (corpus). The same swap on
  a spin label gives r(S=1) = 5/9, r(S=0) = 1/3. **Prediction:** under the Pauli map the ruled
  letter V(2)³ (1 − r = h³·r^{q=1}) binds the deuteron (S=1,T=0) more when the deformed label is
  spin: physical sign. Size unchanged (h³).
- **R4b, Majorana / SU(4).** The strand swap acting on spin ⊗ flavour, with each nucleon in the
  symmetric S = T = 1/2 spin-flavour state. **Prediction (exact):**
  ⟨P⟩ = 1/4 + (1/9)S_A·S_B + (1/9)T_A·T_B + (100/81)(S_A·S_B)(T_A·T_B), giving the **same value
  −1/27 in (1,0) and (0,1)**: a spin-flavour-symmetric swap has no isospin preference in the
  Pauli-allowed channels. The Majorana operator P_r = −P_σP_τ is +1 on both.

Checks: C1 f(Z) range; C2 drift spread change < 2 %; C3 R1b split in [−15 %, −5 %];
C4 identity for A = 1..14; C5 ×2 exactly; C6 R4a map; C7 R4b formula and −1/27 degeneracy.
