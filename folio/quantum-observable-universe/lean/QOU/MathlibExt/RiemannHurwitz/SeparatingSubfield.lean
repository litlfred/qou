import QOU.MathlibExt.RiemannHurwitz.BringPoints
import QOU.MathlibExt.RiemannHurwitz.GenusFourOrder60PowerSums

/-! # A subfield that separates points and tangents is the whole field

Let `K` be a field between `k` and the function field `E` of a curve. If two places of `E` that
agree on `K` are equal, and every place takes the value 1 on `K`, then `K = E`
(`eq_top_of_separates`).

Proof. Choose `x ∈ K` transcendental. Then `[E : k(x)]` is the number of poles of `x` in `E`, with
multiplicity, and `[K : k(x)]` is the number of its poles in `K`. Restriction of places is an
injective map from the first poles to the second ones and keeps the orders, so
`[E : k(x)] ≤ [K : k(x)]`. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

section degree

variable {k : Type*} [Field k] [IsAlgClosed k] {F : Type*} [Field F] [Algebra k F]
  [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
  [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem dcoeff_poleDiv (p : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (Hyperelliptic.poleDiv k F) p = max 0 (-pord p (algebraMap k[X] F X)) := by
  rcases p with v | v
  · have := pord_x_nonneg v
    rw [max_eq_left (by omega)]; rfl
  · have := pord_x_neg v
    rw [max_eq_right (by omega), ← dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inr v)]
    rfl

/-- `[F : k(x)]` is the number of poles of `x`. -/
theorem finrank_eq_sum : (Module.finrank (RatFunc k) F : ℤ) =
    ((divEquiv k F).symm (Hyperelliptic.poleDiv k F)).sum fun _ n => n := by
  rw [← Hyperelliptic.deg_poleDiv k F]
  conv_lhs => rw [← (divEquiv k F).apply_symm_apply (Hyperelliptic.poleDiv k F)]
  rw [deg_divEquiv]
  refine Finsupp.sum_congr fun p _ => ?_
  rw [placeDeg_eq_one, Nat.cast_one, mul_one]

theorem symm_poleDiv (p : Place (chart₁ k F) (chart₂ k F)) :
    (divEquiv k F).symm (Hyperelliptic.poleDiv k F) p =
      max 0 (-pord p (algebraMap k[X] F X)) := by
  rw [← dcoeff_poleDiv, ← dcoeff_divEquiv, AddEquiv.apply_symm_apply]

end degree

/-- **A subfield that separates points and tangents is the whole field.** -/
theorem eq_top_of_separates {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*}
    [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
    [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
    [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]
    (K : IntermediateField k E)
    (hsep : ∀ ν ∈ curvePoints k E, ∀ ν' ∈ curvePoints k E, (∀ f ∈ K, ν f = ν' f) → ν = ν')
    (htan : ∀ ν ∈ curvePoints k E, ∃ f ∈ K, f ≠ 0 ∧ ν f = 1) : K = ⊤ := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  obtain ⟨P⟩ := nonempty_place₁ k E
  obtain ⟨x, hxt⟩ : ∃ x : K, Transcendental k (x : E) := by
    obtain ⟨x, hxK, hx0, hx1⟩ := htan _ (pord_mem_curvePoints (Sum.inl P))
    exact ⟨⟨x, hxK⟩, fun h => by rw [pord_const _ hx0 h] at hx1; exact zero_ne_one hx1⟩
  have hxt' : Transcendental k x := fun h => hxt (h.algHom K.val)
  haveI : Fact (Transcendental k x) := ⟨hxt'⟩
  haveI hxE : Fact (Transcendental k (x : E)) := ⟨hxt⟩
  let F' := Rebase k K x
  let E' := Rebase k E (x : E)
  haveI : FiniteDimensional (RatFunc k) E' :=
    finiteDimensional_rebase (k := k) (x : E)
  haveI : FiniteDimensional (RatFunc k) F' := FiniteDimensional.left (RatFunc k) F' E'
  -- restriction of places
  have hres : ∀ p : Place (chart₁ k E') (chart₂ k E'), ∃ q : Place (chart₁ k F') (chart₂ k F'),
      ∀ f : K, pord q (f : F') = pord p ((f : E) : E') := by
    intro p
    have hp : (pord p : E' → ℤ) ∈ curvePoints k E' := pord_mem_curvePoints p
    let ν : E → ℤ := (pord p : E' → ℤ)
    obtain ⟨f, hf, hf0, hf1⟩ := htan ν hp
    obtain ⟨⟨h1, h2, h3⟩, h4, h5⟩ := hp
    have hK : (fun f : K => pord p ((f : E) : E')) ∈ curvePoints k F' := by
      refine ⟨⟨fun a b ha hb => h1 _ _ (fun h => ha (Subtype.ext h)) fun h => hb (Subtype.ext h),
        fun a b ha hb hab => h2 _ _ (fun h => ha (Subtype.ext h)) (fun h => hb (Subtype.ext h))
          fun h => hab (Subtype.ext h), ⟨⟨f, hf⟩, fun h => hf0 (congrArg Subtype.val h), hf1⟩⟩,
        h4, fun c hc => h5 c hc⟩
    obtain ⟨q, hq⟩ := mem_curvePoints_iff.1 hK
    exact ⟨q, fun f => (congrFun hq f).symm⟩
  choose ρ hρ using hres
  have hinj : Function.Injective ρ := fun p p' h => by
    refine place_unique fun f _ => ?_
    have hp : ∀ p : Place (chart₁ k E') (chart₂ k E'), (pord p : E' → ℤ) ∈ curvePoints k E' :=
      fun p => pord_mem_curvePoints p
    let ν : Place (chart₁ k E') (chart₂ k E') → E → ℤ := fun p => (pord p : E' → ℤ)
    refine congrFun (hsep (ν p) (hp p) (ν p') (hp p') fun f hf => ?_) f
    exact (hρ p ⟨f, hf⟩).symm.trans ((congrArg (fun q => pord (F := F') q (⟨f, hf⟩ : K)) h).trans
      (hρ p' ⟨f, hf⟩))
  have hcoef : ∀ p, (divEquiv k E').symm (Hyperelliptic.poleDiv k E') p =
      (divEquiv k F').symm (Hyperelliptic.poleDiv k F') (ρ p) := fun p => by
    rw [symm_poleDiv, symm_poleDiv, Rebase.algebraMap_poly, Rebase.algebraMap_poly, aeval_X,
      aeval_X]
    exact congrArg (fun n : ℤ => max 0 (-n)) (hρ p x).symm
  have hle : Module.finrank (RatFunc k) E' ≤ Module.finrank (RatFunc k) F' := by
    have h1 := finrank_eq_sum (k := k) (F := E')
    have h2 := finrank_eq_sum (k := k) (F := F')
    have h3 : (Module.finrank (RatFunc k) E' : ℤ) ≤ Module.finrank (RatFunc k) F' := by
      rw [h1, h2, Finsupp.sum, Finsupp.sum]
      have h4 : ∑ p ∈ ((divEquiv k E').symm (Hyperelliptic.poleDiv k E')).support,
          (divEquiv k E').symm (Hyperelliptic.poleDiv k E') p =
          ∑ q ∈ ((divEquiv k E').symm (Hyperelliptic.poleDiv k E')).support.map ⟨ρ, hinj⟩,
            (divEquiv k F').symm (Hyperelliptic.poleDiv k F') q := by
        rw [Finset.sum_map]
        exact Finset.sum_congr rfl fun p _ => hcoef p
      rw [h4]
      refine Finset.sum_le_sum_of_subset_of_nonneg (fun q hq => ?_) fun q _ _ => ?_
      · obtain ⟨p, hp, rfl⟩ := Finset.mem_map.1 hq
        rw [Finsupp.mem_support_iff, hcoef] at hp
        exact Finsupp.mem_support_iff.2 hp
      · rw [symm_poleDiv]; exact le_max_left _ _
    exact_mod_cast h3
  have hmul := Module.finrank_mul_finrank (RatFunc k) F' E'
  have hpos : 0 < Module.finrank (RatFunc k) F' := Module.finrank_pos
  haveI : FiniteDimensional F' E' := FiniteDimensional.right (RatFunc k) F' E'
  have hpos' : 0 < Module.finrank F' E' := Module.finrank_pos
  have hone : Module.finrank F' E' = 1 := by nlinarith
  exact IntermediateField.finrank_eq_one_iff_eq_top.1 hone

end RiemannRoch
