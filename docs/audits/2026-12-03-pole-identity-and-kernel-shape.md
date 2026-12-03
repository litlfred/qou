# Pole identity and kernel shape for the type-B / Jucys–Murphy n–p kernel (2026-12-03)

Issue #10910. Follow-up to `2026-12-03-typeb-boundary-pair-kernel.md` §6 (the pole strand). Two
questions: does a ruled corpus object play the pole and fix its state (A), and is the kernel shape
forced (C)? The energy unit is out of scope here. Everything is exact over Q(q) with sympy; numbers
are display values at q = 111/100. There are no empirical inputs. Dimensionless throughout; the
static value of V³ n − p is −2/3.

| | pre-registration (committed first) | probe and output |
|---|---|---|
| A | `computations/probes/np_splitting/np_pole_identity_preregistration.md` (`6eeaf4561`) | `np_pole_identity_probe.py`, `.out.txt` (`525a33cac`) |
| C | `computations/probes/np_splitting/np_kernel_shape_preregistration.md` (`69b9ed860`) | `np_kernel_shape_probe.py`, `.out.txt` |

## A. Which corpus object is the pole?

**Candidates, read from the corpus.**

- **The siblings' four-strand hydrogen element** (audit `2026-11-21-neutron-heavier-sign.md`). Its
  capture σ₂σ₁σ₀σ₀σ₁σ₂ is the electron strand winding once round the three proton strands, which is
  a pole winding. The ruled functional traces the electron strand
  (`np_hydrogen_flavour_split_preregistration.md`), so the pole state is fixed: summed. The placement
  is not fixed. With the proton on strands 0–2 the electron is a right-end pole, and the mirror puts
  it on the left. That audit labels placement as not derived; the proton-left placement is the one
  that keeps its t_n/t_p = q⁻².
- **The γγ lepton-pair extra loop** (owner ruling 2026-11-21). Nothing in its pre-registration or
  ruling says it winds round a nucleon strand, so the corpus gives it no pole role. Not computed.
- **The electron σ₀σ₁σ₀ as a three-strand pole.** This is not tested. It needs six strands, and a
  choice of how a three-strand cable winds round the nucleon, which is itself not ruled.

**Result** (right pole: J′₃ = σ₂², J′₂ = σ₁J′₃σ₁, J′₁ = σ₀J′₂σ₀). Both placements satisfy the
type-B relations, commute with K_q, give the static limit for every word, and give 7 distinct n − p
over the 7 words. V³ n − p at q = 111/100:

| pole state | left pole (§6) | right pole (hydrogen, proton left) |
|---|---|---|
| u | −0.635347 | −0.659160 |
| d | −0.767348 | −0.782259 |
| **summed (traced)** | **−0.694484** | **−0.714309** |

Left and right differ identically in q for every state, so prediction 2 held.

**Reading.** The hydrogen electron strand is the only ruled object that acts as a pole, and it fixes
the state (traced). The remaining choice drops from a three-way state choice spanning ±10 % to a
two-way placement choice: −0.6945 vs −0.7143, 2.9 % apart. The corpus's own preferred placement gives
−0.714309 (+7.1 % over −2/3). That preference is labelled, not derived, so this is not yet a
parameter-free n − p. Scope (a).

## C. Is the kernel shape forced?

Six q-deformations of 2 Σ Q_aQ_b were fixed in advance:

| id | pair term |
|---|---|
| K1 | J_aJ_b⁻¹ + J_bJ_a⁻¹ (the proposal) |
| K2 | J_aJ_b + J_a⁻¹J_b⁻¹ |
| K3 | (J_a + J_a⁻¹)(J_b + J_b⁻¹)/2 |
| K4 | J_a + J_b |
| K5 | J_a⁻¹ + J_b⁻¹ |
| K6 | A_ab + A_ab⁻¹, where A_ab is the pure-braid monodromy of strands a, b |

The content form q^{2(c_a−c_b)} + q^{−2(c_a−c_b)} is K1 itself, because JM eigenvalues on seminormal
vectors are q^{2c}.

V³ n − p at q = 111/100:

| case | K1 | K2 | K3 | K4 | K5 | K6 |
|---|---|---|---|---|---|---|
| type A (k = 1) | −0.692956 | −0.705699 | −0.699327 | −0.776197 | −0.589515 | −0.681241 |
| left pole summed | −0.694484 | −0.808112 | −0.751298 | −0.898027 | −0.517584 | −0.681241 |
| right pole summed | −0.714309 | −0.753479 | −0.733894 | −0.820058 | −0.579164 | −0.681241 |

**What the structural checks do.**

