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

Probe: [`computations/probes/km42_t2t3_li2q_convergence_probe.py`](../../computations/probes/km42_t2t3_li2q_convergence_probe.py),
witness [`computations/probes/km42-t2t3-li2q-convergence.witness.json`](../../computations/probes/km42-t2t3-li2q-convergence.witness.json).
80 dps, mpmath only, proton $q_0$, $z_D = 0.61268803714646525$. Run
2026-12-31 with `python3 -u … | tee`. Kernel cross-checks: the log-product
$-\mathrm{Li}_2^q(-x)$ agrees with the defining series and with
`_li_2_q_util.li_2_q` to $\le 3\times10^{-70}$ at $x \in \{0.3, 0.7933, 0.99,
1.05\}$; the own $\Phi_q$ agrees with `mass_endomorphism.Phi_q_mp` to
$\le 9\times10^{-62}$.

**Preregistered verdict: _still divergent_** — C1 fails. But the failure is a
different thing from the $\Phi_q$ divergence, and the numbers say so plainly.

### 2.1 T1, T2, T3 per nucleus (Hecke units)

$T_1 = |\mathrm{tr}_M(W)|$ is the same for every source. $R = (|T_2|+|T_3|)/T_1$.

| source | nucleus | $T_1$ | $\Phi_q$: $T_2$ | $\Phi_q$: $T_3$ | $\Phi_q$: $R$ | $-\mathrm{Li}_2^q$: $T_2$ | $-\mathrm{Li}_2^q$: $T_3$ | $-\mathrm{Li}_2^q$: $R$ |
|---|---|---|---|---|---|---|---|---|
| V_G | p | 0.629328 | 4.945e8 | −2.738e7 | 8.3e8 | 1.75979 | 0.34619 | 3.35 |
| V_G | n | 0.475134 | −7.811e7 | 2.438e5 | 1.6e8 | 1.64622 | 0.30576 | 4.11 |
| V_G | ²H | 0.151968 | 4.164e8 | −8.694e8 | 8.5e9 | 3.86130 | 2.68296 | 43.1 |
| V_G | ³H | 0.029144 | 3.383e8 | −1.524e9 | 6.4e10 | 5.87655 | 6.81471 | 436 |
| V_G | ³He | 0.058596 | 9.109e8 | 9.825e8 | 3.2e10 | 6.15940 | 7.51058 | 233 |
| V_G | ⁴He | 0.011237 | 8.328e8 | −5.139e8 | 1.2e11 | 8.17464 | 13.75416 | **1951** |
| V_I | p | 0.629328 | 2.460e4 | 383.0 | 4.0e4 | 1.35055 | 0.20694 | 2.48 |
| V_I | n | 0.475134 | 4801 | 52.41 | 1.0e4 | 1.19475 | 0.16080 | 2.85 |
| V_I | ²H | 0.151968 | 2.961e4 | 1016 | 2.0e5 | 3.00060 | 1.61780 | 30.4 |
| V_I | ³H | 0.029144 | 3.447e4 | 1858 | 1.3e6 | 4.56438 | 4.08397 | 297 |
| V_I | ³He | 0.058596 | 5.502e4 | 3791 | 1.0e6 | 4.88946 | 4.71379 | 164 |
| V_I | ⁴He | 0.011237 | 5.988e4 | 5222 | 5.8e6 | 6.45324 | 8.51022 | **1332** |
| V_P | p | 0.629328 | 1.697e7 | 6.570e5 | 2.8e7 | 1.66406 | 0.31491 | 3.15 |
| V_P | n | 0.475134 | 4.311e5 | 2.563e4 | 9.6e5 | 1.56508 | 0.27920 | 3.88 |
| V_P | ²H | 0.151968 | 1.740e7 | 1.861e6 | 1.3e8 | 3.54409 | 2.24510 | 38.1 |
| V_P | ³H | 0.029144 | 1.783e7 | 3.168e6 | 7.2e8 | 5.33212 | 5.56802 | 374 |
| V_P | ³He | 0.058596 | 3.437e7 | −2.836e7 | 1.1e9 | 5.61130 | 6.20426 | 202 |
| V_P | ⁴He | 0.011237 | 3.480e7 | −2.588e7 | 5.4e9 | 7.39933 | 11.20954 | **1656** |

Full 60-digit values are in the witness.

### 2.2 Mirror split ³He − ³H (C2)

