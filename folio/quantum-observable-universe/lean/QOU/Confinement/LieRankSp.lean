import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.Rank
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.LinearAlgebra.SymplecticGroup
import QOU.Confinement.LieRankSl

/-!
# `rank 𝔰𝔭₂ₗ = l`

* `card_le_finrank_spCommutant`: with the adjoint anti-involution `τ y = −J yᵀ J`
  (`𝔰𝔭 = {τ y = −y}`), an invertible `x ∈ 𝔰𝔭₂ₗ` and `2 ≠ 0`, the map
  `y ↦ (y − τy, x(y + τy))` embeds the full commutant of `x` (dimension `≥ 2l`) into two copies
  of its `𝔰𝔭`-commutant. So the `𝔰𝔭`-centralizer of `x` has dimension `≥ l`.
* `exists_isRegular_eval_ne_zero`: over an infinite field a regular element can avoid any
  hypersurface (here `det = 0`, nonzero because `J ∈ 𝔰𝔭` is invertible).
* `card_le_rank_sp`: hence `rank 𝔰𝔭₂ₗ ≥ l` (infinite field, `2 ≠ 0`).
* `rank_sp_le`: in characteristic zero `diag(d, −d)` with `dᵢ = σ(i) + 1` has Engel subalgebra
  inside the diagonal of `𝔰𝔭`, of dimension `l`.
* `rank_sp` : `LieAlgebra.rank K (sp l K) = card l`.

Field-bound as `LieRankSl`.

-- Ref: [leitner2026] T4 (rank G = rank Lie G); Humphreys §15; Fulton–Harris, *Representation
--      Theory*, Lecture 16 (the Cartan subalgebra of `𝔰𝔭₂ₗ`).
Tier: proved.
-/

set_option synthInstance.maxHeartbeats 400000

namespace QOU.Atomicity.LieRankSp

open Matrix Module LieAlgebra LieSubalgebra LieAlgebra.Symplectic QOU.Atomicity.LieRankSl

universe u

variable {l K : Type u} [Fintype l] [DecidableEq l] [Field K]

local notation "Jm" => Matrix.J l K

