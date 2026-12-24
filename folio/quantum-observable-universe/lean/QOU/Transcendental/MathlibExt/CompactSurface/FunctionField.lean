import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace

/-!
# The field of meromorphic functions is finite over `ℂ(x)`

`exists_one_pole`: at every point there is a function with a pole there and no other pole.
`exists_functionField`: the field of meromorphic functions on a compact Riemann surface is a finite
separable extension of `ℂ(x)`.

Archimedean step: T3 exists_functionField
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Of `d + 1` functions, some combination with coefficients in `ℂ[f]` vanishes, when `f` has only
one pole, of order at most `d`. -/
theorem no_succ {P : X} {d : ℕ} (hd : 1 ≤ d) {f : Mero X} (hf : f ∈ poleSpace P d)
    (ht : Transcendental ℂ f)
    (w : Fin (d + 1) → Mero X) :
    ¬∀ p : Fin (d + 1) → ℂ[X], ∑ l, aeval f (p l) * w l = 0 → ∀ l, p l = 0 := by
  intro hind
  choose q hq0 hq using fun l => exists_clear hf ht (w l)
  -- one bound for the poles at `P`
  obtain ⟨m, hm⟩ : ∃ m : ℕ, ∀ l, aeval f (q l) * w l ∈ poleSpace P m := by
    refine ⟨∑ l, (-ord P (aeval f (q l) * w l)).toNat, fun l => ⟨hq l, .inr ?_⟩⟩
    have := Finset.single_le_sum (f := fun l => (-ord P (aeval f (q l) * w l)).toNat)
      (fun _ _ => Nat.zero_le _) (Finset.mem_univ l)
    simp only at this
    omega
  let v : Fin (m + 1) × Fin (d + 1) → Mero X :=
    fun il => f ^ (il.1 : ℕ) * (aeval f (q il.2) * w il.2)
  have hvL : ∀ il, v il ∈ poleSpace P (m * d + m) := fun il => by
    have h1 := mul_mem_poleSpace (pow_mem_poleSpace hf il.1) (hm il.2)
    refine ⟨h1.1, h1.2.mono ?_⟩
    have : (il.1 : ℕ) * d ≤ m * d := Nat.mul_le_mul_right d (Nat.lt_succ_iff.1 il.1.2)
    omega
  have hvind : LinearIndependent ℂ v := by
    rw [Fintype.linearIndependent_iff]
    intro g hg il
    let p : Fin (d + 1) → ℂ[X] := fun l => ∑ i : Fin (m + 1), monomial (i : ℕ) (g (i, l))
    have hp : ∑ l, aeval f (p l * q l) * w l = 0 := by
      rw [← hg, Fintype.sum_prod_type, Finset.sum_comm]
      refine Finset.sum_congr rfl fun l _ => ?_
      simp only [p, map_mul, map_sum, aeval_monomial, Finset.sum_mul, v, Algebra.smul_def]
      refine Finset.sum_congr rfl fun i _ => ?_
      ring
    have h0 := congrArg (coeff · (il.1 : ℕ))
      ((mul_eq_zero.1 (hind (fun l => p l * q l) hp il.2)).resolve_right (hq0 _))
    simp only [p, finset_sum_coeff, coeff_monomial, coeff_zero] at h0
    rw [Finset.sum_eq_single il.1 (fun b _ hb => if_neg (fun e => hb (Fin.ext e)))
      (fun h' => absurd (Finset.mem_univ _) h'), if_pos rfl] at h0
    exact h0
  obtain ⟨hfin, hdim⟩ := finrank_poleSpace P (m * d + m)
  have hcard := finrank_span_eq_card hvind
  have hle := Submodule.finrank_mono (Submodule.span_le.2 (Set.range_subset_iff.2 hvL))
  rw [hcard, Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at hle
  have : (m + 1) * (d + 1) = m * d + m + d + 1 := by ring
  omega

/-- A function with a pole is transcendental. -/
theorem transcendental_of_pole {F : Mero X} {x : X} (h : ord x F < 0) : Transcendental ℂ F :=
  fun h' => by rw [ord_of_isAlgebraic h' x] at h; exact absurd h (lt_irrefl _)

