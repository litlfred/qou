import QOU.Confinement.SkewAdjointRankHyperbolic
import QOU.Confinement.SkewAdjointRankOdd

/-!
# `rank 𝔰𝔬(B) = l` for an odd split orthogonal form (type `B_l`), basis-free statement

Let `B` be a nondegenerate symmetric bilinear form on `V` with a basis `b` indexed by
`Option (l ⊕ l)`: `b none` is anisotropic and orthogonal to the rest, and the `b (some p)` form a
hyperbolic family. Then `dim V = 2l + 1` and, in characteristic zero, the skew-adjoint Lie
algebra `𝔰𝔬(B)` (type `B_l`) has rank `l`.

The basis names one regular element `diag(0, d, −d)` (upper bound) and one skew element with a
one-dimensional kernel (lower bound, `SkewAdjointRankOdd.finrank_le_two_mul_rank_add_one`).
The Lie algebra and its rank are basis-free (`Module.End`, owner ruling 2026-12-19).

Tier: proved.
-/

namespace QOU.Atomicity.SkewAdjointRankTypeB

universe u

open Module LieAlgebra LieSubalgebra QOU.Atomicity.LieRankSlEnd
  QOU.Atomicity.SkewAdjointRankHyperbolic QOU.Atomicity.SkewAdjointRankOdd

variable {K V : Type u} [Field K] [AddCommGroup V] [Module K V]
  {l : Type*} [Fintype l] [DecidableEq l]

/-- The odd split orthogonal conditions on `B` and `b`. -/
structure IsOddHyperbolic (B : LinearMap.BilinForm K V) (b : Basis (Option (l ⊕ l)) K V) :
    Prop where
  nn : B (b none) (b none) ≠ 0
  ns : ∀ p, B (b none) (b (some p)) = 0
  sn : ∀ p, B (b (some p)) (b none) = 0
  ef : ∀ i j, B (b (some (Sum.inl i))) (b (some (Sum.inr j))) = if i = j then 1 else 0
  fe : ∀ i j, B (b (some (Sum.inr i))) (b (some (Sum.inl j))) = if i = j then 1 else 0
  ee : ∀ i j, B (b (some (Sum.inl i))) (b (some (Sum.inl j))) = 0
  ff : ∀ i j, B (b (some (Sum.inr i))) (b (some (Sum.inr j))) = 0

/-- The eigenvalues `(0, d, −d)`. -/
def oddDiag (d : l → K) : Option (l ⊕ l) → K := fun p => p.elim 0 (spDiag d)

/-- A skew `diagEnd` satisfies `(a p + a q) B(b p, b q) = 0`. -/
theorem diag_skew_pair {ι : Type*} [Fintype ι] [DecidableEq ι] {B : LinearMap.BilinForm K V}
    (b : Basis ι K V) (a : ι → K) (hs : diagEnd b a ∈ skewAdjointLieSubalgebra B) (p q : ι) :
    (a p + a q) * B (b p) (b q) = 0 := by
  change diagEnd b a ∈ B.skewAdjointSubmodule at hs
  rw [LinearMap.mem_skewAdjointSubmodule] at hs
  have := hs (b p) (b q)
  simp only [Pi.neg_apply, diagEnd_basis, map_neg, map_smul, LinearMap.smul_apply,
    smul_eq_mul] at this
  linear_combination this

/-- `diagEnd b a` is skew if `(a p + a q) B(b p, b q) = 0` on basis pairs (any index type). -/
theorem diagEnd_mem_skew_of' {ι : Type*} [Fintype ι] [DecidableEq ι]
    {B : LinearMap.BilinForm K V} (b : Basis ι K V) (a : ι → K)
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

variable {B : LinearMap.BilinForm K V} {b : Basis (Option (l ⊕ l)) K V}

theorem oddDiag_mem_skew (hH : IsOddHyperbolic B b) (d : l → K) :
    diagEnd b (oddDiag d) ∈ skewAdjointLieSubalgebra B := by
  apply diagEnd_mem_skew_of' b
  rintro (_ | i | i) (_ | j | j)
  · simp [oddDiag]
  · simp [hH.ns]
  · simp [hH.ns]
  · simp [hH.sn]
  · simp [hH.ee]
  · by_cases hij : i = j
    · subst hij; simp [oddDiag, spDiag]
    · simp [hH.ef, hij]
  · simp [hH.sn]
  · by_cases hij : i = j
    · subst hij; simp [oddDiag, spDiag]
    · simp [hH.fe, hij]
  · simp [hH.ff]

