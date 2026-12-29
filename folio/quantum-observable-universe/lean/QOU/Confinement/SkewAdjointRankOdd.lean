import Mathlib.LinearAlgebra.Eigenspace.Zero
import QOU.Confinement.RankGroupLieEnd

/-!
# `rank 𝔰𝔬(B) = l` for a split form of odd dimension `2l + 1` (type `B_l`), basis-free statement

In odd dimension every skew-adjoint endomorphism of a symmetric form is singular, so the lower
bound of `SkewAdjointRankEnd` (which needs an invertible skew element) does not apply. This file
replaces invertibility by the weaker condition that `0` is at most a simple root of the
characteristic polynomial (`coeff 1 ≠ 0`). Then `ker x` has dimension at most one, the
injectivity argument of `SkewAdjointRankEnd` loses at most one dimension, and

  `dim V ≤ 2 · rank 𝔰𝔬(B) + 1`.

For a split basis `e₁, …, e_l, f₁, …, f_l, e₀` (`B eᵢ fⱼ = B fⱼ eᵢ = δᵢⱼ`, `B e₀ e₀ ≠ 0`, all
other pairings zero) the element `diag(d, −d, 0)` with distinct nonzero `±dᵢ` gives the upper
bound `l` and has `coeff 1 ≠ 0`, so `rank 𝔰𝔬(B) = l` over any infinite field with `2 ≠ 0`.

Everything is stated over `Module.End K V` (owner ruling 2026-12-19); the basis only names the
regular element and the torus.

Tier: proved.
-/

namespace QOU.Atomicity.SkewAdjointRankOdd

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

open Module LieAlgebra LieSubalgebra Polynomial QOU.Atomicity.LieRankSlEnd
  QOU.Atomicity.SkewAdjointRank QOU.Atomicity.SkewAdjointRankHyperbolic
  QOU.Atomicity.RankGroupLieEnd

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
  {B : LinearMap.BilinForm K V} (hB : B.Nondegenerate)

/-! ## The commutant bound when `ker x` has dimension at most one -/

