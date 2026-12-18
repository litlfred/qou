import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.Algebra.Equiv
import Mathlib.Data.Matrix.Basis
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.BigOperators

/-!
# Blocks with a scalar centre: matrix units and the Wedderburn split

A central idempotent `e` of a `k`-algebra `B` has a *scalar centre* when every central element
cut down by `e` is a scalar multiple of `e`. This file shows that this holds when the corner
`e B e` is spanned by a system of matrix units, when the block is the image of a matrix algebra
`End_k(k^n)`, and for every block of an algebra given with an isomorphism onto a product of matrix
algebras (the Wedderburn split). Over a commutative ring; no field and no linear independence of
the matrix units is used.

Used by `QOU.QuantumObservableUniverses.VertexOperatorTowerStar` (the tower-graph star formula).
-/

namespace Algebra.BlockCentre

open scoped BigOperators

variable {k B : Type*} [CommRing k] [Ring B] [Algebra k B]

/-- **Named hypothesis (block centre is scalar).** Every central element of `B` cut down by `e`
is a scalar multiple of `e`. For a simple block of a split semisimple algebra this is Schur's
lemma for the centre of a matrix algebra. -/
def BlockCentreScalar (B : Type*) [Ring B] [Algebra k B] (e : B) : Prop :=
  ∀ z : B, (∀ x : B, x * z = z * x) → ∃ w : k, e * z = w • e

/-- Sandwiching by diagonal matrix units reads off one coefficient. -/
theorem matrixUnit_sandwich {n : Type*} [Fintype n] [DecidableEq n] (u : n → n → B)
    (hmul : ∀ i j l m, u i j * u l m = if j = l then u i m else 0)
    (c : n → n → k) (a b : n) :
    u a a * (∑ i, ∑ j, c i j • u i j) * u b b = c a b • u a b := by
  simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc, hmul]
  simp [Finset.sum_ite_eq, eq_comm, hmul]

/-- **Discharging `BlockCentreScalar` from a matrix-unit system.** If `e` is a central idempotent
whose corner `e B e` is spanned by matrix units `u i j` (`u i j · u l n = δ_{jl} u i n`,
`e = Σ u i i`), then every central element cut down by `e` is a scalar multiple of `e`. This is
the Wedderburn form of a split simple block; no field and no linear independence are used. -/
theorem blockCentreScalar_of_matrixUnits {n : Type*} [Fintype n] [DecidableEq n] (i0 : n) (u : n → n → B)
    (hmul : ∀ i j l r, u i j * u l r = if j = l then u i r else 0)
    (e : B) (he : e = ∑ i, u i i) (heid : e * e = e) (hecent : ∀ x : B, x * e = e * x)
    (hspan : ∀ y : B, ∃ c : n → n → k, e * y * e = ∑ i, ∑ j, c i j • u i j) :
    BlockCentreScalar (k := k) B e := by
  intro z hz
  obtain ⟨c, hc⟩ := hspan z
  have hX : e * z = ∑ i, ∑ j, c i j • u i j := by
    rw [← hc, mul_assoc, ← hz e, ← mul_assoc, heid]
  have hcomm : ∀ y : B, y * (e * z) = (e * z) * y := by
    intro y; rw [← mul_assoc, hecent, mul_assoc, hz, ← mul_assoc]
  have hdiag : ∀ b, (e * z) * u b b = c b b • u b b := by
    intro b
    have h1 : u b b * u b b = u b b := by rw [hmul]; simp
    calc (e * z) * u b b = (e * z) * (u b b * u b b) := by rw [h1]
      _ = u b b * (e * z) * u b b := by rw [← mul_assoc, hcomm]
      _ = c b b • u b b := by rw [hX, matrixUnit_sandwich u hmul]
  have hconst : ∀ b, c b b • u b b = c i0 i0 • u b b := by
    intro b
    have h2 : c b b • u b i0 = c i0 i0 • u b i0 := by
      calc c b b • u b i0 = u b b * (e * z) * u b i0 := by
            rw [hX]; simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc,
              hmul]; simp [Finset.sum_ite_eq, eq_comm, hmul]
        _ = u b i0 * (e * z) * u i0 i0 := by
            have hbb : u b b * u b i0 = u b i0 := by rw [hmul]; simp
            have hb0 : u b i0 * u i0 i0 = u b i0 := by rw [hmul]; simp
            rw [hcomm (u b b), hcomm (u b i0)]; simp only [mul_assoc, hbb, hb0]
        _ = c i0 i0 • u b i0 := by
            rw [hX]; simp only [Finset.mul_sum, Finset.sum_mul, mul_smul_comm, smul_mul_assoc,
              hmul]; simp [eq_comm, hmul]
    have h3 := congrArg (· * u i0 b) h2
    simp only [smul_mul_assoc, hmul] at h3
    exact h3
  refine ⟨c i0 i0, ?_⟩
  calc e * z = (e * z) * e := by rw [← hcomm e, ← mul_assoc, heid]
    _ = ∑ b, (e * z) * u b b := by rw [he, Finset.mul_sum]
    _ = ∑ b, c i0 i0 • u b b := by
        refine Finset.sum_congr rfl fun b _ => ?_; rw [hdiag, hconst]
    _ = c i0 i0 • e := by rw [he, Finset.smul_sum]

