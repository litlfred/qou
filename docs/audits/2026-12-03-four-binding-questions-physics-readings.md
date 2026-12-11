# Four binding questions read with physics hints

**Date:** 2026-12-03 · **Issue:** #11121 · **Thread:** "Four binding questions"
**Pre-registration:** [`preregistration.md`](../../computations/probes/binding_physics_readings/preregistration.md), committed alone first (`6534c8d6b`).
**Probe:** [`binding_physics_readings_probe.py`](../../computations/probes/binding_physics_readings/binding_physics_readings_probe.py) → `.out.txt`, `binding-physics-readings.result.json`. Exact Fractions (and sympy rationals) for R2, R3, R4; mpmath 50 dps, proton pin, for R1. **9 of 10 preregistered checks held; C2 failed (§1).**

Every statement below is a **reading**. No measured value enters any computed quantity: required-c
values, AME splits and m_n − m_p appear only in comparison columns, copied from the audits named.
No row is wired and no Lean class is added; a Conditional row would need one.

## 1. Coulomb cell radius c

Production: `E_C ∝ s(A,Z)·Z(Z−1)/(c·A^{1/3})`, with `c = q₀² = 1.232052` Conditional on
`CellFibreSteps` (audit 2026-12-03-coulomb-cell-radius-routes §5).

**R1a, Thomas–Fermi–Dirac (exchange-screened uniform ball).** The textbook replacement of
`Z(Z−1)` by `Z² − k Z^{4/3}`, `k = (5/4)(3/(2π))^{2/3} = 0.7636`, removes the exchange hole as a
continuous screening of each charge's own cloud. For a mirror pair it multiplies the split by f(Z):

| pair | Z | f(Z) | required c, Z(Z−1) (comparison) | required c, TFD (comparison) | index in q₀ |
|---|---:|---:|---:|---:|---:|
| ³H / ³He | 1 | 0.9197 | 1.241 | 1.141 | 1.27 |
| ⁷Li / ⁷Be | 3 | 0.9092 | 1.278 | 1.162 | |
| ¹¹B / ¹¹C | 5 | 0.9203 | 1.087 | 1.000 | |
| ¹³C / ¹³N | 6 | 0.9250 | 1.135 | 1.050 | |
| ¹⁵N / ¹⁵O | 7 | 0.9291 | 1.072 | 0.996 | |

- The correction is nearly uniform (0.91 to 0.93), so it **does not remove the A-drift**: the spread
  of required c goes from 19.2 % to 16.7 %. Preregistered C2 said the change would be under 2
  points; it is 2.5 points, so **C2 failed**. The conclusion (no fix of the drift) is unchanged.
- It moves ³H off the ruled value: the ³H pair would want `q₀^{1.27}`, not `q₀^{2.07}`. So the
  near-match of `c = q₀²` to ³H holds **only** under the Z(Z−1) counting. Thomas–Fermi is a
  many-particle approximation and is poor at Z = 1, 2; this is a caution, not a correction.