theorem mem_sp_iff (A : Matrix (l ⊕ l) (l ⊕ l) K) : A ∈ sp l K ↔ Aᵀ * Jm = -(Jm * A) := by
  rw [sp, mem_skewAdjointMatricesLieSubalgebra, mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [Matrix.mul_neg]

/-- The adjoint anti-involution `τ y = -(J yᵀ J)`; `𝔰𝔭 = {τ y = -y}`. -/
def tau (y : Matrix (l ⊕ l) (l ⊕ l) K) : Matrix (l ⊕ l) (l ⊕ l) K := -(Jm * yᵀ * Jm)

theorem tau_mul (a b : Matrix (l ⊕ l) (l ⊕ l) K) : tau (a * b) = tau b * tau a := by
  simp only [tau, Matrix.transpose_mul, neg_mul_neg]
  have hJ := Matrix.J_squared l K
  calc -(Jm * (bᵀ * aᵀ) * Jm) = -(Jm * bᵀ * (-(Jm * Jm)) * aᵀ * Jm) := by
          rw [hJ, neg_neg, Matrix.mul_one]; noncomm_ring
    _ = Jm * bᵀ * Jm * (Jm * aᵀ * Jm) := by noncomm_ring

theorem tau_add (a b : Matrix (l ⊕ l) (l ⊕ l) K) : tau (a + b) = tau a + tau b := by
  simp only [tau, Matrix.transpose_add, Matrix.mul_add, Matrix.add_mul, neg_add]

theorem tau_tau (a : Matrix (l ⊕ l) (l ⊕ l) K) : tau (tau a) = a := by
  have hJ := Matrix.J_squared l K
  have hT := Matrix.J_transpose l K
  simp only [tau, Matrix.transpose_neg, Matrix.transpose_mul, hT, Matrix.transpose_transpose]
  calc -(Jm * -(-Jm * (a * -Jm)) * Jm) = (Jm * Jm) * a * (Jm * Jm) := by noncomm_ring
    _ = a := by rw [hJ]; simp

theorem mem_sp_iff_tau (A : Matrix (l ⊕ l) (l ⊕ l) K) : A ∈ sp l K ↔ tau A = -A := by
  rw [mem_sp_iff, tau, neg_inj]
  have hJ := Matrix.J_squared l K
  constructor
  · intro h
    calc Jm * Aᵀ * Jm = Jm * (Aᵀ * Jm) := Matrix.mul_assoc _ _ _
      _ = -((Jm * Jm) * A) := by rw [h]; noncomm_ring
      _ = A := by rw [hJ]; simp
  · intro h
    calc Aᵀ * Jm = -((Jm * Jm) * (Aᵀ * Jm)) := by rw [hJ]; simp
      _ = -(Jm * (Jm * Aᵀ * Jm)) := by noncomm_ring
      _ = -(Jm * A) := by rw [h]


theorem tau_smul (c : K) (a : Matrix (l ⊕ l) (l ⊕ l) K) : tau (c • a) = c • tau a := by
  simp [tau, Matrix.transpose_smul, Matrix.mul_smul, Matrix.smul_mul]

theorem tau_sub (a b : Matrix (l ⊕ l) (l ⊕ l) K) : tau (a - b) = tau a - tau b := by
  rw [sub_eq_add_neg, tau_add, sub_eq_add_neg, ← neg_one_smul K b, tau_smul, neg_one_smul]

/-! ## Lower bound at an invertible element -/

/-- The centralizer of `x` inside `𝔰𝔭`. -/
def spCommutant (x : Matrix (l ⊕ l) (l ⊕ l) K) : Submodule K (Matrix (l ⊕ l) (l ⊕ l) K) :=
  matCommutant x ⊓ (sp l K).toSubmodule

theorem mem_matCommutant {x y : Matrix (l ⊕ l) (l ⊕ l) K} : y ∈ matCommutant x ↔ x * y = y * x :=
  Iff.rfl

/-- **Symplectic commutant bound at an invertible element.** If `x ∈ 𝔰𝔭₂ₗ` is invertible and
`2 ≠ 0`, the centralizer of `x` in `𝔰𝔭₂ₗ` has dimension `≥ l`. Proof: `y ↦ (y - τy, x(y + τy))`
embeds the full commutant (dimension `≥ 2l`) into two copies of the `𝔰𝔭`-commutant. -/
theorem card_le_finrank_spCommutant (x : Matrix (l ⊕ l) (l ⊕ l) K) (hx : x ∈ sp l K)
    (hu : IsUnit x) (h2 : (2 : K) ≠ 0) :
    Fintype.card l ≤ finrank K (spCommutant x) := by
  have hτx : tau x = -x := (mem_sp_iff_tau x).mp hx
  have hτC : ∀ y, x * y = y * x → x * tau y = tau y * x := by
    intro y hy
    have := congrArg tau hy
    rw [tau_mul, tau_mul, hτx, Matrix.mul_neg, Matrix.neg_mul, neg_inj] at this
    exact this.symm
  have hA : ∀ y : matCommutant x, ((y : Matrix _ _ K) - tau y) ∈ spCommutant x := by
    intro y
    have hy : x * y.1 = y.1 * x := y.2
    refine ⟨show x * (_ - _) = (_ - _) * x by
      rw [Matrix.mul_sub, Matrix.sub_mul, hy, hτC _ hy], ?_⟩
    show _ ∈ sp l K
    rw [mem_sp_iff_tau, tau_sub, tau_tau, neg_sub]
  have hB : ∀ y : matCommutant x, (x * ((y : Matrix _ _ K) + tau y)) ∈ spCommutant x := by
    intro y
    have hy : x * y.1 = y.1 * x := y.2
    have hz : x * ((y : Matrix _ _ K) + tau y) = ((y : Matrix _ _ K) + tau y) * x := by
      rw [Matrix.mul_add, Matrix.add_mul, hy, hτC _ hy]
    refine ⟨show x * (x * _) = (x * _) * x by rw [hz, ← Matrix.mul_assoc, hz], ?_⟩
    show _ ∈ sp l K
    rw [mem_sp_iff_tau, tau_mul, tau_add, tau_tau, hτx, add_comm (tau _), Matrix.mul_neg, hz]
  let Ψ : matCommutant x →ₗ[K] spCommutant x × spCommutant x :=
    { toFun := fun y => (⟨_, hA y⟩, ⟨_, hB y⟩)
      map_add' := by
        intro a b; ext <;> simp [tau_add, Matrix.mul_add] <;> abel
      map_smul' := by
        intro c a; ext <;> simp [tau_smul, smul_sub, Matrix.mul_smul, mul_add] }
  have hinj : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro y hy
    have h1 : y.1 - tau y.1 = 0 := congrArg (fun p : spCommutant x × spCommutant x => (p.1.1 : Matrix (l ⊕ l) (l ⊕ l) K)) hy
    have h2' : x * (y.1 + tau y.1) = 0 := congrArg (fun p : spCommutant x × spCommutant x => (p.2.1 : Matrix (l ⊕ l) (l ⊕ l) K)) hy
    have h3 : y.1 + tau y.1 = 0 := hu.mul_left_cancel (h2'.trans (Matrix.mul_zero x).symm)
    have h4 : (2 : K) • y.1 = 0 := by
      rw [two_smul]
      calc y.1 + y.1 = (y.1 - tau y.1) + (y.1 + tau y.1) := by abel
        _ = 0 := by rw [h1, h3, add_zero]
    exact Subtype.ext ((smul_eq_zero.mp h4).resolve_left h2)
  have hC := card_le_finrank_matCommutant x
  have hle := LinearMap.finrank_le_finrank_of_injective hinj
  rw [Module.finrank_prod, Fintype.card_sum] at *
  omega

instance : Module.Finite K (sp l K) :=
  Module.Finite.of_injective (sp l K).toSubmodule.subtype Subtype.val_injective

theorem card_le_finrank_engel_of_isUnit (x : sp l K) (hu : IsUnit (x : Matrix (l ⊕ l) (l ⊕ l) K))
    (h2 : (2 : K) ≠ 0) : Fintype.card l ≤ finrank K (engel K x) := by
  refine (card_le_finrank_spCommutant (x : Matrix _ _ K) x.2 hu h2).trans ?_
  let φ : spCommutant (x : Matrix (l ⊕ l) (l ⊕ l) K) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, y.2.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        apply Subtype.ext
        have hc : x.1 * y.1 = y.1 * x.1 := y.2.1
        simp [LieRing.of_associative_ring_bracket, hc]⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => (z.1.1 : Matrix (l ⊕ l) (l ⊕ l) K)) h
    exact Subtype.ext this)


