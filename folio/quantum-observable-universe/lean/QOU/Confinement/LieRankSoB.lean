import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.Rank
import Mathlib.Algebra.MvPolynomial.Funext
import QOU.Confinement.LieRankSl
import QOU.Confinement.LieRankSp

/-!
# `rank 𝔰𝔬₂ₗ₊₁ = l` (type `B`)

Mathlib's `LieAlgebra.Orthogonal.typeB l K` is the Lie algebra of matrices on `Unit ⊕ (l ⊕ l)`
skew-adjoint for `JB = diag(2, JD)`. `LieRankSp` and `LieRankSoD` bound the rank from below
at an invertible regular element. That fails here, since every element of an odd-dimensional
orthogonal algebra is singular. The replacement:

* for any symmetric invertible `J` and `x` skew-adjoint for `J`, the map
  `y ↦ (y - τy, x(y + τy))`, with `τ y = J⁻¹ yᵀ J`, sends the commutant of `x` in `𝔤𝔩`
  into two copies of the commutant of `x` in `𝔰𝔬(J)`, with kernel inside
  `{y | x y = 0 ∧ y x = 0}` (`finrank_matCommutant_le`);
* if the block of `x` on the `l ⊕ l` coordinates is invertible, an element `y` with
  `x y = 0 = y x` is fixed by its corner entry `y ∗ ∗` (`eq_zero_of_annihilates`), so that
  kernel has dimension `≤ 1`;
* hence `2l + 1 ≤ 2 · dim 𝔷(x) + 1`, so `l ≤ dim 𝔷(x)` (`card_le_finrank_soBCommutant`);
* the block determinant is a nonzero polynomial (it is `≠ 0` at `diag(0, 1, -1)`), so a
  regular element can be chosen with that block invertible (`card_le_rank_soB`).

For the upper bound, `diag(0, d, -d)` with `dᵢ = σ(i) + 1` is regular, and its Engel
subalgebra is diagonal (`rank_soB_le`). Together: `rank 𝔰𝔬₂ₗ₊₁ = l` in characteristic zero.

-- Ref: [leitner2026] T4 (rank G = rank Lie G); Humphreys §1.2, §8 (type B).
Tier: proved.
-/

set_option synthInstance.maxHeartbeats 400000

namespace QOU.Atomicity.LieRankSoB

