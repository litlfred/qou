# Helium Bethe logarithm — preregistration v2 (basis rule)

2026-12-22, written and committed before any helium ln k₀ is computed. Same thread and owner
card as [`PREREGISTRATION.md`](PREREGISTRATION.md) (v1), which stays frozen.

**What v2 changes.** v2 supersedes **only the basis rule** of v1 (the "Exponent rule" bullet of
Method, the exponent-set bullet of Inputs, and the polynomial order, which v1 left open). The
question, the inputs other than the basis, the method of pseudostate sums, consistency checks
1–3 and predictions 4–5 are unchanged and are not restated here. The literature values stay in
`compare.py` only.

## Why v2: v1 check 1 failed

At the v1 rule (α = 4^{m−1} Z, K ≤ 5, i ≤ 4) the one-electron Z = 2 check gave, certified,
ln k₀ = 4.135163 (K = 3), 4.293541 (K = 4), 4.345749 (K = 5) against the target
2.984128556 + ln 4 = 4.370423, tolerance 10⁻³: gap −0.0247 at K = 5, fail. Helium was not run
(FINDINGS.md, commit 4d9463887d). An uncertified diagnostic showed the gap closes with more
exponent sets when the low sets have more polynomial content (i ≤ 8: −0.0156 at K = 5,
−3.8 × 10⁻⁴ at K = 8, −3 × 10⁻⁵ at K = 10, −2 × 10⁻⁶ at K = 12), while i ≤ 4 in every set
overshoots past K ≈ 8 (+0.0138 at K = 10).

## How the v2 basis was chosen

From the one-electron check, from an independent-electron analogue whose exact answer is the
one-electron one, and from timing and conditioning only. No helium ln k₀, numerator,
denominator or pseudostate energy was computed before this file was committed. The selection
scans are `select_v2_diagnostics.py` → `select-v2-diagnostics.json` (uncertified) and
`bethe_v2.py --select` → `helium-bethe-log-v2.witness.json` (certified).

## (a) Exponent ladder

- Sets m = 1 … K with **K = 10**, ratio **4**: α_m = 4^{m−1} ζ_ω, ζ_ω = 39/16 (the ω = 8 ground
  state of `helium-hylleraas.witness.json`). In the one-electron check ζ_ω is replaced by the
  one-electron ground-state exponent Z = 2, as in v1.
- **The ladder acts on the active electron only; the spectator keeps β = ζ_ω in every set.**
  This departs from "α = β" in the v1 wording and in the task brief. Reason, from a non-helium
  analogue: two independent electrons, Z = 2, no 1/r₁₂, ground state e^{−2(r₁+r₂)}, whose exact
  ln k₀ and exact denominator (64 = 2 × 32) are the one-electron ones. With α = β = 4^{m−1}·2 on
  both electrons the gap is −0.562 (K = 3) and −0.187 (K = 5), and the denominator 55.9 and 58.2
  instead of 64 (`select-v2-diagnostics.json`): a set with a large α on both electrons squeezes
  the spectator onto the same short scale, so the high-energy tail (one electron at the nucleus,
  the other at the 1s scale) cannot be represented. With β = ζ fixed the same analogue
  reproduces the one-electron result exactly when j = k = 0 (it is then the one-electron problem
  in disguise; checked to all 30 printed digits at K = 4, i ≤ 4: 4.29354115538712634…, the v1
  certified value), and with the main rule below it gives 4.370438 with denominator 64.0001.
- The ratio 4 is kept: with it the one-electron check passes at K = 10 for both rules below.

## (b) Polynomial content per set (deterministic)

Functions z₁φ + z₂φ(swap), φ = r₁ⁱ r₂ʲ r₁₂ᵏ e^{−α_m r₁ − ζ_ω r₂}, with in set m

    i ≤ I_m,   j + k ≤ J_m,   k ≤ κ_m.

i is the power of the active (dipole-carrying) electron; j and k carry the spectator and the
correlation. The one-electron analogue of the rule is i ≤ I_m (j = k = 0).

| basis | m = 1 | m = 2 | m = 3 | m = 4 … 10 | size |
|---|---|---|---|---|---|
| **main** (I, J, κ) | (6, 3, 2) | (5, 2, 1) | (4, 2, 1) | (3, 1, 1) | 63 + 30 + 25 + 7 × 12 = **202** |
| **comparison** (I, J, κ) | (5, 2, 1) | (4, 1, 1) | (3, 1, 1) | (3, 1, 0) | 30 + 15 + 12 + 7 × 8 = **113** |

