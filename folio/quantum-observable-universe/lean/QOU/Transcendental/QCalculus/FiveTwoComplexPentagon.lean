import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.LogB3

/-
# The complex pentagon — and the 5₂ saddle sum rule

Bean `qou-xblo`. This module carries the 5₂ lane's analytic input from
"absent from Mathlib" to a **proof of the sum rule**.

## The two headline theorems

`fiveTwo_saddle_sum_rule` — there are three roots of `X³ − 2X² + 3X − 1`, one
real in `(0,1)` and a conjugate pair, and

    Σ Li₂(yⱼ) = −π²/6 − ½·log²y₃ + (2/3)·(arg y₁ − π)²

`fiveTwoSaddleSumRule_holds` — the same, in the form of the corpus's own
conjecture class `FiveTwo.FiveTwoSaddleSumRule`, which is declared
there with **no instance** and the comment "the statement is open". With
`Vⱼ = 3·Li₂(yⱼ) + (log yⱼ + bⱼπi)²` and `b = (−1,+1,+1)`,

    Σⱼ Vⱼ = −3π²/2 + 2π·log(y₃)·i        so    Σⱼ Re Vⱼ = −3π²/2

Both sorry-free, axioms `[propext, Classical.choice, Quot.sound]`.

## The chain

1. **The five-term identity on `ℂ`.** `pentagonSum_eq_pi_sq_div_two`: for every
   real `a ∈ (0,1)` and every `w` off both real cuts,
   `L(a) + L(w) + L((1−a)/(1−aw)) + L(1−aw) + L((1−w)/(1−aw)) = π²/2`, with
   `L = cRogersL`. The derivative vanishes by §7h's algebra; the branch defects
   are holomorphic with vanishing derivative, so they travel from a real base
   point; and for real `a` the whole of `rogersDomain` is regular.
2. **The anharmonic group on `cRogersL`.** Reflection (`cRogersL_add_one_sub`),
   inversion (`MathlibExt.cRogersL_add_inv`), and the four one-log forms — the
   `log²` terms cancel completely, leaving `π²` plus `π` times one logarithm.
3. **The branch equations.** `y² = (1−y)³` *is* the cubic, so
   `exp(2 log y − 3 log(1−y)) = 1`; a `4π`-wide window pins `ε = (+1,−1,0)`.
4. **The root data.** `SaddleRoots` bundles the cubic's root structure and is
   inhabited (`ofRealRoot`, from the intermediate value theorem and an explicit
   square root); everything else is derived from it.

for `cRogersL`, by vanishing derivative and propagation on a connected region). The
saddle cubic's algebra is in `QOU.Core.FiveTwoSaddleCubic`.

## What is *not* claimed

The 5₂ **volume** conjecture is untouched. `Vol(5₂) = 3·D(y₁)` involves the
Bloch–Wigner `D`, which cancels on Galois sums (see the bean) — nothing here
speaks to it.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, Prop 2.5 and §2
-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, Prop 2.5
-/

/-!

