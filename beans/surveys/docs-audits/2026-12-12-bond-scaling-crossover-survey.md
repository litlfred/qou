# Where bond quantities change scaling past the confinement level, and whether one A^(1/3) surface factor unifies them (2026-12-12)

Scope (a): survey plus one preregistered diagnostic; nothing wired, no Conditional row, no Lean class, no measured value in any
derivation (AME-derived series are comparison data). Preregistration: `computations/probes/bond_scaling_crossover/PREREGISTRATION.md`
(committed first, 3ce8f1944). Probe, `out.txt`, `result.json` beside it (mpmath 30 dps, exact integer bond counts).
Owner request 2026-12-12: *"look at other parts of corpus with bonds changing scaling after GB confinement level ... scaling falloff of A^1/3 or so"*.

## 0. What "GB confinement level" is read as
In the corpus GB is the Gröbner–Shirshov depth and the confinement level is the least filtration level containing a word's trace
(`def:confinement-level`; three inequivalent GB filtrations, `2026-08-16-three-gb-filtrations-one-name.md`). The scaling change the
corpus actually records is a block-structure change (`2026-12-07-bond-count-extensivity.md` §6): all pairs inside a block of at most k
strands (A <= 4, the K4 tetrahedron, C(A,2) bonds) against bounded coordination beyond it (|E| ~ zA/2). I used that. If the owner meant
the Gibbs level or something else, the table in section 1 still stands; only section 2's crossover reading would change.

## 1. Places where a bond-related quantity changes scaling (all from committed files)

| # | quantity | law before | law after / where it turns | source |
|---|---|---|---|---|
| 1 | bond count \|E(A)\| on the production FCC placement | C(A,2) (K4 at A = 4) | linear with surface deficit, \|E\| = 6A − sA^p, p = 0.69 (fit, 20..300); first A with \|E\| < C(A,2) is 5 | `bond_count_extensivity/surface_bonds.py`; this PR P1, P2 |
| 2 | bond-rule budget min(C(A,2), floor(3A/2)) (deuteron thread, PR 13741, relayed, not read here) | C(A,2) | 3A/2 from A = 5 (C(4,2) = 6 = floor(6)) | relayed by coordinator |
| 3 | isospin weight alpha(A) = 2\|E\|/(A(A−1)) | 1 (all pairs) | ~ z g_bond /(A−1), surface factor g_bond = 1 − s/(6A) | `2026-12-07-bond-count-extensivity.md` §3, §5 |
| 4 | Coulomb radius constant c(A), point-site FCC sum at d = 3/2 | 1.2481 at A = 3 | c_fcc = 0.829 as A → ∞; skin c − c_fcc falls as A^(−0.64) between A = 24 and 1000, local slopes −0.53 … −0.87, not −1/3 | `2026-12-05-bond-length-cell-from-fixed-d.md`; this PR P3 |
| 5 | pairing strength c(A) = G·A/ε (6 bins, real-k shells) | rises 29.6 → 39.0 (A ≈ 23 → 123) | falls to 27.4 (A ≈ 297); non-monotone | `pairing_strand_scale/shellsmooth.witness.json` |
| 6 | all-pairs asymmetry coupling g needed, E0 units | 85.4 (A = 28), 80.2 (65) | 55.0 (120), 32.3 (200); G = gA rises 2.7x | `2026-12-12-two-coupling-scale-g-demand.md` |
| 7 | heavy asymmetry leftover after the Pauli ladder | grows to A ≈ 120 | saturates; a k·A^(−1/3) symmetry-surface form would keep growing | `2026-12-05-asymmetry-shortfall-ladder-and-shape.md` P3 |
| 8 | Weyl surface ratio on the level law, Dirichlet | 1.216 (A = 30) | 1.119 (A = 250), ~1/R; sign of boundary not derived | `2026-12-06-heavy-asymmetry-a-shape.md` D4 |
| 9 | shell closures (production 2, 8, 20, 40, 70, 112, 168, 240; N = 50, 82 gaps) | volume shells | N = 50, 82 need a surface term (bean qou-jn4w) | `2026-12-04-shell-and-coulomb-attribution.md`, memory notes |
| 10 | heavy mirror Coulomb drift | point-charge sphere | fixed by FCC site-pair sum (PR 11819), d underived | `2026-12-07-coulomb-site-sum-all-mirror-pairs.md` |