/-! ## Genericity: a regular element avoiding a hypersurface -/

/-- Over an infinite field, regular elements are Zariski dense: for any nonzero polynomial
`D` in the coordinates, some regular element has `D ≠ 0`. -/
theorem exists_isRegular_eval_ne_zero {L : Type*} [LieRing L] [LieAlgebra K L]
    [Module.Finite K L] [Infinite K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : Basis ι K L) (D : MvPolynomial ι K) (hD : D ≠ 0) :
    ∃ x : L, LieAlgebra.IsRegular K x ∧ MvPolynomial.eval (b.repr x) D ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  have hP := LieAlgebra.polyCharpoly_coeff_rank_ne_zero K L b
  apply mul_ne_zero hP hD
  apply MvPolynomial.funext
  intro c
  let x : L := b.equivFun.symm c
  have hx : (b.repr x : ι → K) = c := by
    funext i
    rw [← Basis.equivFun_apply, LinearEquiv.apply_symm_apply]
  rw [map_mul, map_zero]
  by_cases hc : MvPolynomial.eval c
      ((LinearMap.polyCharpoly (LieAlgebra.ad K L).toLinearMap b).coeff (LieAlgebra.rank K L)) = 0
  · rw [hc, zero_mul]
  · have hreg : LieAlgebra.IsRegular K x := by
      rw [LieAlgebra.isRegular_iff_coeff_polyCharpoly_rank_ne_zero K b x, hx]
      exact hc
    have := hcon x hreg
    rw [hx] at this
    rw [this, mul_zero]


theorem J_mem_sp : Jm ∈ sp l K := by
  rw [mem_sp_iff, Matrix.J_transpose, Matrix.neg_mul]