/-- **The block is `End(V_μ)`: matrix units come for free.** Suppose the `μ`-block is the image
of the endomorphism algebra of the path module `V_μ = k^n`, written as matrices (`Matrix.toLin'`
identifies `Matrix (Fin d) (Fin d) k` with `End_k(k^d)`): a `k`-linear, multiplicative map `φ`
with `φ 1 = e` whose image is the corner `e B e`. Then `BlockCentreScalar` holds: the matrix units
are the images of the elementary endomorphisms `E_ij`. -/
theorem blockCentreScalar_of_endBlock {n : Type*} [Fintype n] [DecidableEq n] (i0 : n)
    (φ : Matrix (n) (n) k →ₗ[k] B) (hφmul : ∀ M N, φ (M * N) = φ M * φ N)
    (e : B) (he1 : φ 1 = e) (heid : e * e = e) (hecent : ∀ x : B, x * e = e * x)
    (hsurj : ∀ y : B, ∃ M, e * y * e = φ M) : BlockCentreScalar (k := k) B e := by
  have hsingle : ∀ (i j : n) (c : k), φ (Matrix.single i j c) =
      c • φ (Matrix.single i j 1) := by
    intro i j c
    rw [← map_smul, Matrix.smul_single, smul_eq_mul, mul_one]
  have hexp : ∀ M : Matrix (n) (n) k,
      φ M = ∑ i, ∑ j, M i j • φ (Matrix.single i j 1) := by
    intro M
    conv_lhs => rw [Matrix.matrix_eq_sum_single M]
    simp only [map_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => hsingle i j _
  refine blockCentreScalar_of_matrixUnits i0 (fun i j => φ (Matrix.single i j 1)) ?_ e ?_ heid
    hecent ?_
  · intro i j l r
    rw [← hφmul]
    by_cases hjl : j = l
    · subst hjl; rw [Matrix.single_mul_single_same, mul_one, if_pos rfl]
    · rw [Matrix.single_mul_single_of_ne (h := hjl), map_zero, if_neg hjl]
  · rw [← he1, hexp]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single i]
    · simp
    · intro j _ hji; simp [Matrix.one_apply_ne' hji]
    · simp
  · intro y
    obtain ⟨M, hM⟩ := hsurj y
    exact ⟨M, by rw [hM, hexp]⟩

/-- **Every block of a split semisimple algebra has a scalar centre.** If `B ≅ ∏_λ End_k(k^(N λ))`
as `k`-algebras (the Wedderburn split, given as an algebra isomorphism `ψ` onto a product of matrix
algebras), then the central idempotent `e_λ = ψ⁻¹(single λ 1)` of each block satisfies
`BlockCentreScalar`. -/
theorem blockCentreScalar_of_wedderburn {Λ : Type*} [DecidableEq Λ] (N : Λ → Type*) [∀ l, Fintype (N l)] [∀ l, DecidableEq (N l)]
    (ψ : B ≃ₐ[k] ((l : Λ) → Matrix (N l) (N l) k)) (l : Λ) :
    BlockCentreScalar (k := k) B (ψ.symm (Pi.single l 1)) := by
  rcases isEmpty_or_nonempty (N l) with hN | hN
  · -- an empty block: its identity is `0`, and the condition holds with the scalar `0`
    intro z _
    refine ⟨0, ?_⟩
    have he : ψ.symm (Pi.single l 1) = 0 := by
      rw [← map_zero ψ.symm, ← Pi.single_zero l]
      congr 2
      exact Subsingleton.elim _ _
    rw [he, zero_smul, zero_mul]
  obtain ⟨i0⟩ := hN
  set P : (l : Λ) → Matrix (N l) (N l) k := Pi.single l 1 with hP
  have hPc : ∀ x : (l : Λ) → Matrix (N l) (N l) k, x * P = P * x := by
    intro x; funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]
  have hPP : P * P = P := by
    funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]
  refine blockCentreScalar_of_endBlock i0
    (ψ.symm.toLinearMap ∘ₗ LinearMap.single k (fun l => Matrix (N l) (N l) k) l)
    ?_ _ ?_ ?_ ?_ ?_
  · intro M N
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_single,
      AlgEquiv.toLinearMap_apply, ← map_mul, Pi.single_mul]
  · simp [hP]
  · rw [← map_mul, hPP]
  · intro x
    rw [← ψ.symm_apply_apply x, ← map_mul, ← map_mul, hPc]
  · intro y
    refine ⟨ψ y l, ?_⟩
    simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_single,
      AlgEquiv.toLinearMap_apply]
    rw [← ψ.symm_apply_apply y, ← map_mul, ← map_mul, ψ.symm_apply_apply y]
    congr 1
    funext j
    by_cases hj : j = l
    · subst hj; simp [hP]
    · simp [hP, Pi.single_eq_of_ne hj]

end Algebra.BlockCentre
