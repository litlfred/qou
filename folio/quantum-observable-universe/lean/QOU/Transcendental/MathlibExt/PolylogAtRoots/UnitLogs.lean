import Mathlib.NumberTheory.NumberField.Units.DirichletTheorem

/-!
# The rational span of the logarithms of units

Let `K` be a number field with an embedding `φ` in `ℂ`. By Dirichlet's unit theorem every unit is a root of unity times
a product of integer powers of a fundamental system. So the numbers `log ‖φ u‖`, for the units `u`, lie in the rational
span of `rank K` of them.

Archimedean step: T3 `mem_span_log_units`: the logarithm of the complex absolute value turns the unit theorem into a
statement on real numbers.
-/

set_option autoImplicit false

open NumberField NumberField.Units

/-- **The logarithms of the units lie in the rational span of the logarithms of a fundamental system.** -/
theorem mem_span_log_units {K : Type*} [Field K] [NumberField K] (φ : K →+* ℂ) (u : (𝓞 K)ˣ) :
    Real.log ‖φ (u : 𝓞 K)‖ ∈
      Submodule.span ℚ (Set.range fun i : Fin (rank K) => Real.log ‖φ (fundSystem K i : 𝓞 K)‖) := by
  obtain ⟨⟨⟨z, hz⟩, e⟩, he, -⟩ := exist_unique_eq_mul_prod K u
  let L : (𝓞 K)ˣ →* Multiplicative ℝ :=
    { toFun := fun v => Multiplicative.ofAdd (Real.log ‖φ (v : 𝓞 K)‖)
      map_one' := by simp
      map_mul' := fun v w => by
        rw [← ofAdd_add, ← Real.log_mul]
        · simp
        all_goals simp [NumberField.RingOfIntegers.coe_eq_zero_iff] }
  have hL : ∀ v : (𝓞 K)ˣ, Real.log ‖φ (v : 𝓞 K)‖ = Multiplicative.toAdd (L v) := fun _ => rfl
  have hz0 : Real.log ‖φ (z : 𝓞 K)‖ = 0 := by
    obtain ⟨n, hn, h⟩ := isOfFinOrder_iff_pow_eq_one.1 ((CommGroup.mem_torsion _ _).1 hz)
    have h1 : ‖φ (z : 𝓞 K)‖ ^ n = 1 := by
      have := congrArg (fun v : (𝓞 K)ˣ => ‖φ (v : 𝓞 K)‖) h
      simpa using this
    rw [(pow_eq_one_iff_of_nonneg (norm_nonneg _) hn.ne').1 h1, Real.log_one]
  rw [he, hL, map_mul, map_prod, toAdd_mul, toAdd_prod, ← hL, hz0, zero_add]
  refine Submodule.sum_mem _ fun i _ => ?_
  rw [map_zpow, toAdd_zpow, ← hL, ← Int.cast_smul_eq_zsmul ℚ]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
