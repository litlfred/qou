import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.OrdOfIsAlgebraic

/-!
# Functions with a bounded pole at one point

`finrank_poleSpace`: `poleSpace P m` has dimension at most `m + 1`. `exists_clear`: a polynomial
in a function with its only pole at `P` clears the poles of any function outside `P`.

Archimedean step: T3 exists_clear
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- **Poles outside `P` can be cleared** by a polynomial in a function whose only pole is at `P`. -/
theorem exists_clear {P : X} {m : ℕ} {f : Mero X} (hf : f ∈ poleSpace P m)
    (ht : Transcendental ℂ f) (h : Mero X) :
    ∃ q : ℂ[X], q ≠ 0 ∧ ∀ x, x ≠ P → Near (ord x) 0 (aeval f q * h) := by
  have key : ∀ S : Set X, S.Finite → P ∉ S →
      ∃ q : ℂ[X], q ≠ 0 ∧ ∀ x ∈ S, Near (ord x) 0 (aeval f q * h) := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨1, one_ne_zero, fun x hx => absurd hx (Set.notMem_empty x)⟩
    | @insert Q S hQ _ ih =>
      intro hP
      rw [Set.mem_insert_iff, not_or] at hP
      obtain ⟨q, hq0, hq⟩ := ih hP.2
      obtain ⟨c, hc⟩ := hasValues Q f (hf.1 Q (Ne.symm hP.1))
      have hfc : f - algebraMap ℂ _ c ≠ 0 := fun h0 =>
        ht (sub_eq_zero.1 h0 ▸ isAlgebraic_algebraMap c)
      set n := (-ord Q h).toNat
      have hn : Near (ord Q) (n : ℤ) ((f - algebraMap ℂ _ c) ^ n) := by
        refine .inr ?_
        rw [(val Q).pow hfc]
        have := hc.resolve_left hfc
        nlinarith [Int.natCast_nonneg n]
      have e : aeval f (q * (Polynomial.X - C c) ^ n) * h =
          aeval f q * ((f - algebraMap ℂ _ c) ^ n * h) := by
        rw [map_mul, map_pow, map_sub, aeval_X, aeval_C, mul_assoc]
      have e' : aeval f (q * (Polynomial.X - C c) ^ n) * h =
          aeval f ((Polynomial.X - C c) ^ n) * (aeval f q * h) := by
        rw [map_mul]; ring
      refine ⟨q * (Polynomial.X - C c) ^ n, mul_ne_zero hq0 (pow_ne_zero _ (X_sub_C_ne_zero c)),
        fun x hx => ?_⟩
      rcases Set.mem_insert_iff.1 hx with rfl | hxS
      · rw [e]
        refine Near.mul_left (val x)
          (near_aeval (val x) (val_const x) (hf.1 x (Ne.symm hP.1)) q) ?_
        have h1 : Near (ord x) (-(n : ℤ)) h := .inr (by omega)
        simpa using Near.mul (val x) hn h1
      · rw [e']
        exact Near.mul_left (val x) (near_aeval (val x) (val_const x)
          (hf.1 x fun h => hP.2 (h ▸ hxS)) _) (hq x hxS)
  obtain ⟨q, hq0, hq⟩ := key ({x | ord x h ≠ 0} \ {P}) ((finite_ord_ne_zero h).subset diff_subset)
    fun h => h.2 rfl
  refine ⟨q, hq0, fun x hx => ?_⟩
  by_cases h0 : ord x h = 0
  · exact Near.mul_left (val x) (near_aeval (val x) (val_const x) (hf.1 x hx) q) (.inr h0.ge)
  · exact hq x ⟨h0, hx⟩

end CompactSurface
