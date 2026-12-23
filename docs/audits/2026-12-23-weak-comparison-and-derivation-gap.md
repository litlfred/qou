# Weak couplings: what to compare with, and what is still assumed (2026-12-23)

Beans qou-wk5c, qou-j0m5. ACCURACY.md section 5.1, row 5. No number, block or conjecture is changed. The
moment-ratio row's citation is corrected (section 2; owner, 2026-12-23).
Lean: `QOU/StandardModel/WeakComparisonGap.lean`. Probe: `computations/probes/weak_comparison_gap/`
(preregistered; not blind, because three of its values had been estimated by hand first).

## 1. The comparison
| Quantity | What experiments quote | Literature |
|---|---|---|
| g_A | lambda = g_A^QCD (1 + delta), delta between 1.4 and 2.6 % | Cirigliano et al. 2022, arXiv:2202.10439, eq. 15 |
| g_A, updated | delta between 1.1 and 2.0 % with the Delta(1232) included | Gialidi, Mereghetti, de Vries, arXiv:2608.14794 |
| g_A, updated | total factor 3.5(2.1) % or 5.6(0.7) %, so g_A^QCD = 1.265(26) or 1.240(9) | Tomalak, Yang, arXiv:2603.08596 |
| g_A on the lattice | 1.263(10) for 2+1+1 flavours; present lattice work has no QED | FLAG 2024, arXiv:2411.04268, eq. 422 |
| V_ud | 0.97367(32), after the inner factor 1 + Delta_R^V is divided out | PDG 2024 review, eqs. 67.3 and 67.4 (read through a fetched copy) |

- The scorecard already compares g_A with the lattice value (PR 11279, 4 December, after a card). There is
  no row for that choice in `owner-rulings.md`, and section 5.1 still quotes -1.64 %, the physical comparison.
- The conjecture says |V_ud|^2 + |V_us|^2 = 1. Put a factor 1 + Delta on |V_ud|^2 and the sum stays 1 only
  if |V_ud|^2 Delta = 0 (`dressed_unitarity_iff`). So the clause as stated is about the bare V_ud.
- If g_A is the photon-free value, the lifetime law needs the factor 1 + delta on g_A. The scored lifetime rows
  with the inner box use `outer_plus_inner_delta_rv`, which leaves it out;
  `conj:inner-gamma-w-radiative-box-beta-shift` includes it.

## 2. g_A and the magnetic ratio: two different operators are in use
Since 15 December `conj:shared-spin-isospin-element` has mu_n = 1/6 - q^2 G/2. The scored ratio row cited that
conjecture but evaluates the q^2 = 1 formula, and so does the 12 December magneton audit.

| At the proton q0 | q^2 = 1 formula | q^2 formula of the conjecture |
|---|---|---|
| mu_p/mu_n at G = 3 - 4/[3] (measured -1.459898) | -1.49292 | -1.15798 |
| G needed by the ratio | 1.78293 | 1.02666 |
| G needed by g_A (lattice; physical) | 1.67795; 1.69443 | the same |
| spin sum S that closes both (lattice; physical) | 0.941; 0.950 | 1.634; 1.650 |

- `both_close_iff_q`: one G meets both targets iff a = d (r - 1)/(3 (1 + q^2 r)). With the conjecture as
  stated, the disagreement is far larger than the 5.2 % recorded so far.
- The q^2 = 1 formula is right for the undeformed one-body operator, where the neutron is the isospin flip of the
  same state. The q^2 formula is right for a q-tensor operator. G = 3 - 4/[3] is an element of the undeformed
  operator, so putting it into the q^2 formula mixes the two. The row therefore cited the wrong hypothesis. It now names the undeformed one-body
  operator as its assumption; that reading has no paper conjecture yet, and the row says so.
- What is missing: which operator the magnetic current is, and then the ratio of its spin and spin-isospin
  elements. `ratio_iff_spinSum` states it as one equation, S (r - 1) = 3 G (1 + q^2 r).

## 3. V_ud: where the factor 4 comes from
The clause is tan(theta) = 2a with a = h/[2]. The factor 4 = 2^2 was recorded as a named choice.

- **a is the Cayley parameter of the double crossing** (`doubleCrossing_cayley`):
  (sigma^2 - 1)/(sigma^2 + 1) = (h/[2]) s, where s = (2 sigma - h)/[2] and s^2 = 1. Elementary.
- **The 2 is the Cayley transform's own 2.** A skew generator with parameter a rotates by theta with
  tan(theta/2) = a, so tan(theta) = 2a + O(a^3). The full rotation has |V_ud| = 2/(q^2 + q^-2) and
  |V_us| = (q^2 - q^-2)/(q^2 + q^-2). The clause is its leading order: the cross-multiplied difference in
  |V_ud|^2 is -h^4 (h^2 + 8) (`clause_sub_full_rotation`).
- So the named coefficient 4 is replaced by one premise: *the Cabibbo rotation is the Cayley transform of a
  skew generator with the parameter of the double crossing.* The premise is not derived.
- **It does not close the row.** Full rotation: |V_ud| = 0.978614 (+0.51 %), |V_us| = 0.205704 (-8.3 %), against
  +0.55 % and -9.2 % for the clause. The gap is still in |V_us|.
- **The generator is not in the braid algebra as a whole.** The double crossing uses s^2 = 1, a rotation needs
  J^2 = -1. At real q the Hecke algebra maps to the reals (every crossing to q), so it has no such J
  (`no_rotation_generator`).
- **On three strands there is one on the two-dimensional block.** C = sigma1 sigma2 - sigma2 sigma1 satisfies
  C^3 = -[3] C (`commutator_cube`, `hSkein_sq_add_three`). C vanishes in the two one-dimensional
  representations. Normalising it to J^2 = -1 needs a square root of [3].

## 4. Left open
1. Why the quark-mixing generator is that commutator, or any other skew element, and why its parameter is h/[2].
2. Which operator the magnetic current is (section 2).
3. A reason for the closure-trace weight in g_A. The 18 December audit reduced it to one premise; nothing here
   changes that.