/-- The determinant as a polynomial in the coordinates of a basis of `𝔰𝔭`. -/
noncomputable def detPoly {ι : Type*} [Fintype ι] (b : Basis ι K (sp l K)) : MvPolynomial ι K :=
  Matrix.det (Matrix.of fun a a' => ∑ i, MvPolynomial.X i * MvPolynomial.C ((b i : Matrix (l ⊕ l) (l ⊕ l) K) a a'))

theorem eval_detPoly {ι : Type*} [Fintype ι] (b : Basis ι K (sp l K)) (x : sp l K) :
    MvPolynomial.eval (b.repr x) (detPoly b) = (x : Matrix (l ⊕ l) (l ⊕ l) K).det := by
  rw [detPoly, RingHom.map_det]
  congr 1
  ext a a'
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, map_sum, map_mul,
    MvPolynomial.eval_X, MvPolynomial.eval_C]
  have : (x : Matrix (l ⊕ l) (l ⊕ l) K) a a' =
      ((∑ i, (b.repr x) i • b i : sp l K) : Matrix (l ⊕ l) (l ⊕ l) K) a a' := by
    rw [b.sum_repr x]
  rw [this, AddSubmonoidClass.coe_finset_sum, Matrix.sum_apply]
  simp

/-- **Lower bound `rank 𝔰𝔭₂ₗ ≥ l`** over an infinite field with `2 ≠ 0`: a regular element can
be taken invertible, and an invertible element of `𝔰𝔭` has centralizer of dimension `≥ l`. -/
theorem card_le_rank_sp [Infinite K] (h2 : (2 : K) ≠ 0) :
    Fintype.card l ≤ LieAlgebra.rank K (sp l K) := by
  let b := Module.Free.chooseBasis K (sp l K)
  have hD : detPoly b ≠ 0 := by
    intro h
    have := eval_detPoly b ⟨Jm, J_mem_sp⟩
    rw [h, map_zero] at this
    exact (Matrix.isUnit_det_J l K).ne_zero this.symm
  obtain ⟨x, hreg, hdet⟩ := exists_isRegular_eval_ne_zero b (detPoly b) hD
  rw [eval_detPoly] at hdet
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact card_le_finrank_engel_of_isUnit x
    ((Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet)) h2


/-! ## Upper bound: a regular diagonal element `diag(d, -d)` -/

/-- Powers of `ad (diagonal D)` on any Lie subalgebra of matrices act entrywise by `(Dₐ - D_b)^k`. -/
theorem ad_pow_diagonal_apply' {m : Type u} [Fintype m] [DecidableEq m]
    (L : LieSubalgebra K (Matrix m m K)) (h y : L) (D : m → K)
    (hd : (h : Matrix m m K) = Matrix.diagonal D) (k : ℕ) (i j : m) :
    (((LieAlgebra.ad K L h) ^ k) y : Matrix m m K) i j = (D i - D j) ^ k * (y : Matrix m m K) i j := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply, LieAlgebra.ad_apply, LieSubalgebra.coe_bracket,
      LieRing.of_associative_ring_bracket, Matrix.sub_apply, hd, Matrix.diagonal_mul,
      Matrix.mul_diagonal, ih]
    ring

/-- Diagonal entries of an element of `𝔰𝔭₂ₗ` come in pairs `a, -a`. -/
theorem sp_diag_inr (y : Matrix (l ⊕ l) (l ⊕ l) K) (hy : y ∈ sp l K) (i : l) :
    y (Sum.inr i) (Sum.inr i) = -y (Sum.inl i) (Sum.inl i) := by
  rw [mem_sp_iff] at hy
  have := congrFun (congrFun hy (Sum.inl i)) (Sum.inr i)
  simp [Matrix.mul_apply, Matrix.J, Fintype.sum_sum_type, Matrix.one_apply] at this
  linear_combination -this

/-- The symplectic diagonal `diag(d, -d)`. -/
def spDiag (d : l → K) : (l ⊕ l) → K := Sum.elim d (fun i => -d i)

