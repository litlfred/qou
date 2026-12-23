import QOU.Transcendental.MathlibExt.InfinitesimalEquivariance.ContinuousMultilinear

/-!
# Equivariance under a one-parameter group implies equivariance under its generator

Let `A` be a real Banach algebra, `π` a representation of `Aˣ` and `θ` a multilinear map from a
finite-dimensional space `E` of elements of `A` to the smooth vectors of `π`.  Let `k(t)` be a curve
of units with `k(0) = 1` and derivatives `x` of `k` and `-x` of `k⁻¹` at `0`, such that the
conjugations by `k(t)` map `E` to itself and `θ(k(t) v k(t)⁻¹) = π(k(t)) θ(v)`.  Then `ρ(x) θ(v)` is
the sum over `i` of the values of `θ` at `v` with `vᵢ` replaced by `[x, vᵢ]`.

* `SmoothVectors.continuous_multilinear`: multilinear maps in finite dimension are continuous.
* `SmoothVectors.lieHom_eq_sum_update`: the statement.

Archimedean step: T3 `SmoothVectors.lieHom_eq_sum_update`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {E : Submodule ℝ A} [FiniteDimensional ℝ E] {n : ℕ}

/-- **Equivariance under a curve of units implies equivariance under its derivative.** -/
theorem lieHom_eq_sum_update (θ : MultilinearMap ℝ (fun _ : Fin n => E) H)
    (hθs : ∀ v, θ v ∈ smoothVectors π) {k : ℝ → Aˣ} {x : A} (hk₀ : k 0 = 1)
    (hk : HasDerivAt (fun t => (k t : A)) x 0) (hk' : HasDerivAt (fun t => (↑(k t)⁻¹ : A)) (-x) 0)
    (hkE : ∀ t, ∀ y ∈ E, (k t : A) * y * ↑(k t)⁻¹ ∈ E)
    (hθ : ∀ t (v : Fin n → E), θ (fun i => ⟨_, hkE t _ (v i).2⟩) = π (k t) (θ v))
    (v u : Fin n → E) (hu : ∀ i, (u i : A) = x * v i - v i * x) :
    (lieHom π x ⟨θ v, hθs v⟩ : H) = ∑ i, θ (update v i (u i)) := by
  let c (i : Fin n) (t : ℝ) : E := ⟨_, hkE t _ (v i).2⟩
  have h₀ (i : Fin n) : c i 0 = v i := Subtype.ext (by
    change (k 0 : A) * v i * ↑(k 0)⁻¹ = v i
    rw [hk₀, inv_one, Units.val_one, one_mul, mul_one])
  obtain ⟨q, hq⟩ := Submodule.ClosedComplemented.of_finiteDimensional E
  have hc (i : Fin n) : HasDerivAt (c i) (u i) 0 := by
    have h₁ : HasDerivAt (fun t => (c i t : A)) (u i : A) 0 := by
      have h := (hk.mul_const (v i : A)).mul hk'
      rw [hk₀, inv_one, Units.val_one, mul_one, one_mul, mul_neg, ← sub_eq_add_neg, ← hu] at h
      exact h
    have h₂ := q.hasFDerivAt.comp_hasDerivAt (0 : ℝ) h₁
    simpa only [Function.comp_def, hq] using h₂
  let Θ : ContinuousMultilinearMap ℝ (fun _ : Fin n => E) H := ⟨θ, continuous_multilinear θ⟩
  have h₃ : HasDerivAt (fun t => θ fun i => c i t) (∑ i, θ (update v i (u i))) 0 := by
    have h := (HasFDerivAt.multilinear_comp (f := Θ) fun i => (hc i).hasFDerivAt).hasDerivAt
    refine h.congr_deriv ?_
    rw [ContinuousLinearMap.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    change θ (update (fun j => c j 0) i ((1 : ℝ) • u i)) = _
    rw [one_smul]
    exact congrArg (fun w => θ (update w i (u i))) (funext h₀)
  have h₄ : HasDerivAt (fun t => π (k t) (θ v)) (fderiv ℝ (orbit π (θ v)) 1 x) 0 := by
    have h := hasFDerivAt_orbit (hθs v) (k 0)
    rw [hk₀, Units.val_one] at h
    have h' : HasFDerivAt (orbit π (θ v)) (fderiv ℝ (orbit π (θ v)) 1) (k 0 : A) := by
      rw [hk₀, Units.val_one]
      exact h
    refine (h'.comp_hasDerivAt (0 : ℝ) hk).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun t => (orbit_coe π (θ v) (k t)).symm)
  have h₅ : (fun t => θ fun i => c i t) = fun t => π (k t) (θ v) := funext fun t => hθ t v
  rw [h₅] at h₃
  exact h₄.unique h₃

end MathlibExt.SmoothVectors
