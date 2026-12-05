# Pre-registration — O'Hara route 1 on the SIGNED nucleon terms, per term, no combining

Written 2026-12-02, **before any energy value of any word below (or of any control) was computed in this
study**. Owner instruction 2026-12-02: redo route 1 on the signed nucleon, per term, no combining.
Numerical evidence only. No Q_beta, CODATA value or mass number enters any computation, table or
ordering. Anything added or changed after this file is first written is marked **POST-HOC** in
`results.md`.

## 1. The 8 signed words (verbatim) and their source

Source: `computations/probes/bring_route2/signed_candidates_probe.py` (`proton_terms`, `neutron_terms`;
neutron = ud·ud·dd, the PR #7695 fix), imported unchanged. Its check `expansion_matches_builder`
(sum of the 4 terms with weight ¼ == `pyhecke.atom.build_nucleon_nf_mp(quarks)` in H₃(q₀), 50 dps)
was re-run here **before** anything else: proton max deviation 1.3e-51, neutron 2.7e-51 — both pass.
Letters: `s0`, `s1` 0-based generators on 3 strands; `^-1` the inverse. Core B₃ = (s0 s1⁻¹)³.

| term | source key | word (verbatim, 11 letters) | freely reduced |
|---|---|---|---|
| P++ | proton term s0^+1 s1^+1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0 · s1 · s0 s0 | (same) |
| P+− | proton term s0^+1 s1^-1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0 · s1⁻¹ · s0 s0 | (same) |
| P−+ | proton term s0^-1 s1^+1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0⁻¹ · s1 · s0 s0 | s0 s1⁻¹ s0 s1⁻¹ s0 s0 s0 (7) |
| P−− | proton term s0^-1 s1^-1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0⁻¹ · s1⁻¹ · s0 s0 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ s1⁻¹ s0 s0 (9) |
| N++ | neutron term s0^+1 s0^+1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0 · s1⁻¹ · s0 s0 | (same) |
| N+− | neutron term s0^+1 s0^-1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0 · s0⁻¹ · s1⁻¹ · s0 s0 | = P−− reduced |
| N−+ | neutron term s0^-1 s0^+1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0⁻¹ · s0 · s1⁻¹ · s0 s0 | = P−− reduced |
| N−− | neutron term s0^-1 s0^-1 | s0 s1⁻¹ s0 s1⁻¹ s0 s1⁻¹ · s0⁻¹ · s0⁻¹ · s1⁻¹ · s0 s0 | (same) |

(Proton: the two signs are those of the ud letters (0,2)@s0 and (1,2)@s1; the uu letter (0,1)@s0 is +.
Neutron: the two signs are the ud letters (0,1)@s0 and (0,2)@s0; the dd letter (1,2)@s1 is s1⁻¹.)

## 2. Exact topology (computed before this file; `signed_topology.py` → `topology.json`; no floats)

Every term's strand permutation is the transposition of positions 1,2 (the core is pure), so **every
closure has 2 components**: a 1-strand component (start position 0) and a 2-strand component
(positions 1,2). Linking number = ½ Σ signs of the inter-component crossings; component type from the
signed self-crossing sum (a 1-strand component has none; the 2-strand component with self-sum k is
T(2,k)). Jones by a signed Kauffman bracket (checked against `braid_topology.py` on positive words),
Alexander by signed reduced Burau.

| term | components | lk (signed) | component types | Jones span | exponent sum |
|---|---|---|---|---|---|
| P++ | 2 | +2 | unknot, unknot (self-sum +1) | 7 | 5 |
| P+− | 2 | +2 | unknot, unknot (self-sum −1) | 11 | 3 |
| P−+ | 2 | +1 | unknot, unknot (self-sum +1) | 7 | 3 |
| P−− | 2 | +1 | unknot, unknot (self-sum −1) | 9 | 1 |
| N++ | 2 | +2 | unknot, unknot | 11 | 3 |
| N+− | 2 | +1 | unknot, unknot | 9 | 1 |
| N−+ | 2 | +1 | unknot, unknot | 9 | 1 |
| N−− | 2 | **0** | unknot, unknot | 9 | −1 |

Full Jones and Alexander polynomials are in `topology.json`.

**Duplicates (exact).** Braid equality is decided by the reduced Burau representation, which is
faithful on B₃:
* N++ and P+− are the **same word verbatim**.
* P−−, N+− (verbatim the same word as P−−) and N−+ (equal after free reduction) are the **same braid**.
* The remaining 5 braids P++, P+−, P−+, P−−, N−− are pairwise **not conjugate** (exponent sums or
  Burau characteristic polynomials differ) and their closures are **pairwise distinct links, also as
  unoriented links and up to mirror image**: the pairs with equal |lk| have different Jones spans
  (7 vs 11; 7 vs 9), and the Jones span is unchanged by mirroring (t → t⁻¹) and by reversing a
  component (multiplies V by a power of t). The pairs with different |lk| are distinct anyway.
  Since the energy is invariant under reflection and orientation, this is the relevant notion.

So there are **5 distinct links**, each computed once:

| link | terms | lk | crossing number c (exact bounds: Jones span ≤ c ≤ word crossings) |
|---|---|---|---|
| L1 | P++ | 2 | 7 ≤ c ≤ 11 |
| L2 | P+−, N++ | 2 | **c = 11** |
| L3 | P−+ | 1 | **c = 7** |
| L4 | P−−, N+−, N−+ | 1 | **c = 9** |
| L5 | N−− | 0 | 9 ≤ c ≤ 11 |

L5 has lk = 0 but non-zero Alexander polynomial, so it is non-split. No closure is a knot, so
**FHW Theorem B (prime knots) does not apply to any term**; existence of minimisers is open for all five.
No identification against a link table is attempted (no table is in the repository, and guessing
is excluded).

## 3. Energy method (UNCHANGED route 1)

`ohara_link_energy/ohara_lib.py` imported unchanged from the read-only checkout: the energy (FHW
normalisation, round circle = 4; E_tot = E1 + E2 + 2·E12), the spectral evaluator (M = 8N and 16N),
the L-BFGS Sobolev flow with Möbius-mode projection and balancing, the topology guard (displacement
certificate, turning angle, lk every step, per-pair resolution guard), and the Alexander certificate at
start, end and on the fine interpolant. `multistart/ms_lib.py` helpers (`random_warp`,
`mobius_image`, `perturb`, `shape_spectrum`) imported unchanged.

**One unavoidable new piece of code**: `ohara_lib.braid_strand_positions` encodes a letter's sign as
`word[k] >= 0`, which cannot express s0⁻¹ (−0 == 0). `signed_lib.braid_strand_positions_signed` is a
line-for-line copy taking the sign from an explicit (gen, sign) pair; `selftest()` checks it is
bit-identical to the library on all-positive words (passed). The certificate (`signed_lib.make_certify`)
is `ms_lib.make_certify` with the reference link Alexander from the signed Burau, component references
"1", "1" (both unknots), component order free. lk target = |lk| of §2.

## 4. Starts (≥ 8 diverse per distinct link; `make_plan.py` → `signed_plan.json`)

Representatives (`signed_words.py` → `signed_words.json`), each verified **exactly** to close to the
same link: 3-strand reps by an explicit conjugator checked in Burau (faithful on B₃), 4-strand reps
as Markov stabilisations; all also have identical Jones, Alexander and |lk|.

Stage 1 (per link X ∈ L1..L5; schedule N = 64 (cap 6000, tol 1e-6) → 128 (4000, 1e-6) → 256 (3000, 1e-8)):

| start | rep | R/a | other |
|---|---|---|---|
| s01 | canonical corpus word (first term listed for X) | 3 | route-1 default |
| s02 | canonical | 2 | crossing height ×1.5, slice warp seed 101 |
| s03 | canonical | 5 | height ×0.6, warp seed 102 |
| s04 | canonical | 3.5 | strong warp (Σk\|c_k\| = 0.85) seed 103 |
| s05 | freely reduced word (L3, L4) / rotation by 3 (L1, L2, L5) | 3 | |
| s06 | cyclic rotation by 5 | 2.5 | height ×1.2 |
| s07 | Δ-conjugate (s0 ↔ s1) | 3 | |
| s08 | rotation by 8 of the reduced word | 4 | warp seed 104 |
| s09 | Markov stabilisation, 4 strands (+s2) | 3 | different braid |
| s10 | Markov stabilisation, 4 strands (shift, +s0⁻¹) | 3 | different braid |

Stage 2 (after X's stage 1; schedule N = 128 → 256 as above), from the lowest certified converged
N = 256 stage-1 curve of X: s11, s12 random orientation-preserving Möbius images (seeds 11, 12);
s13 random smooth perturbation ε = 0.05 (≤ 30 redraws until certificate + lk hold).
(Multistart seeded these from route-1 curves; those curves are not in the repository, so here they are
seeded from this study's own stage 1 — fixed now.)

That is 13 starts per link, 65 in all. **Pre-declared fallback if compute time runs out**: drop
stage-2 starts in the order s13, s12, s11 (never below the 10 stage-1 starts); any drop is reported.

**Calibration controls, same batch, same code**: Hopf s0² (2 strands), Hopf s0 s0 s1 (3 strands),
Hopf s0⁻¹ s0⁻¹ (mirror; tests the signed embedding), trefoil s0³ (2 strands), trefoil s0³ s1 (3 strands),
trefoil s0³ s1⁻¹ (3 strands, negative stabilisation; tests the signed embedding).
Pass (route-1 G4): Hopf E12 ≥ 2π² and within 0.1 % of 2π² at N = 256, E_tot within 0.1 % of
8 + 4π² = 47.4784. Trefoil reported against the multistart value 74.42 (route-1 own computation; the
literature ≈ 74.4 is unverified, informational only). Signed controls must agree with their positive
mirror within 0.1 %.

**Phase 2**: N = 512 continuation (cap 2000, tol 1e-8) of the lowest N = 256 start of each link, and
of hopf_c1.

## 5. Distinct minima, estimate, error (as `multistart/preregistration.md` §4–5)

* Same minimum iff |ΔE_tot| ≤ 0.4, |ΔE12| ≤ 0.4, d_shape ≤ 0.05 at N = 256 (single linkage, converged
  and certified starts only). Number of distinct minima = cluster count.
* UB = smallest certified E_tot(N), N ∈ {256, 512}, over all starts.
* Estimate = E_tot at the finest N of the best start; **err = max(|E(512) − E(256)| of that start,
  spread of E(256) within its cluster) + quadrature difference (8N vs 16N)**.
* Converged (per link) iff the best start's |E(512) − E(256)| ≤ 0.5 AND its N = 512 run stops
  "converged" AND ≥ 2 starts land in the lowest cluster (multistart §6 criterion, applied to all links).

## 6. Decision rule for separating two terms

Two terms in the **same** distinct link are the same link: not separable by any embedding energy
(identical value by construction). Two distinct links X, Y are **separated** iff
|est_X − est_Y| > 2 × (err_X + err_Y) (owner's instruction: gap > 2× combined error; combined error =
err_X + err_Y as in the multistart rule). Otherwise "not separated". A link that fails the convergence
criterion is reported with its UB and the pair verdict is marked "provisional (unconverged)".

## 7. Not done

* **No combining**: no sum, average or ½/¼-weighting of term energies. Owner default B4: no energy is
  defined for a sum of braids, so **the nucleon itself has no energy** under B4.
* Values are float64 upper bounds of local minima reached by a guarded flow; existence of minimisers
  for links is open (FHW Thm B covers prime knots only); an embedding energy is a link-type quantity,
  so terms with the same closure get the same value and cannot be distinguished.
* No Q_beta, CODATA or mass number anywhere.
