import Mathlib.LinearAlgebra.SymplecticGroup
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic.NoncommRing

/-!
# The Siegel upper half-space and the action of `Sp(2g)`

Bean `qou-2eum`, step 1 (the Siegel upper half-space `𝔥_g` and the `Sp(2g)` action). Mathlib has
the symplectic group (`Matrix.symplecticGroup`) and the upper half-plane, but not `𝔥_g` for
`g > 1`. This file builds it ring-first, over any field `K` with an involution and a partial
order, relative to a square root `ι` of `−1` (over `ℂ` with its star order, `ι = I`):

* `siegelSet ι = {Ω | Ωᵀ = Ω, ι(Ωᴴ − Ω) positive definite}`; over `ℂ`, `ι(Ω̄ − Ω) = 2 Im Ω`.
* `act M Ω = (AΩ + B)(CΩ + D)⁻¹` for `M = [[A, B], [C, D]]`.

**Results.**
* `blocks_of_mem`: the block relations `AᵀC = CᵀA`, `BᵀD = DᵀB`, `AᵀD − CᵀB = 1`,
  `DᵀA − BᵀC = 1` of a symplectic matrix, over any commutative ring.
* `transpose_identity`, `conjTranspose_identity` (the Siegel identity, over any commutative
  ring): with `P = AΩ + B`, `N = CΩ + D`, `PᵀN − NᵀP = Ωᵀ − Ω`, and for real blocks
  `PᴴN − NᴴP = Ωᴴ − Ω`, for every `Ω`.
* `denom_injective`: `CΩ + D` is injective when `ι(Ωᴴ − Ω)` is positive definite.
* `act_mem`: a real symplectic matrix maps `siegelSet ι` to itself, with invertible denominator.
* `act_one`, `act_mul`: the identity acts trivially and `(M₁M₂)·Ω = M₁·(M₂·Ω)`.

Everything is algebraic: no limit, norm or real power; positivity enters only through
`Matrix.PosDef` and its congruence invariance. No `sorry`, no axiom, no `native_decide`.

-- Ref: C. L. Siegel, *Symplectic geometry*, Amer. J. Math. 65 (1943), §2.
-/

set_option autoImplicit false

open Matrix

namespace SiegelUpperHalfSpace

variable {l R : Type*} [Fintype l] [DecidableEq l] [CommRing R]

/-- The block relations of a symplectic matrix `M = [[A, B], [C, D]]`: `Mᵀ J M = J` reads
`AᵀC = CᵀA`, `BᵀD = DᵀB`, `AᵀD − CᵀB = 1`, `DᵀA − BᵀC = 1`. -/
theorem blocks_of_mem {M : Matrix (l ⊕ l) (l ⊕ l) R} (hM : M ∈ symplecticGroup l R) :
    M.toBlocks₁₁ᵀ * M.toBlocks₂₁ = M.toBlocks₂₁ᵀ * M.toBlocks₁₁ ∧
      M.toBlocks₁₂ᵀ * M.toBlocks₂₂ = M.toBlocks₂₂ᵀ * M.toBlocks₁₂ ∧
      M.toBlocks₁₁ᵀ * M.toBlocks₂₂ - M.toBlocks₂₁ᵀ * M.toBlocks₁₂ = 1 ∧
      M.toBlocks₂₂ᵀ * M.toBlocks₁₁ - M.toBlocks₁₂ᵀ * M.toBlocks₂₁ = 1 := by
  have h := SymplecticGroup.transpose_mem hM
  simp only [symplecticGroup, Submonoid.mem_mk, Subsemigroup.mem_mk, Set.mem_setOf_eq,
    transpose_transpose] at h
  rw [← fromBlocks_toBlocks M, fromBlocks_transpose, J, fromBlocks_multiply,
    fromBlocks_multiply] at h
  simp only [Matrix.mul_zero, Matrix.mul_neg, Matrix.mul_one, zero_add, add_zero,
    Matrix.neg_mul, fromBlocks_inj] at h
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← sub_eq_add_neg] at h1; exact (eq_of_sub_eq_zero h1).symm
  · rw [← sub_eq_add_neg] at h4; exact (eq_of_sub_eq_zero h4).symm
  · rw [← neg_neg (1 : Matrix l l R), ← h2]; abel
  · rw [← h3]; abel

