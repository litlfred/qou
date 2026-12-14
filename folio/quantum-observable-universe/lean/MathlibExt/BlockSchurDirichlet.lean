import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Data.Matrix.Block
import Mathlib.Algebra.Order.Ring.Defs
import MathlibExt.DirichletInverseSystem

/-!
# Block Schur complements and the trace property for operator-valued conductances

`MathlibExt.Electrical.RefinementTower` builds a Kron-reduction tower for networks whose
conductances are scalars. Scalars commute, and that proof uses it. This file removes the
assumption: the energy at each level is the quadratic form of an arbitrary symmetric
matrix `L` over a commutative ordered ring (not a field), on any finite index type. Taking the
index `V × Fin d` covers matrix-valued (operator-valued) conductances and connection Laplacians,
where the `d × d` edge blocks need not commute with one another.

For a symmetric matrix `M` on `S ⊕ I` with blocks `A, B, C = Bᵀ, D` and interior block `D`
invertible (`IsUnit D.det`), the **Schur complement** (Schur; Haynsworth) is
`A - B D⁻¹ C`, and the **harmonic extension** of boundary data `g : S → K` is
`(g, -(D⁻¹ C) g)`.

* `energy_sumElim`: completing the square. For all `g, ψ`,
  `E M (g, ψ) = E (schur M) g + E D (ψ + D⁻¹ C g)`.
* `energy_schur_le`, `energy_harmExt`: the Dirichlet principle. When `M` is positive
  semidefinite, `E (schur M) g ≤ E M (g, ψ)` for every interior `ψ`, with equality at the
  harmonic extension.
* `schur_psd`: the Schur complement of a positive semidefinite matrix is positive semidefinite.
* `BlockKronTower`: a tower of symmetric positive semidefinite matrices `L n` on levels `V n`,
  with `V (n+1) ≃ V n ⊕ I n`, invertible interior blocks, and `L n` the Schur complement of
  `L (n+1)`. `BlockKronTower.toDirichlet` makes it a `DirichletInverseSystem` (restriction to
  the `V n` part, harmonic extension), and `BlockKronTower.trace_property` is the trace
  property of its limit: every compatible extension of level-`m` data has energy at least
  `E_m` at every level, and the harmonic tower attains `E_m` at every level.

Only ring algebra and the order are used; no division and no measured value.

## References

* J. Kigami, *Analysis on Fractals*, CUP 2001, Ch. 2.
* I. Schur, *Über Potenzreihen, die im Innern des Einheitskreises beschränkt sind*, J. reine
  angew. Math. 147 (1917); E. V. Haynsworth, *On the Schur complement*, Basel Math. Notes 20
  (1968).
-/

set_option linter.unusedSectionVars false

universe u

namespace MathlibExt.BlockSchur

open Matrix

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The energy (quadratic form) of a matrix: `E L φ = φ ⬝ᵥ (L *ᵥ φ)`. -/
def energy {ι : Type*} [Fintype ι] (L : Matrix ι ι K) (φ : ι → K) : K := φ ⬝ᵥ (L *ᵥ φ)

/-- Positive semidefinite: nonnegative energy. -/
def PSD {ι : Type*} [Fintype ι] (L : Matrix ι ι K) : Prop := ∀ φ, 0 ≤ energy L φ

section Block

variable {S I : Type*} [Fintype S] [DecidableEq S] [Fintype I] [DecidableEq I]

/-- The Schur complement of the interior block: `A - B D⁻¹ C`. -/
noncomputable def schur (M : Matrix (S ⊕ I) (S ⊕ I) K) : Matrix S S K :=
  M.toBlocks₁₁ - M.toBlocks₁₂ * M.toBlocks₂₂⁻¹ * M.toBlocks₂₁

/-- The interior values of the harmonic extension: `-(D⁻¹ C) g`. -/
noncomputable def harmInt (M : Matrix (S ⊕ I) (S ⊕ I) K) (g : S → K) : I → K :=
  -((M.toBlocks₂₂⁻¹ * M.toBlocks₂₁) *ᵥ g)

/-- The harmonic extension `(g, -(D⁻¹ C) g)`. -/
noncomputable def harmExt (M : Matrix (S ⊕ I) (S ⊕ I) K) (g : S → K) : S ⊕ I → K :=
  Sum.elim g (harmInt M g)

theorem dot_mulVec_eq {m n : Type*} [Fintype m] [Fintype n] (B : Matrix m n K) (x : m → K)
    (y : n → K) : x ⬝ᵥ (B *ᵥ y) = (Bᵀ *ᵥ x) ⬝ᵥ y := by
  rw [mulVec_transpose, dotProduct_mulVec]

