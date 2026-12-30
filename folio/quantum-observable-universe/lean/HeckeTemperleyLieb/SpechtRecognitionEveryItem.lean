import HeckeTemperleyLieb.SpechtHookDual

/-!
# Recognising a Specht module: every item of the page

One theorem for the page `mass-habiro-plancherel/specht-module-recognition`: the recognition
theorem over a commutative ring in which `n!` is invertible, the reading of its hypotheses over a
field, and the failure for `S^(2,1)` and its dual when `3` is not invertible.
-/

open scoped BigOperators

namespace QOU.BraidKnot.SpechtHook

open Equiv (Perm)
open Specht SpechtClassification SpechtSign

/-- Over a field a vector is non-zero exactly when some linear form takes the value `1` on it. -/
lemma exists_form_eq_one_iff {K : Type} [CommRing K] (hK : IsField K) {V : Type}
    [AddCommGroup V] [Module K V] (v : V) : (∃ l : V →ₗ[K] K, l v = 1) ↔ v ≠ 0 := by
  constructor
  · rintro ⟨l, hl⟩ rfl
    rw [map_zero] at hl
    obtain ⟨x, y, hxy⟩ := hK.exists_pair_ne
    exact hxy (by rw [← one_mul x, ← one_mul y, ← hl, zero_mul, zero_mul])
  · intro hv
    letI := hK.toField
    by_contra hl
    refine hv ((Module.forall_dual_apply_eq_zero_iff K v).1 fun φ => ?_)
    by_contra h0
    refine hl ⟨(φ v)⁻¹ • φ, ?_⟩
    rw [LinearMap.smul_apply, smul_eq_mul, inv_mul_cancel₀ h0]