/-- A function with exactly one pole exists at every point. -/
theorem exists_one_pole (P : X) : ∃ (d : ℕ) (f : Mero X), 1 ≤ d ∧ f ∈ poleSpace P d ∧
    ord P f = -(d : ℤ) := by
  obtain ⟨N, hN⟩ := (finite_gaps P).bddAbove
  obtain ⟨F, h1, h2⟩ : ∃ F : Mero X, (∀ x, x ≠ P → 0 ≤ ord x F) ∧
      ord P F = -(((N + 1 : ℕ) : ℤ) + 1) := by
    by_contra h
    exact absurd (hN h) (by omega)
  exact ⟨N + 2, F, by omega, ⟨fun x hx => .inr (h1 x hx), .inr (by rw [h2]; push_cast; omega)⟩,
    by rw [h2]; push_cast; ring⟩

variable (X) in
/-- **The meromorphic functions on a compact Riemann surface are a function field**: a finite
separable extension of `ℂ(x)`. -/
theorem exists_functionField : ∃ (_ : Algebra ℂ[X] (Mero X)) (_ : Algebra (RatFunc ℂ) (Mero X))
    (_ : IsScalarTower ℂ[X] (RatFunc ℂ) (Mero X)) (_ : IsScalarTower ℂ ℂ[X] (Mero X))
    (_ : IsScalarTower ℂ (RatFunc ℂ) (Mero X)) (_ : FiniteDimensional (RatFunc ℂ) (Mero X)),
    Algebra.IsSeparable (RatFunc ℂ) (Mero X) := by
  obtain ⟨P⟩ := (inferInstance : Nonempty X)
  obtain ⟨d, f, hd, hf, ho⟩ := exists_one_pole P
  have ht : Transcendental ℂ f := transcendental_of_pole (x := P) (by omega)
  obtain ⟨i1, i2, i3, i4, i5, hX⟩ := exists_coordinate ht
  have hae : ∀ p : ℂ[X], algebraMap ℂ[X] (Mero X) p = aeval f p := fun p => by
    rw [← hX, aeval_algebraMap_apply, aeval_X_left_apply]
  have hnot : ∀ w : Fin (d + 1) → Mero X, ¬LinearIndependent (RatFunc ℂ) w := by
    intro w hw
    refine no_succ hd hf ht w fun p hp l => ?_
    have := (Fintype.linearIndependent_iff.1 hw) (fun l => algebraMap ℂ[X] (RatFunc ℂ) (p l))
      (by simpa only [Algebra.smul_def, ← IsScalarTower.algebraMap_apply, hae] using hp) l
    exact (map_eq_zero_iff _ (IsFractionRing.injective ℂ[X] (RatFunc ℂ))).1 this
  have hrank : Module.rank (RatFunc ℂ) (Mero X) ≤ d := by
    refine rank_le fun s hs => ?_
    by_contra hc
    push_neg at hc
    have hc' : Fintype.card (Fin (d + 1)) ≤ Fintype.card s := by
      rw [Fintype.card_fin, Fintype.card_coe]; omega
    obtain ⟨e⟩ : Nonempty (Fin (d + 1) ↪ s) := Function.Embedding.nonempty_of_card_le hc'
    exact hnot (fun i => (e i : Mero X)) (hs.comp e e.injective)
  haveI : FiniteDimensional (RatFunc ℂ) (Mero X) :=
    Module.rank_lt_aleph0_iff.1 (hrank.trans_lt (Cardinal.nat_lt_aleph0 _))
  haveI : CharZero (RatFunc ℂ) :=
    charZero_of_injective_algebraMap (algebraMap ℂ (RatFunc ℂ)).injective
  exact ⟨i1, i2, i3, i4, i5, inferInstance, inferInstance⟩

end CompactSurface
