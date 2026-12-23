import QOU.MathlibExt.RiemannHurwitz.PlaceOrbits
import QOU.MathlibExt.BringGenus.WeierstrassPoints
import QOU.MathlibExt.BringGenus.SectionDegree

/-!
# Curves whose automorphisms permute `g³ - g` Weierstrass points transitively

`transitive_weierstrass`: let `E` be the function field of a curve of genus `g ≥ 3` over an
algebraically closed field of characteristic zero, with exactly `g³ - g` Weierstrass points, and let
a finite group `G` of automorphisms permute them transitively. Then `|G| = e (g³ - g)`, where
either `g = 3` and `e = 1`, or `(g, e)` with the three ramification indices of the quotient is one
of the 13 cases in `WeierstrassSignature.triangleCases`. In particular `g ≤ 6`.

Proof. Give the fixed field `F` of `G` and `E` a common coordinate `x ∈ F` (`Rebase`). The
Weierstrass points are one orbit of `G`, that is one fibre of the places of `E` over those of `F`
(`PlaceOrbits`), and `signature_of_card` applies.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- The Weierstrass points of a curve with function field `E`. -/
def weierstrassSet (k E : Type*) [Field k] [Field E] [Algebra k E] (g : ℕ) : Set (E → ℤ) :=
  {ν | ν ∈ curvePoints k E ∧ IsWeierstrassPoint k g ν}

/-- An isomorphism of function fields carries points to points. -/
theorem comp_mem_curvePoints {k E E' : Type*} [Field k] [Field E] [Algebra k E] [Field E']
    [Algebra k E'] {ν : E → ℤ} (h : ν ∈ curvePoints k E) (σ : E' ≃ₐ[k] E) :
    (fun f => ν (σ f)) ∈ curvePoints k E' := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨⟨fun x y hx hy => ?_, fun x y hx hy hxy => ?_, ?_⟩, ?_, fun c hc => ?_⟩
  · beta_reduce
    rw [map_mul, h1.mul _ _ ((_root_.map_ne_zero σ).2 hx) ((_root_.map_ne_zero σ).2 hy)]
  · have := h1.add _ _ ((_root_.map_ne_zero σ).2 hx) ((_root_.map_ne_zero σ).2 hy)
      (by rw [← map_add]; exact (_root_.map_ne_zero σ).2 hxy)
    rw [← map_add] at this
    exact this
  · obtain ⟨x, hx, hx1⟩ := h1.surj
    exact ⟨σ.symm x, (_root_.map_ne_zero σ.symm).2 hx, by
      rw [σ.apply_symm_apply]; exact hx1⟩
  · beta_reduce; rw [map_zero]; exact h2
  · beta_reduce; rw [σ.commutes]; exact h3 c hc