omit [DecidableEq l] in
theorem finrank_eq [FiniteDimensional K V] (b : Basis (Option (l ⊕ l)) K V) :
    finrank K V = 2 * Fintype.card l + 1 := by
  rw [Module.finrank_eq_card_basis b, Fintype.card_option, Fintype.card_sum]; ring

/-- **Upper bound.** -/
theorem rank_le_card [FiniteDimensional K V] [CharZero K] (hH : IsOddHyperbolic B b) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) ≤ Fintype.card l := by
  let σ := Fintype.equivFin l
  let d : l → K := fun i => ((σ i : ℕ) : K) + 1
  have hpos : ∀ i j, d i + d j ≠ 0 := by
    intro i j
    have : d i + d j = (((σ i : ℕ) + (σ j : ℕ) + 2 : ℕ) : K) := by push_cast [d]; ring
    rw [this]; exact Nat.cast_ne_zero.mpr (by omega)
  have hd0 : ∀ i, d i ≠ 0 := by
    intro i
    have : d i = (((σ i : ℕ) + 1 : ℕ) : K) := by push_cast [d]; ring
    rw [this]; exact Nat.cast_ne_zero.mpr (by omega)
  have hinj : Function.Injective (oddDiag d) := by
    have hσ : ∀ i j, d i = d j → i = j := fun i j h => by
      have : ((σ i : ℕ) : K) = ((σ j : ℕ) : K) := by simpa [d] using h
      exact σ.injective (Fin.ext (by exact_mod_cast this))
    rintro (_ | i | i) (_ | j | j) hij <;>
      simp only [oddDiag, Option.elim_none, Option.elim_some, spDiag, Sum.elim_inl,
        Sum.elim_inr] at hij
    · rfl
    · exact absurd hij.symm (hd0 j)
    · exact absurd (neg_eq_zero.mp hij.symm) (hd0 j)
    · exact absurd hij (hd0 i)
    · rw [hσ i j hij]
    · exact absurd (by linear_combination hij) (hpos i j)
    · exact absurd (neg_eq_zero.mp hij) (hd0 i)
    · exact absurd (by linear_combination -hij) (hpos i j)
    · rw [hσ i j (neg_inj.mp hij)]
  let h : skewAdjointLieSubalgebra B := ⟨diagEnd b (oddDiag d), oddDiag_mem_skew hH d⟩
  refine (LieAlgebra.rank_le_finrank_engel K h).trans ?_
  have hdiag : ∀ y : engel K h, ∀ p q, p ≠ q →
      b.coord p (((y : skewAdjointLieSubalgebra B) : Module.End K V) (b q)) = 0 := by
    intro y p q hpq
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : skewAdjointLieSubalgebra B)).mp y.2
    have := congrArg (fun z : skewAdjointLieSubalgebra B =>
      b.coord p ((z : Module.End K V) (b q))) hk
    simp only [ad_pow_diagEnd_skew b B h _ (oddDiag d) rfl] at this
    have hne : (oddDiag d p - oddDiag d q) ^ k ≠ 0 :=
      pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hpq))
    simpa [hne] using this
  let ent : engel K h → Option (l ⊕ l) → K := fun y p =>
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
  have hskew : ∀ y : engel K h, diagEnd b (ent y) ∈ skewAdjointLieSubalgebra B :=
    fun y => heq y ▸ (y : skewAdjointLieSubalgebra B).2
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  have hnone : ∀ y : engel K h, ent y none = 0 := by
    intro y
    have := diag_skew_pair b _ (hskew y) none none
    rw [← two_mul] at this
    exact (mul_eq_zero.mp ((mul_eq_zero.mp this).resolve_right hH.nn)).resolve_left h2
  have hinr : ∀ y : engel K h, ∀ i, ent y (some (Sum.inr i)) = -ent y (some (Sum.inl i)) := by
    intro y i
    have := diag_skew_pair b _ (hskew y) (some (Sum.inl i)) (some (Sum.inr i))
    simp only [hH.ef, if_true, mul_one] at this
    linear_combination this
  let φ : engel K h →ₗ[K] (l → K) :=
    { toFun := fun y i => ent y (some (Sum.inl i))
      map_add' := by intro a a'; funext i; simp [ent]
      map_smul' := by intro r a; funext i; simp [ent] }
  rw [← Module.finrank_fintype_fun_eq_card (R := K)]
  refine LinearMap.finrank_le_finrank_of_injective (f := φ) fun y y' hyy => ?_
  have hent : ent y = ent y' := by
    funext p
    rcases p with _ | i | i
    · rw [hnone, hnone]
    · exact congrFun hyy i
    · rw [hinr, hinr]
      exact congrArg Neg.neg (congrFun hyy i)
  apply Subtype.ext; apply Subtype.ext
  rw [heq y, heq y', hent]

theorem coord_diagEnd_pow {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Basis ι K V)
    (a : ι → K) (k : ℕ) (p : ι) (v : V) :
    b.coord p ((diagEnd b a ^ k) v) = a p ^ k * b.coord p v := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Module.End.mul_apply, coord_diagEnd, ih]; ring

/-- The witness `diag(0, 1, −1)` has a one-dimensional generalised `0`-eigenspace, so its
characteristic polynomial has nonzero `X¹` coefficient. -/
theorem coeff_one_charpoly_ne_zero [FiniteDimensional K V] :
    (LinearMap.charpoly (diagEnd b (oddDiag (fun _ : l => (1 : K))))).coeff 1 ≠ 0 := by
  set u := diagEnd b (oddDiag (fun _ : l => (1 : K)))
  have hle : (u.maxGenEigenspace 0) ≤ Submodule.span K {b none} := by
    intro v hv
    obtain ⟨k, hk⟩ := (Module.End.mem_maxGenEigenspace _ _ _).mp hv
    simp only [zero_smul, sub_zero] at hk
    have hc : ∀ p, p ≠ none → b.coord p v = 0 := by
      rintro (_ | p) hp
      · exact absurd rfl hp
      · have := congrArg (b.coord (some p)) hk
        rw [coord_diagEnd_pow, map_zero] at this
        have hne : oddDiag (fun _ : l => (1 : K)) (some p) ≠ 0 := by
          rcases p with i | i <;> simp [oddDiag, spDiag]
        exact (mul_eq_zero.mp this).resolve_left (pow_ne_zero _ hne)
    rw [Submodule.mem_span_singleton]
    refine ⟨b.coord none v, ?_⟩
    refine b.ext_elem fun p => ?_
    rcases p with _ | p
    · simp [Basis.coord_apply]
    · have := hc (some p) (Option.some_ne_none p)
      rw [Basis.coord_apply] at this
      simp [this]
  have hge : Submodule.span K {b none} ≤ u.maxGenEigenspace 0 := by
    rw [Submodule.span_le, Set.singleton_subset_iff]
    apply Module.End.eigenspace_le_maxGenEigenspace
    rw [Module.End.eigenspace_zero, LinearMap.mem_ker]
    simp [u, diagEnd_basis, oddDiag]
  have hfin : finrank K (u.maxGenEigenspace 0) = 1 := by
    rw [le_antisymm hle hge, finrank_span_singleton (b.ne_zero none)]
  rw [LinearMap.finrank_maxGenEigenspace_zero_eq] at hfin
  rw [← hfin]
  exact Polynomial.trailingCoeff_nonzero_iff_nonzero.mpr (LinearMap.charpoly_monic u).ne_zero

/-- **`rank 𝔰𝔬(B) = l` for type `B_l`** (characteristic zero). -/
theorem rank_eq_card [FiniteDimensional K V] [CharZero K] (hB : B.Nondegenerate)
    (hH : IsOddHyperbolic B b) (hsym : ∀ x y, B y x = B x y) :
    LieAlgebra.rank K (skewAdjointLieSubalgebra B) = Fintype.card l := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  refine le_antisymm (rank_le_card hH) ?_
  have hlow := finrank_le_two_mul_rank_add_one (hB := hB) (c := 1) (by ring)
    (fun x y => by rw [one_mul]; exact hsym x y) two_ne_zero
    ⟨_, oddDiag_mem_skew hH _, coeff_one_charpoly_ne_zero⟩
  rw [finrank_eq b] at hlow
  omega

end QOU.Atomicity.SkewAdjointRankTypeB
