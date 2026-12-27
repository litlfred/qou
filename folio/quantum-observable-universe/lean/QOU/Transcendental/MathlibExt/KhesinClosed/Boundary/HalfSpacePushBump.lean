import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.HalfSpacePush

/-!
# The half-space push, scaled by a tangential bump

Toward the collar push of bean `qou-uw6b`. In the model `ℝ³` with boundary `{x₂ = 0}`, let
`tang x = x − x₂·e₂` be the tangential part of `x` and let `χ` be a `C¹` function with values
in `[0, 1]`. The map `pushB ε c χ x = x + χ(tang x)·ψ(x₂)·e₂` is

* `C¹` (`contDiff_pushB`);
* the identity where `x₂ ≥ ε` or where `χ(tang x) = 0` (`pushB_of_le`, `pushB_of_chi_zero`);
* height-raising by at most `cε²`, without changing the tangential part (`pushB_two`,
  `tang_pushB`);
* into the open half-space at every boundary point where `χ(tang x) > 0` (`pushB_pos`);
* injective on the closed half-space when `2cε < 1` (`pushB_injOn`), because on each vertical
  line it is `s ↦ s + k·ψ(s)` with `k = χ(tang x) ∈ [0, 1]`.

With `χ` compactly supported, it is the identity outside a compact box, which is what lets it
be extended by the identity from one chart to the whole manifold.
-/

set_option autoImplicit false
open Set

namespace MathlibExt.KhesinClosed.HalfSpacePush

local notation "E3" => EuclideanSpace ℝ (Fin 3)
local notation "e₂" => EuclideanSpace.single (2 : Fin 3) (1 : ℝ)

/-- The tangential part of a point: its projection to the boundary plane. -/
noncomputable def tang (x : E3) : E3 := x - x 2 • e₂

lemma tang_two (x : E3) : tang x 2 = 0 := by simp [tang]

lemma tang_add_smul (x : E3) (t : ℝ) : tang (x + t • e₂) = tang x := by
  ext i; fin_cases i <;> simp [tang] <;> ring

lemma contDiff_tang : ContDiff ℝ 1 tang := by
  have hp : ContDiff ℝ 1 fun x : E3 => x 2 := by
    have := (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 3) 2).contDiff (n := 1)
    exact this
  exact contDiff_id.sub (hp.smul contDiff_const)

/-- **The bumped push.** -/
noncomputable def pushB (ε c : ℝ) (χ : E3 → ℝ) (x : E3) : E3 :=
  x + (χ (tang x) * ψ ε c (x 2)) • e₂

lemma pushB_two (ε c : ℝ) (χ : E3 → ℝ) (x : E3) :
    pushB ε c χ x 2 = x 2 + χ (tang x) * ψ ε c (x 2) := by
  simp [pushB, EuclideanSpace.single_apply]

lemma tang_pushB (ε c : ℝ) (χ : E3 → ℝ) (x : E3) : tang (pushB ε c χ x) = tang x :=
  tang_add_smul x _

lemma contDiff_pushB (ε c : ℝ) {χ : E3 → ℝ} (hχ : ContDiff ℝ 1 χ) :
    ContDiff ℝ 1 (pushB ε c χ) := by
  have hp : ContDiff ℝ 1 fun x : E3 => x 2 := by
    have := (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 3) 2).contDiff (n := 1)
    exact this
  exact contDiff_id.add (((hχ.comp contDiff_tang).mul ((contDiff_ψ ε c).comp hp)).smul
    contDiff_const)

lemma pushB_of_le {ε c : ℝ} (χ : E3 → ℝ) {x : E3} (h : ε ≤ x 2) : pushB ε c χ x = x := by
  simp [pushB, ψ_of_le h]

lemma pushB_of_chi_zero (ε c : ℝ) {χ : E3 → ℝ} {x : E3} (h : χ (tang x) = 0) :
    pushB ε c χ x = x := by
  simp [pushB, h]

/-- The push raises the height by at most `cε²`. -/
lemma pushB_two_le {ε c : ℝ} (hε : 0 ≤ ε) (hc : 0 ≤ c) {χ : E3 → ℝ}
    (hχ0 : ∀ y, 0 ≤ χ y) (hχ1 : ∀ y, χ y ≤ 1) {x : E3} (hx : 0 ≤ x 2) :
    x 2 ≤ pushB ε c χ x 2 ∧ pushB ε c χ x 2 ≤ x 2 + c * ε ^ 2 := by
  rw [pushB_two]
  have h0 := ψ_nonneg (ε := ε) hc (x 2)
  have h1 : ψ ε c (x 2) ≤ c * ε ^ 2 := by
    unfold ψ sqPos
    have : max (ε - x 2) 0 ≤ ε := max_le (by linarith) hε
    have : (max (ε - x 2) 0) ^ 2 ≤ ε ^ 2 := pow_le_pow_left₀ (le_max_right _ _) this 2
    exact mul_le_mul_of_nonneg_left this hc
  constructor
  · nlinarith [hχ0 (tang x)]
  · nlinarith [hχ0 (tang x), hχ1 (tang x)]

/-- A boundary point where the bump is positive is pushed into the open half-space; a point
already inside stays inside. -/
lemma pushB_pos {ε c : ℝ} (hε : 0 < ε) (hc : 0 < c) {χ : E3 → ℝ}
    (hχ0 : ∀ y, 0 ≤ χ y) {x : E3} (hx : 0 ≤ x 2) (h : 0 < x 2 ∨ 0 < χ (tang x)) :
    0 < pushB ε c χ x 2 := by
  rw [pushB_two]
  have h0 := ψ_nonneg (ε := ε) hc.le (x 2)
  rcases h with h | h
  · nlinarith [hχ0 (tang x)]
  · rcases hx.lt_or_eq with hx | hx
    · nlinarith [hχ0 (tang x)]
    · rw [← hx]
      have : ψ ε c 0 = c * ε ^ 2 := by simp [ψ, sqPos, max_eq_left hε.le]
      rw [this]; positivity

lemma ψ_smul (ε c k s : ℝ) : k * ψ ε c s = ψ ε (k * c) s := by
  simp only [ψ]; ring

/-- **The bumped push is injective on the closed half-space** when `2cε < 1`. -/
lemma pushB_injOn {ε c : ℝ} (hε : 0 ≤ ε) (hc : 0 ≤ c) (hcε : 2 * c * ε < 1) {χ : E3 → ℝ}
    (hχ0 : ∀ y, 0 ≤ χ y) (hχ1 : ∀ y, χ y ≤ 1) :
    InjOn (pushB ε c χ) {x : E3 | 0 ≤ x 2} := by
  intro x hx y hy hxy
  have ht : tang x = tang y := by rw [← tang_pushB ε c χ x, hxy, tang_pushB]
  set k := χ (tang x)
  have hk0 : 0 ≤ k * c := mul_nonneg (hχ0 _) hc
  have hkε : 2 * (k * c) * ε < 1 := by
    have : k * c ≤ c := by nlinarith [hχ1 (tang x)]
    nlinarith
  have h2 : x 2 = y 2 := by
    have := congrArg (fun z : E3 => z 2) hxy
    simp only [pushB_two, ← ht, ψ_smul] at this
    exact (add_ψ_strictMonoOn hε hk0 hkε).injOn hx hy this
  have : x = tang x + x 2 • e₂ := by simp [tang]
  rw [this, ht, h2]; simp [tang]

end MathlibExt.KhesinClosed.HalfSpacePush