/-- An isomorphism of function fields carries Weierstrass points to Weierstrass points. -/
theorem comp_mem_weierstrassSet {k E E' : Type*} [Field k] [Field E] [Algebra k E] [Field E']
    [Algebra k E'] {g : ℕ} {ν : E → ℤ} (h : ν ∈ weierstrassSet k E g) (σ : E' ≃ₐ[k] E) :
    (fun f => ν (σ f)) ∈ weierstrassSet k E' g := by
  obtain ⟨h1, f, hf, h2, h3⟩ := h
  refine ⟨comp_mem_curvePoints h1 σ, σ.symm f, ?_, ?_, fun ν' hν' hne => ?_⟩
  · rintro ⟨c, hc⟩
    exact hf ⟨c, by rw [← σ.commutes, hc, σ.apply_symm_apply]⟩
  · beta_reduce; rw [σ.apply_symm_apply]; exact h2
  · refine h3 _ (comp_mem_curvePoints hν' σ.symm) fun e => hne ?_
    rw [← e]
    funext x
    beta_reduce
    rw [σ.symm_apply_apply]

section galois

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable (E : Type*) [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E]

/-- The case of a Galois extension with a common coordinate. -/
theorem transitive_weierstrass_galois [IsAlgClosed k] [CharZero k] [IsGalois F E]
    (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ : E ≃ₐ[F] E, ν' = fun f => ν (σ f)) :
    ∃ e, Module.finrank F E = e * (genus k E ^ 3 - genus k E) ∧
      ((genus k E = 3 ∧ e = 1) ∨
        ∃ a b c, (genus k E, e, a, b, c) ∈ WeierstrassSignature.triangleCases) := by
  set g := genus k E with hgdef
  have hpos : 0 < g ^ 3 - g := by
    have : g * 9 ≤ g ^ 3 := by nlinarith [Nat.pow_le_pow_left hg 2, pow_succ g 2]
    omega
  obtain ⟨ν₀, hν₀⟩ : (weierstrassSet k E g).Nonempty := by
    rw [Set.nonempty_iff_ne_empty]
    intro h
    rw [h, Set.ncard_empty] at hcard
    omega
  obtain ⟨P₀, rfl⟩ := mem_curvePoints_iff.1 hν₀.1
  have hinj : Function.Injective (pord : Place (chart₁ k E) (chart₂ k E) → E → ℤ) :=
    fun P Q h => place_unique fun x _ => congrFun h x
  have hset : pord '' {P : Place (chart₁ k E) (chart₂ k E) | under k F P = under k F P₀} =
      weierstrassSet k E g := by
    ext ν
    constructor
    · rintro ⟨P, hP, rfl⟩
      obtain ⟨σ, hσ⟩ := exists_comp_of_under_eq (k := k) (F := F) (hP : under k F P = under k F P₀)
      have h1 := comp_mem_weierstrassSet hν₀ (σ.restrictScalars k)
      have h2 : (pord P : E → ℤ) = fun f => pord P₀ (σ.restrictScalars k f) := by
        funext x
        by_cases hx : x = 0
        · rw [hx, map_zero, pord_zero, pord_zero]
        · exact hσ x hx
      rw [h2]
      exact h1
    · intro hν
      obtain ⟨P, rfl⟩ := mem_curvePoints_iff.1 hν.1
      obtain ⟨σ, hσ⟩ := htrans _ hν₀ _ hν
      exact ⟨P, under_eq_of_comp (k := k) σ fun x _ => congrFun hσ x, rfl⟩
  have hfib : fibreCard k F E (under k F P₀) = g ^ 3 - g := by
    rw [← hcard, ← hset, Set.ncard_image_of_injective _ hinj]
    exact (ncard_fibre _).symm
  obtain ⟨-, S, m, -, -, h⟩ := signature_of_card k F E hg _ hfib
  refine ⟨placeIdx k F E (under k F P₀), ?_, ?_⟩
  · rw [← hfib, placeIdx_mul_fibreCard]
  · rcases h with ⟨h1, h2, -⟩ | ⟨a, b, c, -, h2⟩
    · exact .inl ⟨h1, h2⟩
    · exact .inr ⟨a, b, c, h2⟩

end galois

section coordinate

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- Every function lies in `L(W)` for some effective divisor `W`. -/
theorem exists_mem_L (f : E) (hf : f ≠ 0) :
    ∃ W : Divisor (chart₁ k E) (chart₂ k E), 0 ≤ W ∧ f ∈ L k E W := by
  refine ⟨(divOf (FractionalIdeal.spanSingleton (chart₁ k E)⁰ f) ⊔ 0,
    divOf (FractionalIdeal.spanSingleton (chart₂ k E)⁰ f) ⊔ 0),
    ⟨le_sup_right, le_sup_right⟩, ?_, ?_⟩
  · exact (mem_chartIdeal_iff hf).2 le_sup_left
  · exact (mem_chartIdeal_iff hf).2 le_sup_left

/-- `E` is finite over `k(f)` for every transcendental `f`. -/
theorem finiteDimensional_rebase (f : E) [hf : Fact (Transcendental k f)] :
    FiniteDimensional (RatFunc k) (Rebase k E f) := by
  have hf0 : f ≠ 0 := fun h => hf.out (h ▸ isAlgebraic_zero)
  obtain ⟨W, hW, hfW⟩ := exists_mem_L (k := k) f hf0
  have h := Hyperelliptic.rank_coord_le hW (d := (deg k W).toNat) (Int.self_le_toNat _) hfW
  exact Module.rank_lt_aleph0_iff.1 (h.trans_lt (Cardinal.nat_lt_aleph0 _))

end coordinate

section group

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- `F ⊆ E` with the common coordinate `x ∈ F`. -/
noncomputable instance rebaseAlgebra (F : IntermediateField k E) (x : F) :
    Algebra (Rebase k F x) (Rebase k E (x : E)) :=
  inferInstanceAs (Algebra F E)

instance (F : IntermediateField k E) (x : F) :
    IsScalarTower k (Rebase k F x) (Rebase k E (x : E)) :=
  inferInstanceAs (IsScalarTower k F E)

instance (F : IntermediateField k E) (x : F) :
    IsScalarTower k[X] (Rebase k F x) (Rebase k E (x : E)) :=
  IsScalarTower.of_algebraMap_eq fun p => by
    change aeval (x : E) p = algebraMap F E (aeval x p)
    rw [← Polynomial.aeval_algebraMap_apply]
    rfl

instance (F : IntermediateField k E) (x : F) [Fact (Transcendental k x)]
    [Fact (Transcendental k (x : E))] :
    IsScalarTower (RatFunc k) (Rebase k F x) (Rebase k E (x : E)) :=
  IsScalarTower.of_algebraMap_eq fun u => by
    have h : Rebase.lift (k := k) (x : E) = ((IsScalarTower.toAlgHom k F E).comp
        (Rebase.equiv (k := k) x).symm.toAlgHom).comp (Rebase.lift x) := by
      apply algHom_ext_X
      change Rebase.lift (x : E) RatFunc.X = algebraMap F E (Rebase.lift x RatFunc.X)
      rw [Rebase.lift_X, Rebase.lift_X]
      rfl
    exact DFunLike.congr_fun h u

/-- **Curves with a transitive action on `g³ - g` Weierstrass points.** Let `E` be the function
field of a curve of genus `g ≥ 3` over an algebraically closed field of characteristic zero, with
exactly `g³ - g` Weierstrass points. If a finite group `G` of automorphisms permutes them
transitively, then `|G| = e (g³ - g)`, where `g = 3` and `e = 1`, or `(g, e)` and the ramification
indices `a, b, c` of the quotient are one of the 13 cases of `triangleCases`.

Cited result: s40879-023-00706-0#theorem:3.4 (part; missing: which of the 14 cases come from a
curve, that this curve is Bring's or Klein's or has automorphism group `S₄`, and that the
meromorphic functions on a compact Riemann surface are such a function field) -/
theorem transitive_weierstrass [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] (hg : 3 ≤ genus k E)
    (hcard : (weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E)
    (G : Subgroup (E ≃ₐ[k] E)) [Finite G]
    (htrans : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
      ∃ σ ∈ G, ν' = fun f => ν (σ f)) :
    ∃ e, Nat.card G = e * (genus k E ^ 3 - genus k E) ∧
      ((genus k E = 3 ∧ e = 1) ∨
        ∃ a b c, (genus k E, e, a, b, c) ∈ WeierstrassSignature.triangleCases) := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  let F : IntermediateField k E := FixedPoints.intermediateField G
  haveI : Module.Finite F E := inferInstanceAs (Module.Finite (FixedPoints.subfield G E) E)
  haveI : IsGalois F E := inferInstanceAs (IsGalois (FixedPoints.subfield G E) E)
  have hfr : Module.finrank F E = Nat.card G := by
    haveI := Fintype.ofFinite G
    rw [Nat.card_eq_fintype_card]
    exact FixedPoints.finrank_eq_card G E
  -- a coordinate in the fixed field
  obtain ⟨x, hx⟩ : ∃ x : F, Transcendental k x := by
    by_contra h
    push_neg at h
    haveI : Algebra.IsAlgebraic k F := ⟨fun x => not_not.1 (h x)⟩
    haveI : Algebra.IsAlgebraic k E := Algebra.IsAlgebraic.trans k F E
    have hinj : Function.Injective (algebraMap k[X] E) := by
      rw [injective_iff_map_eq_zero]
      intro p hp
      by_contra h0
      exact algebraMap_poly_ne_zero h0 hp
    exact (transcendental_algebraMap_iff hinj).2 (transcendental_X k)
      (Algebra.IsAlgebraic.isAlgebraic _)
  haveI : Fact (Transcendental k x) := ⟨hx⟩
  haveI hxE : Fact (Transcendental k (x : E)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap F E).injective).2 hx⟩
  let F' := Rebase k F x
  let E' := Rebase k E (x : E)
  haveI : FiniteDimensional (RatFunc k) E' := finiteDimensional_rebase (k := k) (x : E)
  haveI : FiniteDimensional (RatFunc k) F' := FiniteDimensional.left (RatFunc k) F' E'
  haveI : FiniteDimensional F' E' := inferInstanceAs (Module.Finite F E)
  haveI : IsGalois F' E' := inferInstanceAs (IsGalois F E)
  have hgen : genus k E = genus k E' := genus_congr (Rebase.equiv (k := k) (x : E))
  let ε : E' ≃ₐ[k] E := (Rebase.equiv (k := k) (x : E)).symm
  have hW : weierstrassSet k E' (genus k E) = weierstrassSet k E (genus k E) := by
    refine Set.Subset.antisymm (fun ν h => ?_) fun ν h => ?_
    · exact comp_mem_weierstrassSet (ν := ν) h ε.symm
    · exact comp_mem_weierstrassSet (ν := ν) h ε
  have key := transitive_weierstrass_galois k F' E' (hgen ▸ hg)
    (by rw [← hgen, hW]; exact hcard)
    (by
      rw [← hgen, hW]
      intro ν hν ν' hν'
      obtain ⟨σ, hσ, h⟩ := htrans ν hν ν' hν'
      exact ⟨MulSemiringAction.toAlgAut G (FixedPoints.subfield G E) E ⟨σ, hσ⟩, h⟩)
  rw [← hgen] at key
  obtain ⟨e, h1, h2⟩ := key
  exact ⟨e, hfr.symm.trans h1, h2⟩

end group

end RiemannRoch
