# G5: which isospin block does a nucleus occupy?

2026-12-03. Preregistration: `computations/probes/isospin_ground_block/preregistration.md`,
committed alone first (`85ccb899c`). Probe: `isospin_ground_block_probe.py` in the same directory,
witness `isospin-ground-block.witness.json`. Lean: `QOU/Nuclear/IsospinGroundBlock.lean`.

## Answer

**G5 is not derivable from the current rulings.** It is equivalent to choosing a *state* for the
nucleus, and the three candidate states disagree:

| state principle | block it selects | status |
|---|---|---|
| S1, the ruled convention-D Markov state, conditioned on T_z | a mixture weighted by multiplicity f^λ; its most likely block is **above** the lowest for every light and mid nucleus near the valley | derived (Lean `twoRowMult_step_lt_iff`, exact probe). Scope (b) |
| S2, ground state: least orientation-free twist energy | **always the lowest block T = \|T_z\|** | conditional on the conjecture class `TwistGroundState` (no instance); `occupied_eq_lowest` |
| S3, thermal between them, p_T ∝ f^λ·s_T^{−b} | lowest block iff b ≥ b*, b* ≈ 1.9 to 2.6 for N = Z nuclei | probe only; b is not derived |

So the lowest-block reading used for the ¹⁴C T(T+1) term (#10932, #10954) is the **ground-state**
reading S2. It is not the trace state that every other readout in the corpus uses. Which of the two
a nucleus is, is a ruling for the owner, not a theorem. Nothing is wired; no row moves.

## S1: the ruled Markov state does not occupy the lowest block

The convention-D trace is the K-twisted trace, K = diag(q, q⁻¹) per strand
(`QuarkState/OverStrandWeight.markov_z_eq_zD`). K^{⊗n} is the scalar q^{2T_z} on the T_z weight
space, so the state conditioned on T_z is uniform there. The weight space is the sum of the Hecke
irreps of the blocks T ≥ |T_z|, so block T has probability f^λ / C(n, n/2 − |T_z|). This is why
#10954's weight-space trace carried no isobar split.

Lean (exact, sorry-free target): with b the second row and t = 2T,

    f(T+1)·(t+1)(b+t+2) = f(T)·b(t+3),       f(T+1) > f(T)  ⇔  t(t+3) < 2(b − 1).

So the lowest block is not the most likely one whenever t₀(t₀+3) < 2(b₀ − 1). At n = 3A this is
roughly (N − Z)² < 3A. Exact table (probe, both levels):

| nucleus | n | 2\|T_z\| | S1 most likely 2T | S1 share of lowest block | S3 b* | S3 most likely 2T at b = 1 |
|---|---:|---:|---:|---:|---:|---:|
| ²H | 6 | 0 | 2 | 0.25 | 2.08 | 2 |
| ³H, ³He | 9 | 1 | 3 | 0.333 | 0.21 | 1 |
| ⁴He | 12 | 0 | 2 | 0.143 | 1.94 | 2 |
| ¹⁴C | 42 | 2 | 6 | 0.130 | 0.39 | 2 |
| ¹⁴N | 42 | 0 | 6 | 0.045 | 2.41 | 2 |
| ³⁴Cl | 102 | 0 | 10 | 0.019 | 2.54 | 2 |
| ⁵⁶Fe | 168 | 4 | 12 | 0.057 | 0.21 | 4 |
| ²⁰⁸Pb | 624 | 44 | 44 | 0.134 | 0 | 44 |

(n = 3A rows; the n = A rows are in the witness and show the same pattern.) Lean instances:
`n14_markov_lowest_not_mode` (¹⁴N, n = 42) and `pb208_markov_first_step_falls` (²⁰⁸Pb, n = 624).
Preregistered predictions S1 held: the ratio identity is exact at every row, the mode is the
lowest block exactly when the first step falls, and ²⁰⁸Pb is the boundary case predicted.

## S2: the ground-state reading gives the lowest block, conditionally

The twist content sum on the block with second row k is c(n, k) = C(n,2) − k(n − k + 1), equal to
the corpus content sum (`twistContent_eq_contentSum`), strictly decreasing in k and ≥ 0 for n ≥ 4.
So the orientation-free twist scalar q^{2c} + q^{−2c} rises strictly with T (`twistScalar_strictAnti`,
from the corpus `barEven_strictMono`).

The class `TwistGroundState` holds the two premises that are **not** derived:

- **G5a:** the nucleus's energy rises strictly with that scalar. This says the nuclear operator
  contains Φ + Φ⁻¹ and reads it with the ruled log-law sign. It is the "nuclear word contains the
  twist" half of G5, still open.
- **G5b:** the nucleus occupies a block of least energy in its weight space. This is a ground-state
  principle, and S1 shows it is not the trace state.

`occupied_eq_lowest` derives T = |T_z| from them. `lowest_minimises_twistScalar` shows the premises
are compatible. Under the owner rule this could back a Conditional row only; nothing is wired.

## S3: the thermal interpolation needs an underived temperature

p_T ∝ f^λ·s_T^{−b} with b = β·α dimensionless; b = 0 is S1, b → ∞ is S2. b* is the least b at
which the lowest block is the most likely. Predictions held: b*(¹⁴N) = 2.41 > 1, and b = 1 (the
trace of (Φ + Φ⁻¹)⁻¹ in the Markov state) puts ¹⁴N in T = 1, not T = 0. No b is derived, so S3
does not settle G5. b* is reported, not used.

## Comparison (after computing; not fed back)

- **S2 (lowest block)** gives T = 0 for every N = Z nucleus. Literature ground states of the
  odd-odd ³⁴Cl, ⁴²Sc, ⁴⁶V, ⁵⁰Mn and ⁵⁴Co are 0⁺, T = 1 (superallowed emitters), while ¹⁴N, ²H and
  the even-even N = Z nuclei are T = 0. So S2 alone misses the odd-odd N = Z cases above A ≈ 30;
  those need a pairing term that the twist does not carry. Scope (a).
- **S3 at b = 1** happens to give T = 1 for every N = Z nucleus and T = |T_z| otherwise. That
  matches the odd-odd cases above but fails ²H, ⁴He, ¹²C, ¹⁴N, ¹⁶O and ⁴⁰Ca (all T = 0). Not
  adopted: choosing b against these rows would be a fit.

## What would close G5

1. A ruling on the state: ground state (S2) or trace state (S1). If ground state, G5b becomes a
   stated principle and the class premise becomes a ruling rather than a conjecture.
2. G5a: a derivation that the nucleus's operator contains the twist, at level n = 3A or n = A.
3. Even then, the odd-odd N = Z rows need a term beyond the twist.

## Verification

- Probe: 7/7 preregistered checks PASS; exact integers for f^λ and c, mpmath (60 dps) for q powers
  at the proton-pinned q₀.
- Lean: lean-direct `-DautoImplicit=false -s 65536` exit 0 after a cone rebuild, no `sorry`; `#print axioms` on all 8 headline declarations shows propext, Classical.choice, Quot.sound only.