| source | $\Delta T_1$ | $\Phi_q$: $\Delta T_2$ | $\Phi_q$: $\Delta(T_2{+}T_3)$ | $\Phi_q$ amp | $-\mathrm{Li}_2^q$: $\Delta T_2$ | $-\mathrm{Li}_2^q$: $\Delta(T_2{+}T_3)$ | $-\mathrm{Li}_2^q$ amp |
|---|---|---|---|---|---|---|---|
| V_G | +0.029452 | +5.726e8 | +3.079e9 | 2.4e9 | +0.28285 | +0.97871 | 0.75 |
| V_I | +0.029452 | +2.055e4 | +2.248e4 | 4.9e4 | +0.32508 | +0.95490 | 0.81 |
| V_P | +0.029452 | +1.654e7 | −1.499e7 | 4.7e7 | +0.27918 | +0.91542 | 0.81 |

"amp" is the larger of $\mathrm{amp}_2$ and $\mathrm{amp}_{23}$ (§1.4). Under
$-\mathrm{Li}_2^q$ the amplification is below 1 on every source, as the bound
$K_L'(x) \le 1$ requires; the witness records $h q^{-1}/(1-q^{-2}) = 1$
exactly. Under $\Phi_q$ it is $5\times10^4$ to $2\times10^9$. So the
amplification of the p/n asymmetry, which was the reported pathology, **is
gone**. The mirror split keeps the sign the 2026-06-18 audit found: the tower
is larger for ³He than for ³H, by about 0.9 to 1.0 Hecke units, which is 31 to
33 times $\Delta T_1$.

### 2.3 Truncation order (C3)

- **V_I** uses no argument $\ge q_0$. Every T2/T3 value is given by the
  convergent defining series.
- **V_P** has one T3 pair argument above $q_0$ (1.16686, $x/q_0 = 1.051$).
- **V_G** has T2 slot arguments 1.13370 and 1.28242 and T3 pair arguments up to
  1.64460 ($x/q_0 = 1.48$).

At those arguments the defining series diverges, as it must (ratio $\to
x/q_0$): at $N = 320$ the partial sum misses by 0.29 ($x = 1.1337$), 3.0e3
(1.1669), 4.1e16 (1.2824) and 1.7e51 (1.6446). There the value of
$-\mathrm{Li}_2^q(-x)$ exists only by the analytic continuation, the proved
log-product identity, whose truncation converges geometrically with ratio
$q_0^{-2} = 0.812$ for every $x > 0$ (error $\le 5\times10^{-15}$ at 160
factors). The $\Phi_q$ product also converges on truncation off its poles; its
blow-up is in the value, not in the truncation.

The record field `Li2q_plus` evaluates $\mathrm{Li}_2^q(+x)$, as
`_li_2_q_util.compute_t2_t3_from_vols` does (§3). It is infinite on V_G and
V_P because they contain arguments $\ge q_0$, and it gives amp 1.6 on V_I.

### 2.4 Why C1 fails, and why that is not the Φ_q divergence

$T_2$ and $T_3$ stay of order 1 to 14 Hecke units. $T_2$ grows linearly in the
number of generators and $T_3$ quadratically (there are $\binom{3A-1}{2}$
pairs). $T_1 = |\mathrm{tr}_M(W)|$ falls by roughly a factor 3 to 5 per added
nucleon (0.63, 0.15, 0.029/0.059, 0.011). So $R$ rises about tenfold per
nucleon: from 2.5 to 4 at $A = 1$ and 30 to 43 at $A = 2$, to 164 to 436 at
$A = 3$ and 1332 to 1951 at $A = 4$. ⁴He crosses the preregistered $10^3$ line on
all three sources, so the verdict is *still divergent* under the criterion as
written. The criterion is not moved after the run.

The mechanism differs from the old divergence:

- **$\Phi_q$:** the value of each term blows up near the pole $x = q_0$. Terms
  reach $10^4$ to $10^9$, signs flip past the pole, and small volume differences
  are amplified by $10^4$ to $10^9$.
- **$-\mathrm{Li}_2^q$:** each term is bounded and 1-Lipschitz. The tower
  dominates $T_1$ only because the number of terms grows with $A$ while the
  trace $T_1$ shrinks multiplicatively.

A sum of $O(n^2)$ order-one terms beside a single trace that decays
exponentially in $A$ is a scaling mismatch between the two parts of the
formula. It is not a numerical instability.

## 3. A side finding (reported, not fixed)

