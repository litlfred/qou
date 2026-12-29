import QOU.Confinement.LieRankSlEnd
import QOU.Confinement.SkewAdjointRankEnd

/-!
# `rank 𝔰𝔭(B) = l` and `rank 𝔰𝔬(B) = l` for a form with a hyperbolic basis, basis-free statement

Let `B` be a nondegenerate bilinear form on `V` with `B y x = c · B x y` (`c² = 1`), and let
`b : Basis (l ⊕ l) K V` be a hyperbolic basis: `B (eᵢ) (fⱼ) = δᵢⱼ`, `B (fᵢ) (eⱼ) = c δᵢⱼ`, and
`B` vanishes on pairs of `e`'s and on pairs of `f`'s. For `c = −1` this is a symplectic basis
and `skewAdjointLieSubalgebra B = 𝔰𝔭(B)`; for `c = 1` it is a split orthogonal basis and the
Lie algebra is `𝔰𝔬(B)` of type `D_l`. Over an infinite field with `2 ≠ 0` its rank is `l`.

The basis is used only to name one regular element, `diag(d, −d)` in `b`, and to bound its
Engel subalgebra; the Lie algebra and its rank are basis-free (`Module.End`, owner ruling
2026-12-19). The lower bound is `SkewAdjointRankEnd.finrank_le_two_mul_rank`.

Tier: proved.
-/

namespace QOU.Atomicity.SkewAdjointRankHyperbolic

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

universe u

open Module LieAlgebra LieSubalgebra QOU.Atomicity.LieRankSlEnd QOU.Atomicity.SkewAdjointRank

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V]
  {l : Type*} [Fintype l] [DecidableEq l]

/-- The hyperbolic-basis conditions on `B` and `b`. -/
structure IsHyperbolic (B : LinearMap.BilinForm K V) (c : K) (b : Basis (l ⊕ l) K V) : Prop where
  ef : ∀ i j, B (b (Sum.inl i)) (b (Sum.inr j)) = if i = j then 1 else 0
  fe : ∀ i j, B (b (Sum.inr i)) (b (Sum.inl j)) = if i = j then c else 0
  ee : ∀ i j, B (b (Sum.inl i)) (b (Sum.inl j)) = 0
  ff : ∀ i j, B (b (Sum.inr i)) (b (Sum.inr j)) = 0

/-- The eigenvalues `(d, −d)` on `(e, f)`. -/
def spDiag (d : l → K) : l ⊕ l → K := Sum.elim d (fun i => -d i)

