import QOU.Core.LogCutMulPos

/-!
# QOU.Core.MultiplicityNotExtensiveCuts — the multiplicity exclusion without `ℝ`

Strangler shard S2 (2026-12-05). `QOU/Transcendental/MassTheory/MultiplicityNotExtensive.lean`
shows that the multiplicity channel of a trace-sum binding law grows like `√A`, not like `A`.
Its pieces are restated here without the real numbers:

* **The `√` algebra** (`sqrt_lt_linear_of_sq_lt`, `sqrt_law_shortfall`, `sqrt_law_undershoots`,
  `sqrt_per_nucleon_antitone`) holds in any ordered commutative ring, for any `s ≥ 0` with
  `s · s = A`. `√` is an algebraic extension, so no archimedean step is involved. Taking
  `s = Real.sqrt A` gives the real statements back. `sqrt_per_nucleon_antitone` is stated with
  the denominators cleared (`c·s₂·A₁ ≤ c·s₁·A₂`), which is the same inequality for `A₁, A₂ > 0`.
* **The log surplus** `log T − log M` is read on cuts. For located cuts `M, m` in
  `[lo, hi]`, `0 < lo`, and a cut `T ≤ m·M`, the log of `T` lies below `log m + log M`
  (`multiplicitySurplus_le_log_card_cut`: the surplus is at most `log m`). For `M ≤ T` the
  log of `M` lies below the log of `T` (`applyMono_logCut_le`: the surplus is nonnegative).

The step `exp (a·A) ≤ m` from `a·A ≤ log m` and the assembled exclusion stay in the
`Transcendental` module.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.MultiplicityNotExtensive

/-! ## The `√` algebra, over an ordered commutative ring -/

section SqrtAlgebra

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **A `c·√A` law falls strictly below any positive linear rate once `c² < a²·A`.** Here
`s ≥ 0` is any square root of `A`. (Over `ℝ`, `c² < a²A` is `(c/a)² < A`.) -/
theorem sqrt_lt_linear_of_sq_lt {a c A s : K} (ha : 0 < a) (hc : 0 ≤ c) (hs : 0 ≤ s)
    (hsA : s * s = A) (hA : c ^ 2 < a ^ 2 * A) : c * s < a * A := by
  have hcs : c < a * s := by
    by_contra h
    push_neg at h
    have h2 : (a * s) * (a * s) ≤ c * c := mul_self_le_mul_self (by positivity) h
    have : (a * s) * (a * s) = a ^ 2 * A := by rw [← hsA]; ring
    nlinarith
  have hs0 : 0 < s := by
    rcases hs.lt_or_eq with h | h
    · exact h
    · rw [← h] at hcs; simp at hcs; linarith
  have := mul_lt_mul_of_pos_right hcs hs0
  calc c * s < a * s * s := this
    _ = a * A := by rw [mul_assoc, hsA]

/-- **The shortfall of a `√` law against saturation is exactly the square root of the mass
ratio.** For `s · s = r`: `B₁ · r = s · (B₁ · s)`. -/
theorem sqrt_law_shortfall (r B₁ s : K) (hsr : s * s = r) : B₁ * r = s * (B₁ * s) := by
  rw [← hsr]; ring

/-- The shortfall is strict once the mass ratio exceeds one. -/
theorem sqrt_law_undershoots {r B₁ s : K} (hs : 0 ≤ s) (hsr : s * s = r) (hr : 1 < r)
    (hB : 0 < B₁) : B₁ * s < B₁ * r := by
  have h1 : 1 < s := by
    by_contra h
    push_neg at h
    have : s * s ≤ 1 * 1 := mul_self_le_mul_self hs h
    linarith
  have hsr' : s < r := by rw [← hsr]; nlinarith
  exact mul_lt_mul_of_pos_left hsr' hB

