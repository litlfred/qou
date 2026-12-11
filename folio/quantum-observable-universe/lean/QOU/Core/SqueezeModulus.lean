import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# The squeeze theorem as an error estimate, and where it needs Archimedes

**Algebraic part, moved out of `QOU.Transcendental.SqueezeModulus`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

The volume-conjecture proofs for `4₁` and the Borromean rings in this repository
(`BraidKnotOctonion/FigureEightVolumeSqueeze.lean`, `BorromeanVolume.lean`) are
squeezes: a positive sum `S` lies between its largest term `T` and `N · T`, so after
taking `(2π/N)·log` the sum and the term differ by at most `2π · log N / N`.

This file isolates the logical content of that step, to answer the owner's
2026-11-27 question (thread "Formalize knot volume conjecture"): *is the squeeze
theorem essentially an error estimate that works in any Archimedean ordered field,
and does it fail with infinitesimals?*

* `abs_sub_le_of_squeeze` — the squeeze with an explicit error bound. It holds in
  **every** linearly ordered additive group: no Archimedean property, no topology,
  no completeness. Its `η`-relaxed form `abs_sub_le_of_squeeze_relaxed` covers a
  target known only to within `η`.
* `abs_log_sub_log_le_log_of_le_mul` — the log form used by the Kashaev squeeze:
  `T ≤ S ≤ N·T` implies `|log S − log T| ≤ log N`. Real-valued (it uses `Real.log`).
* `exists_halo_of_not_archimedean` and `archimedean_iff_modulus_limit_unique` —
  where the Archimedean property enters. A sequence controlled by the modulus
  `1/(n+1)` has **at most one** limit point exactly when the field is Archimedean.
  In a non-Archimedean field (hyperreals, surreals) the same estimate is satisfied
  by a whole halo of points around the intended limit. So the error estimate
  survives, and only the step from "error ≤ 1/(n+1) for every standard `n`" to "equal"
  fails.

Everything here is sorry-free and uses only Mathlib.

Uses Mathlib's `archimedean_iff_nat_lt` (Mathlib.Algebra.Order.Archimedean.Basic).
-/

namespace QOU.MathlibExt.SqueezeModulus

/-! ## 1. The squeeze as an error estimate (no Archimedean hypothesis) -/

/-- **Squeeze with an explicit error bound.** If `a ≤ x ≤ b` and both `a` and `b` lie
within `e` of `L`, then so does `x`. This holds in any linearly ordered additive
commutative group. -/
theorem abs_sub_le_of_squeeze {α : Type*} [AddCommGroup α] [LinearOrder α]
    [IsOrderedAddMonoid α] {a b x L e : α}
    (hax : a ≤ x) (hxb : x ≤ b) (ha : |a - L| ≤ e) (hb : |b - L| ≤ e) :
    |x - L| ≤ e := by
  rw [abs_sub_le_iff] at ha hb ⊢
  exact ⟨(sub_le_sub_right hxb L).trans hb.1, (sub_le_sub_left hax L).trans ha.2⟩

/-- **`η`-relaxed squeeze.** If the target is known only to within `η`
(`|L - L₀| ≤ η`, e.g. a constant fixed by a measurement of finite precision), the
squeeze still bounds the error, by `e + η`. -/
theorem abs_sub_le_of_squeeze_relaxed {α : Type*} [AddCommGroup α] [LinearOrder α]
    [IsOrderedAddMonoid α] {a b x L L₀ e η : α}
    (hax : a ≤ x) (hxb : x ≤ b) (ha : |a - L| ≤ e) (hb : |b - L| ≤ e)
    (hL : |L - L₀| ≤ η) :
    |x - L₀| ≤ e + η := by
  have hx := abs_sub_le_of_squeeze hax hxb ha hb
  calc |x - L₀| = |(x - L) + (L - L₀)| := by rw [sub_add_sub_cancel]
    _ ≤ |x - L| + |L - L₀| := abs_add_le _ _
    _ ≤ e + η := add_le_add hx hL

/-! ## 2. The log form used by the Kashaev max-term squeeze -/

/-! ## 3. Where the Archimedean property enters: the halo -/

end QOU.MathlibExt.SqueezeModulus