**R1b, touching-ball packing (PR #11085 geometry, candidate only).** If the nucleon ball has
radius `q₀²·λ̄_π` and the nucleus is an FCC packing (η = π/(3√2)), the cell is
`c = q₀²/η^{1/3} = 1.3618` and the ³H split is **−8.9 %** against AME (comparison).

| option for c | c | ³H split, Z(Z−1) | ³H split, TFD | ⁷Li | ¹¹B | ¹³C | ¹⁵N |
|---|---:|---:|---:|---:|---:|---:|---:|
| q₀², light-cone (ruled, Conditional) | 1.2321 | +0.73 % | −7.4 % | +3.7 % | −11.8 % | −7.9 % | −13.0 % |
| packing q₀²/η^{1/3} | 1.3618 | −8.9 % | −16.2 % | −6.2 % | −20.2 % | −16.7 % | −21.3 % |
| bar-even (q₀²+q₀⁻²)/2 | 1.0221 | +21.5 % | +11.7 % | +25.1 % | +6.4 % | +11.1 % | +4.9 % |

(All split columns are comparisons; per-pair columns use Z(Z−1).) None is forced. The drift
across pairs is the A-law (PR #10975 pressure radius), which none of these readings touches.

## 2. G5 by a small explicit isospin-breaking term

**Exact identity (C4):** a charge term with equal pair weights,
`Σ_{a<b} Q_aQ_b = (Q_tot² − Σ_a Q_a²)/2`, depends only on the number of up strands, i.e. on T_z.
So on a T_z weight space it is a scalar: it shifts every T block equally and **cannot select the
block**. Brute force over all configurations for n = 3..15 strands; closed form for n = 3A.
The same holds for a quark-mass term (one-body, a function of T_z).

So the reading "G5 is decided by a small breaking term, not a new state" **fails** for any
breaking term that sees every pair alike (the s-shell case, which covers ²H, ³H, ³He, ⁴He). A term
that selects T must weight pairs unequally, which is the exchange (space-permutation) content of the
bond operator, i.e. gap A of the gap map. G5 therefore still needs (i) a ruling on the state
(ground state S2 or trace state S1, #11062) and (ii) gap A. Scope (b) for the equal-weight class:
the invariant is that the operator is a function of T_z.

## 3. The n − p strong unit

The forced flavour cell is `2E₀ ln q₀ = 0.88220 MeV` per flipped strand (E₀ = 4.22748 MeV tower).
A two-body isovector breaking term `Σ_{a<b}(t_z^a + t_z^b) = (n − 1)T_z` gives **exactly ×2** at
n = 3, because the flipped strand sits in two of the three pairs (C5). **This reading is not blind:**
the band ×1.9 to ×2.3 was known before it was proposed.

| EM candidate (MeV) | required multiple (comparison) | one-body total | two-body total | two-body vs m_n − m_p (comparison) |
|---|---:|---:|---:|---:|
| −0.370 (shared cell, c = q₀², #11056) | 1.885 | 0.512 | 1.394 | +7.8 % |
| −0.61 (#11085 low) | 2.157 | 0.272 | 1.154 | −10.7 % |
| −0.72 (#11085 high) | 2.282 | 0.162 | 1.044 | −19.3 % |

×2 lands in no arm within 1 %. It is the only multiple with a counting reason; it is not
selected, and nothing is wired.

## 4. The exchange sign: Pauli antisymmetry and the Majorana force

Two-nucleon s-wave states obey `P_r·P_σ·P_τ = −1` with `P_r = +1`, so the allowed channels are the
deuteron (S = 1, T = 0) and the singlet (S = 0, T = 1).

**R4a, which label the letter deforms (C6, exact).** The strand swap's q = 1 ratio in each channel:

| swap acts on | deuteron (1,0) | singlet (0,1) | V(2)³ weight h³·r, deuteron | singlet | binds more |
|---|---:|---:|---:|---:|---|
| flavour (corpus) | 1/3 | 5/9 | 0.00304 | 0.00507 | singlet (wrong) |
| spin | 5/9 | 1/3 | 0.00507 | 0.00304 | **deuteron (physical)** |

Under Pauli the same ruled letter V(2)³ (`1 − r = h³·r^{q=1}`) has the **physical** sign if the
braided two-state label is spin and isospin is fixed by antisymmetry. The sign problem of gap A is
then a question about what the strand's ℂ² carries, not about the letter. The **size** is unchanged:
h³ = 0.0091, the deuteron's ×150 shortfall.

**R4b, Majorana / spin-flavour swap (C7b, exact).** With the swap acting on spin ⊗ flavour and each
nucleon in its symmetric S = T = 1/2 spin-flavour state:

    ⟨P⟩ = 1/4 + (1/9) S_A·S_B + (1/9) T_A·T_B + (100/81)(S_A·S_B)(T_A·T_B)

which is **−1/27 in both** Pauli-allowed channels (31/81 and 7/9 in the other two). The Majorana
operator P_r = −P_σP_τ is +1 on both. So a spin-flavour-symmetric exchange has **no** isospin
preference in s-wave; the sign comes entirely from which label the q-deformation breaks. The 100/81
is (g_A/3)² with g_A = 5/3, the quark-model value.

**Blast radius of R4a, if adopted.** The strand's ℂ² is the flavour label throughout the corpus:
quark charges, the n − p cell, the β-decay word and the isospin blocks of G5 all read it as u/d. A
spin reading of the bond letter would have to coexist with flavour everywhere else. That is an
owner decision, not a correction.

## 5. Not done

- No Lean: the exact facts here are small rational identities (C4, C6, C7b); a Lean class is needed
  only before a Conditional row, and no row is proposed.
- R4 is two nucleons only. ¹⁴C needs the SU(4) (Wigner supermultiplet) bookkeeping on the T3 graph.
- §1 uses a uniform-ball shape for the TFD factor; production's shape factor may differ per Z.

## 6. Reproduce

    PYTHONPATH=computations:tools/qou-substrate/python \
      python3 -u computations/probes/binding_physics_readings/binding_physics_readings_probe.py