/-- **The Siegel identity in any ring.** Write `x'` for a transpose-like partner of `x`. If
`a'c = c'a`, `b'd = d'b`, `a'd − c'b = 1` and `d'a − b'c = 1`, then for every `ω`
`(ω'a' + b')(cω + d) − (ω'c' + d')(aω + b) = ω' − ω`. Only ring axioms are used; for a symplectic
matrix the partners are the transposes (or, for real blocks, the conjugate transposes). -/
theorem siegel_identity {A : Type*} [Ring A] {a b c d a' b' c' d' : A} (h₁ : a' * c = c' * a)
    (h₂ : b' * d = d' * b) (h₃ : a' * d - c' * b = 1) (h₄ : d' * a - b' * c = 1) (ω ω' : A) :
    (ω' * a' + b') * (c * ω + d) - (ω' * c' + d') * (a * ω + b) = ω' - ω := by
  have key : (ω' * a' + b') * (c * ω + d) - (ω' * c' + d') * (a * ω + b) =
      ω' * (a' * c - c' * a) * ω + ω' * (a' * d - c' * b) - (d' * a - b' * c) * ω +
        (b' * d - d' * b) := by noncomm_ring
  rw [key, sub_eq_zero.2 h₁, h₃, h₄, sub_eq_zero.2 h₂]
  simp

/-- The Siegel identity for transposes: `PᵀN − NᵀP = Ωᵀ − Ω`. -/
theorem transpose_identity {A B C D : Matrix l l R} (h₁ : Aᵀ * C = Cᵀ * A)
    (h₂ : Bᵀ * D = Dᵀ * B) (h₃ : Aᵀ * D - Cᵀ * B = 1) (h₄ : Dᵀ * A - Bᵀ * C = 1)
    (Ω : Matrix l l R) :
    (A * Ω + B)ᵀ * (C * Ω + D) - (C * Ω + D)ᵀ * (A * Ω + B) = Ωᵀ - Ω := by
  simp only [transpose_add, transpose_mul]
  exact siegel_identity h₁ h₂ h₃ h₄ Ω Ωᵀ

section Star

variable [StarRing R]

/-- The Siegel identity for conjugate transposes of real blocks (`Xᴴ = Xᵀ`):
`PᴴN − NᴴP = Ωᴴ − Ω`. -/
theorem conjTranspose_identity {A B C D : Matrix l l R} (h₁ : Aᵀ * C = Cᵀ * A)
    (h₂ : Bᵀ * D = Dᵀ * B) (h₃ : Aᵀ * D - Cᵀ * B = 1) (h₄ : Dᵀ * A - Bᵀ * C = 1)
    (hA : Aᴴ = Aᵀ) (hB : Bᴴ = Bᵀ) (hC : Cᴴ = Cᵀ) (hD : Dᴴ = Dᵀ) (Ω : Matrix l l R) :
    (A * Ω + B)ᴴ * (C * Ω + D) - (C * Ω + D)ᴴ * (A * Ω + B) = Ωᴴ - Ω := by
  simp only [conjTranspose_add, conjTranspose_mul, hA, hB, hC, hD]
  exact siegel_identity h₁ h₂ h₃ h₄ Ω Ωᴴ

end Star

section Field

variable {K : Type*} [Field K] [StarRing K] [PartialOrder K]

/-- The Siegel upper half-space over `K`, relative to a square root `ι` of `−1` with
`star ι = −ι`: symmetric `Ω` with `ι(Ωᴴ − Ω)` positive definite. Over `ℂ` with `ι = I` this is
`ι(Ωᴴ − Ω) = 2 Im Ω`, the usual `𝔥_g`. -/
def siegelSet (ι : K) : Set (Matrix l l K) := {Ω | Ωᵀ = Ω ∧ (ι • (Ωᴴ - Ω)).PosDef}

/-- **The denominator `CΩ + D` is injective** when the Hermitian form `ι(Ωᴴ − Ω)` is positive
definite: if `(CΩ + D)v = 0`, the Siegel identity gives `vᴴ(Ωᴴ − Ω)v = 0`. -/
theorem denom_injective {A B C D : Matrix l l K} (h₁ : Aᵀ * C = Cᵀ * A)
    (h₂ : Bᵀ * D = Dᵀ * B) (h₃ : Aᵀ * D - Cᵀ * B = 1) (h₄ : Dᵀ * A - Bᵀ * C = 1)
    (hA : Aᴴ = Aᵀ) (hB : Bᴴ = Bᵀ) (hC : Cᴴ = Cᵀ) (hD : Dᴴ = Dᵀ) {ι : K} {Ω : Matrix l l K}
    (hΩ : (ι • (Ωᴴ - Ω)).PosDef) : Function.Injective (C * Ω + D).mulVec := by
  intro x y hxy
  by_contra hne
  have hv : x - y ≠ 0 := sub_ne_zero.2 hne
  have hN : (C * Ω + D) *ᵥ (x - y) = 0 := by rw [mulVec_sub, hxy, sub_self]
  have hpos := hΩ.2 (x - y) hv
  rw [← conjTranspose_identity h₁ h₂ h₃ h₄ hA hB hC hD Ω, smul_mulVec, sub_mulVec,
    ← mulVec_mulVec, ← mulVec_mulVec, hN, mulVec_zero, zero_sub, dotProduct_smul,
    dotProduct_neg, dotProduct_mulVec, ← star_mulVec, hN, star_zero, zero_dotProduct, neg_zero,
    smul_zero] at hpos
  exact lt_irrefl _ hpos

omit [StarRing K] [PartialOrder K] in
/-- `(PN⁻¹)ᵀ − PN⁻¹ = N⁻ᵀ (PᵀN − NᵀP) N⁻¹`. -/
theorem transpose_sub_eq {P N : Matrix l l K} (hN : IsUnit N.det) :
    (P * N⁻¹)ᵀ - P * N⁻¹ = N⁻¹ᵀ * (Pᵀ * N - Nᵀ * P) * N⁻¹ := by
  have h1 : N * N⁻¹ = 1 := mul_nonsing_inv N hN
  have h2 : N⁻¹ᵀ * Nᵀ = 1 := by rw [← transpose_mul, h1, transpose_one]
  have key : N⁻¹ᵀ * (Pᵀ * N - Nᵀ * P) * N⁻¹ =
      N⁻¹ᵀ * Pᵀ * (N * N⁻¹) - (N⁻¹ᵀ * Nᵀ) * P * N⁻¹ := by noncomm_ring
  rw [key, h1, h2, transpose_mul]; simp

omit [PartialOrder K] in
/-- `(PN⁻¹)ᴴ − PN⁻¹ = N⁻ᴴ (PᴴN − NᴴP) N⁻¹`. -/
theorem conjTranspose_sub_eq {P N : Matrix l l K} (hN : IsUnit N.det) :
    (P * N⁻¹)ᴴ - P * N⁻¹ = N⁻¹ᴴ * (Pᴴ * N - Nᴴ * P) * N⁻¹ := by
  have h1 : N * N⁻¹ = 1 := mul_nonsing_inv N hN
  have h2 : N⁻¹ᴴ * Nᴴ = 1 := by rw [← conjTranspose_mul, h1, conjTranspose_one]
  have key : N⁻¹ᴴ * (Pᴴ * N - Nᴴ * P) * N⁻¹ =
      N⁻¹ᴴ * Pᴴ * (N * N⁻¹) - (N⁻¹ᴴ * Nᴴ) * P * N⁻¹ := by noncomm_ring
  rw [key, h1, h2, conjTranspose_mul]; simp

/-- **`Sp(2g)` with real blocks maps the Siegel upper half-space to itself**, in block form:
`Ω ↦ (AΩ + B)(CΩ + D)⁻¹`, with `CΩ + D` invertible. -/
theorem blocks_act_mem {A B C D : Matrix l l K} (h₁ : Aᵀ * C = Cᵀ * A)
    (h₂ : Bᵀ * D = Dᵀ * B) (h₃ : Aᵀ * D - Cᵀ * B = 1) (h₄ : Dᵀ * A - Bᵀ * C = 1)
    (hA : Aᴴ = Aᵀ) (hB : Bᴴ = Bᵀ) (hC : Cᴴ = Cᵀ) (hD : Dᴴ = Dᵀ) {ι : K} {Ω : Matrix l l K}
    (hΩ : Ω ∈ siegelSet ι) :
    IsUnit (C * Ω + D).det ∧ (A * Ω + B) * (C * Ω + D)⁻¹ ∈ siegelSet ι := by
  have hN : IsUnit (C * Ω + D).det :=
    (isUnit_iff_isUnit_det _).1
      (mulVec_injective_iff_isUnit.1 (denom_injective h₁ h₂ h₃ h₄ hA hB hC hD hΩ.2))
  refine ⟨hN, ?_, ?_⟩
  · rw [← sub_eq_zero, transpose_sub_eq hN, transpose_identity h₁ h₂ h₃ h₄, hΩ.1, sub_self,
      Matrix.mul_zero, Matrix.zero_mul]
  · have hinj : Function.Injective (C * Ω + D)⁻¹.mulVec :=
      mulVec_injective_iff_isUnit.2 ((isUnit_iff_isUnit_det _).2 (isUnit_nonsing_inv_det _ hN))
    rw [conjTranspose_sub_eq hN, conjTranspose_identity h₁ h₂ h₃ h₄ hA hB hC hD,
      ← Matrix.smul_mul, ← Matrix.mul_smul]
    exact hΩ.2.conjTranspose_mul_mul_same hinj

/-- The action of a symplectic matrix on `l × l` matrices: `Ω ↦ (AΩ + B)(CΩ + D)⁻¹`. -/
noncomputable def act (M : Matrix (l ⊕ l) (l ⊕ l) K) (Ω : Matrix l l K) : Matrix l l K :=
  (M.toBlocks₁₁ * Ω + M.toBlocks₁₂) * (M.toBlocks₂₁ * Ω + M.toBlocks₂₂)⁻¹

omit [StarRing K] [PartialOrder K] in
theorem act_one (Ω : Matrix l l K) : act (1 : Matrix (l ⊕ l) (l ⊕ l) K) Ω = Ω := by
  rw [act, ← fromBlocks_one, toBlocks_fromBlocks₁₁, toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁,
    toBlocks_fromBlocks₂₂]
  simp

omit [StarRing K] [PartialOrder K] in
/-- **The action is compatible with products**: `(M₁M₂)·Ω = M₁·(M₂·Ω)` wherever the denominator
of `M₂` at `Ω` is invertible. -/
theorem act_mul (M₁ M₂ : Matrix (l ⊕ l) (l ⊕ l) K) (Ω : Matrix l l K)
    (hN : IsUnit (M₂.toBlocks₂₁ * Ω + M₂.toBlocks₂₂).det) :
    act (M₁ * M₂) Ω = act M₁ (act M₂ Ω) := by
  set N := M₂.toBlocks₂₁ * Ω + M₂.toBlocks₂₂ with hNdef
  set P := M₂.toBlocks₁₁ * Ω + M₂.toBlocks₁₂ with hPdef
  clear_value N P
  have hprod : M₁ * M₂ = fromBlocks
      (M₁.toBlocks₁₁ * M₂.toBlocks₁₁ + M₁.toBlocks₁₂ * M₂.toBlocks₂₁)
      (M₁.toBlocks₁₁ * M₂.toBlocks₁₂ + M₁.toBlocks₁₂ * M₂.toBlocks₂₂)
      (M₁.toBlocks₂₁ * M₂.toBlocks₁₁ + M₁.toBlocks₂₂ * M₂.toBlocks₂₁)
      (M₁.toBlocks₂₁ * M₂.toBlocks₁₂ + M₁.toBlocks₂₂ * M₂.toBlocks₂₂) := by
    conv_lhs => rw [← fromBlocks_toBlocks M₁, ← fromBlocks_toBlocks M₂]
    rw [fromBlocks_multiply]
  have hNN : N⁻¹ * N = 1 := nonsing_inv_mul N hN
  have e : ∀ X Z : Matrix l l K, X * (P * N⁻¹) + Z = (X * P + Z * N) * N⁻¹ := fun X Z => by
    rw [Matrix.add_mul, Matrix.mul_assoc Z, mul_nonsing_inv N hN, Matrix.mul_one,
      Matrix.mul_assoc]
  have e₁ := e M₁.toBlocks₁₁ M₁.toBlocks₁₂
  have e₂ := e M₁.toBlocks₂₁ M₁.toBlocks₂₂
  simp only [act]
  rw [← hPdef, ← hNdef, e₁, e₂, Matrix.mul_inv_rev, nonsing_inv_nonsing_inv N hN, Matrix.mul_assoc,
    ← Matrix.mul_assoc N⁻¹, hNN, Matrix.one_mul, hprod, toBlocks_fromBlocks₁₁,
    toBlocks_fromBlocks₁₂, toBlocks_fromBlocks₂₁, toBlocks_fromBlocks₂₂]
  congr 1
  · rw [hPdef, hNdef]; noncomm_ring
  · congr 1; rw [hPdef, hNdef]; noncomm_ring

omit [Fintype l] [DecidableEq l] [PartialOrder K] in
/-- A block of a real matrix (`M.map star = M`) is real: `Xᴴ = Xᵀ`. -/
theorem real_blocks {M : Matrix (l ⊕ l) (l ⊕ l) K} (hM : M.map star = M) :
    M.toBlocks₁₁ᴴ = M.toBlocks₁₁ᵀ ∧ M.toBlocks₁₂ᴴ = M.toBlocks₁₂ᵀ ∧
      M.toBlocks₂₁ᴴ = M.toBlocks₂₁ᵀ ∧ M.toBlocks₂₂ᴴ = M.toBlocks₂₂ᵀ := by
  have h : ∀ a b, star (M a b) = M a b := fun a b => congrFun (congrFun hM a) b
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> simp [toBlocks₁₁, toBlocks₁₂, toBlocks₂₁, toBlocks₂₂, h]

/-- **`Sp(2g, K)` acts on the Siegel upper half-space.** A real symplectic matrix `M` maps
`siegelSet ι` to itself, and its denominator `CΩ + D` is invertible there. -/
theorem act_mem {M : Matrix (l ⊕ l) (l ⊕ l) K} (hM : M ∈ symplecticGroup l K)
    (hreal : M.map star = M) {ι : K} {Ω : Matrix l l K} (hΩ : Ω ∈ siegelSet ι) :
    IsUnit (M.toBlocks₂₁ * Ω + M.toBlocks₂₂).det ∧ act M Ω ∈ siegelSet ι := by
  obtain ⟨h₁, h₂, h₃, h₄⟩ := blocks_of_mem hM
  obtain ⟨hA, hB, hC, hD⟩ := real_blocks hreal
  exact blocks_act_mem h₁ h₂ h₃ h₄ hA hB hC hD hΩ

end Field

end SiegelUpperHalfSpace
