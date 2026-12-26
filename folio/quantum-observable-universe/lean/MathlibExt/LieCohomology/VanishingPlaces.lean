import MathlibExt.LieCohomology.TraceFrameVanishing
import MathlibExt.LieCohomology.UnitaryFormCount.SplitVector

/-!
# Matsushima's vanishing theorem for a product of places

Let `R` be an ordered commutative ring, `S i`, for `i` in a finite set, places over `R` (`IsPlace`), and
`V i` a free `S i`-module with a finite basis, such that the involution of `End(V i)` is the conjugate
transpose. If `S i` is a quadratic extension, let it be `R ⊕ R ε` with `ε² = -1` and `ε* = -ε`. Let `A` be the
algebra with involution `∏ End(V i)`, with its self-adjoint elements `P` and its skew-adjoint elements `K`,
and let `C` be the Casimir operator of the form `∑ re tr(x y)`. Let `W` be an `R`-module with a positive
definite form, on which the Lie algebra `A` acts by skew operators.

`lie_eq_zero_of_casimir_places`: if `θ` is an alternating `K`-equivariant `n`-form on `P` with values
in `W`, `C θ = 0`, and for every `i`

* `4 n < rank V i + 2` if `S i = R`,
* `4 n < 2 rank V i` if `S i` is quadratic over `R`,

then `A` kills all values of `θ`. The Casimir operator may be computed in any dual families of `P` and
`K` (`IsCasimirFamily`).

The bounds come from `IsTraceFrame.lie_eq_zero_of_casimir`, with `d = 1`, `ε = 1` if `S i = R` and with
`d = 2`, `ε = 0` if `S i` is quadratic (`IsPlace.exists_traceFrame`).

Reference: Y. Matsushima, *On Betti numbers of compact, locally symmetric Riemannian manifolds*,
Osaka Math. J. 14 (1962), 1–20.
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Finset