/-- A subspace of `End(V)` killed by `x` on both sides has dimension at most `dim ker x`, when
`dim ker x ≤ 1`: such `y` vanish on `range x`, and `range x` has codimension at most one. -/
theorem finrank_le_one_of_two_sided (x : Module.End K V) (hker : finrank K (LinearMap.ker x) ≤ 1)
    (N : Submodule K (Module.End K V)) (hN : ∀ y ∈ N, x * y = 0 ∧ y * x = 0) :
    finrank K N ≤ 1 := by
  by_cases hr : LinearMap.range x = ⊤
  · have : N = ⊥ := by
      rw [_root_.eq_bot_iff]
      intro y hy
      have : LinearMap.range x ≤ LinearMap.ker y := LinearMap.range_le_ker_iff.mpr (hN y hy).2
      rw [hr, top_le_iff, LinearMap.ker_eq_top] at this
      exact (Submodule.mem_bot K).mpr this
    rw [this, finrank_bot]; exact zero_le_one
  · obtain ⟨w, hw⟩ : ∃ w, w ∉ LinearMap.range x := by
      by_contra h; push_neg at h; exact hr (eq_top_iff.mpr fun v _ => h v)
    have hrn := LinearMap.finrank_range_add_finrank_ker x
    have hlt : LinearMap.range x < LinearMap.range x ⊔ (K ∙ w) :=
      lt_of_le_of_ne le_sup_left fun h =>
        hw (h ▸ Submodule.mem_sup_right (Submodule.mem_span_singleton_self w))
    have htop : LinearMap.range x ⊔ (K ∙ w) = ⊤ := by
      apply Submodule.eq_top_of_finrank_eq
      have := Submodule.finrank_lt_finrank_of_lt hlt
      have := Submodule.finrank_le (LinearMap.range x ⊔ (K ∙ w))
      omega
    let θ : N →ₗ[K] LinearMap.ker x :=
      { toFun := fun y => ⟨(y : Module.End K V) w, by
          rw [LinearMap.mem_ker, ← Module.End.mul_apply, (hN y y.2).1]; rfl⟩
        map_add' := by intro a b; rfl
        map_smul' := by intro r a; rfl }
    have hθ : Function.Injective θ := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro y hy
      have hyw : (y : Module.End K V) w = 0 := congrArg Subtype.val hy
      have hle : LinearMap.range x ⊔ (K ∙ w) ≤ LinearMap.ker (y : Module.End K V) :=
        sup_le (LinearMap.range_le_ker_iff.mpr (hN y y.2).2)
          ((Submodule.span_singleton_le_iff_mem _ _).mpr hyw)
      rw [htop, top_le_iff, LinearMap.ker_eq_top] at hle
      exact Subtype.ext hle
    exact (LinearMap.finrank_le_finrank_of_injective hθ).trans hker

include hB in
theorem finrank_le_two_mul_finrank_skewCommutant_add_one {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (x : Module.End K V)
    (hx : x ∈ skewAdjointLieSubalgebra B) (hker : finrank K (LinearMap.ker x) ≤ 1)
    (h2 : (2 : K) ≠ 0) :
    finrank K V ≤ 2 * finrank K (skewCommutant B x) + 1 := by
  have hτx : tau B hB x = -x := (mem_skew_iff x).mp hx
  have hτC : ∀ y, x * y = y * x → x * tau B hB y = tau B hB y * x := by
    intro y hy
    have := congrArg (tau B hB) hy
    rw [tau_mul, tau_mul, hτx, mul_neg, neg_mul, neg_inj] at this
    exact this.symm
  have hA : ∀ y : Commutant.commutant x, ((y : Module.End K V) - tau B hB y) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    refine ⟨Commutant.mem_commutant.mpr (by rw [mul_sub, sub_mul, hy, hτC _ hy]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_sub, tau_tau hc hsym, neg_sub]
  have hBm : ∀ y : Commutant.commutant x, (x * ((y : Module.End K V) + tau B hB y)) ∈
      skewCommutant B x := by
    intro y
    have hy : x * y.1 = y.1 * x := Commutant.mem_commutant.mp y.2
    have hz : x * ((y : Module.End K V) + tau B hB y) =
        ((y : Module.End K V) + tau B hB y) * x := by
      rw [mul_add, add_mul, hy, hτC _ hy]
    refine ⟨Commutant.mem_commutant.mpr (by rw [hz, ← mul_assoc, hz]), ?_⟩
    show _ ∈ skewAdjointLieSubalgebra B
    rw [mem_skew_iff (hB := hB), tau_mul, tau_add, tau_tau hc hsym, hτx, add_comm (tau B hB _),
      mul_neg, hz]
  let Ψ : Commutant.commutant x →ₗ[K] skewCommutant B x × skewCommutant B x :=
    { toFun := fun y => (⟨_, hA y⟩, ⟨_, hBm y⟩)
      map_add' := by
        intro a b; ext <;> simp [tau_add, mul_add] <;> abel
      map_smul' := by
        intro a f; ext <;> simp [tau_smul, smul_sub, mul_add] }
  -- an element of `ker Ψ` is killed by `x` on both sides
  have hkerΨ : ∀ y ∈ LinearMap.ker Ψ, x * y.1 = 0 ∧ y.1 * x = 0 := by
    intro y hy
    rw [LinearMap.mem_ker] at hy
    have h1 : y.1 - tau B hB y.1 = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.1.1 : Module.End K V)) hy
    have h2' : x * (y.1 + tau B hB y.1) = 0 :=
      congrArg (fun p : skewCommutant B x × skewCommutant B x => (p.2.1 : Module.End K V)) hy
    have hτ : tau B hB y.1 = y.1 := (sub_eq_zero.mp h1).symm
    rw [hτ, ← two_smul K y.1, mul_smul_comm, smul_eq_zero] at h2'
    have hxy : x * y.1 = 0 := h2'.resolve_left h2
    exact ⟨hxy, (Commutant.mem_commutant.mp y.2).symm.trans hxy⟩
  have hkerle : finrank K (LinearMap.ker Ψ) ≤ 1 := by
    let N := (LinearMap.ker Ψ).map (Commutant.commutant x).subtype
    have hN : ∀ y ∈ N, x * y = 0 ∧ y * x = 0 := by
      rintro _ ⟨y, hy, rfl⟩
      exact hkerΨ y hy
    rw [(Submodule.equivMapOfInjective (Commutant.commutant x).subtype
      (Commutant.commutant x).injective_subtype (LinearMap.ker Ψ)).finrank_eq]
    exact finrank_le_one_of_two_sided x hker N hN
  have hC := Commutant.finrank_le_finrank_commutant x
  have hrn := LinearMap.finrank_range_add_finrank_ker Ψ
  have hle := Submodule.finrank_le (LinearMap.range Ψ)
  rw [Module.finrank_prod] at hle
  omega

theorem finrank_skewCommutant_le_finrank_engel (x : skewAdjointLieSubalgebra B) :
    finrank K (skewCommutant B (x : Module.End K V)) ≤ finrank K (engel K x) := by
  let φ : skewCommutant B (x : Module.End K V) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, y.2.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        apply Subtype.ext
        have hc' : x.1 * y.1 = y.1 * x.1 := Commutant.mem_commutant.mp y.2.1
        simp [LieRing.of_associative_ring_bracket, hc']⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => (z.1.1 : Module.End K V)) h
    exact Subtype.ext this)

/-- `coeff 1 ≠ 0` in the characteristic polynomial bounds the kernel by one dimension. -/
theorem finrank_ker_le_one_of_coeff_one (x : Module.End K V) (hx : x.charpoly.coeff 1 ≠ 0) :
    finrank K (LinearMap.ker x) ≤ 1 := by
  have h1 : natTrailingDegree x.charpoly ≤ 1 := natTrailingDegree_le_of_ne_zero hx
  rw [← LinearMap.finrank_maxGenEigenspace_zero_eq] at h1
  refine le_trans (Submodule.finrank_mono ?_) h1
  rw [← Module.End.eigenspace_zero]
  exact Module.End.eigenspace_le_maxGenEigenspace

