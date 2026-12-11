# Why the ¹⁴N T=1 − T=0 gap is 122 times too small

**Date:** 2026-12-04 · Follows PR #11188 (`qou-1n5o`); related #11199 (Conditional G5 row), #11212 (stabilizer negative).
**Pre-registration:** [`preregistration.md`](../../computations/probes/n14_isospin_gap_size/preregistration.md), committed alone first (`16385f73b`).
**Probe:** [`n14_isospin_gap_size_probe.py`](../../computations/probes/n14_isospin_gap_size/n14_isospin_gap_size_probe.py) → `.out.txt`, `n14-isospin-gap-size.result.json`. mpmath 60 dps, 12 s, 5/5 checks.

A **diagnosis**, label **Reading**. Nothing is wired, no ACCURACY row changes. ¹⁴N 2.313 MeV and the AME
deuteron binding are comparison columns only.

## 1. Literature (read first)

- In a two-hole nucleus the T=1 − T=0 gap is the difference of the two-body matrix elements in the
  ³S₁ T=0 and ¹S₀ T=1 channels (Talmi; Cohen & Kurath 1965; [arXiv 0710.0310](https://arxiv.org/pdf/0710.0310);
  [arXiv 0711.3173](https://arxiv.org/pdf/0711.3173)). So the gap is a pair-strength scale times a T-splitting fraction.
- The symmetry energy a·T(T+1)/A and the odd-odd N=Z T=0/T=1 near-degeneracy come from the same two-body
  T-dependence ([Vogel, nucl-th/9805015](https://arxiv.org/pdf/nucl-th/9805015); [arXiv 1202.2795](https://arxiv.org/pdf/1202.2795)).
  A Wigner T(T+1) term is therefore not an extra mechanism on top of the pair force.
- Coulomb cannot split T=1 from T=0 at fixed T_z = 0 except through its isotensor part (tens of keV).

## 2. Exact decomposition

gap = E₀ · s₀ · (w₁ − w₀), with s₀ = 1 the two-hole L=0 contact element, E₀ = 4.22748 MeV (ruled),
w_T = −log r_T the V(2)³ channel weights at q₀:

| quantity | value at q₀ | leading term as h → 0 |
|---|---|---|
| w₀ (T=0 flavour channel) | 0.0034676 | h³/3 |
| w₁ (T=1 flavour channel) | 0.0079585 | 5h³/9 |
| w₁ − w₀ | 0.0044909 | **2h³/9** |
| unprojected bond ℓ_bond | 0.0015040 | 3h⁴/4 |
| gap E₀(w₁ − w₀) | **0.018985 MeV** | E₀·2h³/9 = 0.00858 MeV (higher orders add ×2.21 at q₀) |

h = q − q⁻¹ = 0.20906 at q₀. Leading powers read from q = 1 + 10⁻ᵏ, k = 2..5 (local powers 3.0000, 3.0002,
3.0004, 4.0000 at the smallest step). The coefficients 1/3, 5/9, 2/9, 3/4 agree to ~5·10⁻⁶ at h = 2·10⁻⁵
and are read numerically, not proved.

Split w₁ − w₀ = w̄ · ρ, w̄ = (w₀ + w₁)/2:

- **ρ = 0.786 at q₀, → 1/2 as h → 0.** The fraction of the bond strength that depends on T is order h⁰
  and of the usual size.
- **w̄ = 0.0057 = O(h³).** At the model's own ρ, the comparison would need w̄ ≈ 0.70, which is O(h⁰).

## 3. The isolated source

**The factor 122 is the h³ scale of the bare V(2)³ bond letter, not an isospin defect.** Both channels
of the letter start at h³, and so does their difference; there is no lower-order isospin term that the
shell model drops, and the T-splitting fraction is fine. Numerically 122 ≈ 0.547/(E₀-units gap) with
0.547 ≈ 60 h₀³, so the shortfall is h₀⁻³ ≈ 109 up to an O(1) factor.

The same scale gap appears in every use of this letter (comparison only):

| observable | model | comparison | shortfall |
|---|---|---|---|
| ¹⁴N T=1 − T=0 | 0.0190 MeV | 2.313 | 122× |
| deuteron, (S=1,T=0) channel weight E₀w₁ | 0.0336 MeV | 2.2246 | 66× |
| deuteron, unprojected bond E₀ℓ_bond | 0.0064 MeV | 2.2246 | 350× (ℓ_bond is h⁴: the two h³ channel terms cancel in the trace average) |

This is the "honest O(10²–10³) scale gap" the γγ pipeline (#10019, `gg_t3_pipeline_summary`) already
recorded for the bare V³ bond. The ¹⁴N number is that gap seen through an isospin splitting.

## 4. Candidates tested

| candidate | verdict | reason |
|---|---|---|
| lower order in h for the isospin split | **no** | w₀, w₁, w₁ − w₀ all start at h³ (§2) |
| Coulomb | **no** | T_z = 0 for both states; only the isotensor part splits them (keV) |
| missing a_sym (bean qou-o16c) | **no** | that shortfall is ×2, this is ×10²; a_sym in this model is the A-body sum of the same w₁ − w₀ |
| Wigner a·T(T+1)/A | **no, same thing** | for two holes it is gap = 2a/A, so a = A·E₀(w₁ − w₀)/2 = 0.13 MeV, inheriting the same h³ |
| shell shape (bean qou-jn4w) | **no** | s₀ = 1 exactly; the shell sets signs (PR #11188), not size |

No derived mechanism here closes the gap. What would close it is a bond whose channel weights are order
h⁰ (gap A, unchanged), or a derived reason the production deuteron log-trace (≈ 0.67, B_sym(D) = 2.83 MeV
at E₀, an O(h⁰) quantity from the full atom word) should play the role of w̄ in the pair force. Using the
production deuteron scale with the bare letter's ρ would be a hybrid of two different words; it is **not**
done here, because choosing it would be selection against the target.

## 5. Status

- Label: **Reading** (diagnosis). No Lean class, no Conditional row (nothing proposed for wiring).
- The h-expansion coefficients are numerical; an exact series of w_T(q) would make them a Lean-checkable
  statement and is left open.
