/-
# The bar-odd-tier resummation is ambiguous at **second order** — why `r = g₂−1` is a frame artifact

The deuteron binding is organised as `B = E₀ · C(q₀)`, `E₀ = μ₀ ℏ_q [3]_q[4]_q` (the naive q-Casimir),
with a total correction `C` split into a bar-odd tier `t = (v−v⁻¹)/[2]_v` and a bar-even tier `h²`.
The *frame* is the choice of how to resum the bar-odd tier into `C`. Two equally-motivated choices —

```
C_inv = 1/(1 − t)      (geometric / propagator resummation)
C_lin = 1 + t          (first-order / additive)
```

agree at first order (`1 + t + O(t²)`) but their difference is **exactly second order** in `t`:

```
C_inv − C_lin = t² / (1 − t).
```

This file proves that identity over a generic commutative ring (`[CommRing R]` with `u : Rˣ`
witnessing `1 - t`, §7c), and its consequence: the
bar-even coefficient `g₂`, being extracted at order `h²` *after* dividing out the bar-odd frame,
inherits this `O(t²)` ambiguity. Since `t = O(h)`, the frame difference is `O(h²)` — the **same order
as the whole bar-even signal `g₂·h²`**. Hence `r = g₂ − 1` is not frame-invariant: its value depends
on the bar-odd resummation convention (empirically it swings `~12×` its own size across natural
frames, `deuteron_g2_frame_artifact_probe.py`).

**What survives frame choice** is the prediction *through* `O(t)` (equivalently `O(h)`): every frame
agrees there, giving `B(deuteron)` to `~0.3–0.8%`. The sub-`0.1%` figure and the specific value
`g₂ = 1.0087` require picking one `O(t²)`-resummation and are therefore **not** frame-independent.

This file does not derive `B`; it machine-checks the second-order frame ambiguity that makes `r`
ill-posed and pins the frame-independent content to first order.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

namespace QOU.MassTheory.FrameAmbiguity

variable {R : Type*} [CommRing R]

/-- Geometric (propagator) resummation of the bar-odd tier, taking the unit `u : Rˣ` representing
`1 - t` (`Cinv u = u⁻¹`). -/
def Cinv (u : Rˣ) : R := (↑u⁻¹ : R)

/-- First-order (additive) form of the bar-odd tier. -/
def Clin (t : R) : R := 1 + t

/-- **The two resummations agree at first order and differ at exactly second order:**
`(1−t)⁻¹ − (1+t) = t² · (1−t)⁻¹`. The frame ambiguity is `O(t²)`, never `O(t)`. -/
theorem frame_diff_second_order (t : R) (u : Rˣ) (hu : (u : R) = 1 - t) :
    Cinv u - Clin t = t ^ 2 * (↑u⁻¹ : R) := by
  unfold Cinv Clin
  have h1 : (1 - t) * (↑u⁻¹ : R) = 1 := by rw [← hu, Units.mul_inv]
  calc (↑u⁻¹ : R) - (1 + t)
      = (↑u⁻¹ : R) - (1 + t) * ((1 - t) * (↑u⁻¹ : R)) := by rw [h1, mul_one]
    _ = t ^ 2 * (↑u⁻¹ : R) := by ring

/-- **The bar-even coefficient inherits the `O(t²)` frame difference.** With the bar-even tier
extracted as `g = (C − 1) · hsq⁻¹` after using bar-odd frame `C`, the two frames differ by
`(Cinv − Clin) · hsq⁻¹ = t² · (u⁻¹ · hsq⁻¹)`. Since `t = O(h)`, this is `O(1)` in `h` — the same
size as `g` itself, so `g` (hence `r = g − 1`) is **not** frame-invariant. -/
theorem g_frame_difference (t : R) (u hsq : Rˣ) (hu : (u : R) = 1 - t) :
    (Cinv u - 1) * (↑hsq⁻¹ : R) - (Clin t - 1) * (↑hsq⁻¹ : R)
      = t ^ 2 * ((↑u⁻¹ : R) * (↑hsq⁻¹ : R)) := by
  have hd := frame_diff_second_order t u hu
  calc (Cinv u - 1) * (↑hsq⁻¹ : R) - (Clin t - 1) * (↑hsq⁻¹ : R)
      = (Cinv u - Clin t) * (↑hsq⁻¹ : R) := by ring
    _ = t ^ 2 * ((↑u⁻¹ : R) * (↑hsq⁻¹ : R)) := by rw [hd]; ring

/-- **First-order (frame-invariant) content.** Both frames reduce to `1 + t` modulo `O(t²)`:
their difference vanishes to first order, so the prediction *through* `O(t)` is frame-independent.
Stated as: the linearisations coincide (`Clin` is the common first-order part, and `Cinv − Clin` has
no constant or linear term — it is `t² · Cinv u`). -/
theorem common_first_order (t : R) (u : Rˣ) (hu : (u : R) = 1 - t) :
    Cinv u - Clin t = t ^ 2 * Cinv u :=
  frame_diff_second_order t u hu

end QOU.MassTheory.FrameAmbiguity