/-- **Completing the square** for a symmetric block matrix with invertible interior block. -/
theorem energy_sumElim (M : Matrix (S ⊕ I) (S ⊕ I) K) (hM : Mᵀ = M)
    (hD : IsUnit M.toBlocks₂₂.det) (g : S → K) (ψ : I → K) :
    energy M (Sum.elim g ψ) =
      energy (schur M) g + energy M.toBlocks₂₂ (ψ - harmInt M g) := by
  set A := M.toBlocks₁₁
  set B := M.toBlocks₁₂
  set C := M.toBlocks₂₁
  set D := M.toBlocks₂₂
  have hC : C = Bᵀ := by
    ext i j
    show M (Sum.inr i) (Sum.inl j) = M (Sum.inl j) (Sum.inr i)
    conv_lhs => rw [← hM]
    rfl
  have hDs : Dᵀ = D := by
    ext i j
    show M (Sum.inr j) (Sum.inr i) = M (Sum.inr i) (Sum.inr j)
    conv_lhs => rw [← hM]
    rfl
  have hDD : D * D⁻¹ = 1 := mul_nonsing_inv D hD
  have hM' : M = fromBlocks A B C D := (fromBlocks_toBlocks M).symm
  set u := D⁻¹ *ᵥ (C *ᵥ g) with hu
  have hint : ψ - harmInt M g = ψ + u := by
    show ψ - -((D⁻¹ * C) *ᵥ g) = _
    rw [← mulVec_mulVec, sub_neg_eq_add]
  have hDu : D *ᵥ u = C *ᵥ g := by
    rw [hu, mulVec_mulVec, mulVec_mulVec, hDD, Matrix.one_mul]
  have h1 : g ⬝ᵥ (B *ᵥ ψ) = u ⬝ᵥ (D *ᵥ ψ) := by
    rw [dot_mulVec_eq, dot_mulVec_eq D, hDs, hDu, hC]
  have h2 : g ⬝ᵥ ((B * D⁻¹ * C) *ᵥ g) = u ⬝ᵥ (C *ᵥ g) := by
    rw [← mulVec_mulVec, ← mulVec_mulVec, dot_mulVec_eq, ← hC, dotProduct_comm]
  have hS : schur M = A - B * D⁻¹ * C := rfl
  unfold energy
  rw [hint, hS]
  conv_lhs => rw [hM', fromBlocks_mulVec]
  simp only [Sum.elim_comp_inl, Sum.elim_comp_inr, sumElim_dotProduct_sumElim]
  rw [sub_mulVec, dotProduct_sub, h2, mulVec_add, hDu, dotProduct_add, dotProduct_add,
    dotProduct_add, h1, add_dotProduct, add_dotProduct]
  ring

/-- The harmonic extension has the Schur-complement energy. -/
theorem energy_harmExt (M : Matrix (S ⊕ I) (S ⊕ I) K) (hM : Mᵀ = M)
    (hD : IsUnit M.toBlocks₂₂.det) (g : S → K) :
    energy M (harmExt M g) = energy (schur M) g := by
  rw [harmExt, energy_sumElim M hM hD, sub_self]
  simp [energy]

/-- The interior block of a positive semidefinite matrix is positive semidefinite. -/
theorem psd_toBlocks₂₂ (M : Matrix (S ⊕ I) (S ⊕ I) K) (hP : PSD M) : PSD M.toBlocks₂₂ := by
  intro δ
  have h := hP (Sum.elim 0 δ)
  have hM' : M = fromBlocks M.toBlocks₁₁ M.toBlocks₁₂ M.toBlocks₂₁ M.toBlocks₂₂ :=
    (fromBlocks_toBlocks M).symm
  unfold energy at h ⊢
  rw [hM', fromBlocks_mulVec] at h
  simpa [Sum.elim_comp_inl, Sum.elim_comp_inr, sumElim_dotProduct_sumElim] using h

/-- **Dirichlet principle.** The Schur-complement energy is the minimum of the energy over
interior values. -/
theorem energy_schur_le (M : Matrix (S ⊕ I) (S ⊕ I) K) (hM : Mᵀ = M)
    (hD : IsUnit M.toBlocks₂₂.det) (hP : PSD M) (g : S → K) (ψ : I → K) :
    energy (schur M) g ≤ energy M (Sum.elim g ψ) := by
  rw [energy_sumElim M hM hD]
  exact le_add_of_nonneg_right (psd_toBlocks₂₂ M hP _)

/-- The Schur complement of a positive semidefinite matrix is positive semidefinite. -/
theorem schur_psd (M : Matrix (S ⊕ I) (S ⊕ I) K) (hM : Mᵀ = M)
    (hD : IsUnit M.toBlocks₂₂.det) (hP : PSD M) : PSD (schur M) := by
  intro g
  rw [← energy_harmExt M hM hD]
  exact hP _

end Block

/-- Energy is invariant under relabelling the index along an equivalence. -/
theorem energy_reindex {ι κ : Type*} [Fintype ι] [Fintype κ] (L : Matrix ι ι K) (e : ι ≃ κ)
    (φ : ι → K) : energy (reindex e e L) (φ ∘ e.symm) = energy L φ := by
  unfold energy
  rw [reindex_apply, submatrix_mulVec_equiv, comp_equiv_symm_dotProduct]
  simp [Function.comp_def]

/-- A Kron tower of symmetric positive semidefinite energy matrices: level `n + 1` splits as
`V n ⊕ I n`, the interior block is invertible, and `L n` is the Schur complement of
`L (n + 1)`. No commutativity of conductances is assumed. -/
structure BlockKronTower (K : Type u) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] where
  /-- The vertex index at each level (e.g. `vertices × Fin d` for `d × d` conductances). -/
  V : ℕ → Type u
  /-- The new interior index added at level `n + 1`. -/
  I : ℕ → Type u
  [instFV : ∀ n, Fintype (V n)]
  [instDV : ∀ n, DecidableEq (V n)]
  [instFI : ∀ n, Fintype (I n)]
  [instDI : ∀ n, DecidableEq (I n)]
  /-- The energy matrix at each level. -/
  L : ∀ n, Matrix (V n) (V n) K
  symm : ∀ n, (L n)ᵀ = L n
  psd : ∀ n, PSD (L n)
  /-- The split of level `n + 1` into the old vertices and the new interior. -/
  e : ∀ n, V (n + 1) ≃ V n ⊕ I n
  interior_unit : ∀ n, IsUnit (reindex (e n) (e n) (L (n + 1))).toBlocks₂₂.det
  schur_eq : ∀ n, L n = schur (reindex (e n) (e n) (L (n + 1)))

namespace BlockKronTower

attribute [instance] instFV instDV instFI instDI

variable {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  (T : BlockKronTower K)

/-- Level `n + 1` as a block matrix on `V n ⊕ I n`. -/
noncomputable def blk (n : ℕ) : Matrix (T.V n ⊕ T.I n) (T.V n ⊕ T.I n) K :=
  reindex (T.e n) (T.e n) (T.L (n + 1))

theorem blk_symm (n : ℕ) : (T.blk n)ᵀ = T.blk n := by
  rw [blk, reindex_apply, transpose_submatrix, T.symm]

theorem blk_psd (n : ℕ) : PSD (T.blk n) := by
  intro φ
  have h := energy_reindex (T.L (n + 1)) (T.e n) (φ ∘ T.e n)
  rw [Function.comp_assoc, Equiv.self_comp_symm, Function.comp_id] at h
  rw [blk, h]
  exact T.psd _ _

/-- Restriction to the old vertices (Kron reduction of data). -/
def res (n : ℕ) (ψ : T.V (n + 1) → K) : T.V n → K := fun v => ψ ((T.e n).symm (Sum.inl v))

/-- Harmonic extension to the new level. -/
noncomputable def lift (n : ℕ) (w : T.V n → K) : T.V (n + 1) → K :=
  harmExt (T.blk n) w ∘ T.e n

theorem energy_split (n : ℕ) (ψ : T.V (n + 1) → K) :
    energy (T.L (n + 1)) ψ =
      energy (T.blk n) (Sum.elim (T.res n ψ) (fun i => ψ ((T.e n).symm (Sum.inr i)))) := by
  rw [← energy_reindex (T.L (n + 1)) (T.e n) ψ, blk]
  congr 1
  funext x
  cases x <;> rfl

theorem res_le (n : ℕ) (ψ : T.V (n + 1) → K) :
    energy (T.L n) (T.res n ψ) ≤ energy (T.L (n + 1)) ψ := by
  rw [energy_split, T.schur_eq n]
  exact energy_schur_le _ (T.blk_symm n) (T.interior_unit n) (T.blk_psd n) _ _

theorem res_lift (n : ℕ) (w : T.V n → K) : T.res n (T.lift n w) = w := by
  funext v
  simp [res, lift, harmExt]

theorem energy_lift (n : ℕ) (w : T.V n → K) :
    energy (T.L (n + 1)) (T.lift n w) = energy (T.L n) w := by
  rw [← energy_reindex (T.L (n + 1)) (T.e n), lift, Function.comp_assoc, Equiv.self_comp_symm,
    Function.comp_id, T.schur_eq n]
  exact energy_harmExt _ (T.blk_symm n) (T.interior_unit n) w

/-- The block Kron tower as a Dirichlet inverse system. -/
noncomputable def toDirichlet : DirichletInverseSystem.{u} K where
  F n := T.V n → K
  E n := energy (T.L n)
  res := T.res
  lift := T.lift
  res_le := T.res_le
  res_lift := T.res_lift
  energy_lift := T.energy_lift

/-- **Trace property of the limit of a block (operator-valued) Kron tower.** -/
theorem trace_property (m : ℕ) (v : T.V m → K) :
    (∀ u : ∀ k, T.V (m + k) → K, u 0 = v → (∀ k, T.res (m + k) (u (k + 1)) = u k) →
        ∀ k, energy (T.L m) v ≤ energy (T.L (m + k)) (u k)) ∧
      (∀ k, T.res (m + k) (T.toDirichlet.harmTower m v (k + 1)) =
        T.toDirichlet.harmTower m v k) ∧
      (∀ k, energy (T.L (m + k)) (T.toDirichlet.harmTower m v k) = energy (T.L m) v) :=
  T.toDirichlet.trace_property m v

end BlockKronTower

end MathlibExt.BlockSchur
