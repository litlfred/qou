# Result: derivation tests for ProtonQCGSpinFlavourState

Pre-registration: `PREREGISTRATION.md` (commit ab7c38d64, pushed before the probe ran).
Producer: `qcg_state_derivation_probe.py`, exact sympy over Q(q^{1/2}); output in `result.txt`.

## Summary
The conjecture has two halves, and they come out differently.
- **The state is derived** from one structural postulate. It is not chosen.
- **The undeformed axial operator is not consistent with the deformation.** It is not a
  q-tensor operator, and the -0.51 % figure depends on which member of the proton doublet
  it is evaluated on. Averaged over the doublet, the result is worse than the classical 5/3.

## Test 1: the state (all three predictions held)
Joint fixed spaces in (spin^3) (x) (iso^3), exact rank at q = 1, 2, 3/2:

| diagonal braid action | q = 1 | q = 2 | q = 3/2 |
|---|---|---|---|
| mirror, Ř_i^spin (x) (Ř_i^iso)^{-1} | 20 | 20 | 20 |
| same chirality, Ř_i^spin (x) Ř_i^iso | 20 | 0 | 0 |

So the classical condition "symmetric in spin-flavour" (dim Sym^3 C^4 = 20) has exactly one
lift to H_3(q): the mirror one. The same-chirality lift has no solutions at q != 1. The
reason is Schur's lemma: a mirror-fixed vector is an H_3(q) intertwiner between the isospin
and spin multiplicity spaces, while a same-chirality-fixed vector would intertwine an
H_3(q) module with an H_3(q^{-1}) module, and there are none.

The #10904 proton vector is mirror-invariant, and it is the only mirror-fixed vector that
is a spin and isospin highest weight of weight (1/2, 1/2). Its weights 1/sqrt(2) are forced
(the vector is the identity element of Hom_{H_3}(S^(2,1), S^(2,1)) in an orthonormal
Gelfand–Tsetlin basis).

**Postulate this rests on:** spin-flavour statistics is invariance under the mirror diagonal
braid action (spin braided by σ_i, isospin by σ_i^{-1}). This is a postulate, not a theorem
of the corpus. It is the only lift that has solutions, which is a reason to adopt it, but the
corpus does not yet derive it from the nucleon braid words.

## Test 2: the axial operator O = Σ_i σ_z^(i) τ_3^(i)
- **2a (held).** ad_q(E)^2 O = 0 at q = 1 and != 0 at q = 2. O is not a pure rank-1 q-tensor
  operator in spin, so there is no q-Wigner–Eckart reduced matrix element to call g_A.
- **2b (held).** The per-site expectations differ:

  | site i | <p|σ_z^(i) τ_3^(i)|p> at q0 | g_A if transported from site i (3<X_i> × depletion) |
  |---|---|---|
  | 1 | 0.518131 | 1.16999 |
  | 2 | 0.558792 | 1.26181 |
  | 3 | 0.608889 | 1.37494 |

  The #10904 value is the plain sum, 1.26891. A braid-covariant "one-body" operator built
  by transporting a single-site operator with the mirror braid gives 1.170 to 1.375,
  depending on the anchor site.
- **2c (FAILED, my prediction was wrong).** I predicted |G| would be the same on all four
  (m_s, m_t). Flipping both spin and isospin preserves it; flipping one does not:

  | state | G exact | G(q0) | g_A | vs PDG 1.2754 |
  |---|---|---|---|---|
  | p, m_s = +1/2 (the #10904 value) | 3 - 4/[3]_q | 1.685813 | 1.26891 | -0.51 % |
  | p, m_s = -1/2 (sign flipped) | (s^16-4s^12-9s^8-4s^4+1)/(s^16+2s^12+3s^8+2s^4+1), s = q^{1/2} | -1.618939 | 1.21858 | -4.46 % |
  | doublet average | | | 1.24375 | -2.48 % |
  | classical 5/3 (main) | | | 1.25450 | -1.64 % |

  Both members are exactly -5/3 and +5/3 at q = 1. So with the undeformed operator, g_A at
  q != 1 depends on the spin projection of the proton. The -0.51 % comes from the spin-up
  member only. The doublet average is worse than the classical value.

## Test 3: magnetic moment ratio (no-fit check)
With the same state and undeformed charges, μ_p/μ_n = (1 + 3G)/(1 - 3G) on the spin-up member:
-1.49292 vs CODATA -1.45990, +2.26 % (classical -3/2: +2.75 %). As pre-registered, this is
fixed by G once the formula is written, and it inherits the m_s-dependence of Test 2c, so it
is not independent support.

## Test 4: what the remaining g_A gap needs
G_required(q0) = 1.694429. The spin-up G(q0) = 1.685813 supplies 69.0 % of (G_required - 5/3).
No candidate was fitted to the remainder.

## Status
- Scope (a) throughout. Nothing scored changes in this PR.
- The state half of ProtonQCGSpinFlavourState can be replaced by the mirror-invariance
  postulate (structural, checkable).
- The operator half is the weak point. Before the -0.51 % row is trusted, the axial operator
  has to be a q-tensor operator of rank (1,1). The natural next probe (to be pre-registered
  separately) is the rank-(1,1) projection of O under the q-adjoint action, which makes g_A
  independent of m_s by q-Wigner–Eckart. Its value is not known yet.
