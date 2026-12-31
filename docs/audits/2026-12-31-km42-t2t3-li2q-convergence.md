# km42: do the brane-tower terms T2/T3 still diverge under −Li₂^q?

**Date:** 2026-12-31
**Bean:** `km42` (m_can brane-tower dashboard)
**Owner card (2026-12-31):** *"A Measure only (Recommended)" — "One exact probe of
T2/T3 convergence; nothing wired; the gate stays."*
**Scope:** one measurement. No content block, no other producer's witness, no
dashboard and no `ACCURACY.md` is touched. The standing gate *"do not wire the
Φ_q T2/T3 into the solver"* (bean `adhb`, PR #2846) stays in force whatever the
result.

## 1. Preregistration (committed before the probe was run)

### 1.1 Question

Since PR #21133 (merged 2026-12-28) every text writes the brane tower with the
bounded symmetric q-dilogarithm,
`knot-mass-formula-unified.md:9-11`:

$$
T_2 = \sum_{i} -\mathrm{Li}_2^q\bigl(-|\hat V_i|\bigr), \qquad
T_3 = z^2 \sum_{i<j} -\mathrm{Li}_2^q\bigl(-|\hat V_i \hat V_j|\bigr),
\qquad \mathrm{Li}_2^q(x) = \sum_{n \ge 1} \frac{x^n}{n\,[n]_q},
$$

with the symmetric $[n]_q = (q^n - q^{-n})/(q - q^{-1})$. The earlier form, which
produced the reported divergence (~10⁵ amplification of the p/n asymmetry,
"T − ³He ≈ −737 MeV"), used $\Phi_q(x) = \prod_{k \ge 1}(1 - q^{-k} x)^{-1}$ in the
same slots (`computations/terms_2_3_atom_per_gen_mpfr_50dps.py:7-13`,
`computations/brane_tower_isospin_diagnosis.py`). **Question: under
$-\mathrm{Li}_2^q(-x)$, do T2/T3 still diverge at the proton anchor
$q_0 \approx 1.1099785827513808$?**

### 1.2 Inputs (all read-only, existing producers; nothing is modified)

- $q = q_0$ = `q_parameter.Q_MP` (proton pin), $z = z_D = q^3/(q^2+1)$
  (convention D, as in `computations/canonical_brane_tower.py:_z_D`).
- Three per-generator volume sources $x_i = |\hat V_i|$, because the corpus has
  three and they differ:
  - **V_G** `mass_at_3A_proper.per_generator_V_hat_3A(Z, N, q=Q_MP,
    mode="per_generator_grouped")` with `QOU_H3A_MPF=1` — the source of the
    current `brane-tower-isospin-diagnosis.witness.json`. Contains
    $|\hat V| = 1.28242 > q_0$ on proton slots.
  - **V_I** the same function with `mode="interleaved_blocks"` (bean `qou-m45w`):
    order-preserving slots whose product is $\mathrm{tr}_M(W)$; every slot
    $< q_0$.
  - **V_P** `terms_2_3_atom_per_gen_mpfr_50dps.atom_per_generator_volumes_mpfr(Z,
    N, pin="experimental")["full"]` — the production per-generator
    q-Plancherel mixture used by the 2026-06-18 ³He-gap probe.
- Nuclei: p, n, ²H, ³H, ³He, ⁴He.

### 1.3 Kernels compared side by side

- **K_Φ(x) = Φ_q(x)** (old form). Infinite product, truncated when the next
  factor differs from 1 by less than $10^{-(\mathrm{dps}+5)}$; cross-checked
  against `mass_endomorphism.Phi_q_mp`.
- **K_L(x) = −Li₂^q(−x)** (current form). Evaluated by the proved log-product
  identity (`prop:symmetric-dilogarithm-log-product`, Lean
  `Li2qLogProduct.li2q_log_product`):
  $-\mathrm{Li}_2^q(-x) = (q - q^{-1}) \sum_{m \ge 0} \log(1 + x q^{-1-2m})$,
  which is real and finite for every $x > 0$; cross-checked against the defining
  series where $x < q$ and against `_li_2_q_util.li_2_q`.
- Recorded only, not a candidate: **K_+(x) = Li₂^q(+x)**, which is what
  `_li_2_q_util.compute_t2_t3_from_vols` (lines 686-717) actually evaluates.
  It has a pole at $x = q$.

$T_1 = |\mathrm{tr}_M(W)|$ = `total_trace` of the interleaved-blocks
decomposition (equal to the $H_{3A}$ Markov trace of the atom word by
`QOU.BraidKnot.block_multiplicativity_interleaved_pn`). Everything is in Hecke
units. **No MeV figure is reported**: the old "−737 MeV" used a hardcoded
$E_0 = 7.947423\times10^{-4}$ MeV that the 2026-10-10 port removed as never
computed, and there is no canonical $E_0$ for this tower.

### 1.4 Convergence criteria (fixed before running)

- **C1 size.** $R = (|T_2| + |T_3|)/T_1$ per nucleus. *Still divergent* if
  $R > 10^3$ for any nucleus under any volume source.
- **C2 mirror amplification.** With the 8 generator slots of ³H and ³He aligned
  by index, $\mathrm{amp}_2 = |T_2(^3\mathrm{He}) - T_2(^3\mathrm{H})| /
  \sum_i |x_i(^3\mathrm{He}) - x_i(^3\mathrm{H})|$, and the same ratio for
  $T_2 + T_3$ against the summed pair-argument differences. *Still divergent* if
  $\mathrm{amp} > 10$ under any source. (A priori: $K_L'(x) =
  h\sum_m q^{-1-2m}/(1 + x q^{-1-2m}) \le h q^{-1}/(1-q^{-2}) = 1$ for $x \ge 0$,
  so $\mathrm{amp}_2 \le 1$ is expected; the run checks it.)
- **C3 truncation order.** For each argument used, partial sums of the defining
  series $\sum_{n \le N}(-x)^n/(n[n]_q)$ at $N = 10, 20, 40, 80, 160, 320$, and
  partial products/sums of the product forms at $M = 5, 10, 20, 40, 80$ terms.
  Report whether each converges. *Series-divergent* if the defining series
  diverges at any argument (it must when $x > q$, ratio $\to x/q$).
- The sign and size of the ³He − ³H split are reported; no prediction against
  AME is claimed.

**Verdict categories (fixed now):** *bounded* if C1 and C2 pass for all three
sources; *bounded only via continuation* if C1 and C2 pass but C3 finds the
defining series divergent at some argument used; *still divergent* if C1 or C2
fails for any source.

## 2. Result

*(filled in after the run)*