open Matrix Module LieAlgebra LieSubalgebra LieAlgebra.Orthogonal QOU.Atomicity.LieRankSl
open QOU.Atomicity.LieRankSp (exists_isRegular_eval_ne_zero ad_pow_diagonal_apply' spDiag)

universe u

/-! ## A symmetric invertible form: the anti-involution `τ` -/

section Form

variable {n K : Type u} [Fintype n] [DecidableEq n] [Field K]

/-- The adjoint anti-involution of a symmetric invertible form `J`. -/
noncomputable def tau (J y : Matrix n n K) : Matrix n n K := J⁻¹ * yᵀ * J

variable {J : Matrix n n K}

theorem tau_mul (hu : IsUnit J.det) (a b : Matrix n n K) :
    tau J (a * b) = tau J b * tau J a := by
  simp only [tau, Matrix.transpose_mul]
  calc J⁻¹ * (bᵀ * aᵀ) * J = J⁻¹ * bᵀ * (J * J⁻¹) * aᵀ * J := by
          rw [Matrix.mul_nonsing_inv J hu, Matrix.mul_one]; noncomm_ring
    _ = J⁻¹ * bᵀ * J * (J⁻¹ * aᵀ * J) := by noncomm_ring

theorem tau_add (a b : Matrix n n K) : tau J (a + b) = tau J a + tau J b := by
  simp only [tau, Matrix.transpose_add, Matrix.mul_add, Matrix.add_mul]

theorem tau_smul (c : K) (a : Matrix n n K) : tau J (c • a) = c • tau J a := by
  simp [tau, Matrix.transpose_smul]

theorem tau_sub (a b : Matrix n n K) : tau J (a - b) = tau J a - tau J b := by
  rw [sub_eq_add_neg, tau_add, sub_eq_add_neg, ← neg_one_smul K b, tau_smul, neg_one_smul]

theorem tau_tau (hJ : Jᵀ = J) (hu : IsUnit J.det) (a : Matrix n n K) : tau J (tau J a) = a := by
  simp only [tau, Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_nonsing_inv,
    hJ]
  calc J⁻¹ * (J * (a * J⁻¹)) * J = (J⁻¹ * J) * a * (J⁻¹ * J) := by noncomm_ring
    _ = a := by rw [Matrix.nonsing_inv_mul J hu]; simp

theorem mem_skew_iff_tau (hu : IsUnit J.det) (A : Matrix n n K) :
    A ∈ skewAdjointMatricesSubmodule J ↔ tau J A = -A := by
  rw [mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [tau]
  constructor
  · intro h
    calc J⁻¹ * Aᵀ * J = J⁻¹ * (Aᵀ * J) := Matrix.mul_assoc _ _ _
      _ = (J⁻¹ * J) * (-A) := by rw [h]; noncomm_ring
      _ = -A := by rw [Matrix.nonsing_inv_mul J hu, Matrix.one_mul]
  · intro h
    calc Aᵀ * J = (J * J⁻¹) * (Aᵀ * J) := by rw [Matrix.mul_nonsing_inv J hu, Matrix.one_mul]
      _ = J * (J⁻¹ * Aᵀ * J) := by noncomm_ring
      _ = J * -A := by rw [h]

/-- The centralizer of `x` inside the skew-adjoint matrices of `J`. -/
def skewCommutant (J x : Matrix n n K) : Submodule K (Matrix n n K) :=
  matCommutant x ⊓ skewAdjointMatricesSubmodule J

/-- The matrices annihilated by `x` on both sides. -/
def annihilator (x : Matrix n n K) : Submodule K (Matrix n n K) where
  carrier := {y | x * y = 0 ∧ y * x = 0}
  add_mem' := by
    rintro a b ⟨ha1, ha2⟩ ⟨hb1, hb2⟩
    exact ⟨by rw [Matrix.mul_add, ha1, hb1, add_zero], by rw [Matrix.add_mul, ha2, hb2, add_zero]⟩
  zero_mem' := ⟨Matrix.mul_zero _, Matrix.zero_mul _⟩
  smul_mem' := by
    rintro c a ⟨h1, h2⟩
    exact ⟨by rw [Matrix.mul_smul, h1, smul_zero], by rw [Matrix.smul_mul, h2, smul_zero]⟩

/-- **Commutant bound at a skew-adjoint element.** For `J` symmetric invertible, `2 ≠ 0`, and
`x` skew-adjoint for `J`, the full commutant of `x` has dimension at most twice that of the
skew-adjoint commutant plus the dimension of the two-sided annihilator of `x`. -/
theorem finrank_matCommutant_le (hJ : Jᵀ = J) (hu : IsUnit J.det) (h2 : (2 : K) ≠ 0)
    (x : Matrix n n K) (hx : x ∈ skewAdjointMatricesSubmodule J) :
    finrank K (matCommutant x) ≤
      finrank K (skewCommutant J x) + finrank K (skewCommutant J x) +
        finrank K (annihilator x) := by
  have hτx : tau J x = -x := (mem_skew_iff_tau hu x).mp hx
  have hτC : ∀ y, x * y = y * x → x * tau J y = tau J y * x := by
    intro y hy
    have := congrArg (tau J) hy
    rw [tau_mul hu, tau_mul hu, hτx, Matrix.mul_neg, Matrix.neg_mul, neg_inj] at this
    exact this.symm
  have hA : ∀ y : matCommutant x, ((y : Matrix n n K) - tau J y) ∈ skewCommutant J x := by
    intro y
    have hy : x * y.1 = y.1 * x := y.2
    refine ⟨show x * (_ - _) = (_ - _) * x by
      rw [Matrix.mul_sub, Matrix.sub_mul, hy, hτC _ hy], ?_⟩
    show _ ∈ skewAdjointMatricesSubmodule J
    rw [mem_skew_iff_tau hu, tau_sub, tau_tau hJ hu, neg_sub]
  have hB : ∀ y : matCommutant x, (x * ((y : Matrix n n K) + tau J y)) ∈ skewCommutant J x := by
    intro y
    have hy : x * y.1 = y.1 * x := y.2
    have hz : x * ((y : Matrix n n K) + tau J y) = ((y : Matrix n n K) + tau J y) * x := by
      rw [Matrix.mul_add, Matrix.add_mul, hy, hτC _ hy]
    refine ⟨show x * (x * _) = (x * _) * x by rw [hz, ← Matrix.mul_assoc, hz], ?_⟩
    show _ ∈ skewAdjointMatricesSubmodule J
    rw [mem_skew_iff_tau hu, tau_mul hu, tau_add, tau_tau hJ hu, hτx, add_comm (tau J _),
      Matrix.mul_neg, hz]
  let Ψ : matCommutant x →ₗ[K] skewCommutant J x × skewCommutant J x :=
    { toFun := fun y => (⟨_, hA y⟩, ⟨_, hB y⟩)
      map_add' := by
        intro a b; ext <;> simp [tau_add, Matrix.mul_add] <;> abel
      map_smul' := by
        intro c a; ext <;> simp [tau_smul, smul_sub, mul_add] }
  -- The kernel of `Ψ` lies in the annihilator of `x`.
  have hker : ∀ y ∈ LinearMap.ker Ψ, (y : Matrix n n K) ∈ annihilator x := by
    intro y hy
    rw [LinearMap.mem_ker] at hy
    have h1 : y.1 - tau J y.1 = 0 :=
      congrArg (fun p : skewCommutant J x × skewCommutant J x => (p.1.1 : Matrix n n K)) hy
    have h2' : x * (y.1 + tau J y.1) = 0 :=
      congrArg (fun p : skewCommutant J x × skewCommutant J x => (p.2.1 : Matrix n n K)) hy
    have hty : tau J y.1 = y.1 := (sub_eq_zero.mp h1).symm
    have h2y : (2 : K) • (x * y.1) = 0 := by
      rw [two_smul, ← Matrix.mul_add]; rwa [hty] at h2'
    have hxy : x * y.1 = 0 := (smul_eq_zero.mp h2y).resolve_left h2
    have hyc : x * y.1 = y.1 * x := y.2
    exact ⟨hxy, hyc ▸ hxy⟩
  let ι : LinearMap.ker Ψ →ₗ[K] annihilator x :=
    { toFun := fun y => ⟨y.1.1, hker y.1 y.2⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  have hι : Function.Injective ι := by
    intro a b h
    have := congrArg (fun z : annihilator x => (z : Matrix n n K)) h
    exact Subtype.ext (Subtype.ext this)
  have hrn := LinearMap.finrank_range_add_finrank_ker Ψ
  have hr := Submodule.finrank_le (LinearMap.range Ψ)
  have hk := LinearMap.finrank_le_finrank_of_injective hι
  rw [Module.finrank_prod] at hr
  omega

end Form

/-! ## Type `B`: the corner entry pins the annihilator -/

variable {l K : Type u} [Fintype l] [DecidableEq l] [Field K]

local notation "Mt" => Matrix (Unit ⊕ (l ⊕ l)) (Unit ⊕ (l ⊕ l)) K

/-- The `(l ⊕ l)`-block of a matrix on `Unit ⊕ (l ⊕ l)`. -/
def blk (x : Mt) : Matrix (l ⊕ l) (l ⊕ l) K := x.submatrix Sum.inr Sum.inr

theorem vecMul_eq_zero_of_isUnit {M : Matrix (l ⊕ l) (l ⊕ l) K} (hM : IsUnit M.det)
    {w : (l ⊕ l) → K} (h : w ᵥ* M = 0) : w = 0 := by
  calc w = w ᵥ* (M * M⁻¹) := by rw [Matrix.mul_nonsing_inv M hM, Matrix.vecMul_one]
    _ = 0 := by rw [← Matrix.vecMul_vecMul, h, Matrix.zero_vecMul]

theorem mulVec_eq_zero_of_isUnit {M : Matrix (l ⊕ l) (l ⊕ l) K} (hM : IsUnit M.det)
    {w : (l ⊕ l) → K} (h : M *ᵥ w = 0) : w = 0 := by
  calc w = (M⁻¹ * M) *ᵥ w := by rw [Matrix.nonsing_inv_mul M hM, Matrix.one_mulVec]
    _ = 0 := by rw [← Matrix.mulVec_mulVec, h, Matrix.mulVec_zero]

/-- If the `(l ⊕ l)`-block of `x` is invertible and `x y = 0 = y x`, then `y` is zero as soon as
its corner entry is. -/
theorem eq_zero_of_annihilates (x y : Mt) (hM : IsUnit (blk x).det) (h1 : x * y = 0)
    (h2 : y * x = 0) (h0 : y (Sum.inl ()) (Sum.inl ()) = 0) : y = 0 := by
  -- the column `y_{rest, ∗}`
  have hv : (fun s => y (Sum.inr s) (Sum.inl ())) = 0 := by
    apply mulVec_eq_zero_of_isUnit hM
    funext s
    have := congrFun (congrFun h1 (Sum.inr s)) (Sum.inl ())
    simpa [Matrix.mul_apply, Fintype.sum_sum_type, h0, blk, Matrix.mulVec, dotProduct] using this
  -- the row `y_{∗, rest}`
  have hw : (fun s => y (Sum.inl ()) (Sum.inr s)) = 0 := by
    apply vecMul_eq_zero_of_isUnit hM
    funext t
    have := congrFun (congrFun h2 (Sum.inl ())) (Sum.inr t)
    simpa [Matrix.mul_apply, Fintype.sum_sum_type, h0, blk, Matrix.vecMul, dotProduct] using this
  -- each remaining row
  have hr : ∀ s, (fun t => y (Sum.inr s) (Sum.inr t)) = 0 := by
    intro s
    apply vecMul_eq_zero_of_isUnit hM
    funext t
    have := congrFun (congrFun h2 (Sum.inr s)) (Sum.inr t)
    have hs : y (Sum.inr s) (Sum.inl ()) = 0 := congrFun hv s
    simpa [Matrix.mul_apply, Fintype.sum_sum_type, hs, blk, Matrix.vecMul, dotProduct] using this
  ext a b
  rcases a with ⟨⟩ | s <;> rcases b with ⟨⟩ | t
  · exact h0
  · exact congrFun hw t
  · exact congrFun hv s
  · exact congrFun (hr s) t

theorem finrank_annihilator_le_one (x : Mt) (hM : IsUnit (blk x).det) :
    finrank K (annihilator x) ≤ 1 := by
  let φ : annihilator x →ₗ[K] K :=
    { toFun := fun y => (y : Mt) (Sum.inl ()) (Sum.inl ())
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  have hφ : Function.Injective φ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro y hy
    exact Subtype.ext (eq_zero_of_annihilates x y hM y.2.1 y.2.2 hy)
  simpa using LinearMap.finrank_le_finrank_of_injective hφ

omit [Fintype l] in
theorem JB_transpose : (JB l K)ᵀ = JB l K := by
  rw [JB, Matrix.fromBlocks_transpose]; simp [JD, Matrix.fromBlocks_transpose]

theorem isUnit_det_JB (h2 : (2 : K) ≠ 0) : IsUnit (JB l K).det := by
  rw [JB, Matrix.det_fromBlocks_zero₂₁, JD, isUnit_iff_ne_zero]
  refine mul_ne_zero (by simp [h2]) ?_
  rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det]
  refine ⟨⟨Matrix.fromBlocks 0 1 1 0, Matrix.fromBlocks 0 1 1 0, ?_, ?_⟩, rfl⟩ <;>
    simp [Matrix.fromBlocks_multiply, Matrix.fromBlocks_one]

/-- **Orthogonal commutant bound, type `B`.** If `x ∈ 𝔰𝔬₂ₗ₊₁` has invertible `(l ⊕ l)`-block and
`2 ≠ 0`, its centralizer in `𝔰𝔬₂ₗ₊₁` has dimension `≥ l`. -/
theorem card_le_finrank_soBCommutant (h2 : (2 : K) ≠ 0) (x : Mt) (hx : x ∈ typeB l K)
    (hM : IsUnit (blk x).det) :
    Fintype.card l ≤ finrank K (skewCommutant (JB l K) x) := by
  have hC := card_le_finrank_matCommutant x
  have hle := finrank_matCommutant_le JB_transpose (isUnit_det_JB h2) h2 x hx
  have hN := finrank_annihilator_le_one x hM
  simp only [Fintype.card_sum, Fintype.card_unit] at hC
  omega

instance : Module.Finite K (typeB l K) :=
  Module.Finite.of_injective (typeB l K).toSubmodule.subtype Subtype.val_injective

theorem card_le_finrank_engel_of_isUnit (h2 : (2 : K) ≠ 0) (x : typeB l K)
    (hM : IsUnit (blk (x : Mt)).det) : Fintype.card l ≤ finrank K (engel K x) := by
  refine (card_le_finrank_soBCommutant h2 (x : Mt) x.2 hM).trans ?_
  let φ : skewCommutant (JB l K) (x : Mt) →ₗ[K] engel K x :=
    { toFun := fun y => ⟨⟨y, y.2.2⟩, by
        rw [mem_engel_iff]
        refine ⟨1, ?_⟩
        apply Subtype.ext
        have hc : x.1 * y.1 = y.1 * x.1 := y.2.1
        simp [LieRing.of_associative_ring_bracket, hc]⟩
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  exact LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b h => by
    have := congrArg (fun z : engel K x => (z.1.1 : Mt)) h
    exact Subtype.ext this)

/-- The diagonal `diag(0, d, -d)`. -/
def bDiag (d : l → K) : (Unit ⊕ (l ⊕ l)) → K := Sum.elim (fun _ => 0) (spDiag d)

theorem diagonal_bDiag_mem (d : l → K) : Matrix.diagonal (bDiag d) ∈ typeB l K := by
  show _ ∈ skewAdjointMatricesSubmodule (JB l K)
  rw [mem_skewAdjointMatricesSubmodule]
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair
  rw [Matrix.diagonal_transpose]
  ext a b
  rcases a with a | a | a <;> rcases b with b | b | b <;>
    simp [JB, JD, bDiag, spDiag, Matrix.one_apply] <;> split_ifs <;> simp_all

/-- The determinant of the `(l ⊕ l)`-block, as a polynomial in the coordinates of a basis. -/
noncomputable def blkDetPoly {ι : Type*} [Fintype ι] (b : Basis ι K (typeB l K)) :
    MvPolynomial ι K :=
  Matrix.det (Matrix.of fun a a' =>
    ∑ i, MvPolynomial.X i * MvPolynomial.C ((b i : Mt) (Sum.inr a) (Sum.inr a')))

theorem eval_blkDetPoly {ι : Type*} [Fintype ι] (b : Basis ι K (typeB l K)) (x : typeB l K) :
    MvPolynomial.eval (b.repr x) (blkDetPoly b) = (blk (x : Mt)).det := by
  rw [blkDetPoly, RingHom.map_det]
  congr 1
  ext a a'
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, map_sum, map_mul,
    MvPolynomial.eval_X, MvPolynomial.eval_C, blk, Matrix.submatrix_apply]
  have : (x : Mt) (Sum.inr a) (Sum.inr a') =
      ((∑ i, (b.repr x) i • b i : typeB l K) : Mt) (Sum.inr a) (Sum.inr a') := by
    rw [b.sum_repr x]
  rw [this, AddSubmonoidClass.coe_finset_sum, Matrix.sum_apply]
  simp

/-- **Lower bound `rank 𝔰𝔬₂ₗ₊₁ ≥ l`** over an infinite field with `2 ≠ 0`. -/
theorem card_le_rank_soB [Infinite K] (h2 : (2 : K) ≠ 0) :
    Fintype.card l ≤ LieAlgebra.rank K (typeB l K) := by
  let b := Module.Free.chooseBasis K (typeB l K)
  have hD : blkDetPoly b ≠ 0 := by
    intro h
    have := eval_blkDetPoly b ⟨_, diagonal_bDiag_mem (fun _ => (1 : K))⟩
    rw [h, map_zero] at this
    have hblk : blk (Matrix.diagonal (bDiag (fun _ : l => (1 : K)))) =
        Matrix.diagonal (spDiag (fun _ : l => (1 : K))) := by
      ext a a'; simp [blk, bDiag, Matrix.diagonal_apply]
    rw [hblk, Matrix.det_diagonal] at this
    refine (Finset.prod_ne_zero_iff.mpr fun a _ => ?_) this.symm
    rcases a with i | i <;> simp [spDiag]
  obtain ⟨x, hreg, hdet⟩ := exists_isRegular_eval_ne_zero b (blkDetPoly b) hD
  rw [eval_blkDetPoly] at hdet
  rw [← (LieAlgebra.isRegular_iff_finrank_engel_eq_rank K x).mp hreg]
  exact card_le_finrank_engel_of_isUnit h2 x (isUnit_iff_ne_zero.mpr hdet)

/-! ## Upper bound: a regular diagonal element `diag(0, d, -d)` -/

/-- Diagonal entries of an element of `𝔰𝔬₂ₗ₊₁` come in pairs `a, -a`. -/
theorem soB_diag_inr (y : Mt) (hy : y ∈ typeB l K) (i : l) :
    y (Sum.inr (Sum.inr i)) (Sum.inr (Sum.inr i)) = -y (Sum.inr (Sum.inl i)) (Sum.inr (Sum.inl i)) := by
  have hy' : y ∈ skewAdjointMatricesSubmodule (JB l K) := hy
  rw [mem_skewAdjointMatricesSubmodule] at hy'
  unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair at hy'
  have := congrFun (congrFun hy' (Sum.inr (Sum.inl i))) (Sum.inr (Sum.inr i))
  simp [Matrix.mul_apply, JB, JD, Fintype.sum_sum_type, Matrix.one_apply] at this
  linear_combination this

theorem finrank_engel_bDiag_le (h : typeB l K) (d : l → K)
    (hd : (h : Mt) = Matrix.diagonal (bDiag d)) (hinj : Function.Injective (bDiag d))
    (h2 : (2 : K) ≠ 0) :
    finrank K (engel K h) ≤ Fintype.card l := by
  have hdiag : ∀ y : engel K h, ∀ a b, a ≠ b → (y.1.1 : Mt) a b = 0 := by
    intro y a b hab
    obtain ⟨k, hk⟩ := (mem_engel_iff K h (y : typeB l K)).mp y.2
    have := congrArg (fun z : typeB l K => (z : Mt) a b) hk
    simp only [ad_pow_diagonal_apply' (typeB l K) h _ _ hd] at this
    have hne : (bDiag d a - bDiag d b) ^ k ≠ 0 := pow_ne_zero _ (sub_ne_zero.mpr (hinj.ne hab))
    simpa [hne] using this
  -- the corner entry of an element of `𝔰𝔬₂ₗ₊₁` vanishes
  have hcorner : ∀ y : Mt, y ∈ typeB l K → y (Sum.inl ()) (Sum.inl ()) = 0 := by
    intro y hy
    have hy' : y ∈ skewAdjointMatricesSubmodule (JB l K) := hy
    rw [mem_skewAdjointMatricesSubmodule] at hy'
    unfold Matrix.IsSkewAdjoint Matrix.IsAdjointPair at hy'
    have := congrFun (congrFun hy' (Sum.inl ())) (Sum.inl ())
    simp [Matrix.mul_apply, JB, JD, Fintype.sum_sum_type] at this
    have h4 : (2 + 2 : K) * y (Sum.inl ()) (Sum.inl ()) = 0 := by linear_combination this
    have h4' : (2 + 2 : K) ≠ 0 := by
      rw [← two_mul]; exact mul_ne_zero h2 h2
    exact (mul_eq_zero.mp h4).resolve_left h4'
  let φ : engel K h →ₗ[K] (l → K) :=
    { toFun := fun y i => (y.1.1 : Mt) (Sum.inr (Sum.inl i)) (Sum.inr (Sum.inl i))
      map_add' := by intro a b; rfl
      map_smul' := by intro c a; rfl }
  rw [← Module.finrank_fintype_fun_eq_card (R := K)]
  refine LinearMap.finrank_le_finrank_of_injective (f := φ) (fun a b hab => ?_)
  apply Subtype.ext; apply Subtype.ext
  ext p q
  by_cases hpq : p = q
  · subst hpq
    rcases p with ⟨⟩ | i | i
    · rw [hcorner _ (a : typeB l K).2, hcorner _ (b : typeB l K).2]
    · exact congrFun hab i
    · rw [soB_diag_inr _ (a : typeB l K).2, soB_diag_inr _ (b : typeB l K).2]
      exact congrArg Neg.neg (congrFun hab i)
  · rw [hdiag a p q hpq, hdiag b p q hpq]

theorem rank_soB_le [CharZero K] : LieAlgebra.rank K (typeB l K) ≤ Fintype.card l := by
  let σ := Fintype.equivFin l
  let d : l → K := fun i => ((σ i : ℕ) : K) + 1
  have hpos : ∀ i, ((σ i : ℕ) : K) + 1 = (((σ i : ℕ) + 1 : ℕ) : K) := by intro i; push_cast; ring
  have hne0 : ∀ i, d i ≠ 0 := by
    intro i; simp only [d]; rw [hpos]; exact_mod_cast Nat.succ_ne_zero (σ i : ℕ)
  have hinjS : Function.Injective (spDiag d) := by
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
  have hS0 : ∀ s, spDiag d s ≠ 0 := by
    intro s; rcases s with i | i <;> simp [spDiag, hne0 i]
  have hinj : Function.Injective (bDiag d) := by
    intro a b hab
    rcases a with ⟨⟩ | s <;> rcases b with ⟨⟩ | t <;> simp only [bDiag, Sum.elim_inl, Sum.elim_inr] at hab
    · rfl
    · exact absurd hab.symm (hS0 t)
    · exact absurd hab (hS0 s)
    · exact congrArg _ (hinjS hab)
  let h : typeB l K := ⟨Matrix.diagonal (bDiag d), diagonal_bDiag_mem d⟩
  exact (LieAlgebra.rank_le_finrank_engel K h).trans
    (finrank_engel_bDiag_le h d rfl hinj two_ne_zero)

/-- **`rank 𝔰𝔬₂ₗ₊₁ = l`** over any field of characteristic zero. -/
theorem rank_soB [CharZero K] : LieAlgebra.rank K (typeB l K) = Fintype.card l := by
  haveI : Infinite K := Infinite.of_injective (Nat.cast : ℕ → K) Nat.cast_injective
  exact le_antisymm rank_soB_le (card_le_rank_soB two_ne_zero)

end QOU.Atomicity.LieRankSoB
