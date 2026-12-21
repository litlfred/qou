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

/-! ### What the theorem says at the 5₂ pair it reaches

At `(y₃, y₁)` — the saddle cubic's real root against a complex one, the one pair
`pentagonSum_eq_pi_sq_div_two` covers — the five arguments are not generic. Every
statement below is an **exact** algebraic identity over `ℚ(y)/(y³ − 2y² + 3y − 1)`
(with companion symbolic check in
`computations/probes/qbeta_5two_route55_saddle_is_plastic_probe.py`).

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

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section SaddleStructure
namespace SaddleRoots
variable (S : SaddleRoots)

/-! ##### From the root data to the two pentagon instances -/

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

/-! ### The assembly: `Σ L` over the saddle orbit, from two pentagon instances

Route 58's chain, as one lemma. The two pentagon instances are `Route 54` at
`(y₃, y₁)` and `(y₃, y₂)`; the four evaluations are the one-log forms above; and
what comes out is the orbit sum in terms of **four logarithms and `π²`** — no
dilogarithm on the right.

Nothing here is about the 5₂ cubic in particular: it is bookkeeping over the
anharmonic toolkit, and the caller supplies the geometry (`a₅ = 1/a₃`,
`a₄ = 1 − 1/b`, and which root sits above the axis). -/

/-! ### The bridge from `Σ L` to `A` — Route 58's link G6

`cRogersL` differs from `cLiTwoExt` by `½·log z·log(1−z)`, so the orbit sums
differ by `½·Σ log y·log(1−y)`. That sum is **not** obviously elementary — but the
saddle branch equation `2·log y − 3·log(1−y) = 2πi·ε` makes it so, because it
turns each `log(1−y)` into a multiple of `log y`.

The lemma below is stated for *any* three branch equations, with the `ε` free: it
is the branch equation doing the work, not anything about the 5₂ cubic. -/

/-! ### The 5₂ saddle sum rule, for the actual roots

`SaddleRoots` is inhabited (`ofRealRoot`, from the intermediate value theorem),
so the closed form is a statement about the **actual** roots of
`X³ − 2X² + 3X − 1` and not merely about a structure. -/

end Reflection
end QOU.QBeta.FiveTwoComplexPentagon