/-- **Per nucleon, a `√` law decays**, with denominators cleared: for `0 < A₁ ≤ A₂` and
square roots `s₁, s₂ ≥ 0`, `c·s₂·A₁ ≤ c·s₁·A₂`, i.e. `c·s₂/A₂ ≤ c·s₁/A₁`. -/
theorem sqrt_per_nucleon_antitone {c A₁ A₂ s₁ s₂ : K} (hc : 0 ≤ c) (hs₁ : 0 ≤ s₁)
    (hs₂ : 0 ≤ s₂) (h₁ : s₁ * s₁ = A₁) (h₂ : s₂ * s₂ = A₂) (h12 : A₁ ≤ A₂) :
    c * s₂ * A₁ ≤ c * s₁ * A₂ := by
  have hle : s₁ ≤ s₂ := by
    by_contra h
    push_neg at h
    have : s₂ * s₂ < s₁ * s₁ := mul_self_lt_mul_self hs₂ h
    linarith
  have key : 0 ≤ c * s₁ * s₂ * (s₂ - s₁) :=
    mul_nonneg (mul_nonneg (mul_nonneg hc hs₁) hs₂) (sub_nonneg.2 hle)
  rw [← h₁, ← h₂]
  nlinarith [key]

end SqrtAlgebra

/-! ## The log surplus, on cuts -/

open QOU.Core.LawvereCut QOU.Core.OddModulus QOU.Core.ExpCutAdd QOU.Core.CutApply
open QOU.Core.LogCutMulPos

/-- **`log` is monotone between cuts.** If no lower probe of `X` lies above an upper probe of
`Y`, then no lower probe of `log X` lies above an upper probe of `log Y` (the intervals of
the two images may differ; only `0 < lo` matters). With `X = M`, `Y = T` this is the
nonnegativity of the multiplicity surplus `log T − log M` when `M ≤ T`. -/
theorem applyMono_logCut_le {X Y : Cut ℚ} {lo hi lo' hi' : ℚ} (hlo : 0 < lo)
    (hlo' : 0 < lo') (h : ∀ x y, X.lower x → Y.upper y → x ≤ y) :
    ∀ a b, (Cut.applyMono logCut lo hi (logCut_monoOn hlo) X).lower a →
      (Cut.applyMono logCut lo' hi' (logCut_monoOn hlo') Y).upper b → a ≤ b := by
  rintro a b ⟨x, hx, hlox, a₀, ha₀, haa⟩ ⟨y, hy, _, b₀, hb₀, hbb⟩
  have := logCut_le (hlo.trans_le hlox) (h x y hx hy) ha₀ hb₀
  linarith

/-- **The multiplicity surplus is at most `log (card)`, on cuts.** For located cuts `M, m` in
`[lo, hi]`, `0 < lo`, and a cut `T` with `T ≤ m·M` (no lower probe of `T` above an upper
probe of the product cut), no lower probe of `log T` lies above an upper probe of
`log m + log M`. -/
theorem multiplicitySurplus_le_log_card_cut {T M m : Cut ℚ} {lo hi : ℚ} (hlo : 0 < lo)
    (hm : Cut.InInterval m lo hi) (hM : Cut.InInterval M lo hi) (hml : m.Located)
    (hMl : M.Located)
    (h : ∀ t p, T.lower t → (QOU.Core.CutArithmetic.Cut.mulPos m M).upper p → t ≤ p) :
    ∀ a b, (Cut.applyMono logCut (lo * lo) (hi * hi) (logCut_monoOn (mul_pos hlo hlo)) T).lower a →
      (Cut.add (Cut.applyMono logCut lo hi (logCut_monoOn hlo) m)
        (Cut.applyMono logCut lo hi (logCut_monoOn hlo) M)).upper b → a ≤ b := by
  intro a b ha hb
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨r, s, hr, hs, hrs⟩ := logCut_mulPos_located hlo hm hM hml hMl ε hε
  have k1 := applyMono_logCut_le (mul_pos hlo hlo) (mul_pos hlo hlo) h a s ha hs
  have k2 := (logCut_mulPos m M hlo).1 r b hr hb
  linarith

end QOU.Mass.MultiplicityNotExtensive
