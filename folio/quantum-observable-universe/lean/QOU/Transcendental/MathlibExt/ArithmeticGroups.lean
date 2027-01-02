import QOU.Transcendental.MathlibExt.ArithmeticGroups.ModulusPlaceEmbedding

/-!
# Groups commensurable with `GL_n` of a ring of integers

Let `K` be a number field.  The elements of `GL_n(K)` that map `𝓞ⁿ` onto itself form the group
`GL_n(𝓞)`.  An element of a group that is commensurable with `GL_n(𝓞)` has determinant of
absolute norm `1`, so it acts on the product of the algebras of operators at the archimedean places
with determinant `±1`.

* `GeneralLinear.integerGroup`: the group `GL_n(𝓞)` in `GL_n(K)`.
* `GeneralLinear.modulus_placeEmbedding`: the determinant is the norm.
* `GeneralLinear.modulus_eq_one_of_commensurable`: it is `±1` for a commensurable group.

Archimedean step: T1 `GeneralLinear.modulus_eq_one_of_commensurable`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus NumberField NumberField.InfinitePlace

variable (K : Type) [Field K] [NumberField K] (κ : Type) [Fintype κ] [DecidableEq κ]

variable {K κ}

/-- **A group commensurable with `GL_n(𝓞)` acts with determinant `±1`.** -/
theorem modulus_eq_one_of_commensurable {Γ : Subgroup (GLK K κ)}
    (h : Γ.Commensurable (integerGroup K κ)) {g : GLK K κ} (hg : g ∈ Γ) :
    modulus ℝ (toRealPoints (placeEmbedding K) g) = 1 := by
  obtain ⟨n, hn, -, h₁⟩ := Subgroup.exists_pow_mem_of_relIndex_ne_zero h.2.relIndex_ne_zero hg
  have h₂ : |Algebra.norm ℚ (LinearMap.det (↑(g ^ n) : (κ → K) →ₗ[K] κ → K))| = 1 := by
    obtain ⟨a, ha⟩ := det_integral h₁.1.1
    obtain ⟨b, hb⟩ := det_integral h₁.1.2
    have hab : a * b = 1 := RingOfIntegers.ext <| by
      change algebraMap (𝓞 K) K a * algebraMap (𝓞 K) K b = 1
      rw [← ha, ← hb]
      refine (map_mul LinearMap.det _ _).symm.trans ?_
      exact (congrArg LinearMap.det (g ^ n).mul_inv).trans LinearMap.det_id
    refine Eq.trans (congrArg (fun y => |Algebra.norm ℚ y|) ha) ?_
    exact isUnit_iff_norm.1 (isUnit_iff_exists_inv.2 ⟨b, hab⟩)
  rw [Units.val_pow_eq_pow_val, map_pow, map_pow, abs_pow] at h₂
  have h₃ := (pow_eq_one_iff_of_nonneg (abs_nonneg _) hn.ne').1 h₂
  rw [modulus_placeEmbedding, ← Rat.cast_abs, h₃, Rat.cast_one, one_pow]

end MathlibExt.GeneralLinear
