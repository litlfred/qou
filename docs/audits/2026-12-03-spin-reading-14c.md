# The spin reading of the bond letter, tested on ¹⁴C and ¹⁴N

**Date:** 2026-12-03 · **Issue:** #11121 · **PR:** #11125 · owner card (~22:18Z): *"Test spin reading on 14C"*.
**Pre-registration:** [`preregistration.md`](../../computations/probes/spin_reading_14c/preregistration.md), committed alone first (`1c1c26e8c`).
**Probe:** [`spin_reading_14c_probe.py`](../../computations/probes/spin_reading_14c/spin_reading_14c_probe.py) → `.out.txt`, `spin-reading-14c.result.json`; first run kept as `.run1.out.txt`. mpmath 50 dps Lanczos with residual bound (the scipy seed is a seed only).

A **reading**. Nothing is wired. κ* = 1.2084 MeV and the literature spins and isospins are comparison columns only.

## 1. The reading

The ruled bond letter V(2)³ deforms a two-state label on each strand. Read as flavour it gives
w(T=0) = 0.0034676 < w(T=1) = 0.0079585 (wrong sign; edge witness, PR #10965). The spin reading lets
the same letter act on spin, so w(S) = w_flav(T = S) by the identical algebra, and isospin enters only
through Pauli antisymmetry of a bonded pair in a relative s-wave (P_σP_τ = −1: (S,T) = (1,0) or (0,1)).

- **Model (i):** each bond's isospin channel inherits its Pauli partner's spin weight,
  w'₀ = 0.0079585, w'₁ = 0.0034676. This is an isospin antiferromagnet, solved exactly for A = 14.
- **Model (ii):** spin ⊗ isospin sites; each bond acts on the Pauli-allowed (SU(4)-antisymmetric)
  pair space with the spin weights, symmetric pairs get 0. Exact for A = 2, 3, 4 (complete graph) and
  A = 6, 8 (T3 graph).

## 2. Results

**¹⁴C and ¹⁴N (model i), P1 and P2 held:**

| graph | ¹⁴N T | ¹⁴C T | gap | κ_eff (MeV) | κ_eff / κ* (comparison) |
|---|---:|---:|---:|---:|---:|
| T3 Möbius ladder (21 bonds) | 0 | 1 | 0.58379 | 0.005542 | 0.0046 |
| chain (13 bonds) | 0 | 1 | 0.24623 | 0.002337 | 0.0019 |

The sign is now physical: ¹⁴N is T = 0 and ¹⁴C is T = 1, as observed (comparison), and the isospin
term has the right sign. The size is about **220 times short** on T3, because the weight difference
is still of order h³.

**Small nuclei (model ii):** the ground state of every T_z sector has T = |T_z|, and model (i) gives
the same T in every sector (P4 held). ²H is S = 1, T = 0. But the **spin** of the ground state is
wrong from A = 6 on:

| A | graph | ground at T_z = 0: (S, T) | literature ground J^π, T (comparison) |
|---|---|---|---|
| 2 | complete | (1, 0) | ²H 1⁺, 0 |
| 3 | complete | (½, ½) | ³H/³He ½⁺, ½ |
| 4 | complete | (0, 0) | ⁴He 0⁺, 0 |
| 6 | T3 | **(3, 0)** | ⁶Li 1⁺, 0 |
| 8 | T3 | **(4, 0)** | ⁸Be 0⁺, 0 |

The bond favours spin-1 pairs, and on distinct sites nothing stops the spins from aligning, so the
ground state becomes a spin ferromagnet (S = A/2). In the s-shell (A ≤ 4) Pauli blocking prevents
this, which is why ²H to ⁴He come out right.

So the spin reading **moves the wrong sign from isospin to spin**. It fixes ¹⁴C/¹⁴N isospin and
breaks the spin of every nucleus beyond the s-shell (model ii; ¹⁴N itself is beyond exact reach here,
4¹⁴ states, but A = 6 and 8 already show S = A/2). Scope (a): this is the site model; a spatial
p-shell with its own antisymmetry could change it, and nothing here excludes that.

**P3:** the T pattern held in every sector. In the first run four sectors (A = 6 T_z = 1, A = 8 T_z =
0, 1, 2) stopped at residuals 1e-21 to 1e-24, above the preregistered 1e-30, so P3 was recorded FAIL
(`.run1.out.txt`). Run 2 adds Lanczos restarts only (no change to the model or the thresholds); every
sector then reaches a residual of at most 8.0e-32, and P3 passes. All four predictions hold (4/4,
`.out.txt`). The spin values are the same in both runs.

## 3. What this means for the card

- The spin reading gives the right isospin for ¹⁴C/¹⁴N but the wrong spin for A ≥ 6 on the site
  model, and the size stays about 220 times short. It does not close gap A.
- Spin-flavour together (Majorana-type, PR #11125 §4) has no preference; flavour alone has the wrong
  isospin sign; spin alone has the wrong spin sign beyond the s-shell. In this site model **no
  assignment of the V(2)³ letter to a label gives both signs right**. A letter with an order-h⁰
  exchange, or a spatial shell structure, is still needed.

## 4. Ruling

Owner card answer (2026-12-03 ~22:41Z): *"Record the negative (default)"*. The spin reading is recorded
here as a negative reading. The letter stays V(2)³ read on flavour, and gap A stays open: it needs a bond
letter with an exchange at order h⁰. The spatial p-shell test (option B) was not run and is kept as an
alternative in a bean.

## 5. Amendment (2026-12-04): p-shell test

Option B was run (bean `qou-1n5o`, issue #11181): [`2026-12-04-pshell-exchange-sign.md`](2026-12-04-pshell-exchange-sign.md).
In a 0p shell with full antisymmetry the spin reading gives ⁶Li (L, S, T) = (0, 1, 0), ⁸Be (0, 0, 0),
¹⁴N (0, 1, 0) and ¹⁴C (0, 0, 1), and T = |T_z| with S ≤ 1 for every A = 5 to 16. The A ≥ 6 spin failure in §2
was an artefact of the site model. The size is unchanged (¹⁴N T = 1 − T = 0 gap 0.019 MeV, 122 times short),
so gap A stays open. The ruling in §4 is not changed by this amendment.