`_li_2_q_util.compute_t2_t3_from_vols` (lines 686-717), called by
`derive_m_p_hecke_full_tower_50dps.py:272`, computes
$\sum_i \mathrm{Li}_2^q(+|\hat V_i|)$, not the $-\mathrm{Li}_2^q(-|\hat V_i|)$
that `knot-mass-formula-unified.md:9-11` writes. Its docstring says
"T2 = Σ_i Li_2^q(|V̂_i|)". The two are different functions: $\mathrm{Li}_2^q(+x)$
has a pole at $x = q$, and it returns `inf` on the V_G and V_P volume lists
here. PR #21133 said "No computed number changes". That holds for the text
change, but this helper and the text disagree on the sign of the argument.
Which one is intended is a content question for the owner. Nothing is changed
here.

## 4. What this does not establish

- It does **not** make T2/T3 wireable. The gate (bean `adhb`) stays, and this
  probe adds a new reason: the tower is larger than $T_1$ by $10^2$ to $10^3$ at
  $A \ge 3$.
- It is not Markov-invariant. $|\hat V_i|$ is still per-generator, and the tower
  depends on which volume source is used: three sources give three different
  towers, with $T_2(^4\mathrm{He})$ from 6.45 to 8.17. The trace-invariance
  question of
  [`2026-06-26-t2t3-trace-invariance-status-synthesis.md`](2026-06-26-t2t3-trace-invariance-status-synthesis.md)
  is untouched.
- It is not a binding prediction. No MeV figure is formed, nothing is compared
  with AME2020, and the sign of the mirror split (³He tower > ³H tower) is still
  the inverted ordering found on 2026-06-18.
- Only three volume sources and six nuclei at one $q$ were tested. The C1
  scaling above $A = 4$ is inferred from the trend, not measured.

## 5. Literature

- Symmetric q-dilogarithm and its log-product form: Kirillov, *Dilogarithm
  identities* (1995) [`kirillov1995`]; Faddeev–Kashaev, *Quantum dilogarithm* (1994)
  [`faddeev_kashaev1994`]. In the
  corpus: `prop:symmetric-dilogarithm-log-product`
  (`folio/meqou-geometry-and-mass/mass-endomorphism/symmetric-dilogarithm-log-product.md`,
  Lean `Li2qLogProduct.li2q_log_product`, PR #21133) and
  `def:quantum-dilogarithm-disambiguation`.
- $\Phi_q$ as the compact q-Pochhammer quantum dilogarithm and its archimedean
  (Kashaev) specialisation: Kashaev, *The hyperbolic volume of knots from the
  quantum dilogarithm* (1997) [`kashaev1997`]; in the corpus,
  [`2026-05-03-T2T3-derivation-chain-analysis.md`](2026-05-03-T2T3-derivation-chain-analysis.md)
  step 5.
- Habiro cyclotomic expansion of the Markov trace (the trace-invariant
  alternative): Habiro, *A unified Witten–Reshetikhin–Turaev invariant for
  integral homology spheres* (2008) [`habiro2008`]; `prop:full-pole-structure-mass-trace`.
- Prior corpus measurements of the same tower:
  [`2026-06-18-he3-brane-tower-structural-gap.md`](2026-06-18-he3-brane-tower-structural-gap.md)
  (bounded $-\mathrm{Li}_2^q$ tower, inverted Z-ordering),
  `computations/brane-tower-isospin-diagnosis.witness.json` (current $\Phi_q$
  numbers on V_G and V_I), and
  [`2026-06-29-brane-tower-isospin-blindness-formalized.md`](2026-06-29-brane-tower-isospin-blindness-formalized.md).

## 6. Implementation note

On the first run the C3 classifier marked a series as non-convergent when its
error was already at the 80-digit floor, because it required a strict decrease.
That was a bug in the classifier, not a change of criterion. It was fixed to
"at the floor, or still strictly decreasing" and the probe was re-run. No T1,
T2, T3, R or amplification value changed between the two runs.

The volume producers call `set_compute_dps()`, which reset the global precision
to 70 digits partway through the first runs. The probe now puts it back to 80
after each call. The volumes themselves are computed at the producers' own
70-digit default; the kernels and sums are at 80. The printed values did not
change.

## 7. Checks

`scripts/precision-gates.sh --changed` (2 relevant files) exits 1. It reports
12 red gates, and none of them names this probe or its witness. The reds are on
other files, for example the tautological-assertion ratchet (8 sites in other
probes) and the `c_3` superseded-literal guard (two `standard_model/` probes).
The probe's witness holds no JSON float, and the source has no `float(`. The
gate run rewrites ten audit witnesses; those rewrites were reverted and are not
committed.
