import MathlibExt.AlgebraTowerColimit

/-!
# Functionals on a tower colimit are compatible families: the observer duality

Let `A = Lim G f` be the colimit of an `ℕ`-indexed tower of algebras
(`MathlibExt/AlgebraTowerColimit.lean`). Level `n` is what can be resolved with bounded
resources; the colimit assembles all levels and assumes nothing beyond them.

* `stateEquiv` (**duality**): linear maps `A →ₗ M` are exactly the compatible families
  `φ n : G n →ₗ M` with `φ (n+1) ∘ f n = φ n`. The observables form a colimit, and so their
  functionals (states, traces) form the corresponding limit.
* `CompatibleFamily.apply_inclLE` (**observers agree**): for `i ≤ j`, a compatible family
  restricted along `G i → G j` is the level-`i` functional. Two observers with different bounded
  resolutions see restrictions of one global functional, and agree wherever both resolve.
* `stateEquiv_symm_apply_of` and `exists_level_eval` (**bounded resolution suffices**): every
  element of `A` comes from a finite level, and a global functional is evaluated there.

Generic commutative ring; no measured value, no axiom.

-- Ref: N. Bourbaki, *Algebra I*, Ch. II, §6 (direct limits of modules and their universal
   property).
-/

namespace AlgebraTowerColimit

variable {K : Type*} [CommRing K] (G : ℕ → Type*) [∀ n, Ring (G n)] [∀ n, Algebra K (G n)]
  (f : ∀ n, G n →ₐ[K] G (n + 1))
variable (M : Type*) [AddCommGroup M] [Module K M]

/-- A compatible family of level functionals: each is the restriction of the next. -/
def CompatibleFamily : Type _ :=
  { φ : ∀ n, G n →ₗ[K] M // ∀ n x, φ (n + 1) (f n x) = φ n x }

variable {G f M}

/-- **Observers agree.** A compatible family is compatible along every iterated tower map. -/
theorem CompatibleFamily.apply_inclLE (φ : CompatibleFamily G f M) (i j : ℕ) (h : i ≤ j)
    (x : G i) : φ.1 j (inclLE G f i j h x) = φ.1 i x := by
  induction j, h using Nat.le_induction with
  | base => rw [inclLE_self]; rfl
  | succ n hin ih => rw [inclLE_succ G f i n hin, AlgHom.comp_apply, φ.2, ih]

variable (G f M)

/-- **Duality.** Linear maps out of the colimit are the compatible families of level maps. -/
noncomputable def stateEquiv : (Lim G f →ₗ[K] M) ≃ CompatibleFamily G f M where
  toFun Φ := ⟨fun n => Φ ∘ₗ ofLimₗ G f n, fun n x => by
    simp only [LinearMap.comp_apply]
    exact congrArg Φ (ofₐ_step G f n x)⟩
  invFun φ := DirectLimit.Module.lift K ℕ G (inclLE G f) φ.1
    (fun i j h x => φ.apply_inclLE i j h x)
  left_inv Φ := by
    apply DirectLimit.Module.hom_ext
    intro i
    rfl
  right_inv φ := rfl

variable {G f M}

@[simp] theorem stateEquiv_symm_apply_of (φ : CompatibleFamily G f M) (n : ℕ) (x : G n) :
    (stateEquiv G f M).symm φ (ofₐ G f n x) = φ.1 n x := rfl

/-- **Bounded resolution suffices.** Every observable is resolved at a finite level, where any
global functional is evaluated by its level-`n` restriction. -/
theorem exists_level_eval (Φ : Lim G f →ₗ[K] M) (y : Lim G f) :
    ∃ n x, ofₐ G f n x = y ∧ Φ y = ((stateEquiv G f M) Φ).1 n x := by
  obtain ⟨n, x, rfl⟩ := exists_ofₐ G f y
  exact ⟨n, x, rfl, rfl⟩

end AlgebraTowerColimit