1. **K4 and K5 are excluded by a structural reason, not a fit.** On the 3-cycle words σ₀σ₁ and σ₁σ₀
   the denominator Tr(K_q Π_s X) vanishes at q = 1, since a 3-cycle fixes no uud or udd state. So the
   q → 1 readout is 0/0 and depends on the first-order term of the kernel. K4 and K5 have a nonzero
   term linear in h and miss the static value there. The bar-symmetric kernels (K1, K2, K3, K6)
   start at h² and recover it. Pre-registered prediction 1 ("every candidate gives the static
   limit") failed for K4 and K5. Prediction 3 (bar symmetry prunes K4 and K5) held, and it now has a
   mechanism.
2. **Bar symmetry does not select K1.** K1, K2, K3 and K6 all pass. Their V³ n − p spans 0.0245
   (type A), 0.127 (left pole) and 0.072 (right pole). The pole cases spread more than K1 deviates
   from −2/3. No pair of them agrees identically in q.
3. **K6 is the only candidate that commutes with the nucleon Hecke action and the sector projectors.**
   So it is the only one fully invariant under the readout's symmetries. It is word-independent
   (1 distinct value over the 7 words), pole-independent, and has the closed form

       n − p = −(q⁴ + 1)/(3q²) = −(q² + q⁻²)/3     (−0.681241 at q = 111/100, +2.2 %).

   That is the static −1/3 times the pair-monodromy trace q² + q⁻². An invariance criterion therefore
   picks K6, but K6 removes exactly the word dependence the proposal wanted. The word-dependent
   kernels (K1, K2, K3) are each one choice among several.

**Verdict.** The shape is a choice. Bar symmetry, which has a mechanism (the 0/0 limit on 3-cycle
words), cuts six candidates to four. Full Hecke invariance cuts those to one, K6, which is
word-independent. K1 is not singled out by any tested property. Scope (a): this is about these
candidates and these checks, not a claim that no criterion could select K1.

**Corpus relation.** The hadron-level monodromies already in the corpus are the KZ β_AB² in H₆(q)
(`np_gaudin_pair_charge_preregistration.md`, audit 2026-11-21 §28: pp = nn identically) and the
charge-line monodromy t^{2Q_AQ_B} (`PairMonodromySymmetry.lean`, `HadronChargeLineCoulomb`). K6 is
the strand-level analogue inside one nucleon. A grep for its closed form finds no earlier occurrence.

## D. Does the electron couple only through EM (the Cartan part)?

Owner question, 2026-12-03 13:32Z. Pre-registration `np_electron_cartan_only_preregistration.md`
(`a9d95e97c`, before the probe). Probe and output: `np_electron_cartan_only_probe.py`, `.out.txt`.
Exact rationals at q = 111/100 and q = 3/2. The kernel is K1, halved so that the static value is
−1/3.

**1. In the ruled hydrogen element the electron does more than EM.** The electron–quark crossing
uses the same Jimbo Ř as quark–quark crossings, and its monodromy has an off-diagonal part:

    Ř² (ud, du block) = [[1, h], [h, (q⁴ − q² + 1)/q²]],  h = q − q⁻¹.

The entry h swaps the electron strand's u/d label with the quark's. That is a flavour exchange
between a lepton and a quark, not a Coulomb coupling. It exists only because the electron strand
carries the quark's two-state label. So the corpus does not show that nothing but EM touches the
electron; as modelled now, it is false.

**2. Making the coupling Cartan-only breaks the boundary.** Two diagonal versions were tested:

- W: the Cartan factor of the R-matrix monodromy, diag(q², 1, 1, q²), with the electron traced;
- E: the EM line, with the electron a spectator of charge −1, giving diag(t^{−4/3}, t^{2/3}) on the
  adjacent quark (the §31 hadron charge line, t free).

Both commute with K_q and the sectors, as expected. Neither satisfies the type-B relation
T₀σT₀σ = σT₀σT₀ (at either q; for E at generic t). That matches §1 of the type-B audit: diagonal,
non-scalar boundaries are not type-B representations of the Jimbo Ř. A Cartan-only electron is
therefore not a pole in the type-B sense.

**3. The side still matters, and not because of the electron.** V³ n − p, halved, at q = 111/100:

| coupling | left | right |
|---|---|---|
| W (weight Cartan) | −0.344435 | −0.347761 |
| E at t = 1 (electron fully decoupled) | −0.346478 | −0.349400 |
| ruled pole, summed (§A, halved) | −0.347242 | −0.357155 |

At t = 1 the electron does nothing at all, yet left and right still differ. The reason is the
Jucys–Murphy chain itself: starting it at the left end (J₁ = 1, J₂ = σ₀², …) or at the right end
(J₃ = 1, J₂ = σ₁², …) gives different elements, and the kernel K1 depends on which. So restricting the
electron to EM cannot make the side irrelevant. The side lives in the kernel's anchoring. Only K6,
the pair-monodromy kernel of §C, does not depend on an end; it gives the same −(q⁴+1)/(3q²) for
every word and placement.

E adds the free coupling t on top: n − p depends on t on both sides, with no corpus value for t
(§31; §37 shows a unitary t gives no real energy).

**Predictions.** 1 held. 2 held. 3 held. 4 held. 5 half held: E depends on t, but at t = 1 it equals
the type-A value only on the left. The right-anchored chain gives a different type-A value, which is
the finding of point 3.

**Reading.** "Only EM touches the electron" is a modelling choice the corpus has not made. Making it
would mean giving the electron strand no quark label, as in E. That removes the lepton–quark flavour
swap and keeps the electron charge, but it is no longer a type-B boundary, and it leaves t free. It
does not settle the side, because the side dependence sits in the JM kernel's anchoring. The one
kernel without it is K6, which also has no word dependence. Scope (a).

## What would change these

- A: a ruling or derivation of which side the electron sits on in the hydrogen element. That would
  make the right- or left-summed value parameter-free (still dimensionless).
- C: a corpus reason to drop Hecke invariance but keep JM-diagonal form, plus a reason within the
  JM-diagonal family to pick K1 over K2 and K3.

Neither supplies the energy unit; the ~20× EM unit gap of the parent audit is untouched here.

## Verification

```sh
python3 -u computations/probes/np_splitting/np_pole_identity_probe.py
python3 -u computations/probes/np_splitting/np_kernel_shape_probe.py
```

Outputs are committed beside the scripts. Not a Lean result.

Corpus search: `docs/audits` (the 2026-11-21 neutron audit and the 2026-12-03 type-B audit),
`computations/probes/np_splitting`, `qbeta_gg_lepton_pair`, and a grep for "monodromy" and for the K6
closed form. corpus_search step 0, the library tiers and beans were not run.
