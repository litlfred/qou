import QOU.Transcendental.MathlibExt.StableTraceForm.StableFormMul

/-!
# The trace forms on the homology of `GL(R)`

Let `R` be a commutative ring with homomorphisms `φ i : R → 𝕜 i` to the real or the complex numbers, finite
in number, such that `R` is discrete in their product. A linear form `l` on `∏ 𝕜 i` gives a trace on
operators, and so a linear form on `H_p(GL_N(R); ℚ)`. If `R` has a finite stable range, these agree for
large `N` and define a linear form on `H_p(GL(R); ℚ)`.

* `BorelRegulator.stableForm`: this linear form.
* `BorelRegulator.stableForm_mul`: it is additive for the block sum.
* `BorelRegulator.BasicInjective`: the condition that a basic alternating form with zero class is zero.
* `BorelRegulator.eq_zero_of_stableForm`: under this condition, if the linear form of `l` in degree
  `2 m + 1` is zero on the rational K-group, then `l` is zero on the vectors `z` with
  `star z = (-1)^m z`.

Archimedean step: T3 `BorelRegulator.eq_zero_of_stableForm`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

section Stable

variable [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

/-- The classes of the basic forms of degree `p` are independent for `GL_N(R)`, `N` large. -/
def BasicInjective (p : ℕ) : Prop := ∃ M, ∀ N ≥ M, ∀ β : (action (RealPoints 𝕜 (Fin N))).isotropyInvariants
  (1 : (RealPoints 𝕜 (Fin N))ˣ →* (ℝ →L[ℝ] ℝ)) (p + 1) 1, β ∈ basicForms 𝕜 (Fin N) ℝ p →
    trivialMap (levelEmbedding φ N) (finite_levelEmbedding φ hφ N) (starConvex_realPoints _) (p + 1) β = 0 →
      β = 0

variable {φ hφ}

/-- **The linear forms on the primitive classes determine the vector**: if the form of `l` is zero on
the primitive classes of degree `2 m + 1`, then `l z = 0` for all `z` with `star z = (-1)^m z`. -/
theorem eq_zero_of_stableForm {m : ℕ} (hm : m ≠ 0) (hb : BasicInjective φ hφ (2 * m))
    {l : Dual ℝ (∀ i, 𝕜 i)}
    (hl : ∀ x : RationalK R (2 * m + 1), stableForm φ hφ hs hR (2 * m + 1) l x = 0)
    {z : ∀ i, 𝕜 i} (hz : z ∈ signedPart 𝕜 m) : l z = 0 := by
  have hp : 2 ≤ 2 * m + 1 := by omega
  have h₀ : stableForm φ hφ hs hR (2 * m + 1) l = 0 :=
    (stableBlocks R).eq_zero_of_primitive (stableForm_mul φ hφ hs hR hp l) (by omega)
      fun x hx => hl ⟨x, hx⟩
  obtain ⟨M, hM⟩ := hb
  let n := max M (2 * (2 * m + 1) + s + 1)
  have hn : n ≤ 2 ^ n := Nat.lt_two_pow_self.le
  have h₁ : levelForm φ hφ (2 ^ n) (2 * m + 1) l = 0 := LinearMap.ext fun x => by
    rw [← stableForm_level φ hφ hs hR hp ((le_max_right _ _).trans hn), h₀]
    rfl
  obtain ⟨c, hc, v, hv⟩ := exists_placeTrace_eq (𝕜 := 𝕜) (n := n)
    ((by omega : 2 * m ≤ 2 * (2 * m + 1) + s + 1).trans (le_max_right _ _)) hz
  have h₂ := traceClass_eq_zero _ _ _ h₁ (fun β hβ h => hM _ ((le_max_left _ _).trans hn) β ?_ h) v
  · refine (mul_eq_zero.1 ?_).resolve_left hc
    refine (map_smul l c z).symm.trans ?_
    rw [← hv]
    exact h₂
  · subst hβ
    intro w
    have hτ := (formTrace 𝕜 (Fin (2 ^ n)) l).2
    refine Eq.trans ?_ (traceForm_one_cons hτ (fun x hx => by linarith) hm
      fun j => (w j : RealPoints 𝕜 (Fin (2 ^ n))))
    refine congrArg (formTrace 𝕜 (Fin (2 ^ n)) l).1 (congrArg (standardForm ℝ _ _) ?_)
    exact funext fun j => Fin.cases rfl (fun j => rfl) j

end Stable

end MathlibExt.BorelRegulator