/-- The trace frame at one place, and its constant. -/
theorem IsPlace.exists_traceFrame {R S V : Type*} [CommRing R] [Nontrivial R] [Invertible (2 : R)]
    [CommRing S] [StarRing S] [Algebra R S] [AddCommGroup V] [Module S V] [Module R V]
    [IsScalarTower R S V] [StarRing (Module.End S V)] {κ : Type*} [Fintype κ] [DecidableEq κ]
    {b : Module.Basis κ S V} {re : S →ₗ[R] R} (h : IsPlace re) (hb : IsStarBasis b)
    (hI : Module.finrank R S = 1 ∨ ∃ ε : S, star ε = -ε ∧ ε * ε = -1) :
    ∃ (σ : Type) (_ : Fintype σ) (_ : DecidableEq σ) (i₀ : σ) (ε : R)
      (m : σ × κ × κ → Module.End S V) (s : σ → Module.End S V),
      IsTraceFrame (reTrace V re) 1 m s i₀ ε ∧
        Fintype.card σ * (Fintype.card κ : R) + 2 * ε =
          ((if Module.finrank R S = 1 then Fintype.card κ + 2 else 2 * Fintype.card κ : ℕ) : R) := by
  by_cases ht : ∀ s : S, star s = s
  · refine ⟨Unit, inferInstance, inferInstance, (), 1, _, _, isTraceFrame_end (s := fun _ => 1)
      b hb h.re_star h.star_algebraMap (fun z => ?_) rfl (fun _ => ?_)
      (fun t t' ht => absurd (Subsingleton.elim t t') ht) (fun _ => ?_), ?_⟩
    · rw [Fintype.sum_unique, star_one, mul_one, ← Algebra.algebraMap_eq_smul_one,
        h.algebraMap_re (ht z)]
    · rw [star_one, mul_one]
    · simp
    · rw [if_pos (h.finrank_eq_one ht)]
      simp
  · obtain ⟨e, he⟩ := h.trivial_or_skew.resolve_left ht
    obtain ⟨ε, h1, h2⟩ := hI.resolve_left (h.finrank_ne_one he)
    let u : Sˣ := ⟨ε, -ε, by rw [mul_neg, h2, neg_neg], by rw [neg_mul, h2, neg_neg]⟩
    refine ⟨Fin 2, inferInstance, inferInstance, 0, 0, _, _, isTraceFrame_end (s := ![1, ε])
      b hb h.re_star h.star_algebraMap (fun z => ?_) rfl (fun t => ?_)
      (fun t t' ht => ?_) (fun t => ?_), ?_⟩
    · have h3 := h.re_add_re_mul (ε := u) h1 z
      rw [Fin.sum_univ_two]
      change re (z * star 1) • (1 : S) + re (z * star ε) • ε = z
      rw [star_one, mul_one, h1, ← Algebra.algebraMap_eq_smul_one, Algebra.smul_def, mul_comm z]
      exact h3
    · fin_cases t <;> simp [h1, h2]
    · fin_cases t <;> fin_cases t' <;> simp_all
    · rw [Fin.sum_univ_two, zero_smul]
      simp [h2]
    · rw [if_neg (h.finrank_ne_one he)]
      simp

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [Invertible (2 : R)]
variable {ι : Type*} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)] [∀ i, StarRing (S i)]
variable [∀ i, Algebra R (S i)] {V : ι → Type*} [∀ i, AddCommGroup (V i)] [∀ i, Module (S i) (V i)]
variable [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {κ : ι → Type*} [∀ i, Fintype (κ i)]
variable {b : ∀ i, Module.Basis (κ i) (S i) (V i)} (hb : ∀ i, IsStarBasis (b i))
variable {re : ∀ i, S i →ₗ[R] R} (hS : ∀ i, IsPlace (re i))
variable {A : Type*} [Ring A] [StarRing A] [Algebra R A]
variable {W : Type*} [AddCommGroup W] [Module R W] [LieRingModule A W] [LieModule R A W]

include hb hS in
/-- **Matsushima's vanishing theorem**, for `∏ End(V i)` over a finite family of places. -/
theorem lie_eq_zero_of_casimir_places (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i))
    (hI : ∀ i, Module.finrank R (S i) = 1 ∨ ∃ ε : S i, star ε = -ε ∧ ε * ε = -1)
    {K : LieSubalgebra R A} {P : Submodule R A} (hK : ∀ x, x ∈ K ↔ star x = -x)
    (hP : ∀ x, x ∈ P ↔ star x = x) {g : LinearMap.BilinForm R W}
    (hskew : ∀ (x : A) u w, g ⁅x, u⁆ w = -g u ⁅x, w⁆) (hpos : ∀ w, 0 ≤ g w w)
    (hdef : ∀ w, g w w = 0 → w = 0) {α β : Type*} [Fintype α] [Fintype β] {y : α → A} {p : β → A}
    (hyp : IsCasimirFamily (traceForm (placesTraceForm re e)) K P y p) {n : ℕ}
    {θ : P [⋀^Fin n]→ₗ[R] W} (hθ : IsEquivariant K θ)
    (hn : ∀ i, 4 * n < if Module.finrank R (S i) = 1 then Fintype.card (κ i) + 2
      else 2 * Fintype.card (κ i))
    (hcas : ∀ v, casimir W (R := R) y p (θ v) = 0) (x : A) (v : Fin n → P) : ⁅x, θ v⁆ = 0 := by
  have : DecidableEq ι := (Fintype.equivFin ι).decidableEq
  have : ∀ i, DecidableEq (κ i) := fun i => (Fintype.equivFin (κ i)).decidableEq
  choose σ hσ hσ' i₀ ε m s hF hc using fun i => (hS i).exists_traceFrame (hb i) (hI i)
  have hF' := fun i => ((IsTraceFrame.single (R := R) (fun j => (hF j).trace_mul_comm)
    (fun j => (hF j).trace_star) (hF i)).of_equiv e (τ' := placesTraceForm re e) fun _ => rfl)
  refine IsTraceFrame.lie_eq_zero_of_casimir (g := g) hF' (fun i j hij => ?_) ?_
    (fun r x => ?_) hK hP hskew hpos hdef hyp hθ (fun i => ?_) hcas x v
  · rw [← map_mul]
    refine (congrArg e.symm (funext fun k => ?_)).trans (map_zero e.symm)
    rcases eq_or_ne k i with rfl | hk
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hij, mul_zero, Pi.zero_apply]
    · rw [Pi.mul_apply, Pi.single_eq_of_ne hk, zero_mul, Pi.zero_apply]
  · exact ((map_sum e.symm _ _).symm.trans (congrArg e.symm (univ_sum_single 1))).trans (map_one e.symm)
  · refine EquivLike.injective e ?_
    rw [map_star e, map_smul e, map_smul e, map_star e]
    refine funext fun i => ?_
    change star (r • e x i) = r • star (e x i)
    have h1 : ∀ X : Module.End (S i) (V i), r • X = algebraMap R (S i) r • X := fun X =>
      LinearMap.ext fun w => (algebraMap_smul (S i) r (X w)).symm
    have := (hb i).starModule
    rw [h1, h1, star_smul, (hS i).star_algebraMap]
  · have h1 : placesTraceForm re e (e.symm (Pi.single i 1)) = Fintype.card (κ i) := by
      rw [placesTraceForm_apply, sum_eq_single i (fun j _ hj => ?_) fun h => absurd (mem_univ i) h]
      · rw [e.apply_symm_apply, Pi.single_eq_same, re_trace_one b hS i]
      · rw [e.apply_symm_apply, Pi.single_eq_of_ne hj, map_zero, map_zero]
    rw [h1, hc]
    exact_mod_cast hn i

end LieCohomology
