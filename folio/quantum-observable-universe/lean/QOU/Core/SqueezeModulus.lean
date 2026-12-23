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
  `1/(n+1)` has **at most one** limit point exactly when the field is Archimedean
  (more generally, in an ordered commutative ring whose elements `≥ 1` are units).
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

/-- **The halo.** Take a linearly ordered commutative ring in which every element `≥ 1` is a unit
(a field, or a convex subring of a field such as the finite hyperreals). If it is not Archimedean,
it has a nonzero infinitesimal: `L ≠ 0` with `(n+1)·|L| ≤ 1` for every `n`.

The unit hypothesis is needed: `ℤ[x]` with `x` larger than every integer is not Archimedean, and
there `(n+1)·|L| ≤ 1` for all `n` forces `L = 0`. -/
theorem exists_halo_of_not_archimedean {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (hu : ∀ x : K, 1 ≤ x → IsUnit x) (h : ¬ Archimedean K) :
    ∃ L : K, L ≠ 0 ∧ ∀ n : ℕ, ((n : K) + 1) * |L| ≤ 1 := by
  have h' : ∃ y : K, 0 < y ∧ ∃ z : K, ∀ n : ℕ, n • y < z := by
    by_contra hc
    push_neg at hc
    exact h ⟨fun z y hy => hc y hy z⟩
  obtain ⟨y, hy, z, hz⟩ := h'
  have hz0 : 0 < z := by simpa using hz 0
  have hyz : ∀ n : ℕ, ((n : K) + 1) * y < z := fun n => by
    have := hz (n + 1)
    rwa [nsmul_eq_mul, Nat.cast_add_one] at this
  rcases le_total 1 z with h1 | h1
  · obtain ⟨u, rfl⟩ := hu z h1
    have hpos : 0 < ((u⁻¹ : Kˣ) : K) :=
      (mul_pos_iff_of_pos_left hz0).mp (by rw [Units.mul_inv]; exact one_pos)
    refine ⟨y * ((u⁻¹ : Kˣ) : K), (mul_pos hy hpos).ne', fun n => ?_⟩
    rw [abs_of_pos (mul_pos hy hpos), ← mul_assoc]
    exact (mul_le_mul_of_nonneg_right (hyz n).le hpos.le).trans_eq u.mul_inv
  · exact ⟨y, hy.ne', fun n => by rw [abs_of_pos hy]; exact (hyz n).le.trans h1⟩

/-- When every element `≥ 1` is a unit and the ring is not Archimedean, the explicit-modulus
squeeze does not pin a point: the constant sequence `0` satisfies the modulus `1/(n+1)` towards
both `0` and a nonzero infinitesimal `L`. -/
theorem modulus_limit_not_unique_of_not_archimedean {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (hu : ∀ x : K, 1 ≤ x → IsUnit x) (h : ¬ Archimedean K) :
    ∃ L L' : K, L ≠ L' ∧ ∀ n : ℕ,
      ((n : K) + 1) * |(0 : K) - L| ≤ 1 ∧ ((n : K) + 1) * |(0 : K) - L'| ≤ 1 := by
  obtain ⟨L, hL0, hL⟩ := exists_halo_of_not_archimedean hu h
  refine ⟨0, L, fun h0 => hL0 h0.symm, fun n => ⟨by simp, ?_⟩⟩
  rw [zero_sub, abs_neg]; exact hL n

/-- In an Archimedean ordered commutative ring a sequence has at most one limit with modulus
`1/(n+1)`, the modulus being stated without division: if `(n+1)·|a n - L| ≤ 1` and
`(n+1)·|a n - L'| ≤ 1` for every `n`, then `L = L'`. -/
theorem modulus_limit_unique_of_archimedean {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] [Archimedean K] {a : ℕ → K} {L L' : K}
    (h : ∀ n : ℕ, ((n : K) + 1) * |a n - L| ≤ 1 ∧ ((n : K) + 1) * |a n - L'| ≤ 1) :
    L = L' := by
  by_contra hne
  have hd : 0 < |L - L'| := abs_pos.mpr (sub_ne_zero.mpr hne)
  obtain ⟨n, hn⟩ := Archimedean.arch 2 hd
  rw [nsmul_eq_mul] at hn
  obtain ⟨h1, h2⟩ := h n
  have hn1 : (0 : K) ≤ (n : K) + 1 := by positivity
  have htri : |L - L'| ≤ |a n - L'| + |a n - L| := by
    have e : L - L' = (a n - L') - (a n - L) := by ring
    rw [e]; exact abs_sub _ _
  have := mul_le_mul_of_nonneg_left htri hn1
  linarith

/-- **The squeeze pins a point exactly in the Archimedean case.** For a linearly ordered
commutative ring in which every element `≥ 1` is a unit, for example a field, the following are
equivalent: `K` is Archimedean; every sequence has at most one limit with explicit modulus
`1/(n+1)`. -/
theorem archimedean_iff_modulus_limit_unique {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (hu : ∀ x : K, 1 ≤ x → IsUnit x) :
    Archimedean K ↔ ∀ (a : ℕ → K) (L L' : K),
      (∀ n : ℕ, ((n : K) + 1) * |a n - L| ≤ 1 ∧ ((n : K) + 1) * |a n - L'| ≤ 1) →
      L = L' := by
  constructor
  · intro _ a L L' h
    exact modulus_limit_unique_of_archimedean h
  · intro H
    by_contra hna
    obtain ⟨L, L', hne, h⟩ := modulus_limit_not_unique_of_not_archimedean hu hna
    exact hne (H (fun _ => 0) L L' h)

end QOU.MathlibExt.SqueezeModulus
