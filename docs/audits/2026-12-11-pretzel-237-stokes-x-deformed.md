# Pretzel (−2,3,7): x-deformed Stokes constants of the level-2 state integral

Date: 2026-12-11. Follows the block-orthogonality audit
`docs/audits/2026-12-05-pretzel-level2-block-orthogonality.md` (PR #11762).
Status: **numerical** (Borel–Padé evidence). Nothing here enters a formal proof.

## Literature

- Garoufalidis–Gu–Mariño, *Peacock patterns and resurgence in complex
  Chern–Simons theory*, arXiv:2012.00062. They define S⁺(x;q) and compute the
  4₁ sandwich, S⁺(x;0) = [[1, x⁻¹+1+x],[0,1]].
- Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity*,
  arXiv:2111.06645, §3.4. They give the x = 1 Stokes matrix of (−2,3,7):
  - The complex rows have entries (1, 2, 2, 2) against the real disc −23 saddle and the three 2cos(2πk/7) saddles.
  - The family rows have −2 against the complex pair.

## Setup

- State integral: ∫ Φ_b(x+u/2) Φ_b(x−u/2) Φ_b(2x−c_b) e^{−2πix²} dx.
- Potential: V(z) = z² + Li₂(−e^{z+v}) + Li₂(−e^{z−v}) + Li₂(e^{2z}), with ħ = 2πiτ and x = e^{2v}.
- Saddle equation: y² = (1+Xy)(1+y/X)(1−y²)².
- At v = 0.05 the six saddles y are:
  - the complex pair c± = −0.878 ± 0.744i;
  - the real disc −23 saddle 0.755;
  - the family −1.80, −0.445, 1.247, i.e. 2cos(2πk/7) at x = 1.
- Normalisation of each thimble: Φ_s = √i · e^{V₀/ħ+T₁}/√(−2V₂) · φ_s(ħ).
- Each S is computed as s_{θ₂}·s_{θ₁}⁻¹ over a segment of rays at fixed τ, using 7 descendant columns k = −3..3.
- Abbreviations: Q = q̃^{1/2} = e^{−iπ/τ} and X = x̃^{1/2} = e^{v/τ}.

## Results

| entry | value | evidence (ratio to claim, r = |τ|^{1/2}) |
|---|---|---|
| c∓ ← −1.80 | Q·(X + X⁻¹) | 1.000009, 1.00002, 0.9995 at r = 0.25, 0.28, 0.31 |
| c∓ ← 0.755 | −1 | 0.99986, 1.0016, 0.9996 |
| 1.247 ← c± | −Q·(X + X⁻¹) | 0.996, 0.986, 0.993, 1.009, 1.06 at r = 0.22–0.31 |
| −0.445 ← c± | ±Q·(X + X⁻¹) | 1.0045 at r = 0.25 (1.07 and 0.93 at r = 0.22 and 0.28) |

At x = 1 the factor X + X⁻¹ is 2, and the moduli match GZ's (−2,3,7) matrix. The x-deformation X + X⁻¹ = x̃^{1/2} + x̃^{−1/2} is the pretzel's counterpart of the 4₁ entry x⁻¹ + 1 + x.

Signs are not yet checked against GZ. GZ give +1 for (complex ← disc saddle) and −1 the other way, while we find −1 for complex ← 0.755. The sign of the −0.445 row is a thimble-orientation convention (see "Not done").

The q̃^{1/2}·x̃^{∓1/2} lifts were read off the Borel plane:
- The leading singularity of the complex-saddle series sits at V(c₊) − [V(−1.80) − 2πiv + 2π²].
- There are two such singularities, b = ±1, split by 2πiv. They merge at x = 1, which is where GZ's 2 comes from.

The family–family entries are O(q̃) relative to these. They are sub-leading and do not enter S⁺(x;0).

The reverse jumps lie on rays in the lower half-plane. One example is c₊ ← −0.445, whose Borel pole has argument −37° in ħ. Those belong to S⁻.

## The region route: S_{I→II} in closed form

Each Borel-summed thimble sum s_R(Φ_σ) in a region R decomposes over the q̃-side
residue blocks B^a_ℓ (six families a, descendant ℓ). The descendant window
k = −5..5 is needed here: with k = −3..3 the fit is near-degenerate, with a
smallest singular value of 2e-6. The coefficients are identified as integer
Laurent polynomials in X = x̃^{1/2}, times a single block. For example, the c₋
row of region I carries (σ − 1)·B^2_0 and (−σ − 1)·B^4_0; the residual
X − 2 + X⁻¹ is matched to 1.2e-5.

Rows are the saddles (−1.80, c₋, c₊, −0.445, 0.755, 1.247), and "0,1,2,4" means blocks 0, 1, 2 and 4.

**Region I (arg τ = 30°)**
- −1.80: B_1 on all six blocks.
- c₋: (B_0, B_0, (σ−1)B_0, B^3_1, (−σ−1)B_0, −B^5_1).
- c₊: B_0 on blocks 0,1,2,4.
- −0.445: B_{−1} on blocks 0,1,2,4.
- 0.755: −B_{−2} on blocks 0,1,2,4, plus +B^3_1 and −B^5_1.
- 1.247: −B_{−1} on blocks 0,1,2,4, plus −B^3_1 and −B^5_1.

**Region II (arg τ = 150°)**
- −1.80: B_1 on all six blocks.
- c₋: (−x̃⁻¹B_0, −x̃B_0, −B_0, 0, −B_0, 0).
- c₊: (−x̃⁻¹B_0, −x̃B_0, −(σ−1)B_0, −B^3_1, (σ+1)B_0, B^5_1).
- −0.445: (x̃⁻²B_{−1}, x̃²B_{−1}, B_{−1}, 0, B_{−1}, 0).
- 0.755: (−x̃⁻³B_{−2}, −x̃³B_{−2}, −B_{−2}, B^3_1, −B_{−2}, −B^5_1).
- 1.247: (−x̃⁻²B_{−1}, −x̃²B_{−1}, −B_{−1}, −B^3_1, −B_{−1}, −B^5_1).

With these integer data and the exact (convergent) q̃-blocks, S_{I→II} = C_II·C_I⁻¹ is unipotent. Every entry is Q^c·p(σ) with p ∈ ℤ[σ], to 1e-22 relative, which is the size of the next order in q̃. In the list below, each line gives the entries of one row by column; every unlisted entry is 0 except the unit diagonal.

- **−1.80:** no off-diagonal entries.
- **c₋:** ← −1.80: Qσ; ← c₊: −Q⁴σ²; ← −0.445: 2Qσ; ← 0.755: −1; ← 1.247: Qσ.
- **c₊:** ← −1.80: Qσ; ← c₋: Q²; ← −0.445: 2Qσ; ← 0.755: −1; ← 1.247: Qσ.
- **−0.445:** ← −1.80: Q²σ²; ← c₋: Qσ; ← c₊: Qσ; ← 0.755: −Qσ; ← 1.247: Q²σ².
- **0.755:** ← −1.80: Q³(σ³−σ); ← c₋: Q²(σ²−1); ← c₊: Q²(σ²−1); ← −0.445: 2Q³(σ³−σ); ← 1.247: Q³(σ³−σ).
- **1.247:** ← −1.80: −Q²σ²; ← c₋: −Qσ; ← c₊: −Qσ; ← −0.445: −2Q²σ²; ← 0.755: Qσ.

Odd powers of Q carry odd polynomials in σ, and even powers carry even ones. This is the level-2 grading of the 2026-09-13 audit, now entry by entry.

The entries that were also pinned ray by ray agree: c ← −1.80 = Qσ, c ← 0.755 = −1, −0.445 ← c = Qσ (up to orientation sign), and 1.247 ← c = −Qσ.

**Open**
- Region IV: done, in the section below (2026-12-18). The segment scans (−10°→15° at r = 0.25 and 0.28, 12°→28°, 152°→168°) show no jump above the fit residual (relative size ~1e-9), so at leading order S⁺ = S_{I→II} away from the 0° and 180° rays themselves.
- c ← −0.445: resolved below. GZ's entry is the principal-lift large-order constant.

## GZ's matrix M at x ≠ 1 (large-order check)

GZ's M_K is defined by the large-order growth of the series: it records one Borel singularity per pair, the principal lift. Fitting a_n^{(σ)} for n = 40..70 to the resurgent formula Σ_j (S_j/2πi) Σ_k a_k^{(j)} Γ(n−k)/A_j^{n−k}, with the lifted A_j fixed exactly, gives these constants (agreement to 1e-10 or better unless stated):

| σ ← σ′ | lifts (b, c) | constants | sum |
|---|---|---|---|
| c± ← −1.80 | (±1, +1) | 1, 1 | X + X⁻¹ → 2 |
| c± ← −0.445 | (±1, −1) | −1, −1 | −(X + X⁻¹) → −2 |
| c± ← 0.755 | (0, 0) | −1 (to 3e-5) | −1 |
| −1.80 ← c± | (∓1, −1) | −1, −1 | −(X + X⁻¹) → −2 |
| −0.445 ← c± | (∓1, +1) | 1, 1 | X + X⁻¹ → 2 |

Here X = x̃^{1/2} as before; in the Borel plane each lift b contributes a single constant, and the factor X^{±1} comes from the shift 2πibv.

The matrix is antisymmetric, as GZ's remark 4 predicts. GZ allow a sign ε_σ per saddle (their remark 7). With ε(−0.445) = ε(0.755) = −1, the x = 1 values become exactly GZ's M_{(−2,3,7)} entries: 2, 2, 1 and −2, −2.

This resolves the 2σ question. GZ's entry is the principal-lift constant σ. The 2Qσ entry of S_{I→II} sits at a different lift, with weight Q¹ rather than Q⁻¹.

**The 1.247 row (2026-12-18, order 110 at 420 digits).** The 1.247 series has no live singularity near the origin: the ratio n·|a_{n−1}/a_n| stays at 13–17 up to n = 110, while the complex saddles' series sit at 3.45. Fitting n = 70..110 (K₀ = 16):

| σ ← σ′ | lifts (b, c) | constants | sum |
|---|---|---|---|
| 1.247 ← 0.755, −1.80, c± | all lifts with \|A\| < 7.5 | 0 (below 1e-3) | 0 |
| 1.247 ← −0.445 | \|A\| = 8.46, 11.28 | 0 | 0 |
| 1.247 ← c± | (±1, +1), \|A\| = 14.8–14.9 | −1, −1 (to 1e-7) | −(X + X⁻¹) → −2 |

The other rows reproduce at order 110 to 1e-14 or better. So GZ's matrix at x ≠ 1, between the complex saddles and the real ones, is complete. Every entry is 0, ±1 or ±σ, and at x = 1 the 1.247 row is GZ's (0, −2, −2, 0, 0, 0) with ε(1.247) = +1. Entries between two real saddles, and between c₊ and c₋, are not resolved by this fit (their constants drift between the n-windows); GZ's M has 0 there.

## Region IV (arg τ < 0)

For Im τ < 0 both |q| and |q̃| exceed 1, so the residue sums of region I diverge. The Faddeev quantum dilogarithm Φ_b is symmetric under b ↔ 1/b, and the state integral depends on (b, u) only through Φ_b. Replacing b by b′ = 1/b sends τ to 1/τ, which lies in the upper half plane. In that frame, the q-side blocks are series in q̃⁻¹ and the q̃-side blocks are series in q⁻¹. The ħ-series descendants k are then the insertions on the q⁻¹ side, because e^{2πlx/b′} = e^{2πlbx}. So in region IV the Borel sums decompose as Φ_σ = Σ_a C^{IV}_{σa} g_a B′^a_k, with C^{IV} built from the q̃⁻¹ blocks A′^a_ℓ. Here the family-3 labels (e, d) of the b′ frame are the labels (d, e) of the original frame.

At arg τ = −30°, r = 0.25, v = 0.05, with order-70 series and descendants k = −5..5, every coefficient is an integer Laurent polynomial in X = x̃^{1/2} times one block. The blocks are numbered 0–5 as in region I, ℓ is the descendant label, and the agreement is 1e-11 or better, except the c₋ row, which agrees to 2e-6 (its Borel sums are stable only to 1e-9):

- −1.80: A′_1 on blocks 0–3; 0 on 4 and 5.
- c₋: (A′_0, A′_0, (σ−1)A′_0, (−σ−1)A′_0, 0, 0).
- c₊: A′_0 on all six blocks.
- −0.445: A′_{−1} on all six blocks.
- 0.755: A′_0 on blocks 0–3, then −A′^4_{−1} and A′^5_{−1}.
- 1.247: A′_1 on blocks 0–3, then A′^4_{−1} and A′^5_{−1}.

The c₋ row repeats the σ − 1, −σ − 1 pattern of region I's c₋ row. The residual it leaves when σ is not used is x̃^{1/2} − 2 + x̃^{−1/2}, exactly as in region I. These blocks are q̃⁻¹-series, not q̃-series, so a transition matrix from region IV to region I cannot be read off by comparing coefficients. That needs the two families of blocks related across |q̃| = 1, which is not done here.

## Relation to the 2026-09-13 ring verdict

`docs/audits/2026-09-13-pretzel-level2-stokes-matrix.md` (probe
`aomega_m3_pretzel_level2_stokes_probe.py`) derived the pretzel's degree-6
descendant q-difference operator and proved a statement about the ring of its
Stokes entries:

- the q → 0 Stokes data is built from σ = x^{1/2} + x^{−1/2}, not from s(x) = x + 1 + 1/x;
- σ is odd exactly at half-integer powers of q.

That audit said the missing input was the entry-by-entry normalisation, which it
could not produce. The entries found here are exactly of the predicted shape,
q̃^{1/2} · (±σ̃) with σ̃ = x̃^{1/2} + x̃^{−1/2}: a half-integer power of q̃ paired
with an odd power of σ̃. Two qualifications:

- The ring statement was derived for q, and this check is on the q̃ side.
- It is numerical, not a proof.

## Numerical gotchas

1. At 50 digits the series of the saddles 0.755 and 1.247 lose all precision past order ~25, about two digits per order, from cancellation. This is what hid the family jumps. The series used here have order 70 at 300 digits.
2. For the real saddles, log(1−e^{2z}) and √(−2V₂) sit on their branch cuts, so rounding picks the lift and the sign. Fix the orientation explicitly; do not rely on the default branch.
3. Borel–Padé needs |ray − arg τ| ≲ 15° and r ≈ 0.25. At r ≥ 0.31 the family sums degrade.

## Not done

- The transition matrix between regions IV and I, which needs the q̃- and q̃⁻¹-blocks related across |q̃| = 1.
- GZ's entries between two real saddles and between c₊ and c₋ (not resolved at order 110).
- No entry-by-entry check against GZ at x = 1 has been made; the moduli match, the signs are open.
- Thimble orientations are not fixed canonically.
- No Lean is written. Any formal statement would be a named hypothesis about Borel summability, recorded under QOU/Transcendental/.

## Reproduce

- **Exact checks (in the repo):** `python3 computations/probes/aomega_m3_pretzel_stokes_x_exact_probe.py`. This is sympy only, with no floats. It checks five things about the S_{I→II} table, the region data and GZ's matrix:
  - G1: the diagonal is the unit diagonal, and det S = 1 mod Q².
  - G2: every entry has the form Q^c·p(σ) with p in ℤ[σ].
  - G3: the level-2 parity holds.
  - G4: the region I, II and IV data lie in ℤ[x̃^{±1/2}].
  - G5: the recorded complex ↔ real block of GZ's matrix at x ≠ 1 is antisymmetric with entries in {0, ±1, ±σ}, and at σ = 2 its moduli are GZ's.
- **What that does not show:** the entries are recorded at leading order only, so the Q² terms of the determinant need the next order in q̃.
- **Numerical producers (outside the repo):** the Borel–Padé producers are mpmath, so they sit outside the strangler boundary and live in the project files folder `pretzel-237-stokes-2026-12-11/producers/`.
  - Thimble series: `DPS=300 python3 series.py 70 0.05 k` for k = −5..5, about 15 minutes per value of k.
  - Segment Stokes matrices: `stokes.py`, run as in `k70.sh` and `b3.sh`.
  - Region decompositions: `region.py`, run as in `reg5.sh` with KMAX=5, then `decomp.py` and `dec2.py`.
  - The S_{I→II} product: `exactS.py`.
  - Region IV: `regIV.py` (region.py with b → 1/b and the block roles swapped), run as `DPS=90 KMAX=5 python3 regIV.py 0.05 0.25 -30 70 IVsw`, then `decomp.py reg_IVsw.pkl -5,...,5`.
  - Order-110 large-order fit: `DPS=420 python3 series.py 110 0.05 0` (66 minutes), then `K0=16 python3 lo3.py 3,0,1,2,4 7.5` and `K0=16 python3 lo4.py 3 15.5 8`.
- **Witnesses:** `aomega-m3-pretzel-stokes-x-deformed.witness.json` (numerical) and `aomega-m3-pretzel-stokes-x-exact.witness.json` (exact checks).
