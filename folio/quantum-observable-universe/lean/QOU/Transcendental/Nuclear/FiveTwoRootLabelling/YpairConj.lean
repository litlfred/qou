import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.YpairVieta

/-!
# `FiveTwoRootLabelling`, step 32 of 37: `Ypair_conj`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 Ypair_conj
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 5b'. Toward `heⱼ` at the pair — the first tight bound

Route 36 G13. `heⱼ` for the pair needs `k = 0` in `dVdy·y ∈ 2πi·ℤ`
(`exists_int_dVdy_mul`), because `Re(dVdy·Y′) = k·2π·Im(Y′/y)`. The real root
does **not** need it — there `dVdy` is purely imaginary and `Y′` is real, which
is `re_dVdy_mul_eq_zero_of_real`.

The pinning quantity is

    S = arg(1−y) + [arg(1−xy) + arg(1−y/x) − 2·arg(−y)] = 2πk

and `k = 0` follows from `|S| < 2π`. **Bounding the four terms separately does
not work** — G13 measures their ranges as `1.4076 + 3.1133 + 3.1133 + 2·2.1115 =
11.857 > 2π`. That route is closed; the correlations are what carry it.

Two *groupings* are tight instead, each measured under `π/2`, and their bounds
sum to `2.8152 < 2π`. This section proves the first, which is the elementary one:
`|arg(1−y)| < π/2` iff `Re(1−y) > 0` iff `Re y < 1`, and at the pair
`Re y = cos φ − t/2` with `cos φ ≤ 1` and `t > 0`. The second grouping remains
open. The statements (`re_Ypair_eq`, `re_Ypair_lt_one`, `one_sub_Ypair_mem_slitPlane`)
hold for any conjugate pair with trace `−(t − 2c)`, and are stated that way in
`QOU.Nuclear.FiveTwoPairConj`; so are `im_div_Ypair_fst_pos` / `im_div_Ypair_snd_pos` of
§5b''. -/

/-! ### 5b''. The four sign facts `hA`/`hB` need

`logSumA_eq_log` wants `(x·y₃).im ≤ 0` and `π/2 < φ → (x·y₂).im ≤ 0`;
`logSumB_eq_neg_log` wants `0 < (y₂/x).im` and `π/2 < φ → 0 < (y₃/x).im`.

The first pair is `im_mul_otherRoots_snd_neg` / `_fst_neg` verbatim — the
labelling's `pairBeta`/`pairGamma` *are* those theorems' `β`/`γ`.

The second pair needs no new work either, and that is the point of stating it
here: on `|x| = 1` and for a **conjugate** pair,

    Im(y/x) = −Im(x·conj y),

so `0 < Im(y₂/x)` is `Im(x·y₃) < 0` — the same two facts read through the
conjugation. Route 36 G12's `pairDisc φ < 0` is what makes the pair conjugate. -/

/-- The pair are complex conjugates off the collision. -/
theorem Ypair_conj {φ : ℝ} (h : pairDisc φ < 0) :
    (starRingEnd ℂ) (Ypair φ).1 = (Ypair φ).2 := by
  rw [Ypair_of_disc_neg h]
  simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
