import QOU.Transcendental.MathlibExt.FormGrowth.D

/-!
# Forms whose derivatives grow at most like a power of a weight

Let `a` be a family of continuous linear maps of a normed space, indexed by a set `X`, that map an
open set `U` to itself, let `o` be a point of `U`, and let `H ≥ 1` be a function on `X`.  In the
example `X` is a part of a group acting on `U`, so that the points `a(x) o` run through a part of
`U`, and pulling back along `a(x)` measures a form near `a(x) o` in an invariant way.  A form `η`
has growth `e` if for every `j` the `j`-th derivative at `o` of the pullback of `η` along `a(x)` is
bounded by a constant times `H(x)ᵉ⁺ʲ`.  Sums keep the growth, the exterior derivative raises it by
one, and multiplication by a function of growth zero keeps it.

* `SmoothForms.Growth`: the condition.
* `SmoothForms.Growth.d`: the exterior derivative.
* `SmoothForms.Growth.of_eventuallyEq_sum`: locally finite sums with coefficients.

Archimedean step: T3 `SmoothForms.Growth.of_eventuallyEq_sum`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace Poincare ManifoldForms
open scoped ContDiff Topology

variable {X E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E} {n : ℕ}

namespace Growth

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ} {e e' : ℕ}
  {η ζ : smoothForms F U n}

/-- A form that is near each point `a(x) o` a sum over a fixed finite set, with coefficients whose
derivatives have growth zero. -/
theorem of_eventuallyEq_sum {ι : Type*} (T : Finset ι) (ho : o ∈ U) (hH : ∀ x, 0 ≤ H x)
    (χ : ι → E → ℝ) (hχ : ∀ i ∈ T, ContDiffOn ℝ ∞ (χ i) U)
    (hχH : ∀ i ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
      ‖iteratedFDeriv ℝ j (fun y => χ i (a x y)) o‖ ≤ C * H x ^ j)
    (θ : ι → smoothForms F U n) (hθ : ∀ i ∈ T, Growth a ha o H e (θ i))
    (hη : ∀ x, η.1 =ᶠ[𝓝 (a x o)] fun y => ∑ i ∈ T, χ i y • (θ i).1 y) :
    Growth a ha o H e η := fun j => by
  choose! A hA hχ' using hχH
  choose! B hB hθ' using hθ
  let A' (i : ι) : ℝ := ∑ k ∈ Finset.range (j + 1), A i k
  let B' (i : ι) : ℝ := ∑ k ∈ Finset.range (j + 1), B i k
  have hA' {i : ι} (hi : i ∈ T) {k : ℕ} (hk : k ≤ j) : A i k ≤ A' i :=
    Finset.single_le_sum (f := A i) (fun k _ => hA i hi k)
      (Finset.mem_range.2 (Nat.lt_succ_of_le hk))
  have hB' {i : ι} (hi : i ∈ T) {k : ℕ} (hk : k ≤ j) : B i k ≤ B' i :=
    Finset.single_le_sum (f := B i) (fun k _ => hB i hi k)
      (Finset.mem_range.2 (Nat.lt_succ_of_le hk))
  have hA0 {i : ι} (hi : i ∈ T) : 0 ≤ A' i := Finset.sum_nonneg fun k _ => hA i hi k
  have hB0 {i : ι} (hi : i ∈ T) : 0 ≤ B' i := Finset.sum_nonneg fun k _ => hB i hi k
  refine ⟨∑ i ∈ T, 2 ^ j * A' i * B' i, Finset.sum_nonneg fun i hi =>
    mul_nonneg (mul_nonneg (by positivity) (hA0 hi)) (hB0 hi), fun x => ?_⟩
  set P := fun ζ : smoothForms F U n => pull (a x) (a x).contDiff.contDiffOn (ha x) ζ
  have he : (P η).1 =ᶠ[𝓝 o] fun y => ∑ i ∈ T, χ i (a x y) • (P (θ i)).1 y := by
    filter_upwards [U.isOpen.mem_nhds ho, (a x).continuous.continuousAt.eventually (hη x)]
      with y hy hy'
    simp only [P, pull_apply _ _ _ hy]
    rw [hy']
    exact (map_sum (ContinuousAlternatingMap.compContinuousLinearMapCLM (ι := Fin n) (G := F)
      (fderiv ℝ (a x) y)) _ T).trans (Finset.sum_congr rfl fun i _ => map_smul _ _ _)
  have hs {i : ι} (hi : i ∈ T) : ContDiffAt ℝ ∞ (fun y => χ i (a x y)) o :=
    ((hχ i hi).contDiffAt (U.isOpen.mem_nhds (ha x ho))).comp o (a x).contDiff.contDiffAt
  have hsum : iteratedFDeriv ℝ j (fun y => ∑ i ∈ T, χ i (a x y) • (P (θ i)).1 y) o =
      ∑ i ∈ T, iteratedFDeriv ℝ j (fun y => χ i (a x y) • (P (θ i)).1 y) o := by
    simp only [← iteratedFDerivWithin_univ]
    exact iteratedFDerivWithin_sum_apply uniqueDiffOn_univ (mem_univ o) fun i hi =>
      (((hs hi).smul (contDiffAt (P (θ i)) ho)).of_le (by exact_mod_cast le_top)).contDiffWithinAt
  rw [(he.iteratedFDeriv ℝ j).eq_of_nhds, hsum, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i hi => ?_)
  refine norm_iteratedFDeriv_smul_le_pow (hs hi) (contDiffAt (P (θ i)) ho) (hA0 hi) (hH x)
    (fun k hk => (hχ' i hi k x).trans ?_) fun k hk => (hθ' i hi k x).trans ?_
  · exact mul_le_mul_of_nonneg_right (hA' hi hk) (pow_nonneg (hH x) _)
  · exact mul_le_mul_of_nonneg_right (hB' hi hk) (pow_nonneg (hH x) _)

end Growth

end MathlibExt.SmoothForms