include hB in
open Cardinal in
/-- **Lower bound, odd form, finite fields.** As `finrank_le_two_mul_rank_add_one`, over any
field with at least `(dim V)² + dim V` elements. -/
theorem finrank_le_two_mul_rank_add_one_of_card {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    (hw : ∃ u ∈ skewAdjointLieSubalgebra B, (LinearMap.charpoly u).coeff 1 ≠ 0) :
    finrank K V ≤ 2 * LieAlgebra.rank K (skewAdjointLieSubalgebra B) + 1 := by
  let L := skewAdjointLieSubalgebra B
  let b := Module.Free.chooseBasis K L
  let incl : L →ₗ[K] Module.End K V := L.toSubmodule.subtype
  let D := (LinearMap.polyCharpoly incl b).coeff 1
  have hev : ∀ y : L, MvPolynomial.eval (b.repr y) D =
      (LinearMap.charpoly (y : Module.End K V)).coeff 1 := by
    intro y
    rw [LinearMap.polyCharpoly_coeff_eval]; rfl
  have hD : D ≠ 0 := by
    obtain ⟨u, hu, huu⟩ := hw
    intro h
    apply huu
    have := hev ⟨u, hu⟩
    rw [h, map_zero] at this
    exact this.symm
  have hpos : 1 ≤ finrank K V := by
    by_contra h0
    obtain ⟨u, hu, huu⟩ := hw
    have h0' : finrank K V = 0 := by omega
    apply huu
    rw [Polynomial.coeff_eq_zero_of_natDegree_lt]
    rw [LinearMap.charpoly_natDegree, h0']; exact zero_lt_one
  have hDh : D.IsHomogeneous (finrank K V - 1) :=
    LinearMap.polyCharpoly_coeff_isHomogeneous _ b _ _ (by omega)
  have hL : finrank K L ≤ finrank K V ^ 2 := finrank_le_sq_of_submodule L.toSubmodule
  obtain ⟨x, hreg, hx⟩ := exists_isRegular_eval_ne_zero_of_card b D _ hDh hD
    ((Nat.cast_le.mpr (by omega)).trans hK)
  rw [hev] at hx
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact (finrank_le_two_mul_finrank_skewCommutant_add_one hB hc hsym (x : Module.End K V)
    x.2 (finrank_ker_le_one_of_coeff_one _ hx) h2).trans
    (Nat.add_le_add_right (Nat.mul_le_mul_left 2 (finrank_skewCommutant_le_finrank_engel x)) 1)

include hB in
/-- **Lower bound, odd form.** If the skew-adjoint Lie algebra of `B` contains an element whose
characteristic polynomial has a nonzero linear coefficient, then over an infinite field with
`2 ≠ 0`, `dim V ≤ 2 · rank + 1`. -/
theorem finrank_le_two_mul_rank_add_one [Infinite K] {c : K} (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) (h2 : (2 : K) ≠ 0)
    (hw : ∃ u ∈ skewAdjointLieSubalgebra B, (LinearMap.charpoly u).coeff 1 ≠ 0) :
    finrank K V ≤ 2 * LieAlgebra.rank K (skewAdjointLieSubalgebra B) + 1 := by
  let L := skewAdjointLieSubalgebra B
  let b := Module.Free.chooseBasis K L
  let incl : L →ₗ[K] Module.End K V := L.toSubmodule.subtype
  let D := (LinearMap.polyCharpoly incl b).coeff 1
  have hev : ∀ y : L, MvPolynomial.eval (b.repr y) D =
      (LinearMap.charpoly (y : Module.End K V)).coeff 1 := by
    intro y
    rw [LinearMap.polyCharpoly_coeff_eval]; rfl
  have hD : D ≠ 0 := by
    obtain ⟨u, hu, huu⟩ := hw
    intro h
    apply huu
    have := hev ⟨u, hu⟩
    rw [h, map_zero] at this
    exact this.symm
  obtain ⟨x, hreg, hx⟩ := exists_isRegular_eval_ne_zero b D hD
  rw [hev] at hx
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact (finrank_le_two_mul_finrank_skewCommutant_add_one hB hc hsym (x : Module.End K V)
    x.2 (finrank_ker_le_one_of_coeff_one _ hx) h2).trans
    (Nat.add_le_add_right (Nat.mul_le_mul_left 2 (finrank_skewCommutant_le_finrank_engel x)) 1)


/-! ## Type `B_l`: a split basis of odd dimension -/

section TypeB

variable {l : Type*} [Fintype l] [DecidableEq l]

/-- A split basis `e₁, …, e_l, f₁, …, f_l, e₀` of a symmetric form of odd dimension, indexed by
`(l ⊕ l) ⊕ Unit`: `B eᵢ fⱼ = B fⱼ eᵢ = δᵢⱼ`, `B e₀ e₀ ≠ 0`, every other pairing of basis
vectors zero. -/
structure IsSplitOdd (B : LinearMap.BilinForm K V) (b : Basis ((l ⊕ l) ⊕ Unit) K V) : Prop where
  ef : ∀ i j, B (b (.inl (.inl i))) (b (.inl (.inr j))) = if i = j then 1 else 0
  fe : ∀ i j, B (b (.inl (.inr i))) (b (.inl (.inl j))) = if i = j then 1 else 0
  ee : ∀ i j, B (b (.inl (.inl i))) (b (.inl (.inl j))) = 0
  ff : ∀ i j, B (b (.inl (.inr i))) (b (.inl (.inr j))) = 0
  oo : B (b (.inr ())) (b (.inr ())) ≠ 0
  ol : ∀ p, B (b (.inr ())) (b (.inl p)) = 0
  lo : ∀ p, B (b (.inl p)) (b (.inr ())) = 0

/-- The eigenvalues `(d, −d, 0)` on `(e, f, e₀)`. -/
def oDiag (d : l → K) : (l ⊕ l) ⊕ Unit → K := Sum.elim (spDiag d) (fun _ => 0)

omit [FiniteDimensional K V] in
/-- `diagEnd b a` is skew iff `(a p + a q) B(b p, b q) = 0` on basis pairs (any index type). -/
theorem diagEnd_mem_skew_of_basis {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (a : ι → K) (h : ∀ p q, (a p + a q) * B (b p) (b q) = 0) :
    diagEnd b a ∈ skewAdjointLieSubalgebra B := by
  change diagEnd b a ∈ B.skewAdjointSubmodule
  rw [LinearMap.mem_skewAdjointSubmodule]
  have key : (B ∘ₗ diagEnd b a) = B.compl₂ (-diagEnd b a) := by
    refine LinearMap.ext_basis b b fun p q => ?_
    simp only [LinearMap.comp_apply, LinearMap.compl₂_apply, LinearMap.neg_apply,
      diagEnd_basis, map_smul, map_neg, LinearMap.smul_apply, smul_eq_mul]
    linear_combination h p q
  intro x y
  exact LinearMap.congr_fun₂ key x y

variable {b : Basis ((l ⊕ l) ⊕ Unit) K V}

omit [FiniteDimensional K V] in
theorem oDiag_mem_skew (hS : IsSplitOdd B b) (d : l → K) :
    diagEnd b (oDiag d) ∈ skewAdjointLieSubalgebra B := by
  apply diagEnd_mem_skew_of_basis
  rintro ((i | i) | u) ((j | j) | v)
  · simp [hS.ee]
  · by_cases hij : i = j
    · subst hij; simp [oDiag, spDiag]
    · simp [hS.ef, hij]
  · simp [hS.lo]
  · by_cases hij : i = j
    · subst hij; simp [oDiag, spDiag]
    · simp [hS.fe, hij]
  · simp [hS.ff]
  · simp [hS.lo]
  · simp [hS.ol]
  · simp [hS.ol]
  · simp [oDiag]

omit [FiniteDimensional K V] in
theorem skewOdd_diag_inr (hS : IsSplitOdd B b) (a : (l ⊕ l) ⊕ Unit → K)
    (hs : diagEnd b a ∈ skewAdjointLieSubalgebra B) (i : l) :
    a (.inl (.inr i)) = -a (.inl (.inl i)) := by
  change diagEnd b a ∈ B.skewAdjointSubmodule at hs
  rw [LinearMap.mem_skewAdjointSubmodule] at hs
  have := hs (b (.inl (.inl i))) (b (.inl (.inr i)))
  simp only [diagEnd_basis, map_smul, LinearMap.smul_apply, smul_eq_mul, Pi.neg_apply,
    map_neg, hS.ef, if_true, mul_one] at this
  linear_combination this

omit [FiniteDimensional K V] in
theorem skewOdd_diag_zero (h2 : (2 : K) ≠ 0) (hS : IsSplitOdd B b) (a : (l ⊕ l) ⊕ Unit → K)
    (hs : diagEnd b a ∈ skewAdjointLieSubalgebra B) (u : Unit) :
    a (.inr u) = 0 := by
  change diagEnd b a ∈ B.skewAdjointSubmodule at hs
  rw [LinearMap.mem_skewAdjointSubmodule] at hs
  have := hs (b (.inr ())) (b (.inr ()))
  simp only [diagEnd_basis, map_smul, LinearMap.smul_apply, smul_eq_mul, Pi.neg_apply,
    map_neg] at this
  have h2' : (2 * a (.inr ())) * B (b (.inr ())) (b (.inr ())) = 0 := by
    linear_combination this
  rcases mul_eq_zero.mp h2' with h | h
  · exact (mul_eq_zero.mp h).resolve_left h2
  · exact absurd h hS.oo

omit [FiniteDimensional K V] in
/-- A diagonal skew endomorphism is determined by its `e`-entries. -/
theorem diag_skew_ext (h2 : (2 : K) ≠ 0) (hS : IsSplitOdd B b) (a a' : (l ⊕ l) ⊕ Unit → K)
    (hs : diagEnd b a ∈ skewAdjointLieSubalgebra B) (hs' : diagEnd b a' ∈ skewAdjointLieSubalgebra B)
    (he : ∀ i, a (.inl (.inl i)) = a' (.inl (.inl i))) : a = a' := by
  funext p
  rcases p with (i | i) | u
  · exact he i
  · rw [skewOdd_diag_inr hS a hs, skewOdd_diag_inr hS a' hs', he]
  · rw [skewOdd_diag_zero h2 hS a hs, skewOdd_diag_zero h2 hS a' hs']

omit [FiniteDimensional K V] in
/-- **Upper bound.** For `d` with `(d, −d, 0)` injective, the Engel subalgebra of
`diag(d, −d, 0)` has dimension at most `l`. -/
theorem finrank_engel_oDiag_le (h2 : (2 : K) ≠ 0) (hS : IsSplitOdd B b)
    (h : skewAdjointLieSubalgebra B) (d : l → K) (hd : (h : Module.End K V) = diagEnd b (oDiag d))
    (hinj : Function.Injective (oDiag d)) :
    finrank K (engel K h) ≤ Fintype.card l := by
  have hdiag : ∀ y : engel K h, ∀ p q, p ≠ q →
      b.coord p (((y : skewAdjointLieSubalgebra B) : Module.End K V) (b q)) = 0 := by
    intro y p q hpq
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : skewAdjointLieSubalgebra B)).mp y.2
    have := congrArg (fun z : skewAdjointLieSubalgebra B =>
      b.coord p ((z : Module.End K V) (b q))) hk
    simp only [ad_pow_diagEnd_skew b B h _ (oDiag d) hd] at this
    have hne : (oDiag d p - oDiag d q) ^ k ≠ 0 :=
      pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hpq))
    simpa [hne] using this
  let ent : engel K h → (l ⊕ l) ⊕ Unit → K := fun y p =>
    b.coord p (((y : skewAdjointLieSubalgebra B) : Module.End K V) (b p))
  have heq : ∀ y : engel K h,
      ((y : skewAdjointLieSubalgebra B) : Module.End K V) = diagEnd b (ent y) :=
    fun y => eq_diagEnd_of_diagonal b _ (hdiag y)
  let φ : engel K h →ₗ[K] (l → K) :=
    { toFun := fun y i => ent y (.inl (.inl i))
      map_add' := by intro a a'; funext i; simp [ent]
      map_smul' := by intro r a; funext i; simp [ent] }
  rw [← Module.finrank_fintype_fun_eq_card (R := K)]
  refine LinearMap.finrank_le_finrank_of_injective (f := φ) fun y y' hyy => ?_
  have hent : ent y = ent y' :=
    diag_skew_ext h2 hS _ _ (heq y ▸ (y : skewAdjointLieSubalgebra B).2)
      (heq y' ▸ (y' : skewAdjointLieSubalgebra B).2) (fun i => congrFun hyy i)
  apply Subtype.ext; apply Subtype.ext
  rw [heq y, heq y', hent]

open Cardinal in
theorem rank_le_card_odd_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((2 * Fintype.card l ^ 2 : ℕ) : Cardinal) ≤ #K) (hS : IsSplitOdd B b) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) ≤ Fintype.card l := by
  obtain ⟨d, hdinj, hpos⟩ := GenericDiagonal.exists_injective_add_ne_zero_of_card (ι := l) h2 hK
  have hne : ∀ i, d i ≠ 0 := fun i h => hpos i i (by rw [h, add_zero])
  have hinj : Function.Injective (oDiag d) := by
    rintro ((i | i) | u) ((j | j) | v) hij <;>
      simp only [oDiag, spDiag, Sum.elim_inl, Sum.elim_inr] at hij
    · exact congrArg _ (congrArg _ (hdinj hij))
    · exact absurd (by linear_combination hij) (hpos i j)
    · exact absurd hij (hne i)
    · exact absurd (by linear_combination -hij) (hpos i j)
    · exact congrArg _ (congrArg _ (hdinj (neg_inj.mp hij)))
    · exact absurd (neg_eq_zero.mp hij) (hne i)
    · exact absurd hij.symm (hne j)
    · exact absurd (neg_eq_zero.mp hij.symm) (hne j)
    · rfl
  let h : skewAdjointLieSubalgebra B := ⟨diagEnd b (oDiag d), oDiag_mem_skew hS d⟩
  exact (LieAlgebra.rank_le_finrank_engel K h).trans
    (finrank_engel_oDiag_le h2 hS h d rfl hinj)

omit [FiniteDimensional K V] in
theorem coord_pow_diagEnd {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) (a : ι → K)
    (k : ℕ) (p : ι) (v : V) : b.coord p ((diagEnd b a ^ k) v) = a p ^ k * b.coord p v := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Module.End.mul_apply, coord_diagEnd, ih]; ring

/-- The witness `diag(1, −1, 0)` has `0` as a simple root of its characteristic polynomial: its
generalized `0`-eigenspace is the line through `e₀`. -/
theorem charpoly_oDiag_one_coeff_one :
    (diagEnd b (oDiag (fun _ : l => (1 : K)))).charpoly.coeff 1 ≠ 0 := by
  set x := diagEnd b (oDiag (fun _ : l => (1 : K)))
  have hsub : x.maxGenEigenspace 0 ≤ K ∙ b (.inr ()) := by
    intro v hv
    obtain ⟨k, hk⟩ := (Module.End.mem_maxGenEigenspace x 0 v).mp hv
    rw [zero_smul, sub_zero] at hk
    have hc : ∀ p, p ≠ .inr () → b.coord p v = 0 := by
      intro p hp
      have := congrArg (b.coord p) hk
      rw [coord_pow_diagEnd, map_zero] at this
      rcases p with (i | i) | u
      · simpa [oDiag, spDiag] using this
      · simpa [oDiag, spDiag] using this
      · exact absurd rfl hp
    refine Submodule.mem_span_singleton.mpr ⟨b.coord (.inr ()) v, b.ext_elem fun p => ?_⟩
    rw [map_smul, Finsupp.smul_apply, Basis.repr_self, Finsupp.single_apply, smul_eq_mul]
    by_cases hp : p = .inr ()
    · subst hp; simp [Basis.coord_apply]
    · rw [if_neg (Ne.symm hp), mul_zero, ← Basis.coord_apply, hc p hp]
  have hmem : b (.inr ()) ∈ x.maxGenEigenspace 0 := by
    apply Module.End.eigenspace_le_maxGenEigenspace
    rw [Module.End.eigenspace_zero, LinearMap.mem_ker, diagEnd_basis]
    simp [oDiag]
  have hle : finrank K (x.maxGenEigenspace 0) ≤ 1 :=
    (Submodule.finrank_mono hsub).trans (finrank_span_singleton (b.ne_zero _)).le
  have hpos : finrank K (x.maxGenEigenspace 0) ≠ 0 := by
    rw [Ne, Submodule.finrank_eq_zero]
    intro h
    exact b.ne_zero _ ((Submodule.mem_bot K).mp (h ▸ hmem))
  rw [LinearMap.finrank_maxGenEigenspace_zero_eq] at hle hpos
  have h1 : natTrailingDegree x.charpoly = 1 := by omega
  rw [← h1]
  exact mt trailingCoeff_eq_zero.mp (LinearMap.charpoly_monic x).ne_zero

open Cardinal in
/-- **`rank 𝔰𝔬₂ₗ₊₁ = l`.** A symmetric form with a split basis of odd dimension `2l + 1`, over a
field with `2 ≠ 0` and at least `(dim V)² + dim V` elements (every infinite field, and `𝔽_q`
for odd `q ≥ (2l+1)(2l+2)`): its skew-adjoint Lie algebra (type `B_l`) has rank `l`. -/
theorem rank_eq_card_odd_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K) (hB : B.Nondegenerate)
    (hS : IsSplitOdd B b) (hsym : ∀ x y, B y x = B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l := by
  have hdim : finrank K V = 2 * Fintype.card l + 1 := by
    rw [Module.finrank_eq_card_basis b, Fintype.card_sum, Fintype.card_sum, Fintype.card_unit]
    ring
  refine le_antisymm (rank_le_card_odd_of_card h2 ((Nat.cast_le.mpr ?_).trans hK) hS) ?_
  · rw [hdim]; nlinarith
  have := finrank_le_two_mul_rank_add_one_of_card hB (c := 1) (by ring)
    (fun x y => by rw [hsym, one_mul]) h2 hK
    ⟨_, oDiag_mem_skew hS (fun _ => (1 : K)), charpoly_oDiag_one_coeff_one (b := b)⟩
  omega

/-- **`rank 𝔰𝔬₂ₗ₊₁ = l`** over any infinite field with `2 ≠ 0`. -/
theorem rank_eq_card_odd_of_infinite [Infinite K] (h2 : (2 : K) ≠ 0) (hB : B.Nondegenerate)
    (hS : IsSplitOdd B b) (hsym : ∀ x y, B y x = B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l :=
  rank_eq_card_odd_of_card h2 (GenericDiagonal.nat_le_mk_of_infinite _) hB hS hsym

/-- **`rank 𝔰𝔬₂ₗ₊₁ = l`** in characteristic zero. -/
theorem rank_eq_card_odd [CharZero K] (hB : B.Nondegenerate) (hS : IsSplitOdd B b)
    (hsym : ∀ x y, B y x = B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rank_eq_card_odd_of_infinite two_ne_zero hB hS hsym

end TypeB


/-! ## T4 for the split `SO₂ₗ₊₁` -/

section TypeBGroup

variable {l : Type*} [Fintype l] [DecidableEq l]

/-- `a ↦ (a, −a, 0)` as a linear map. -/
def oDiagLin : (l → K) →ₗ[K] ((l ⊕ l) ⊕ Unit → K) where
  toFun := oDiag
  map_add' x y := by funext p; rcases p with (i | i) | u <;> simp [oDiag, spDiag, add_comm]
  map_smul' r x := by funext p; rcases p with (i | i) | u <;> simp [oDiag, spDiag]

omit [Fintype l] [DecidableEq l] in
theorem oDiagLin_injective : Function.Injective (oDiagLin (l := l) (K := K)) := by
  intro x y h
  funext i
  simpa [oDiagLin, oDiag, spDiag] using congrFun h (.inl (.inl i))

variable (b : Basis ((l ⊕ l) ⊕ Unit) K V)

/-- The Lie algebra of the diagonal torus of the split `SO₂ₗ₊₁`: `diag(a, −a, 0)` in `b`. -/
noncomputable def oddToral : Submodule K (Module.End K V) :=
  (LinearMap.range (oDiagLin (l := l) (K := K))).map (diagLin b)

omit [FiniteDimensional K V] in
theorem mem_oddToral_iff (h2 : (2 : K) ≠ 0) {B : LinearMap.BilinForm K V} (hS : IsSplitOdd B b)
    (A : Module.End K V) :
    A ∈ oddToral b ↔
      (∀ p q, p ≠ q → b.coord p (A (b q)) = 0) ∧ A ∈ skewAdjointLieSubalgebra B := by
  constructor
  · rintro ⟨_, ⟨a, rfl⟩, rfl⟩
    exact ⟨diagEnd_diagonal b _, oDiag_mem_skew hS a⟩
  · rintro ⟨hA, hs⟩
    set d : (l ⊕ l) ⊕ Unit → K := fun p => b.coord p (A (b p)) with hd
    have he : A = diagEnd b d := eq_diagEnd_of_diagonal b A hA
    rw [he] at hs
    refine ⟨_, ⟨fun i => d (.inl (.inl i)), rfl⟩, ?_⟩
    rw [he]
    show diagEnd b _ = diagEnd b d
    congr 1
    exact diag_skew_ext h2 hS _ _ (oDiag_mem_skew hS _) hs (fun i => rfl)

omit [FiniteDimensional K V] in
theorem finrank_oddToral : finrank K (oddToral b) = Fintype.card l := by
  rw [oddToral, ← (Submodule.equivMapOfInjective _ (diagLin_injective b) _).finrank_eq,
    LinearMap.finrank_range_of_inj oDiagLin_injective, Module.finrank_fintype_fun_eq_card]

/-- The rank datum of the isometry group of `B` for the torus diagonal in the split odd basis. -/
noncomputable def oddGroupRank (B : LinearMap.BilinForm K V) :
    AlgebraicGroupRank (IsomEnd B) :=
  ⟨finrank K (oddToral b)⟩

open Cardinal in
/-- **T4 for the split `SO(B)` of type `B_l`** (`2 ≠ 0`, at least `(dim V)² + dim V` elements):
the Lie algebra of the diagonal torus has dimension `rank 𝔰𝔬(B)`. -/
theorem rankGroupEqRankLie_odd_of_card (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    {B : LinearMap.BilinForm K V}
    (hB : B.Nondegenerate) (hS : IsSplitOdd B b) (hsym : ∀ x y, B y x = B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (oddGroupRank b B) := by
  refine @RankGroupEqRankLie.mk _ _ _ _ _ _ _ _ _ (oddGroupRank b B) ?_
  change finrank K (oddToral b) = _
  rw [finrank_oddToral, rank_eq_card_odd_of_card h2 hK hB hS hsym]

/-- **T4 for the split `SO(B)` of type `B_l`** (infinite field, `2 ≠ 0`). -/
theorem rankGroupEqRankLie_odd_of_infinite [Infinite K] (h2 : (2 : K) ≠ 0)
    {B : LinearMap.BilinForm K V}
    (hB : B.Nondegenerate) (hS : IsSplitOdd B b) (hsym : ∀ x y, B y x = B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (oddGroupRank b B) :=
  rankGroupEqRankLie_odd_of_card b h2 (GenericDiagonal.nat_le_mk_of_infinite _) hB hS hsym

/-- **T4 for the split `SO(B)` of type `B_l`** (characteristic zero). -/
theorem rankGroupEqRankLie_odd [CharZero K] {B : LinearMap.BilinForm K V}
    (hB : B.Nondegenerate) (hS : IsSplitOdd B b) (hsym : ∀ x y, B y x = B x y) :
    @RankGroupEqRankLie K (skewAdjointLieSubalgebra B) (IsomEnd B) _ _ _ _ _ _
      (oddGroupRank b B) :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rankGroupEqRankLie_odd_of_infinite b two_ne_zero hB hS hsym

end TypeBGroup

/-! ## The standard split form of odd dimension and `SO₅` -/

section StdOdd

variable (K) (l : Type u) [Fintype l] [DecidableEq l]

/-- The standard split symmetric form on `(l ⊕ l) ⊕ Unit → K`:
`B(x, y) = Σᵢ (x_{eᵢ} y_{fᵢ} + x_{fᵢ} y_{eᵢ}) + x₀ y₀`. -/
def oddForm : LinearMap.BilinForm K ((l ⊕ l) ⊕ Unit → K) :=
  LinearMap.mk₂ K
    (fun x y => ∑ i, (x (.inl (.inl i)) * y (.inl (.inr i)) + x (.inl (.inr i)) * y (.inl (.inl i)))
      + x (.inr ()) * y (.inr ()))
    (by intros; simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, mul_add, Finset.mul_sum]
        congr 1; · exact Finset.sum_congr rfl fun _ _ => by ring
        · ring)
    (by intros; simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]; ring)
    (by intros; simp only [Pi.smul_apply, smul_eq_mul, mul_add, Finset.mul_sum]
        congr 1; · exact Finset.sum_congr rfl fun _ _ => by ring
        · ring)

variable {K l}

omit [DecidableEq l] in
theorem oddForm_apply (x y : (l ⊕ l) ⊕ Unit → K) :
    oddForm K l x y =
      ∑ i, (x (.inl (.inl i)) * y (.inl (.inr i)) + x (.inl (.inr i)) * y (.inl (.inl i)))
        + x (.inr ()) * y (.inr ()) := rfl

theorem oddForm_isSplitOdd :
    IsSplitOdd (K := K) (V := (l ⊕ l) ⊕ Unit → K) (l := l) (oddForm K l)
      (Pi.basisFun K ((l ⊕ l) ⊕ Unit)) where
  ef i j := by simp [oddForm_apply, Pi.single_apply, eq_comm]
  fe i j := by simp [oddForm_apply, Pi.single_apply, eq_comm]
  ee i j := by simp [oddForm_apply, Pi.single_apply]
  ff i j := by simp [oddForm_apply, Pi.single_apply]
  oo := by simp [oddForm_apply]
  ol p := by simp [oddForm_apply, Pi.single_apply]
  lo p := by simp [oddForm_apply, Pi.single_apply]

omit [DecidableEq l] in
theorem oddForm_symm (x y : (l ⊕ l) ⊕ Unit → K) : oddForm K l y x = oddForm K l x y := by
  simp only [oddForm_apply]
  congr 1
  · congr 1; funext i; ring
  · ring

theorem oddForm_nondegenerate : (oddForm K l).Nondegenerate := by
  refine LinearMap.BilinForm.Nondegenerate.ofSeparatingLeft ?_
  intro x hx
  funext p
  rcases p with (i | i) | u
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single (.inl (.inr i)) 1)
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single (.inl (.inl i)) 1)
  · simpa [oddForm_apply, Pi.single_apply] using hx (Pi.single (.inr ()) 1)

end StdOdd

set_option synthInstance.maxHeartbeats 200000 in
/-- **`SO₅`** (split, type `B₂`): group rank `= rank 𝔰𝔬₅ = 2`. -/
theorem so5_groupRank_eq_two {F : Type} [Field F] [CharZero F] :
    @groupRank (IsomEnd (oddForm F (Fin 2)))
        (oddGroupRank (Pi.basisFun F ((Fin 2 ⊕ Fin 2) ⊕ Unit)) _) = 2 ∧
      LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 2))) = 2 := by
  have h : LieAlgebra.rank F (skewAdjointLieSubalgebra (oddForm F (Fin 2))) = 2 := by
    rw [rank_eq_card_odd oddForm_nondegenerate oddForm_isSplitOdd oddForm_symm, Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_odd _ oddForm_nondegenerate oddForm_isSplitOdd
    oddForm_symm).rank_group_eq_rank_lie).trans h, h⟩