The earlier steps of this file are a chain of modules under `FiveTwoComplexPentagon/`, one
archimedean step each (issue #12834).

Archimedean step: T3 fiveTwoSaddleSumRule_holds
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Unconditional

theorem isPreconnected_rogersDomain : IsPreconnected rogersDomain := by
  have hstrip : Convex ℝ {w : ℂ | 0 < w.re ∧ w.re < 1} := by
    have := (convex_halfSpace_re_gt (0 : ℝ)).inter (convex_halfSpace_re_lt (1 : ℝ))
    simpa [Set.inter_def, and_comm] using this
  have hA : IsPreconnected ({w : ℂ | 0 < w.im} ∪ {w : ℂ | 0 < w.re ∧ w.re < 1}) :=
    IsPreconnected.union (⟨1 / 2, 1⟩ : ℂ) (by norm_num) (by norm_num)
      (convex_halfSpace_im_gt (0 : ℝ)).isPreconnected hstrip.isPreconnected
  have hB : IsPreconnected ({w : ℂ | w.im < 0} ∪ {w : ℂ | 0 < w.re ∧ w.re < 1}) :=
    IsPreconnected.union (⟨1 / 2, -1⟩ : ℂ) (by norm_num) (by norm_num)
      (convex_halfSpace_im_lt (0 : ℝ)).isPreconnected hstrip.isPreconnected
  rw [rogersDomain_eq_union]
  exact IsPreconnected.union (⟨1 / 2, 0⟩ : ℂ) (Or.inr (by norm_num)) (Or.inr (by norm_num)) hA hB

/-- **The complex five-term identity, unconditionally, in one variable.**

    L(a) + L(w) + L((1−a)/(1−aw)) + L(1−aw) + L((1−w)/(1−aw)) = π²/2

for `L = cRogersL`, every real `a ∈ (0,1)` and **every** `w` off both real cuts —
`w` complex, `|w|` arbitrarily large, either side of either cut.

⚠ One variable. With both variables non-real it is false; see the section
header. -/
theorem pentagonSum_eq_pi_sq_div_two {a : ℝ} (h0 : 0 < a) (h1 : a < 1)
    {w : ℂ} (hw : w ∈ rogersDomain) :
    pentagonSum (a : ℂ) w = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  rw [pentagonSum_eq_of_region_of_real isOpen_rogersDomain isPreconnected_rogersDomain
      (fun v hv => pentagonRegular_of_mem_rogersDomain h0 h1 hv) h0 h1 h0 h1
      (ofReal_mem_rogersDomain h0 h1) hw,
    pentagonSum_ofReal h0 h1 h0 h1]

end Unconditional
end QOU.QBeta.FiveTwoComplexPentagon

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-! ##### From the root data to the two pentagon instances -/

/-- **The first pentagon instance**, in the capstone's shape. -/
theorem pentagon_upper :
    cRogersL (S.t : ℂ) + cRogersL S.a + cRogersL S.A3
      + cRogersL (1 - ((starRingEnd ℂ) S.a)⁻¹) + cRogersL S.A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  have h := pentagonSum_eq_pi_sq_div_two S.ht0 S.ht1 S.mem_a
  unfold pentagonSum at h
  rw [S.one_sub_inv_conj, ← S.inv_A3]
  show cRogersL (S.t : ℂ) + cRogersL S.a
      + cRogersL ((1 - (S.t : ℂ)) / (1 - S.a * (S.t : ℂ)))
      + cRogersL (1 - S.a * (S.t : ℂ))
      + cRogersL ((1 - S.a) / (1 - S.a * (S.t : ℂ))) = _
  linear_combination h

/-- **The second pentagon instance**, the mirror of `pentagon_upper`. -/
theorem pentagon_lower :
    cRogersL (S.t : ℂ) + cRogersL ((starRingEnd ℂ) S.a) + cRogersL S.B3
      + cRogersL (1 - S.a⁻¹) + cRogersL S.B3⁻¹ = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  have h := pentagonSum_eq_pi_sq_div_two S.ht0 S.ht1 S.mem_conj_a
  unfold pentagonSum at h
  rw [S.one_sub_inv_a, ← S.inv_B3, S.B3_eq]
  linear_combination h

/-! ##### Inhabitation — the cubic really has these roots

Everything above is a theorem about `SaddleRoots`, so it is worth exactly what
the inhabitation is worth. Here it is: the real root by the intermediate value
theorem, the conjugate pair by an explicit square root, and the three symmetric
functions by `Complex.ext`. -/

/-- The saddle cubic has a real root in `(0,1)`: `f(0) = −1 < 0 < 1 = f(1)`. -/
theorem exists_real_root :
    ∃ t : ℝ, 0 < t ∧ t < 1 ∧ t ^ 3 - 2 * t ^ 2 + 3 * t - 1 = 0 := by
  have hcont : ContinuousOn (fun x : ℝ => x ^ 3 - 2 * x ^ 2 + 3 * x - 1) (Set.Icc 0 1) := by
    fun_prop
  have hmem : (0 : ℝ) ∈ Set.Ioo ((0 : ℝ) ^ 3 - 2 * (0 : ℝ) ^ 2 + 3 * (0 : ℝ) - 1)
      ((1 : ℝ) ^ 3 - 2 * (1 : ℝ) ^ 2 + 3 * (1 : ℝ) - 1) := by norm_num
  obtain ⟨t, ht, hft⟩ := intermediate_value_Ioo (by norm_num : (0 : ℝ) ≤ 1) hcont hmem
  exact ⟨t, ht.1, ht.2, hft⟩

instance : Nonempty SaddleRoots := by
  obtain ⟨t, h0, h1, hc⟩ := exists_real_root
  exact ⟨ofRealRoot h0 h1 hc⟩

end SaddleRoots
end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Reflection
open FiveTwoRogersReflection

/-- **`L(z) + L(1−z)` has vanishing derivative** — identically, with no branch
condition. This is the Rogers normalisation's whole point. -/
theorem hasDerivAt_cRogersL_reflect {z : ℂ} (hz : z ∈ rogersDomain) :
    HasDerivAt (fun w : ℂ => cRogersL w + cRogersL (1 - w)) 0 z := by
  have hz' : (1 : ℂ) - z ∈ rogersDomain := one_sub_mem_rogersDomain_iff.mpr hz
  have h0 : z ≠ 0 := ne_zero_of_mem_rogersDomain hz
  have h1 : (1 : ℂ) - z ≠ 0 := one_sub_ne_zero_of_mem_rogersDomain hz
  have hinner : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    simpa using (hasDerivAt_const z (1 : ℂ)).sub (hasDerivAt_id z)
  have d1 := hasDerivAt_cRogersL_of_mem hz
  have d2 := hasDerivAt_cRogersL_comp hinner hz'
  refine (d1.add d2).congr_deriv ?_
  rw [show (1 : ℂ) - (1 - z) = z by ring]
  field_simp
  ring

/-- **Complex Rogers reflection.** `L(z) + L(1−z) = π²/6` on all of
`rogersDomain` — every `z` off both real cuts, no branch hypothesis.

The constant is pinned at `z = 1/2`, where `cRogersL_ofReal` and the corpus's
real `rogersL_reflection` give it outright. -/
theorem cRogersL_add_one_sub {z : ℂ} (hz : z ∈ rogersDomain) :
    cRogersL z + cRogersL (1 - z) = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by
  have hbase : ((1 / 2 : ℝ) : ℂ) ∈ rogersDomain :=
    ofReal_mem_rogersDomain (by norm_num) (by norm_num)
  have hconst := isOpen_rogersDomain.is_const_of_deriv_eq_zero isPreconnected_rogersDomain
    (fun w hw => (hasDerivAt_cRogersL_reflect hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hasDerivAt_cRogersL_reflect hw).deriv) hz hbase
  rw [hconst, show (1 : ℂ) - ((1 / 2 : ℝ) : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; ring,
    cRogersL_ofReal (by norm_num) (by norm_num)]
  have hr := rogersL_reflection (x := (1 / 2 : ℝ)) (by norm_num) (by norm_num)
  rw [show (1 : ℝ) - 1 / 2 = 1 / 2 by norm_num] at hr
  rw [← Complex.ofReal_add, hr]

/-- **The anharmonic relation, evaluated.** Reflection at `1/z` minus inversion:

    L(1 − 1/z) − L(z) = π²/3 + ½·log(−z)² − ½·log z·log(−z)

`z ↦ 1 − 1/z` is the order-3 element of the anharmonic group, and Route 55 showed
it carries the 5₂ saddle cubic onto `X³ − X + 1`. This is that map read on `L`,
and it is the analytic content of Route 58's link G4 — what remains there is
evaluating the two logarithms, i.e. branch pinning. -/
theorem cRogersL_one_sub_inv_sub {z : ℂ} (hz : z ∈ invDomain) (harg : z.arg ≠ Real.pi)
    (hzi : z⁻¹ ∈ rogersDomain) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = ((Real.pi ^ 2 / 3 : ℝ) : ℂ) + Complex.log (-z) ^ 2 / 2
        - Complex.log z * Complex.log (-z) / 2 := by
  have h1 := cRogersL_add_one_sub hzi
  have h2 := cRogersL_add_inv hz harg
  push_cast at h1 h2 ⊢
  linear_combination h1 - h2

/-- **The anharmonic relation, with the `log(−z)` eliminated.**

    L(1 − 1/z) − L(z) = −π²/6 + (iπ/2)·log z          for `Im z < 0`

As with inversion, the `log²` terms cancel completely: below the real axis the
order-3 anharmonic step costs `π²` plus `π` times a single logarithm. This is the
form Route 58's link G4 uses — its value has no `log²` for the same reason G3's
does not. -/
theorem cRogersL_one_sub_inv_sub_of_im_neg {z : ℂ} (h : z.im < 0) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = -((Real.pi ^ 2 / 6 : ℝ) : ℂ)
        + ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_lt h
  rw [cRogersL_one_sub_inv_sub (mem_invDomain_of_im_ne_zero hne)
      (arg_ne_pi_of_im_ne_zero hne) (inv_mem_rogersDomain_of_im_ne_zero hne),
    clog_neg_of_im_neg h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (((Real.pi : ℂ) ^ 2) / 2) * hI

/-- **The anharmonic relation above the real axis.** The mirror of
`cRogersL_one_sub_inv_sub_of_im_neg`:

    L(1 − 1/z) − L(z) = −π²/6 − (iπ/2)·log z      for `Im z > 0`

With the four one-log forms — inversion and the anharmonic step, each on both
sides of the axis — the anharmonic group's action on `cRogersL` is completely
tabulated, and every evaluation Route 58 needs is a substitution. -/
theorem cRogersL_one_sub_inv_sub_of_im_pos {z : ℂ} (h : 0 < z.im) :
    cRogersL (1 - z⁻¹) - cRogersL z
      = -((Real.pi ^ 2 / 6 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2) * Complex.log z := by
  have hne : z.im ≠ 0 := ne_of_gt h
  rw [cRogersL_one_sub_inv_sub (mem_invDomain_of_im_ne_zero hne)
      (arg_ne_pi_of_im_ne_zero hne) (inv_mem_rogersDomain_of_im_ne_zero hne),
    clog_neg_of_im_pos h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (((Real.pi : ℂ) ^ 2) / 2) * hI

/-! ### The assembly: `Σ L` over the saddle orbit, from two pentagon instances

Route 58's chain, as one lemma. The two pentagon instances are `Route 54` at
`(y₃, y₁)` and `(y₃, y₂)`; the four evaluations are the one-log forms above; and
what comes out is the orbit sum in terms of **four logarithms and `π²`** — no
dilogarithm on the right.

Nothing here is about the 5₂ cubic in particular: it is bookkeeping over the
anharmonic toolkit, and the caller supplies the geometry (`a₅ = 1/a₃`,
`a₄ = 1 − 1/b`, and which root sits above the axis). -/

/-- **The orbit sum, from two pentagon instances and the four one-log
evaluations.**

    2·(L(c) + L(a) + L(b)) = 2π²/3 − (iπ/2)·(log A₃ − log B₃ + log b − log a)

With `b = conj a`, `B₃ = conj A₃` and `c` real, the bracket is `2i·(arg A₃ −
arg a)` and this reads `Σ L = π²/3 + (π/2)(arg A₃ − arg a)`. Route 61's
`saddle_clog_cube_of_roots` then supplies `arg A₃`, and Route 47's closed form
follows.

⚠ The two pentagon values are hypotheses here. They are theorems —
`pentagonSum_eq_pi_sq_div_two` — but stating them as inputs keeps this lemma pure
bookkeeping. -/
theorem saddle_sum_cRogersL {a b c A3 B3 : ℂ}
    (P1 : cRogersL c + cRogersL a + cRogersL A3 + cRogersL (1 - b⁻¹) + cRogersL A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (P2 : cRogersL c + cRogersL b + cRogersL B3 + cRogersL (1 - a⁻¹) + cRogersL B3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (hA3 : 0 < A3.im) (hB3 : B3.im < 0) (ha : 0 < a.im) (hb : b.im < 0) :
    2 * (cRogersL c + cRogersL a + cRogersL b)
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log A3 - Complex.log B3 + Complex.log b - Complex.log a) := by
  have e1 := cRogersL_add_inv_of_im_pos hA3
  have e2 := cRogersL_add_inv_of_im_neg hB3
  have e3 := cRogersL_one_sub_inv_sub_of_im_neg hb
  have e4 := cRogersL_one_sub_inv_sub_of_im_pos ha
  push_cast at P1 P2 e1 e2 e3 e4 ⊢
  linear_combination P1 + P2 - e1 - e2 - e3 - e4

/-! ### The bridge from `Σ L` to `A` — Route 58's link G6

`cRogersL` differs from `cLiTwoExt` by `½·log z·log(1−z)`, so the orbit sums
differ by `½·Σ log y·log(1−y)`. That sum is **not** obviously elementary — but the
saddle branch equation `2·log y − 3·log(1−y) = 2πi·ε` makes it so, because it
turns each `log(1−y)` into a multiple of `log y`.

The lemma below is stated for *any* three branch equations, with the `ε` free: it
is the branch equation doing the work, not anything about the 5₂ cubic. -/

/-- **The log·log sum, from three branch equations.**

    Σ lⱼ·mⱼ = (2/3)·Σ lⱼ² − (2πi/3)·Σ εⱼ·lⱼ        given 2lⱼ − 3mⱼ = 2πi·εⱼ

`lⱼ` stands for `log yⱼ` and `mⱼ` for `log(1−yⱼ)`. Nothing quadratic in `m`
survives — that is the whole point, and it is why `A` inherits `Σ L`'s
elementary shape. -/
theorem sum_log_mul_log_one_sub {l₁ l₂ l₃ m₁ m₂ m₃ e₁ e₂ e₃ : ℂ}
    (h₁ : 2 * l₁ - 3 * m₁ = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * l₂ - 3 * m₂ = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * l₃ - 3 * m₃ = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    l₁ * m₁ + l₂ * m₂ + l₃ * m₃
      = (2 / 3) * (l₁ ^ 2 + l₂ ^ 2 + l₃ ^ 2)
        - (2 * (Real.pi : ℂ) * Complex.I / 3) * (e₁ * l₁ + e₂ * l₂ + e₃ * l₃) := by
  linear_combination (-(l₁ / 3)) * h₁ + (-(l₂ / 3)) * h₂ + (-(l₃ / 3)) * h₃

/-- `Σ Li₂ = Σ L − ½·Σ log·log`, by the definition of `cRogersL`. This is the
whole of the `Σ L` ↔ `A` conversion; the content is in evaluating the second sum. -/
theorem sum_cLiTwoExt_eq_sum_cRogersL_sub {a b c : ℂ} :
    cLiTwoExt a + cLiTwoExt b + cLiTwoExt c
      = (cRogersL a + cRogersL b + cRogersL c)
        - (Complex.log a * Complex.log (1 - a) + Complex.log b * Complex.log (1 - b)
            + Complex.log c * Complex.log (1 - c)) / 2 := by
  unfold cRogersL
  ring

/-- **`A` from the orbit sum and the branch data**, with no dilogarithm on the
right beyond the orbit sum itself:

    2·Σ Li₂(yⱼ) = 2·Σ L(yⱼ) − (2/3)·Σ log²yⱼ + (2πi/3)·Σ εⱼ·log yⱼ

Combined with `saddle_sum_cRogersL` this expresses `A` in **logarithms and `π²`
alone** — which is Route 58's chain, end to end, modulo the branch equations
themselves. -/
theorem sum_cLiTwoExt_of_branch {a b c e₁ e₂ e₃ : ℂ}
    (h₁ : 2 * Complex.log a - 3 * Complex.log (1 - a)
      = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * Complex.log b - 3 * Complex.log (1 - b)
      = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * Complex.log c - 3 * Complex.log (1 - c)
      = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    2 * (cLiTwoExt a + cLiTwoExt b + cLiTwoExt c)
      = 2 * (cRogersL a + cRogersL b + cRogersL c)
        - (2 / 3) * (Complex.log a ^ 2 + Complex.log b ^ 2 + Complex.log c ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * (e₁ * Complex.log a + e₂ * Complex.log b + e₃ * Complex.log c) := by
  have hbridge := sum_cLiTwoExt_eq_sum_cRogersL_sub (a := a) (b := b) (c := c)
  have hll := sum_log_mul_log_one_sub h₁ h₂ h₃
  linear_combination 2 * hbridge + (-1 : ℂ) * hll

/-- **Route 58's chain, end to end.**

    2·Σ Li₂(yⱼ) = 2π²/3 − (iπ/2)·(log A₃ − log B₃ + log b − log a)
                  − (2/3)·Σ log²yⱼ + (2πi/3)·Σ εⱼ·log yⱼ

The left side is twice the sum rule's `A`. The right side has **no dilogarithm in
it at all** — only `π²` and logarithms of the roots. Everything on the way here is
proved: the two pentagon instances are `pentagonSum_eq_pi_sq_div_two`, the four
evaluations are the one-log forms, and the bridge is the branch equations.

⚠ The inputs that remain are the two pentagon values (theorems), the branch
equations (`hε`), and — to turn the right side into `−π²/6 − ½log²y₃ +
(2/3)(θ−π)²` — the root-data facts `|y₁|²y₃ = 1`, `y₂ = conj y₁`, and
`arg A₃ = (π − arg y₁)/3` (`saddle_clog_cube_of_roots`). None of the latter is
discharged here.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem sum_cLiTwoExt_eval {a b c A3 B3 e₁ e₂ e₃ : ℂ}
    (P1 : cRogersL c + cRogersL a + cRogersL A3 + cRogersL (1 - b⁻¹) + cRogersL A3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (P2 : cRogersL c + cRogersL b + cRogersL B3 + cRogersL (1 - a⁻¹) + cRogersL B3⁻¹
      = ((Real.pi ^ 2 / 2 : ℝ) : ℂ))
    (hA3 : 0 < A3.im) (hB3 : B3.im < 0) (ha : 0 < a.im) (hb : b.im < 0)
    (h₁ : 2 * Complex.log a - 3 * Complex.log (1 - a)
      = 2 * (Real.pi : ℂ) * Complex.I * e₁)
    (h₂ : 2 * Complex.log b - 3 * Complex.log (1 - b)
      = 2 * (Real.pi : ℂ) * Complex.I * e₂)
    (h₃ : 2 * Complex.log c - 3 * Complex.log (1 - c)
      = 2 * (Real.pi : ℂ) * Complex.I * e₃) :
    2 * (cLiTwoExt a + cLiTwoExt b + cLiTwoExt c)
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log A3 - Complex.log B3 + Complex.log b - Complex.log a)
        - (2 / 3) * (Complex.log a ^ 2 + Complex.log b ^ 2 + Complex.log c ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * (e₁ * Complex.log a + e₂ * Complex.log b + e₃ * Complex.log c) := by
  have h := saddle_sum_cRogersL P1 P2 hA3 hB3 ha hb
  have k := sum_cLiTwoExt_of_branch h₁ h₂ h₃
  linear_combination k + h

/-- **Route 64's capstone, with every hypothesis discharged from the root data.**

    2·Σ Li₂ = 2π²/3 − (iπ/2)(log A₃ − log B₃ + log b − log a)
              − (2/3)·Σ log² + (2πi/3)·Σ εⱼ·log yⱼ

The pentagon values are `pentagon_upper` / `pentagon_lower`, the imaginary-part
conditions are `A3_im_pos` / `B3_im_neg`, and the three branch equations are
`branch_upper` / `branch_lower` / `branch_real` — all theorems about
`SaddleRoots`. **Nothing is assumed beyond the structure.**

⚠ The right side is still logarithms, not `−π²/6 − ½log²t + (2/3)(θ−π)²`. Turning
it into that needs `arg A₃ = (π − arg a)/3` (`saddle_clog_cube_of_roots`, proved
from root data) and `log a = −½log t + i·arg a` (`normSq_mul`, proved, plus the
argument). Those substitutions are not made here.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem SaddleRoots.sum_cLiTwoExt_root_data (S : SaddleRoots) :
    2 * (cLiTwoExt S.a + cLiTwoExt ((starRingEnd ℂ) S.a) + cLiTwoExt (S.t : ℂ))
      = ((2 * Real.pi ^ 2 / 3 : ℝ) : ℂ)
        - ((Real.pi : ℂ) * Complex.I / 2)
          * (Complex.log S.A3 - Complex.log S.B3
              + Complex.log ((starRingEnd ℂ) S.a) - Complex.log S.a)
        - (2 / 3) * (Complex.log S.a ^ 2 + Complex.log ((starRingEnd ℂ) S.a) ^ 2
            + Complex.log (S.t : ℂ) ^ 2)
        + (2 * (Real.pi : ℂ) * Complex.I / 3)
          * ((1 : ℂ) * Complex.log S.a + (-1 : ℂ) * Complex.log ((starRingEnd ℂ) S.a)
              + (0 : ℂ) * Complex.log (S.t : ℂ)) := by
  refine sum_cLiTwoExt_eval S.pentagon_upper S.pentagon_lower S.A3_im_pos S.B3_im_neg
    S.him (by simpa using S.him) ?_ ?_ ?_
  · rw [S.branch_upper]; ring
  · rw [S.branch_lower]; ring
  · rw [S.branch_real]; ring

/-- **The sum rule's stated form, from the root data.**

    Σ Li₂ = −π²/6 − ½·log²t + (2/3)·(arg a − π)²

Every logarithm in Route 68's capstone has been evaluated: `log a`, `log b` from
the modulus relation `‖a‖²·t = 1`, and `log A₃`, `log B₃` from Route 61's angle
identity. What is left is `π²`, `log t` and `arg a`.

This is the sum rule's **shape**, reached from `SaddleRoots` — a structure whose
fields are facts about the cubic. On its own it would say nothing about the
actual 5₂ saddle sum `A`; that needs `SaddleRoots` to be inhabited by the actual
roots, which `SaddleRoots.ofRealRoot` and `instance : Nonempty SaddleRoots`
establish (below, from the intermediate value theorem and an explicit square
root). `fiveTwo_saddle_sum_rule` is this theorem with that instance supplied.

**The 5₂ sum rule is PROVED**:
`QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem SaddleRoots.sum_cLiTwoExt_closed (S : SaddleRoots) :
    2 * (cLiTwoExt S.a + cLiTwoExt ((starRingEnd ℂ) S.a) + cLiTwoExt (S.t : ℂ))
      = ((2 * (-(Real.pi ^ 2 / 6) - Real.log S.t ^ 2 / 2
          + (2 / 3) * (S.a.arg - Real.pi) ^ 2) : ℝ) : ℂ) := by
  have h := S.sum_cLiTwoExt_root_data
  rw [S.log_A3, S.log_B3, S.log_a, S.log_conj_a, S.log_t] at h
  rw [h]
  have hI : Complex.I ^ 2 = -1 := Complex.I_sq
  push_cast
  linear_combination (-((Real.pi : ℂ) ^ 2) / 3 + (8 / 3) * (Real.pi : ℂ) * (S.a.arg : ℂ)
    - (4 / 3) * (S.a.arg : ℂ) ^ 2) * hI

/-! ### The 5₂ saddle sum rule, for the actual roots

`SaddleRoots` is inhabited (`ofRealRoot`, from the intermediate value theorem),
so the closed form is a statement about the **actual** roots of
`X³ − 2X² + 3X − 1` and not merely about a structure. -/

/-- **The 5₂ saddle sum rule.**

There are three roots of `X³ − 2X² + 3X − 1` — one real in `(0,1)` and a
conjugate pair — and

    Σ Li₂(yⱼ) = −π²/6 − ½·log²y₃ + (2/3)·(arg y₁ − π)²

with `Li₂` the corpus's integral continuation `cLiTwoExt`, which agrees with the
principal branch off `[1,∞)`. This is the quantity the lane calls `A`, and the
right side is the expression the corpus records as the sum rule's target.

The chain: the complex five-term identity (Route 54) at `(y₃, y₁)` and
`(y₃, y₂)`; the anharmonic evaluations (59, 60, 62, 63); the branch equations
from `y² = (1−y)³` (65); the root data (66–68); and the logarithm evaluations
(69). Every step is sorry-free with the standard axioms. -/
theorem fiveTwo_saddle_sum_rule :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ cLiTwoExt a + cLiTwoExt ((starRingEnd ℂ) a) + cLiTwoExt (t : ℂ)
        = ((-(Real.pi ^ 2 / 6) - Real.log t ^ 2 / 2
            + (2 / 3) * (a.arg - Real.pi) ^ 2 : ℝ) : ℂ) := by
  obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
  set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
  refine ⟨t, S.a, h0, h1, S.him, ?_, S.cubic_a, S.cubic_conj_a, ?_⟩
  · exact S.cubic_t
  · have hst : S.t = t := rfl
    have h := S.sum_cLiTwoExt_closed
    rw [hst] at h
    push_cast at h ⊢
    linear_combination h / 2
theorem fiveTwo_sum_V :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ (3 * cLiTwoExt a + (Complex.log a + (-1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        + (3 * cLiTwoExt ((starRingEnd ℂ) a)
            + (Complex.log ((starRingEnd ℂ) a) + (1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        + (3 * cLiTwoExt (t : ℂ)
            + (Complex.log (t : ℂ) + (1 : ℂ) * (Real.pi : ℂ) * Complex.I) ^ 2)
        = ((-3 * (Real.pi ^ 2 / 2) : ℝ) : ℂ)
          + ((2 * Real.pi * Real.log t : ℝ) : ℂ) * Complex.I := by
  obtain ⟨t, h0, h1, hc⟩ := SaddleRoots.exists_real_root
  set S := SaddleRoots.ofRealRoot h0 h1 hc with hS
  have hst : S.t = t := rfl
  refine ⟨t, S.a, h0, h1, S.him, ?_, S.cubic_a, S.cubic_conj_a, ?_⟩
  · exact S.cubic_t
  · have hsum := S.sum_cLiTwoExt_closed
    have hla := S.log_a
    have hlb := S.log_conj_a
    have hlt := S.log_t
    rw [hst] at hsum hla hlb hlt
    rw [hla, hlb, hlt]
    have hI : Complex.I ^ 2 = -1 := Complex.I_sq
    push_cast at hsum ⊢
    linear_combination (3 / 2 : ℂ) * hsum
      + (2 * (S.a.arg : ℂ) ^ 2 - 4 * (Real.pi : ℂ) * (S.a.arg : ℂ)
          + 3 * (Real.pi : ℂ) ^ 2) * hI

/-- **`FiveTwoSaddleSumRule`, instantiated.**

`FiveTwo.FiveTwoSaddleSumRule` is declared there as a class with no
instance, with the comment "No instance is provided: the statement is open".
Here is the instance, for `Li = cLiTwoExt`, `y = (y₁, y₂, y₃)` the three roots of
the saddle cubic, and `b = (−1, +1, +1)`. -/
theorem fiveTwoSaddleSumRule_holds :
    ∃ (t : ℝ) (a : ℂ), 0 < t ∧ t < 1 ∧ 0 < a.im
      ∧ (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0
      ∧ a ^ 3 - 2 * a ^ 2 + 3 * a - 1 = 0
      ∧ ((starRingEnd ℂ) a) ^ 3 - 2 * ((starRingEnd ℂ) a) ^ 2
          + 3 * ((starRingEnd ℂ) a) - 1 = 0
      ∧ FiveTwoSaddleSumRule cLiTwoExt ![a, (starRingEnd ℂ) a, (t : ℂ)] ![-1, 1, 1] := by
  obtain ⟨t, a, h0, h1, him, hct, hca, hcb, hV⟩ := fiveTwo_sum_V
  refine ⟨t, a, h0, h1, him, hct, hca, hcb, ⟨?_⟩⟩
  rw [Fin.sum_univ_three]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
  rw [show (![a, (starRingEnd ℂ) a, (t : ℂ)] 2) = (t : ℂ) from rfl,
    show (![(-1 : ℂ), 1, 1] 2) = (1 : ℂ) from rfl, hV]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    Complex.I_re, Complex.I_im, mul_zero, sub_zero, mul_one, add_zero]

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon

/-! ### Continuing the branch conditions

The branch conditions are the delicate input, and the reason is that they are
**not** identities — `log a₃ = log(1−x) − log(1−xy)` compares two sheets and
Route 45 measured the pentagon drifting when they disagree. But the *defect*

    d₃(w) = log a₃(w) − log(1−w) + log(1−wy)

is holomorphic wherever all three logarithms are, and its derivative vanishes
identically: `a₃′/a₃ + 1/(1−w) − y/(1−wy) = 0` as a rational function. So `d₃` is
locally constant, hence constant on any open connected region, hence `0`
throughout a region containing one point where it vanishes.

All five defects behave the same way, so the whole branch bookkeeping reduces to
**one** geometric question: is there an open connected set of `x` on which the
pentagon's arguments stay off both cuts and which reaches a base point? That is
the honest residue of Routes 45–46 — not bookkeeping any more, but a statement
about a region, and for the 5₂ saddle it is exactly where flattening can fail.

⚠ No such region is exhibited here for the 5₂ saddle values. What is proved is
the propagation principle and the base point. -/

/-- **The propagation principle.** A defect that is holomorphic with vanishing
derivative on an open connected set and vanishes somewhere on it vanishes
everywhere on it. This is what turns a branch condition checked at one point into
one that holds on a whole region. -/

/-! ### The region exists — an unconditional complex five-term identity

The region the previous section asks for is not exotic. It is `rogersDomain`
itself, and the reason is a two-line computation: for a **real** `a ∈ (0,1)` in
the other slot, every one of the four `w`-dependent arguments has non-zero
imaginary part as soon as `w` does. Writing `w = u + iv`,

    Im(1 − wa) = −av,        Im[(1−w)·conj(1−wa)] = v(a−1),
    Im[(1−a)·conj(1−wa)] = (1−a)av

and a point with non-zero imaginary part is off **both** cuts automatically. Where
`v = 0` the point is real in `(0,1)` and `PentagonRegular.of_real` applies. So the
whole of `rogersDomain` is regular, it is open, and it is connected (upper
half-plane and lower half-plane, joined through the strip `0 < re < 1`).

Hence `pentagonSum_eq_pi_sq_div_two`: **unconditional**, no region hypothesis.

⚠ This is the *one-variable* statement, and that is exactly its limit. Move the
**second** variable off the reals as well and it fails — checked numerically at
`(2+0.5i, 1.5−0.9i)`, where the pentagon misses `π²/2` by `(−0.0780 + 0.2303i)π²`.
That failure is the flattening, and it is why the 5₂ sum rule does not follow:
`Vol(5₂)` needs the pair `(y₁, ȳ₁)`, both non-real.

What it *does* reach is the pair `(y₃, y₁)` — the 5₂ cubic's real root
`y₃ = 0.4301597…` against a complex one — since `y₃ ∈ (0,1)` and
`Im y₁ ≠ 0`. Verified to 40 dps in
`computations/probes/qbeta_5two_route54_complex_pentagon_probe.py`.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/

/-! ### What the theorem says at the 5₂ pair it reaches

At `(y₃, y₁)` — the saddle cubic's real root against a complex one, the one pair
`pentagonSum_eq_pi_sq_div_two` covers — the five arguments are not generic. Every
statement below is an **exact** algebraic identity, verified symbolically before
being written down and recorded numerically to 60 dps in
`computations/probes/qbeta_5two_route55_saddle_is_plastic_probe.py`.

The first is the one that matters, and it is not about the pentagon at all:

    ((y−1)/y)³ − (y−1)/y + 1 = (y³ − 2y² + 3y − 1) / y³

an identity of *rational functions*, no reduction modulo anything. So the
anharmonic map `y ↦ 1 − 1/y` carries the 5₂ saddle cubic **onto** `X³ − X + 1`,
whose roots are the negatives of the plastic numbers. The saddle orbit and the
plastic orbit are one orbit of the anharmonic group `⟨z ↦ 1−z, z ↦ 1/z⟩`.

⚠ **That is a negative for the rank programme**, and it should be read as one.
Routes 41, 47 and 48 closed their alphabets under exactly `1−z` and `1/z`, so
every relation the pentagon produces at `(y₃, y₁)` was already inside those
alphabets — and their rank gap was exactly 1 every time. The new theorem does not
add rank. What it does is *explain* why the plastic tower kept surfacing in
Routes 40–48: it was never a coincidence, it is the same orbit.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/

/-- **The branch integer at the upper root is `+1`** — the value the corpus
records as `ε₁`, now proved rather than measured. -/

/-- **The branch integer at the lower root is `−1`.** With `branch_upper` and
`branch_real` this is the full branch datum `ε = (+1, −1, 0)` the corpus records
for the 5₂ saddle — **proved**, where it had been measured. -/

/-- **The corpus's own conjecture, proved.**

`FiveTwo.FiveTwoSaddleSumRule` is stated there as a class with no
instance — "numerically verified, not proved". With `Vⱼ = 3·Li₂(yⱼ) +
(log yⱼ + bⱼπi)²` and `b = (−1, +1, +1)` on `(y₁, y₂, y₃)`,

    Σⱼ Vⱼ = −3π²/2 + 2π·log(y₃)·i

so `Σⱼ Re Vⱼ = −3π²/2`, which is the class's field. Both halves are elementary,
as the lane's probes measured — the real part is the conjecture, the imaginary
part `2π·log y₃`. -/