/-- Over a field a vector space is a quotient of a finite-dimensional one exactly when it is
finite-dimensional of at most the same dimension. -/
lemma exists_surjective_iff {K : Type} [CommRing K] (hK : IsField K) {V W : Type}
    [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] [Module.Finite K W] :
    (∃ q : W →ₗ[K] V, Function.Surjective q) ↔
      Module.Finite K V ∧ Module.finrank K V ≤ Module.finrank K W := by
  letI := hK.toField
  constructor
  · rintro ⟨q, hq⟩
    haveI := Module.Finite.of_surjective q hq
    refine ⟨this, ?_⟩
    have h1 := LinearMap.finrank_range_le q
    rwa [LinearMap.range_eq_top.2 hq, finrank_top] at h1
  · rintro ⟨hf, hle⟩
    let bV := Module.finBasis K V
    let bW := Module.finBasis K W
    refine ⟨bW.constr K fun i => if h : i.1 < Module.finrank K V then bV ⟨i.1, h⟩ else 0, ?_⟩
    rw [← LinearMap.range_eq_top, eq_top_iff, ← bV.span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    refine ⟨bW ⟨i.1, i.2.trans_le hle⟩, ?_⟩
    rw [Module.Basis.constr_basis, dif_pos i.2]

/-- **Recognising a Specht module.** `Recognised ρ h t` stands for the three hypotheses.

1. If `n!` is invertible in `R`, a representation `V` with the three hypotheses is isomorphic to
   `S^μ`, and for every sign vector `v` and linear form `l` with `l v = 1` the isomorphism can be
   chosen to take `v` to the polytabloid.
2. Over a field the first hypothesis says `v ≠ 0`, and the third says that `V` has finite
   dimension at most `dim S^μ`.
3. Over every commutative ring `S^(2,1)` is the module of vectors of sum zero in `R^3`, and its
   dual is `R^3 / R (1,1,1)`.
4. If `6` is not a zero divisor in `R`, both satisfy the three hypotheses for `μ = (2,1)`.
5. They are isomorphic exactly when `3` is invertible in `R`.
6. Modulo `3` the first has the invariant vector `(1,1,1)`, which is not zero there unless `3` is
   invertible, and the second has no non-zero invariant vector.
7. Over the integers both satisfy the three hypotheses, and they are not isomorphic. -/
theorem specht_recognition_every_item :
    (∀ {R : Type} [CommRing R] {n : ℕ} {V : Type} [AddCommGroup V] [Module R V]
      (ρ : Representation R (Perm (Fin n)) V) {μ : YoungDiagram} (h : nOf μ = n) (t : Tableau μ),
      IsUnit (n.factorial : R) → Recognised ρ h t →
      ∀ v ∈ signVec ρ (colFn h t), (∃ l : V →ₗ[R] R, l v = 1) →
      ∃ e : V ≃ₗ[R] SpechtSubmodule (k := R) μ,
        (∀ g x, e (ρ g x) = spechtRepAt (k := R) h g (e x)) ∧
        (e v : Mtab (k := R) μ) = polytabloid t) ∧
    (∀ {K : Type} [CommRing K], IsField K → ∀ {V : Type} [AddCommGroup V] [Module K V],
      (∀ v : V, (∃ l : V →ₗ[K] K, l v = 1) ↔ v ≠ 0) ∧
      ∀ μ : YoungDiagram, (∃ q : SpechtSubmodule (k := K) μ →ₗ[K] V, Function.Surjective q) ↔
        Module.Finite K V ∧ Module.finrank K V ≤ Module.finrank K (SpechtSubmodule (k := K) μ)) ∧
    ∃ h : nOf hook = 3,
      (∀ (R : Type) [CommRing R],
        (∃ e : SpechtSubmodule (k := R) hook ≃ₗ[R] sumZero R 3,
          ∀ g x, e (spechtRepAt (k := R) h g x) = sumZeroRep R 3 g (e x)) ∧
        (∃ e : ((Fin 3 → R) ⧸ line R 3) ≃ₗ[R] Module.Dual R (SpechtSubmodule (k := R) hook),
          ∀ g x, e (lineQuotRep R 3 g x) = (spechtRepAt (k := R) h).dual g (e x)) ∧
        ((∀ r : R, 6 * r = 0 → r = 0) → ∀ t : Tableau hook,
          Recognised (sumZeroRep R 3) h t ∧ Recognised (lineQuotRep R 3) h t) ∧
        ((∃ e : ((Fin 3 → R) ⧸ line R 3) ≃ₗ[R] sumZero R 3,
          ∀ g x, e (lineQuotRep R 3 g x) = sumZeroRep R 3 g (e x)) ↔ IsUnit (3 : R)) ∧
        (∃ w : sumZero R 3, (∀ i, ∃ r, w.1 i = 1 + 3 * r) ∧
          (∀ g, ∃ y, sumZeroRep R 3 g w - w = (3 : R) • y) ∧
          ((∃ y, w = (3 : R) • y) → IsUnit (3 : R))) ∧
        ∀ u : (Fin 3 → R) ⧸ line R 3,
          (∀ g, ∃ y, lineQuotRep R 3 g u - u = (3 : R) • y) → ∃ y, u = (3 : R) • y) ∧
      (∀ t : Tableau hook, Recognised (sumZeroRep ℤ 3) h t ∧ Recognised (lineQuotRep ℤ 3) h t) ∧
      ¬ ∃ e : ((Fin 3 → ℤ) ⧸ line ℤ 3) ≃ₗ[ℤ] sumZero ℤ 3,
          ∀ g x, e (lineQuotRep ℤ 3 g x) = sumZeroRep ℤ 3 g (e x) := by
  have hrec : ∀ (R : Type) [CommRing R], (∀ r : R, 6 * r = 0 → r = 0) → ∀ t : Tableau hook,
      Recognised (sumZeroRep R 3) nOf_hook t ∧ Recognised (lineQuotRep R 3) nOf_hook t := by
    intro R _ h6 t
    exact ⟨(recognised_specht (R := R) (fun r hr => h6 r (by simpa [Nat.factorial] using hr))
      nOf_hook t).congr (hookEquiv R nOf_hook) (hookEquiv_equivariant R nOf_hook),
      recognised_lineQuot R h6 nOf_hook t⟩
  have hiff : ∀ (R : Type) [CommRing R], (∃ e : ((Fin 3 → R) ⧸ line R 3) ≃ₗ[R] sumZero R 3,
      ∀ g x, e (lineQuotRep R 3 g x) = sumZeroRep R 3 g (e x)) ↔ IsUnit (3 : R) := by
    intro R _
    rw [← hook_equiv_lineQuot_iff R nOf_hook]
    constructor
    · rintro ⟨e, he⟩
      refine ⟨e.trans (hookEquiv R nOf_hook).symm, fun g x => ?_⟩
      show (hookEquiv R nOf_hook).symm (e _) = spechtRepAt nOf_hook g
        ((hookEquiv R nOf_hook).symm (e x))
      rw [LinearEquiv.symm_apply_eq, hookEquiv_equivariant, LinearEquiv.apply_symm_apply, he]
    · rintro ⟨e, he⟩
      refine ⟨e.trans (hookEquiv R nOf_hook), fun g x => ?_⟩
      show hookEquiv R nOf_hook (e _) = sumZeroRep R 3 g (hookEquiv R nOf_hook (e x))
      rw [he, hookEquiv_equivariant]
  refine ⟨?_, ?_, nOf_hook, fun R _ => ⟨⟨hookEquiv R nOf_hook, hookEquiv_equivariant R nOf_hook⟩,
    ?_, hrec R, hiff R, sumZero_invariant_mod_three R, lineQuot_invariant_mod_three R⟩, ?_, ?_⟩
  · intro R _ n V _ _ ρ μ h t hR hρ v hv hl
    obtain ⟨-, h2, q, hq⟩ := hρ
    obtain ⟨l, hl⟩ := hl
    obtain ⟨e, he, hev⟩ := iso_specht_of_signVec_ring hR ρ h t
      (fun ν hν s hne hd => (Submodule.eq_bot_iff _).2 (h2 ν hν s hne hd)) hv l hl q hq
    exact ⟨e, he, congrArg Subtype.val hev⟩
  · intro K _ hK V _ _
    refine ⟨exists_form_eq_one_iff hK, fun μ => ?_⟩
    haveI : Module.Finite K (SpechtSubmodule (k := K) μ) :=
      Module.Finite.of_basis (SpechtCharFreeStandardBasis.standardBasis_charFree (k := K) (μ := μ))
    exact exists_surjective_iff hK (W := SpechtSubmodule (k := K) μ)
  · obtain ⟨e, -, he⟩ := exists_dual_equiv R nOf_hook
    exact ⟨e, he⟩
  · exact hrec ℤ fun r hr => by omega
  · rw [hiff ℤ, Int.isUnit_iff]
    decide

end QOU.BraidKnot.SpechtHook
