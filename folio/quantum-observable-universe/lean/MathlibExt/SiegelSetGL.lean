import MathlibExt.LatticeSiegelFiniteness
import MathlibExt.StableGLBaseChange

/-!
# Reduction theory for `GL_N(ℤ)` in `GL_N(K)`

Here `K` is an ordered field and `GL_N(K)` is `KTheory.levelGL K N`. An element `x` of
`GL_N(K)` is seen as the frame `x e_0, …, x e_{N-1}`, and the *Siegel set* `siegelSet B t u N`
consists of the `x` whose frame has torus coordinates `d_i ≤ t d_{i+1}` and unipotent
coordinates `|μ_{ij}| ≤ u`, with respect to a positive definite form `B`. For `K = ℝ` and the
standard form `dotForm`, these are the usual Siegel sets for the maximal compact subgroup
`O(N)`. The group `GL_N(ℤ)` acts on the right.

For `K` Archimedean:

* `exists_mul_mem_siegelSet`: `GL_N(K)` is the union of the translates of `siegelSet B t u N`
  under `GL_N(ℤ)`, when `t ≥ 4/3` and `u ≥ 1/2`.
* `finite_siegelSet_inter`: only finitely many `γ` in `GL_N(ℤ)` move `siegelSet B t u N` to
  meet itself, for all `t` and `u`.
-/

namespace LatticeReduction

open Finset KTheory
open LinearMap (BilinForm)

section Dot

variable (K : Type*) [Field K]

/-- The standard form `∑ x_i y_i` on `ℕ →₀ K`. -/
noncomputable def dotForm : BilinForm K (ℕ →₀ K) :=
  Finsupp.lsum K fun i => LinearMap.toSpanSingleton K _ (Finsupp.lapply i)

variable {K}

theorem dotForm_apply (x y : ℕ →₀ K) : dotForm K x y = x.sum fun i a => a * y i := by
  simp [dotForm, Finsupp.sum, LinearMap.sum_apply]

/-- The standard form is positive definite over every ordered field. -/
theorem posDef_dotForm [LinearOrder K] [IsStrictOrderedRing K] : PosDef (dotForm K) where
  symm x y := by
    rw [dotForm_apply, dotForm_apply,
      Finsupp.sum_of_support_subset x (subset_union_left (s₂ := y.support))
        (fun i a => a * y i) fun i _ => zero_mul _,
      Finsupp.sum_of_support_subset y (subset_union_right (s₁ := x.support))
        (fun i a => a * x i) fun i _ => zero_mul _]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  pos x hx := by
    rw [dotForm_apply]
    exact Finset.sum_pos (fun i hi => mul_self_pos.mpr (Finsupp.mem_support_iff.mp hi))
      (Finsupp.support_nonempty_iff.mpr hx)

end Dot

variable {K : Type*} [Field K]

/-- The frame `x e_0, …, x e_{N-1}` of an element of `GL_N(K)`. -/
noncomputable def frame {N : ℕ} (x : levelGL K N) (i : Fin N) : ℕ →₀ K :=
  ((x : (StableEnd K)ˣ) : StableEnd K) (Finsupp.single (i : ℕ) 1)

theorem linearIndependent_frame {N : ℕ} (x : levelGL K N) : LinearIndependent K (frame x) := by
  have h1 : LinearIndependent K fun i : Fin N => (Finsupp.single (i : ℕ) 1 : ℕ →₀ K) := by
    have := (Finsupp.basisSingleOne (R := K) (ι := ℕ)).linearIndependent.comp _
      (Fin.val_injective (n := N))
    rwa [Finsupp.coe_basisSingleOne] at this
  exact h1.map' _ (LinearMap.ker_eq_bot.mpr
    ((Module.End.isUnit_iff _).mp (x : (StableEnd K)ˣ).isUnit).1)

/-- Changing `x` by `γ ∈ GL_N(ℤ)` changes its frame by the coordinates of `γ`. -/
theorem frame_mul {N : ℕ} (x : levelGL K N) (γ : levelGL ℤ N) (i : Fin N) :
    frame (x * levelGLMap (Int.castRingHom K) N γ) i =
      ∑ j, ((levelGLEquiv ℤ N γ : LinearMap.GeneralLinearGroup ℤ (Fin N → ℤ)) :
        Module.End ℤ (Fin N → ℤ)) (Pi.single i 1) j • frame x j := by
  have e : (Finsupp.single (i : ℕ) 1 : ℕ →₀ K) =
      coeffMap (Int.castRingHom K) (levelIncl ℤ N (Pi.single i 1)) := by
    rw [levelIncl_single, coeffMap_single, map_one]
  change ((x : (StableEnd K)ˣ) : StableEnd K)
    (((levelGLMap (Int.castRingHom K) N γ : (StableEnd K)ˣ) : StableEnd K) _) = _
  rw [e, levelGLMap_apply, levelGL_apply_incl, levelIncl_apply, map_sum, map_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [coeffMap_single, frame, ← Int.cast_smul_eq_zsmul K, ← map_smul, Finsupp.smul_single,
    smul_eq_mul, mul_one]
  rfl

variable [LinearOrder K] (B : BilinForm K (ℕ →₀ K))

/-- The Siegel set of `GL_N(K)` with constants `t` and `u`, for the form `B`. -/
def siegelSet (t u : K) (N : ℕ) : Set (levelGL K N) := {x | IsSiegel B t u (frame x)}

variable {B} (hB : PosDef B) [IsStrictOrderedRing K] [Archimedean K]
include hB

/-- **Reduction theorem for `GL_N`** (Hermite, Minkowski). Every element of `GL_N(K)` is moved
into the Siegel set by some `γ ∈ GL_N(ℤ)`, when `t ≥ 4/3` and `u ≥ 1/2`. -/
theorem exists_mul_mem_siegelSet {t u : K} (hu : 1 ≤ 2 * u) (ht : 4 ≤ 3 * t) {N : ℕ}
    (x : levelGL K N) :
    ∃ γ : levelGL ℤ N, x * levelGLMap (Int.castRingHom K) N γ ∈ siegelSet B t u N := by
  obtain ⟨g, hg⟩ := exists_equiv_isSiegel hB hu ht (linearIndependent_frame x)
  refine ⟨(levelGLEquiv ℤ N).symm ((LinearMap.GeneralLinearGroup.generalLinearEquiv ℤ _).symm g),
    ?_⟩
  change IsSiegel B t u (frame _)
  convert hg using 1
  funext i
  rw [frame_mul, MulEquiv.apply_symm_apply]
  rfl

/-- **Finiteness property** for `GL_N(ℤ)`: for all constants `t` and `u`, only finitely many
`γ ∈ GL_N(ℤ)` move the Siegel set to meet itself. -/
theorem finite_siegelSet_inter (t u : K) (N : ℕ) :
    {γ : levelGL ℤ N | ∃ x ∈ siegelSet B t u N,
      x * levelGLMap (Int.castRingHom K) N γ ∈ siegelSet B t u N}.Finite := by
  refine ((finite_equiv_isSiegel (n := N) hB t u).preimage
    (((LinearMap.GeneralLinearGroup.generalLinearEquiv ℤ _).injective.comp
      (levelGLEquiv ℤ N).injective).injOn)).subset ?_
  rintro γ ⟨x, hx, hγ⟩
  refine ⟨frame x, linearIndependent_frame x, hx, ?_⟩
  change IsSiegel B t u (frame _) at hγ
  convert hγ using 1
  funext i
  rw [frame_mul]
  rfl

end LatticeReduction