theorem diagonal_spDiag_mem (d : l → K) : Matrix.diagonal (spDiag d) ∈ sp l K := by
  rw [mem_sp_iff, Matrix.diagonal_transpose]
  ext a b
  rcases a with a | a <;> rcases b with b | b <;>
    simp [Matrix.J, spDiag, Matrix.one_apply] <;> split_ifs <;> simp_all

theorem finrank_engel_spDiag_le (h : sp l K) (d : l → K)
    (hd : (h : Matrix (l ⊕ l) (l ⊕ l) K) = Matrix.diagonal (spDiag d))
    (hinj : Function.Injective (spDiag d)) :
    finrank K (engel K h) ≤ Fintype.card l := by
  have hdiag : ∀ y : engel K h, ∀ a b, a ≠ b → (y.1.1 : Matrix (l ⊕ l) (l ⊕ l) K) a b = 0 := by
    intro y a b hab
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : sp l K)).mp y.2
    have := congrArg (fun z : sp l K => (z : Matrix (l ⊕ l) (l ⊕ l) K) a b) hk
    simp only [ad_pow_diagonal_apply' (sp l K) h _ _ hd] at this
    have hne : (spDiag d a - spDiag d b) ^ k ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hab))
    simpa [hne] using this
  let φ : engel K h →ₗ[K] (l → K) :=
    { toFun := fun y i => (y.1.1 : Matrix (l ⊕ l) (l ⊕ l) K) (Sum.inl i) (Sum.inl i)
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  rw [← Module.finrank_fintype_fun_eq_card (R := K)]
  refine LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b hab => ?_)
  apply Subtype.ext; apply Subtype.ext
  ext p q
  by_cases hpq : p = q
  · subst hpq
    rcases p with i | i
    · exact congrFun hab i
    · rw [sp_diag_inr _ (a : sp l K).2, sp_diag_inr _ (b : sp l K).2]
      exact congrArg Neg.neg (congrFun hab i)
  · rw [hdiag a p q hpq, hdiag b p q hpq]

theorem rank_sp_le [CharZero K] : LieAlgebra.rank K (sp l K) ≤ Fintype.card l := by
  let σ := Fintype.equivFin l
  let d : l → K := fun i => ((σ i : ℕ) : K) + 1
  have hpos : ∀ i, ((σ i : ℕ) : K) + 1 = (((σ i : ℕ) + 1 : ℕ) : K) := by intro i; push_cast; ring
  have hinj : Function.Injective (spDiag d) := by
    intro a b hab
    rcases a with i | i <;> rcases b with j | j <;> simp only [spDiag, Sum.elim_inl, Sum.elim_inr, d] at hab
    · rw [hpos, hpos] at hab; exact congrArg _ (σ.injective (Fin.ext (by
        have h' : (σ i : ℕ) + 1 = (σ j : ℕ) + 1 := by exact_mod_cast hab
        omega)))
    · rw [hpos, hpos, eq_neg_iff_add_eq_zero, ← Nat.cast_add] at hab
      exact absurd (by exact_mod_cast hab : (σ i : ℕ) + 1 + ((σ j : ℕ) + 1) = 0) (by omega)
    · rw [hpos, hpos, neg_eq_iff_eq_neg, eq_neg_iff_add_eq_zero, ← Nat.cast_add] at hab
      exact absurd (by exact_mod_cast hab : (σ i : ℕ) + 1 + ((σ j : ℕ) + 1) = 0) (by omega)
    · rw [neg_inj, hpos, hpos] at hab; exact congrArg _ (σ.injective (Fin.ext (by
        have h' : (σ i : ℕ) + 1 = (σ j : ℕ) + 1 := by exact_mod_cast hab
        omega)))
  let h : sp l K := ⟨Matrix.diagonal (spDiag d), diagonal_spDiag_mem d⟩
  exact (LieAlgebra.rank_le_finrank_engel K h).trans (finrank_engel_spDiag_le h d rfl hinj)

/-- **`rank 𝔰𝔭₂ₗ = l`** over any field of characteristic zero. -/
theorem rank_sp [CharZero K] : LieAlgebra.rank K (sp l K) = Fintype.card l := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  exact le_antisymm rank_sp_le (card_le_rank_sp two_ne_zero)

end QOU.Atomicity.LieRankSp