set_option synthInstance.maxHeartbeats 200000 in
/-- **`SO₅` over the finite field `𝔽₃₁`** (split, type `B₂`): group rank `= rank 𝔰𝔬₅ = 2`.
Here `31 ≥ 5² + 5`, the explicit bound of `rank_eq_card_odd_of_card`. -/
theorem so5_groupRank_eq_two_zmod31 :
    haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩
    @groupRank (IsomEnd (oddForm (ZMod 31) (Fin 2)))
        (oddGroupRank (Pi.basisFun (ZMod 31) ((Fin 2 ⊕ Fin 2) ⊕ Unit)) _) = 2 ∧
      LieAlgebra.rank (ZMod 31) (skewAdjointLieSubalgebra (oddForm (ZMod 31) (Fin 2))) = 2 := by
  have h2 : (2 : ZMod 31) ≠ 0 := by decide
  haveI : Fact (Nat.Prime 31) := ⟨by norm_num⟩
  have hK : ((Module.finrank (ZMod 31) ((Fin 2 ⊕ Fin 2) ⊕ Unit → ZMod 31) ^ 2 +
      Module.finrank (ZMod 31) ((Fin 2 ⊕ Fin 2) ⊕ Unit → ZMod 31) : ℕ) : Cardinal) ≤
      Cardinal.mk (ZMod 31) := by
    rw [Cardinal.mk_fintype, ZMod.card, Module.finrank_fintype_fun_eq_card]
    simp only [Fintype.card_sum, Fintype.card_fin, Fintype.card_unit]
    norm_num
  have h : LieAlgebra.rank (ZMod 31) (skewAdjointLieSubalgebra (oddForm (ZMod 31) (Fin 2))) = 2 := by
    rw [rank_eq_card_odd_of_card h2 hK oddForm_nondegenerate oddForm_isSplitOdd oddForm_symm,
      Fintype.card_fin]
  exact ⟨((rankGroupEqRankLie_odd_of_card _ h2 hK oddForm_nondegenerate oddForm_isSplitOdd
    oddForm_symm).rank_group_eq_rank_lie).trans h, h⟩

end QOU.Atomicity.SkewAdjointRankOdd