Rows 1–3 are counting and are the only places where a surface factor with exponent near 1/3 is measured (p = 0.69 for the loss, i.e.
1 − g_bond ∝ A^(−0.318)). Rows 4–8 are quantities that other threads have tried to attach to it.

## 2. Literature (context, not verified from text here)
Bethe–Weizsäcker surface energy ∝ A^(2/3) and surface-symmetry a_A(A) = a_V/(1 + kA^(−1/3)) (Myers–Swiatecki 1966; Jensen–Hansen–Jonson 1984;
Danielewicz–Lee 2009, as cited in the earlier audits). Pairing gaps Δ ≈ 12/√A (Bohr–Mottelson vol. I) against an A^(−1/3)-type law, which
the literature disputes; I did not open a source for the exponent and did not use one. The corpus already holds the A^(−1/3) asymmetry form.

## 3. Preregistered test: one crossover plus one surface factor for the shared A-shapes

Results (`out.txt`):

| prediction | outcome |
|---|---|
| P1 first A with \|E\| < C(A,2) is 5; window slope lambda over [128,256] in [1.02, 1.25] | held: A_c = 5, lambda = 1.076. |
| P1 lambda non-increasing from A = 8 (tolerance 0.02) | **failed** on the fine grid (lattice jitter: lambda(150) = 1.101 > lambda(128)); octave values 1.415, 1.248, 1.195, 1.142, 1.076 are monotone |
| P2 exponent p of \|E\| = 6A − sA^p in [0.60, 0.72] | held: p = 0.69, s = 7.09 |
| P3 Coulomb skin slope in [−0.45, −0.25] | **failed**: −0.640 (local −0.53 … −0.87). The skin is steeper than a one-cell A^(−1/3) |
| P4 shared k in y = a(1 + kA^(−1/3)) across Coulomb, pairing, asymmetry | **failed**: best k is 0.86 (C, max residual 4.6 %), 0.40 (P, 14.6 %), and for G the fit runs to the grid edge k = 40 (pure A^(−1/3), still 30 % residual). Shared k = 1.14 leaves 7.9 %, 16.2 %, 42 % |
| P5 spread of G/g_bond and c_pair/g_bond <= 1.3 | **failed**: 2.13 and 1.80 (raw 2.76 and 1.37); Coulomb 6.7 |
| P6 g_needed(28)/g_needed(200) = 2.65 exceeds the positive-k ceiling (200/28)^(1/3) = 1.926 | held: no positive-k A^(−1/3) factor can fit the asymmetry demand |

(Predictions were not blind for signs: I had read the Coulomb, g and g_bond tables beforehand, as the preregistration states. The cross-series
fits and spreads were computed only by the probe.)

## 4. Reading

1. **The only measured A^(1/3) surface law is the bond count itself** (row 1): a crossover at A = 4/5 from C(A,2) to a linear count, with a
   deficit ∝ A^(2/3) (p = 0.69). That is a counting fact on the committed placement, not an energy.
2. **The same factor does not carry the energy series.** The Coulomb skin falls faster (≈ A^(−2/3)), pairing is non-monotone, and the asymmetry
   demand falls faster than any 1 + kA^(−1/3) with k > 0 allows. One crossover plus one surface factor does not explain c(A), the pairing
   A-shape and g(A) together. Negative, scope (a).
3. **What is new here.** P6 is arithmetic, and sharpens the earlier "no A-law reaches spread 1.3": the sign of the needed surface coefficient is
   wrong, not only its size. The Coulomb exponent near −2/3 (a leading surface term that cancels in the point-site sum) is an observation with no
   derivation behind it; I did not pursue it.
4. **No free-choice rescue was searched.** Per-series amplitudes (3), shared k (1), bin abscissa convention, arm P and c_fcc are the choices; the k
   grid is reported whole. A different crossover form (for example saturation at the K4 block with a smooth interpolation) was not tried.

## 5. Not claimed
That a surface factor cannot enter these quantities, or that the owner's reading of GB is wrong. Only that, on committed data and with the
bond-count crossover as stated, a single A^(1/3) factor fits none of rows 4–6 jointly.

## 6. Next (not done)
Sector-share thread's Law H g_H(A) was quoted from that thread and is not on main; a test of G/g_H would need it committed. The deuteron bond rule
(row 2) is relayed, not read.