/-- Powers of `ad (diagEnd b d)` on the skew-adjoint algebra scale the `(p, q)` coordinate by
`(d p − d q)^k`. -/
theorem ad_pow_diagEnd_skew {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (B : LinearMap.BilinForm K V) (h y : skewAdjointLieSubalgebra B) (d : ι → K)
    (hd : (h : Module.End K V) = diagEnd b d) (k : ℕ) (i j : ι) :
    b.coord i ((((ad K (skewAdjointLieSubalgebra B) h) ^ k) y : Module.End K V) (b j)) =
      (d i - d j) ^ k * b.coord i ((y : Module.End K V) (b j)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, ad_apply, LieSubalgebra.coe_bracket,
      LieRing.of_associative_ring_bracket, LinearMap.sub_apply, Module.End.mul_apply,
      Module.End.mul_apply, hd, diagEnd_basis, map_smul, map_sub, coord_diagEnd, map_smul, ih,
      smul_eq_mul]
    ring

variable {B : LinearMap.BilinForm K V} {c : K} {b : Basis (l ⊕ l) K V}

/-- `diagEnd b a` is skew iff `(a p + a q) B(b p, b q) = 0` on basis pairs. -/
theorem diagEnd_mem_skew_of (a : l ⊕ l → K)
    (h : ∀ p q, (a p + a q) * B (b p) (b q) = 0) :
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

theorem skew_diag_inr (hH : IsHyperbolic B c b) (a : l ⊕ l → K)
    (hs : diagEnd b a ∈ skewAdjointLieSubalgebra B) (i : l) :
    a (Sum.inr i) = -a (Sum.inl i) := by
  change diagEnd b a ∈ B.skewAdjointSubmodule at hs
  rw [LinearMap.mem_skewAdjointSubmodule] at hs
  have := hs (b (Sum.inl i)) (b (Sum.inr i))
  simp only [diagEnd_basis, map_smul, LinearMap.smul_apply, smul_eq_mul, Pi.neg_apply,
    map_neg, hH.ef, if_true, mul_one] at this
  linear_combination this

theorem spDiag_mem_skew (hH : IsHyperbolic B c b) (d : l → K) :
    diagEnd b (spDiag d) ∈ skewAdjointLieSubalgebra B := by
  apply diagEnd_mem_skew_of
  rintro (i | i) (j | j)
  · simp [hH.ee]
  · by_cases hij : i = j
    · subst hij; simp [spDiag]
    · simp [hH.ef, hij]
  · by_cases hij : i = j
    · subst hij; simp [spDiag]
    · simp [hH.fe, hij]
  · simp [hH.ff]

/-- **Upper bound.** For `d` with `(d, −d)` injective, the Engel subalgebra of `diag(d, −d)` has
dimension at most `l`: its elements are diagonal in `b` and skew, so their `f`-entries are the
negatives of their `e`-entries. -/
theorem finrank_engel_spDiag_le [FiniteDimensional K V] (hH : IsHyperbolic B c b) (h : skewAdjointLieSubalgebra B)
    (d : l → K) (hd : (h : Module.End K V) = diagEnd b (spDiag d))
    (hinj : Function.Injective (spDiag d)) :
    finrank K (engel K h) ≤ Fintype.card l := by
  have hdiag : ∀ y : engel K h, ∀ p q, p ≠ q →
      b.coord p (((y : skewAdjointLieSubalgebra B) : Module.End K V) (b q)) = 0 := by
    intro y p q hpq
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : skewAdjointLieSubalgebra B)).mp y.2
    have := congrArg (fun z : skewAdjointLieSubalgebra B =>
      b.coord p ((z : Module.End K V) (b q))) hk
    simp only [ad_pow_diagEnd_skew b B h _ (spDiag d) hd] at this
    have hne : (spDiag d p - spDiag d q) ^ k ≠ 0 :=
      pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hpq))
    simpa [hne] using this
  let ent : engel K h → l ⊕ l → K := fun y p =>
    b.coord p (((y : skewAdjointLieSubalgebra B) : Module.End K V) (b p))
  have heq : ∀ y : engel K h,
      ((y : skewAdjointLieSubalgebra B) : Module.End K V) = diagEnd b (ent y) := by
    intro y
    refine b.ext fun q => b.ext_elem fun p => ?_
    rw [← Basis.coord_apply, ← Basis.coord_apply, coord_diagEnd]
    by_cases hpq : p = q
    · subst hpq; simp [ent]
    · rw [hdiag y p q hpq]
      simp [Basis.coord_apply, hpq]
  let φ : engel K h →ₗ[K] (l → K) :=
    { toFun := fun y i => ent y (Sum.inl i)
      map_add' := by intro a a'; funext i; simp [ent]
      map_smul' := by intro r a; funext i; simp [ent] }
  rw [← Module.finrank_fintype_fun_eq_card (R := K)]
  refine LinearMap.finrank_le_finrank_of_injective (f := φ) fun y y' hyy => ?_
  have hent : ent y = ent y' := by
    funext p
    rcases p with i | i
    · exact congrFun hyy i
    · have hy := skew_diag_inr hH (ent y) (heq y ▸ (y : skewAdjointLieSubalgebra B).2) i
      have hy' := skew_diag_inr hH (ent y') (heq y' ▸ (y' : skewAdjointLieSubalgebra B).2) i
      rw [hy, hy']
      exact congrArg Neg.neg (congrFun hyy i)
  apply Subtype.ext; apply Subtype.ext
  rw [heq y, heq y', hent]

open Cardinal in
theorem rank_le_card_of_card [FiniteDimensional K V] (hH : IsHyperbolic B c b)
    (h2 : (2 : K) ≠ 0) (hK : ((2 * Fintype.card l ^ 2 : ℕ) : Cardinal) ≤ #K) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) ≤ Fintype.card l := by
  obtain ⟨d, hdinj, hpos⟩ := GenericDiagonal.exists_injective_add_ne_zero_of_card (ι := l) h2 hK
  have hinj : Function.Injective (spDiag d) := by
    rintro (i | i) (j | j) hij <;> simp only [spDiag, Sum.elim_inl, Sum.elim_inr] at hij
    · exact congrArg _ (hdinj hij)
    · exact absurd (by linear_combination hij) (hpos i j)
    · exact absurd (by linear_combination -hij) (hpos i j)
    · exact congrArg _ (hdinj (neg_inj.mp hij))
  let h : skewAdjointLieSubalgebra B := ⟨diagEnd b (spDiag d), spDiag_mem_skew hH d⟩
  exact (LieAlgebra.rank_le_finrank_engel K h).trans
    (finrank_engel_spDiag_le hH h d rfl hinj)

omit [DecidableEq l] in
theorem diagEnd_mul {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) (x y : ι → K) :
    diagEnd b x * diagEnd b y = diagEnd b (x * y) :=
  b.ext fun q => by
    simp [Module.End.mul_apply, diagEnd_basis, smul_smul, mul_comm]

omit [DecidableEq l] in
theorem diagEnd_one {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) :
    diagEnd b (fun _ => (1 : K)) = 1 :=
  b.ext fun q => by simp [diagEnd_basis]

omit [DecidableEq l] in
theorem isUnit_diagEnd {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V) (x : ι → K)
    (hx : ∀ i, x i ≠ 0) : IsUnit (diagEnd b x) := by
  have h1 : x * x⁻¹ = fun _ => (1 : K) := by funext i; simp [hx i]
  have h2 : x⁻¹ * x = fun _ => (1 : K) := by funext i; simp [hx i]
  exact ⟨⟨diagEnd b x, diagEnd b x⁻¹, by rw [diagEnd_mul, h1, diagEnd_one],
    by rw [diagEnd_mul, h2, diagEnd_one]⟩, rfl⟩

open Cardinal in
/-- **`rank = l`.** A nondegenerate `±`-symmetric form with a hyperbolic basis indexed by
`l ⊕ l`, over a field with `2 ≠ 0` and at least `(dim V)² + dim V` elements: the skew-adjoint
Lie algebra (`𝔰𝔭` for `c = −1`,
`𝔰𝔬` of type `D_l` for `c = 1`) has rank `l`. -/
theorem rank_eq_card_of_card [FiniteDimensional K V] (h2 : (2 : K) ≠ 0)
    (hK : ((finrank K V ^ 2 + finrank K V : ℕ) : Cardinal) ≤ #K)
    (hB : B.Nondegenerate) (hH : IsHyperbolic B c b) (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l := by
  have hdim0 : finrank K V = 2 * Fintype.card l := by
    rw [Module.finrank_eq_card_basis b, Fintype.card_sum]; ring
  refine le_antisymm (rank_le_card_of_card hH h2 ((Nat.cast_le.mpr ?_).trans hK)) ?_
  · rw [hdim0]; nlinarith
  have hdim : finrank K V = 2 * Fintype.card l := by
    rw [Module.finrank_eq_card_basis b, Fintype.card_sum]; ring
  let d : l → K := fun _ => 1
  have hunit : ∃ u ∈ skewAdjointLieSubalgebra B, IsUnit u :=
    ⟨diagEnd b (spDiag d), spDiag_mem_skew hH d,
      isUnit_diagEnd b _ (by rintro (i | i) <;> simp [spDiag, d])⟩
  have := finrank_le_two_mul_rank_of_card (hB := hB) hc hsym h2 hK hunit
  omega

/-- **`rank = l`** over any infinite field with `2 ≠ 0`. -/
theorem rank_eq_card_of_infinite [FiniteDimensional K V] [Infinite K] (h2 : (2 : K) ≠ 0)
    (hB : B.Nondegenerate) (hH : IsHyperbolic B c b) (hc : c * c = 1)
    (hsym : ∀ x y, B y x = c * B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l :=
  rank_eq_card_of_card h2 (GenericDiagonal.nat_le_mk_of_infinite _) hB hH hc hsym

/-- **`rank = l`** in characteristic zero. -/
theorem rank_eq_card [FiniteDimensional K V] [CharZero K] (hB : B.Nondegenerate)
    (hH : IsHyperbolic B c b) (hc : c * c = 1) (hsym : ∀ x y, B y x = c * B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l :=
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  rank_eq_card_of_infinite two_ne_zero hB hH hc hsym

end QOU.Atomicity.SkewAdjointRankHyperbolic
