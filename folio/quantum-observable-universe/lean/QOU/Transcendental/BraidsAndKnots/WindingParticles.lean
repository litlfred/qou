import QOU.BraidsAndKnots.WindingEigenforms
import Mathlib.Analysis.InnerProductSpace.Spectrum

/-!
# The winding form is a sum of particles of its own weight

Archimedean step: T3 `winding_particles`: the spectral theorem on a stable finite-dimensional
subspace, over `ℝ` or `ℂ`. Over a commutative ring, `WindingForm.winding_eigenforms` gives the same
sum when a polynomial with unit root differences kills the winding form, and the clauses on knots
hold without a hypothesis (`WindingForm.knot_eigenform`, `WindingForm.odd_eigenform`).
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.WindingForm

open Finset AlgebraicSubstrate.OqMat ClosureReebWeight

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜ˣ}

-- Ref: [leitner2026]
/-- **The winding form as a particle** (`prop:winding-eigenforms`). Let `Δ` be an invariant operator
on `O_q(SL_2)` that is self-adjoint for an inner product, and let the circle act with weight `r`
times the left plus `s` times the right.

1. The winding form of every oriented closed braid is a finite sum of eigenforms with real
   eigenvalues, each of weight `r + s` times the winding.
2. The winding form of a knot is an eigenform.
3. If `r + s ≠ 0` and `n` is odd, the winding form of `T(2,n)` is an eigenform with a part of
   non-zero weight, for either orientation.
4. For the antiparallel orientations of `T(2,n)`, all those eigenforms have weight zero. -/
theorem winding_particles (Δ : InvariantOperator 𝕜 q wt sum_wt)
    (B : InnerProductSpace.Core 𝕜 (OqSL 𝕜 q 2))
    (hΔ : ∀ x y, B.inner (Δ.toFun x) y = B.inner x (Δ.toFun y)) (r s : ℤ) :
    (∀ {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ),
      ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q π o = ∑ μ ∈ S, f μ ∧
        ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧
          f μ ∈ lrWeight 𝕜 q r s ((r + s) * winding π o)) ∧
    (∀ {m : ℕ} (π : Equiv.Perm (Fin m)), closureComponents π = 1 → ∀ o : Component π → ℤˣ,
      ∃ μ : 𝕜, Δ.toFun (orientedForm 𝕜 q π o) = μ • orientedForm 𝕜 q π o) ∧
    (r + s ≠ 0 → ∀ n : ℕ, n % 2 = 1 → ∀ o,
      (∃ μ : 𝕜, Δ.toFun (orientedForm 𝕜 q (t2Perm n) o) = μ • orientedForm 𝕜 q (t2Perm n) o) ∧
        neZeroPart (lrWeight 𝕜 q r s) (orientedForm 𝕜 q (t2Perm n) o) ≠ 0) ∧
    ∀ (n : ℕ) (o : Component (t2Perm n) → ℤˣ), o (comp _ 0) = -o (comp _ 1) →
      ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q (t2Perm n) o = ∑ μ ∈ S, f μ ∧
        ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧ f μ ∈ lrWeight 𝕜 q r s 0 := by
  -- The spectral theorem: a vector of a stable finite-dimensional subspace is a sum of eigenvectors.
  have key : ∀ (W : Submodule 𝕜 (OqSL 𝕜 q 2)) [FiniteDimensional 𝕜 W],
      (∀ x ∈ W, Δ.toFun x ∈ W) → ∀ a ∈ W, ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2),
        a = ∑ μ ∈ S, f μ ∧ ∀ μ ∈ S, f μ ∈ W ∧ Δ.toFun (f μ) = (μ : 𝕜) • f μ := by
    intro W _ hW a ha
    letI : NormedAddCommGroup (OqSL 𝕜 q 2) := @InnerProductSpace.Core.toNormedAddCommGroup 𝕜 _ _ _ _ B
    letI : InnerProductSpace 𝕜 (OqSL 𝕜 q 2) := InnerProductSpace.ofCore B
    have hT' : Δ.toFun.IsSymmetric := hΔ
    have hS : (Δ.toFun.restrict hW).IsSymmetric := hT'.restrict_invariant hW
    let b := hS.eigenvectorBasis rfl
    let e := hS.eigenvalues rfl
    let g : Fin (Module.finrank 𝕜 W) → OqSL 𝕜 q 2 := fun i => b.repr ⟨a, ha⟩ i • (b i : OqSL 𝕜 q 2)
    have hg : a = ∑ i, g i := by
      have h := congrArg (Subtype.val : W → OqSL 𝕜 q 2) (b.sum_repr ⟨a, ha⟩)
      rw [Submodule.coe_sum] at h
      exact h.symm
    refine ⟨univ.image e, fun μ => ∑ i with e i = μ, g i, ?_, fun μ _ => ⟨?_, ?_⟩⟩
    · rw [hg]
      exact (sum_fiberwise_of_maps_to (fun i _ => mem_image_of_mem e (mem_univ i)) g).symm
    · exact W.sum_mem fun i _ => W.smul_mem _ (b i).2
    · rw [map_sum, smul_sum]
      refine sum_congr rfl fun i hi => ?_
      have h := congrArg (Subtype.val : W → OqSL 𝕜 q 2) (hS.apply_eigenvectorBasis rfl i)
      have h1 : Δ.toFun (b i : OqSL 𝕜 q 2) = (e i : 𝕜) • (b i : OqSL 𝕜 q 2) := h
      rw [map_smul, h1, (mem_filter.1 hi).2, smul_comm]
  have he : ∀ {m : ℕ} (π : Equiv.Perm (Fin m)) (o : Component π → ℤˣ),
      ∃ (S : Finset ℝ) (f : ℝ → OqSL 𝕜 q 2), orientedForm 𝕜 q π o = ∑ μ ∈ S, f μ ∧
        ∀ μ ∈ S, Δ.toFun (f μ) = (μ : 𝕜) • f μ ∧
          f μ ∈ lrWeight 𝕜 q r s ((r + s) * winding π o) := by
    intro m π o
    haveI : FiniteDimensional 𝕜 (Submodule.span 𝕜 (Set.range (strandProd 𝕜 q
        fun k => label (o (comp π k))))) := FiniteDimensional.span_of_finite 𝕜 (Set.finite_range _)
    haveI : FiniteDimensional 𝕜 (rowWeight 𝕜 q wt sum_wt (fun k => label (o (comp π k)))
        (∑ k, wt (label (o (comp π (π k)))))) := Submodule.finiteDimensional_inf_left _ _
    obtain ⟨S, f, h1, h2⟩ := key _ (Δ.map_rowWeight _ _) _ (mem_rowWeight (fun k => label (o (comp π k)))
        fun k => label (o (comp π (π k))))
    exact ⟨S, f, h1, fun μ hμ => ⟨(h2 μ hμ).2, lrWeight_of_rowWeight r s π o (h2 μ hμ).1⟩⟩
  refine ⟨he, fun π h o => ?_, fun h n hn o => odd_eigenform Δ h n hn o, fun n o ho => ?_⟩
  · haveI : Subsingleton (Component π) := (Nat.card_eq_one_iff_unique.1 h).1
    exact knot_eigenform Δ π o
  · have h := he (t2Perm n) o
    rwa [((t2_weight n).2.2 o).2 ho, mul_zero] at h

end QOU.BraidsAndKnots.WindingForm
