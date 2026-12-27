import QOU.Transcendental.MathlibExt.StableTraceForm.StableFormLevel

/-!
# The trace forms on the homology of `GL(R)`, step 9 of 10: `stableForm_mul`

The overview is in `QOU.Transcendental.MathlibExt.StableTraceForm`.

Archimedean step: T3 `BorelRegulator.stableForm_mul`
-/

namespace MathlibExt.BorelRegulator

open HermitianSquares StandardForm GeneralLinear DiscreteLinearGroup KTheory Module

variable {R : Type} [CommRing R] {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)]
  (φ : ∀ i, R →+* 𝕜 i)

variable (hφ : ∀ B : ℝ, {x : R | ∀ i, ‖φ i x‖ ≤ B}.Finite)

section Stable

variable [DecidableEq R] {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)

/-- **The linear forms on the homology of `GL(R)` are additive for the block sum.** -/
theorem stableForm_mul {p : ℕ} (hp : 2 ≤ p) (l : Dual ℝ (∀ i, 𝕜 i))
    (x : groupHomology (Rep.trivial ℚ (stableGL R × stableGL R) ℚ) p) :
    stableForm φ hφ hs hR p l (homologyMap ℚ (stableBlocks R).mul p x) =
      stableForm φ hφ hs hR p l (homologyMap ℚ (MonoidHom.fst _ _) p x) +
        stableForm φ hφ hs hR p l (homologyMap ℚ (MonoidHom.snd _ _) p x) := by
  obtain ⟨N, hN⟩ : ∃ N, 2 * p + s + 1 ≤ N := ⟨_, le_rfl⟩
  let i := Subgroup.inclusion (levelGL_le_stableGL R N)
  have hi (n : ℕ) (hn : n ≤ p) : Function.Bijective (homologyMap ℚ i n) :=
    homologyMap_levelGL_stableGL_bijective_of_stableRange ℚ hs hR (by omega)
  obtain ⟨y, rfl⟩ := (homologyMap_prodMap_bijective i i hi hi).2 x
  have h₁ : (stableBlocks R).mul.comp (i.prodMap i) =
      (Subgroup.inclusion (levelGL_le_stableGL R (N + N))).comp (levelMul N) := rfl
  have h₂ : (MonoidHom.fst _ _).comp (i.prodMap i) = i.comp (MonoidHom.fst _ _) := rfl
  have h₃ : (MonoidHom.snd _ _).comp (i.prodMap i) = i.comp (MonoidHom.snd _ _) := rfl
  rw [← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp, h₁, h₂, h₃, homologyMap_comp,
    homologyMap_comp, homologyMap_comp, stableForm_level φ hφ hs hR hp (by omega),
    stableForm_level φ hφ hs hR hp hN, stableForm_level φ hφ hs hR hp hN]
  exact levelForm_mul φ hφ l y

end Stable

end MathlibExt.BorelRegulator