Justification from the one-electron analogue (`select-v2-diagnostics.json`, K = 10): the gap is
set by the content of the **low** sets, not the high ones. i ≤ 4 everywhere: +0.0138;
I = (6, 4, 4, …): +8.8 × 10⁻⁵; I = (6, 5, 4, 4, …): −4.4 × 10⁻⁵; I = (6, 5, 4, 3, …, 3):
−5.0 × 10⁻⁵; i ≤ 8 everywhere: −2.9 × 10⁻⁵. The high sets describe one electron deep inside the
1s orbital at energies 4^{2(m−1)} times larger, where the spectator sees an essentially
unscreened He⁺ core: they need little radial content and little angular or correlation content,
so J = 1, κ ≤ 1 there; the low sets carry the 1snp spectrum and the correlated P|0⟩, so they
get the r₁₂ powers up to 2 and the spectator powers up to 3. Total degree i + j + k ≤ 8 per set
(165 functions a set) was not affordable (see timing).

Prediction 5 compares **comparison → main**: every set of the comparison basis is contained in
the main one, its one-electron analogue is I = (5, 4, 3, …, 3).

**Timing and conditioning.** The independent-electron analogue at the main rule (n = 202) took
6 s for the exact matrices and 213 s for the 80-digit proposal; condition number of the
unit-diagonal overlap 4.7 × 10¹⁶. The helium run (both bases, with the 120-digit safeguard and
the certificates) is expected to take 15–25 minutes, inside the 40-minute budget, so no smaller
rule was needed.

## (c) Conditioning safeguard and certificate (fixed in advance)

- **No pseudostate is dropped and the basis is never pruned.** S is used as built.
- The proposal is made at 80 digits and **repeated at 120 digits**; the run passes the safeguard
  when the two ln k₀ agree to 10⁻¹⁵. If not, the result is reported as failed, never patched.
- Every pseudostate energy is **certified** in a rational interval of relative width 10⁻²⁰ by
  Sylvester inertia, as in v1. v1's two exact LDLᵀ factorisations per energy do not scale to
  n = 202, so v2 (`certify_v2.py`) applies the same law through one exact congruence: the
  80-digit eigenvectors are rounded to an exact rational X, A = XᵀHX and B = XᵀSX are computed
  over Q, B strictly diagonally dominant with positive diagonal proves X nonsingular, and the
  number of negative eigenvalues of A − EB (= of H − ES) at each interval end is read from the
  diagonal when A − EB is strictly diagonally dominant there (Gershgorin). An energy that cannot
  be certified this way is reported as uncertified, not dropped.

## (d) Exchange sign

z₁φ(r₁, r₂, r₁₂) + z₂φ(r₂, r₁, r₁₂), the spatially symmetric (singlet) ¹P° combination, as
already used and explained in FINDINGS.md (v1 "Deviations"): with the symmetric ground state and
the symmetric P = p₁ + p₂ the antisymmetric combination has zero dipole element identically.

## Check 1 at the v2 one-electron analogue (run before this commit, certified)

Same code path (`bethe_v2.py --select`), Z = 2, ladder 4^{m−1}·2, K = 10, all pseudostate
energies certified, 120-digit safeguard passed (difference below 10⁻⁷⁰):

| basis | n | ln k₀ | gap to 4.370423 | pass (< 10⁻³) |
|---|---|---|---|---|
| main, I = (6, 5, 4, 3 × 7) | 46 | 4.370373053 | −5.0 × 10⁻⁵ | yes |
| comparison, I = (5, 4, 3 × 8) | 43 | 4.370800536 | +3.8 × 10⁻⁴ | yes |

Denominators 31.99995 and 32.00057 (exact 32), oscillator-strength sums exactly 1.

## Order of work

1. Commit and push this file with `bethe_v2.py`, `certify_v2.py`, the selection scans and the
   check-1 witness.
2. Then, and only then, run `bethe_v2.py --helium` (both bases), checks 2 and 3; if either
   fails, stop and report. Then `compare.py` for predictions 4 and 5.
3. No change of basis after any helium number has been seen.
