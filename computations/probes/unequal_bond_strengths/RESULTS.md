# Results: unequal pp, nn and pn bond strengths (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 5578fd3832, before `probe.py`). The exact
integer dynamic programme runs in under two minutes; full rows are in `results.json`.

Here r = w_pn / w_like, with w_pp = w_nn = 1. The Coulomb rows use w_pp = 9/10 and w_nn = 1.
"Saturate" means every ground state gives each nucleon exactly three bonds.

## Where ground states saturate

| nucleus | ratios where every ground state saturates | where it fails |
|---|---|---|
| ⁴He | all 11 ratios and all 3 Coulomb rows | none (one 3-factor, K4) |
| ⁸Be | 2/3, 3/4, 1, 4/3; Coulomb at r = 1 | r ≤ 1/2 (10 bonds); r ≥ 3/2 (11 bonds); Coulomb at 3/2 and 2 |
| ¹²C | 1/4 up to 3/2; Coulomb at 1 and 3/2 | r ≥ 2 (17 bonds); Coulomb at 2 |
| ¹⁶O | all 11 ratios and all 3 Coulomb rows | none |

The boundaries are exact ties:
- ⁸Be at r = 3/2: 12 bonds with 8 pn and 11 bonds with 10 pn both weigh 16.
- ⁸Be at r = 1/2: 12 bonds with 8 pn and 10 bonds with 4 pn both weigh 8.
- ¹²C at r = 2: 18 bonds with 16 pn and 17 bonds with 17 pn both weigh 34.

A non-saturated ground state leaves a nucleon with an empty port pair. It does so to
swap like bonds for more pn bonds (r large) or fewer (r small).

## pn bonds in the ground state

| nucleus | pn bonds in cluster | uniform r = 1 mean | r < 1 | r > 1 (saturated) |
|---|---:|---:|---:|---:|
| ⁸Be | 12 | 8 | 8 | 8 |
| ¹²C | 22 | 11444/909 ≈ 12.59 | 8 | 16 |
| ¹⁶O | 32 | 16 | 8 | 24 |

Once r ≠ 1, the ground state is the 3-factor with the most pn bonds (r > 1) or the
fewest (r < 1), up to the thresholds above. In ¹⁶O at r > 1, 24 of its 24 bonds are pn:
the ground state is a pn-only 3-factor. The Coulomb split alone, at r = 1, gives the same
result in ¹²C and ¹⁶O, because weakening pp breaks the tie in favour of pn.

## Added after the run: production's own ratio

This was not preregistered. It was found after the run, so it is reported separately.

Production already gives each bond kind its own energy. In
`binding_block_multiplicative.predict_binding` the edge term is
d_k = F(1) − F(V_k), with V_pp = V_nn = μ₊ (isospin triplet) and V_pn = μ₋ (singlet).

At the proton q₀ under production's `canonical_sign=True`, d_pn/d_pp = 3.3139472878.
(With `canonical_sign=False` it is 2.1995.)

The probe brackets it with r = 331/100 and 332/100. Both give the same answer:

| nucleus | ground state at production's ratio |
|---|---|
| ⁴He | saturates (6 bonds) |
| ⁸Be | 11 bonds, not 12; 10 pn |
| ¹²C | 17 bonds, not 18; 17 pn (all of them) |
| ¹⁶O | saturates (24 bonds, all pn) |

So, read additively with production's own bond energies, ⁸Be and ¹²C do not fill all
six ports. Production itself does not optimise a bond placement: it sums over every
edge with the 3/geomean(eff) cap. This finding is about the port-placement reading in the
conjecture, not about production's numbers.

## Predictions

- **U1** (r = 1 saturates): passes.
- **U2** (saturation for 1/2 < r < 2 and in the Coulomb rows): **fails**, at ⁸Be only. ⁸Be
  stops saturating at r = 3/2, inside the window, and in the Coulomb rows at 3/2 and 2.
  ⁴He, ¹²C and ¹⁶O pass.
- **U3** (some nucleus fails at r = 4 or 1/4): passes. ⁸Be fails at both; ¹²C fails at 4.
- **U4** (r > 1 raises pn above the uniform r = 1 mean): passes in ¹²C (16 > 12.59) and
  ¹⁶O (24 > 16). It does not hold in ⁴He and ⁸Be, where every 3-factor has the same pn
  count (4 and 8). There it is equal, not higher.

## What this means

- Saturation (P2) under equal energies does not extend to every physically expected
  strength ratio. The deuteron and isospin direction is r > 1. Along it, saturation
  holds in ¹⁶O at every ratio tested. In ¹²C it holds below r = 2 and in ⁸Be below 3/2.
- Production's own bond energies give pn/like = 3.31. At that ratio ⁸Be and ¹²C do not
  saturate (post hoc; see above). So, within this reading, the saturation premise P2 and
  production's isospin bond energies do not agree at ⁸Be and ¹²C.
- No general sufficient condition was found. The alternating-path bound holds only for
  paths that add 2 bonds and remove 1, and ⁸Be breaks below that bound's ratio of 2.
  So there is no Lean theorem in this PR.

Scope (a): additive bond energies, production cluster, production p/n placement, A ≤ 16.
Nothing wired; the conjecture block is unchanged.
