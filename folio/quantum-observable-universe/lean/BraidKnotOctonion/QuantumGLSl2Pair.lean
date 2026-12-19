/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLAction
import BraidKnotOctonion.QuantumSl2TensorPowerEnd
import Mathlib.RingTheory.MatrixAlgebra

/-!
# Each Chevalley pair of `U_q(gl_d)` as a `U_q(sl₂)` representation on `(R^d)^{⊗n}`

G3.4a (bean `qou-gl341`).

`QOU.Mass.QuantumSl2.Alg.RepIn q qi A` is `U_q(sl₂)` representation data (`E, F, K, K⁻¹` with
the defining relations, `(q − qi)[E,F] = K − K⁻¹`) in any `R`-algebra `A`, and `RepIn.tensor`
its tensor product with the coproduct `Δ(E) = E ⊗ K + 1 ⊗ E`, `Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`. Here
`A` is the matrix algebra on words, where the `U_q(gl_d)` operators of `QuantumGLAction` live.

* `kron` — `A ⊗ B ↦ A ⊗ₖ B` as an algebra map, so tensor products of representation data land
  in matrices on pairs.
* `fundPair` — for a Chevalley pair `(i, j)`, `j = i + 1`, the vector representation `R^d`
  restricted to `U_q(sl₂)_i`: `E = E_{ji}`, `F = E_{ij}`, `K = κ_i = diag(q on e_j, qi on e_i,
  1 elsewhere)`, `K⁻¹ = diag(qi on e_j, q on e_i, 1 elsewhere)`.
* `powRep n` — the `n`-fold tensor power, indexed by words `Fin n → Fin d`.
* `powRep_Kp` — its `K` is the Cartan element `cartan κ_i` of `QuantumGLAction`.
* `powRep_E` — its `E` is `raiseOp q qi i j`, the `E_i` of `QuantumGLAction`.

So `raiseOp` together with `powRep.F` and `cartan κ_i` satisfy the `U_q(sl₂)` relations on
`(R^d)^{⊗n}`; in particular `(q − qi)[E, F] = K − K⁻¹`.

**Note on `lowerOp`.**  `QuantumGLAction.lowerOp` uses the *tail* weight `κ` and commutes with
`Ř`, but it is **not** the `F` of this representation: the standard coproduct puts `κ⁻¹` on the
*earlier* sites.  Checked exactly in sympy at `d ∈ {2, 3}`, `n ≤ 3`: with the tail weight,
`[E, F] ≠ (K − K⁻¹)/(q − q⁻¹)`; with the head weight it holds (and that `F` also commutes with
`Ř`).  The `F` used for highest-weight theory is `(powRep n).F`.

## Base ring (§7c)

Any commutative ring, with `q · qi = 1`. No division.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Ch. VII.
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.Mass.QuantumSl2.Alg Matrix
open scoped Kronecker TensorProduct

variable {R : Type*} [CommRing R] {d : ℕ}

section Kron

variable (R) (ι κ : Type*) [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ]

/-- **`A ⊗ B ↦ A ⊗ₖ B`** as an algebra map. -/
noncomputable def kron : Matrix ι ι R ⊗[R] Matrix κ κ R →ₐ[R] Matrix (ι × κ) (ι × κ) R :=
  (Algebra.TensorProduct.lid R R).mapMatrix.toAlgHom.comp
    (kroneckerTMulAlgEquiv ι κ R R R R).toAlgHom

variable {R ι κ}

theorem kron_tmul (A : Matrix ι ι R) (B : Matrix κ κ R) : kron R ι κ (A ⊗ₜ[R] B) = A ⊗ₖ B := by
  ext x y
  simp [kron, kroneckerMap_apply]

end Kron

section Fund

variable (q qi : R)

theorem kap_mul_kap (hqi : q * qi = 1) (i j : Fin d) (x : Fin d) :
    kap q qi i j x * kap qi q i j x = 1 := by
  unfold kap; split_ifs <;> simp [hqi, mul_comm qi q]

/-- **A Chevalley pair of the vector representation of `U_q(gl_d)`, as a `U_q(sl₂)` rep.** -/
noncomputable def fundPair (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j) :
    RepIn q qi (Matrix (Fin d) (Fin d) R) where
  E := Matrix.single j i 1
  F := Matrix.single i j 1
  Kp := Matrix.diagonal (kap q qi i j)
  Km := Matrix.diagonal (kap qi q i j)
  Kp_Km := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext x; exact kap_mul_kap q qi hqi i j x
  Km_Kp := by
    rw [Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1; funext x; rw [mul_comm]; exact kap_mul_kap q qi hqi i j x
  KE := by
    ext a b
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.smul_apply, single_apply', smul_eq_mul]
    split_ifs with h
    · obtain ⟨rfl, rfl⟩ := h
      simp only [kap, if_true, if_neg hij]
      ring
    · simp
  KF := by
    ext a b
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.smul_apply, single_apply', smul_eq_mul]
    split_ifs with h
    · obtain ⟨rfl, rfl⟩ := h
      simp only [kap, if_true, if_neg hij, if_neg (Ne.symm hij)]
      ring
    · simp
  EF := by
    ext a b
    simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.mul_apply, single_apply', smul_eq_mul,
      Matrix.diagonal_apply]
    by_cases hab : a = b
    · subst hab
      simp only [if_true]
      by_cases ha : a = j
      · subst ha
        simp [Ne.symm hij, kap, Finset.sum_ite_eq']
      · by_cases ha' : a = i
        · subst ha'
          simp [hij, kap, Finset.sum_ite_eq']
        · simp [ha, ha', kap]
    · simp only [if_neg hab, sub_zero]
      rw [Finset.sum_eq_zero, Finset.sum_eq_zero, sub_zero, mul_zero]
      all_goals
        intro x _
        split_ifs with h1 h2 <;> simp_all

end Fund

section Power

variable (q qi : R) (hqi : q * qi = 1) {i j : Fin d} (hij : i ≠ j)

/-- `(Fin n → Fin d) × Fin d ≃ (Fin (n+1) → Fin d)`, the new site appended last. -/
def snocW (n : ℕ) : (Fin n → Fin d) × Fin d ≃ (Fin (n + 1) → Fin d) :=
  (Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => Fin d)

theorem snocW_symm_apply {n : ℕ} (a : Fin (n + 1) → Fin d) :
    (snocW n).symm a = (Fin.init a, a (Fin.last n)) := rfl

/-- The empty word. -/
def unitW : Unit ≃ (Fin 0 → Fin d) where
  toFun _ := Fin.elim0
  invFun _ := ()
  left_inv _ := rfl
  right_inv _ := funext fun x => x.elim0

/-- **The `n`-fold tensor power of the pair representation**, on words `Fin n → Fin d`. -/
noncomputable def powRep : (n : ℕ) → RepIn q qi (Matrix (Fin n → Fin d) (Fin n → Fin d) R)
  | 0 => (RepIn.trivial q qi (Matrix Unit Unit R)).map
      (Matrix.reindexAlgEquiv R R (unitW (d := d))).toAlgHom
  | n + 1 => ((powRep n).tensor hqi (fundPair q qi hqi hij)).map
      ((Matrix.reindexAlgEquiv R R (snocW n)).toAlgHom.comp (kron R _ _))

theorem powRep_succ_Kp_apply (n : ℕ) (a b : Fin (n + 1) → Fin d) :
    (powRep q qi hqi hij (n + 1)).Kp a b
      = ((powRep q qi hqi hij n).Kp ⊗ₖ (fundPair q qi hqi hij).Kp)
          ((snocW n).symm a) ((snocW n).symm b) := by
  show (Matrix.reindexAlgEquiv R R (snocW n)) (kron R _ _ (_ ⊗ₜ[R] _)) a b = _
  rw [kron_tmul]; rfl

theorem powRep_succ_E_apply (n : ℕ) (a b : Fin (n + 1) → Fin d) :
    (powRep q qi hqi hij (n + 1)).E a b
      = ((powRep q qi hqi hij n).E ⊗ₖ (fundPair q qi hqi hij).Kp
          + (1 : Matrix (Fin n → Fin d) (Fin n → Fin d) R) ⊗ₖ (fundPair q qi hqi hij).E)
          ((snocW n).symm a) ((snocW n).symm b) := by
  show (Matrix.reindexAlgEquiv R R (snocW n)) (kron R _ _ (_ ⊗ₜ[R] _ + _ ⊗ₜ[R] _)) a b = _
  rw [map_add, kron_tmul, kron_tmul]; rfl

theorem prod_Ioi_castSucc {M : Type*} [CommMonoid M] {n : ℕ} (s : Fin n) (f : Fin (n + 1) → M) :
    ∏ k ∈ Finset.Ioi s.castSucc, f k = (∏ k ∈ Finset.Ioi s, f k.castSucc) * f (Fin.last n) := by
  classical
  rw [← Finset.prod_filter_mul_prod_filter_not (Finset.Ioi s.castSucc)
    (fun k : Fin (n + 1) => k = Fin.last n)]
  have h1 : (Finset.Ioi s.castSucc).filter (fun k : Fin (n + 1) => k = Fin.last n)
      = {Fin.last n} := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_Ioi, Finset.mem_singleton]
    constructor
    · exact fun h => h.2
    · rintro rfl; exact ⟨Fin.castSucc_lt_last s, rfl⟩
  have h2 : (Finset.Ioi s.castSucc).filter (fun k : Fin (n + 1) => ¬ k = Fin.last n)
      = (Finset.Ioi s).map Fin.castSuccEmb := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_Ioi, Finset.mem_map, Fin.castSuccEmb_apply]
    constructor
    · rintro ⟨hk, hkl⟩
      obtain ⟨k', rfl⟩ := Fin.exists_castSucc_eq.mpr hkl
      exact ⟨k', Fin.castSucc_lt_castSucc_iff.mp hk, rfl⟩
    · rintro ⟨k', hk', rfl⟩
      exact ⟨Fin.castSucc_lt_castSucc_iff.mpr hk', (Fin.castSucc_lt_last k').ne⟩
  rw [h1, h2, Finset.prod_singleton, Finset.prod_map, mul_comm]
  rfl

theorem powRep_Kp : ∀ n : ℕ, (powRep q qi hqi hij n).Kp = cartan (kap q qi i j)
  | 0 => by
      ext a b
      have hab : a = b := funext fun x => x.elim0
      subst hab
      simp [powRep, RepIn.map, RepIn.trivial, cartan]
  | n + 1 => by
      ext a b
      rw [powRep_succ_Kp_apply, snocW_symm_apply, snocW_symm_apply]
      rw [Matrix.kronecker_apply, powRep_Kp n]
      simp only [fundPair, cartan, Matrix.diagonal_apply]
      by_cases hab : a = b
      · subst hab
        simp only [if_true, Fin.prod_univ_castSucc, Fin.init]
      · have : ¬ (Fin.init a = Fin.init b ∧ a (Fin.last n) = b (Fin.last n)) := by
          rintro ⟨h1, h2⟩
          apply hab
          funext k
          induction k using Fin.lastCases with
          | last => exact h2
          | cast k => exact congrFun h1 k
        by_cases h1 : Fin.init a = Fin.init b
        · rw [if_neg (fun h2 => this ⟨h1, h2⟩), mul_zero, if_neg hab]
        · rw [if_neg h1, zero_mul, if_neg hab]

theorem forall_ne_castSucc_iff {n : ℕ} (s : Fin n) (a b : Fin (n + 1) → Fin d) :
    (∀ k, k ≠ s.castSucc → a k = b k)
      ↔ (∀ k, k ≠ s → Fin.init a k = Fin.init b k) ∧ a (Fin.last n) = b (Fin.last n) := by
  constructor
  · intro h
    exact ⟨fun k hk => h k.castSucc (fun e => hk (Fin.castSucc_injective _ e)),
      h _ (Fin.castSucc_lt_last s).ne'⟩
  · rintro ⟨h1, h2⟩ k hk
    induction k using Fin.lastCases with
    | last => exact h2
    | cast k => exact h1 k (fun e => hk (by rw [e]))

theorem forall_ne_last_iff {n : ℕ} (a b : Fin (n + 1) → Fin d) :
    (∀ k, k ≠ Fin.last n → a k = b k) ↔ Fin.init a = Fin.init b := by
  constructor
  · intro h; funext k; exact h k.castSucc (Fin.castSucc_lt_last k).ne
  · intro h k hk
    obtain ⟨k', rfl⟩ := Fin.exists_castSucc_eq.mpr hk
    exact congrFun h k'

/-- **`Δ⁽ⁿ⁺¹⁾(X) = Δ⁽ⁿ⁾(X) ⊗ w + 1 ⊗ X`**, entrywise, splitting off the last site. -/
theorem siteOp_succ_apply {R : Type*} [CommRing R] {n : ℕ} (X : Matrix (Fin d) (Fin d) R)
    (w : Fin d → R) (a b : Fin (n + 1) → Fin d) :
    siteOp X w a b
      = siteOp X w (Fin.init a) (Fin.init b)
          * (if a (Fin.last n) = b (Fin.last n) then w (b (Fin.last n)) else 0)
        + (if Fin.init a = Fin.init b then X (a (Fin.last n)) (b (Fin.last n)) else 0) := by
  classical
  have hIoi : Finset.Ioi (Fin.last n) = ∅ := by
    ext k; simp [Fin.le_last]
  rw [siteOp, siteOp, Matrix.sum_apply, Matrix.sum_apply, Fin.sum_univ_castSucc, Finset.sum_mul]
  congr 1
  · refine Finset.sum_congr rfl fun s _ => ?_
    simp only [siteTerm, Matrix.of_apply, forall_ne_castSucc_iff, prod_Ioi_castSucc]
    by_cases h1 : ∀ k, k ≠ s → Fin.init a k = Fin.init b k
    · by_cases h2 : a (Fin.last n) = b (Fin.last n)
      · rw [if_pos ⟨h1, h2⟩, if_pos h1, if_pos h2]
        simp only [Fin.init]
        ring
      · rw [if_neg (fun h => h2 h.2), if_neg h2, mul_zero]
    · rw [if_neg (fun h => h1 h.1), if_neg h1, zero_mul]
  · simp only [siteTerm, Matrix.of_apply, forall_ne_last_iff, hIoi, Finset.prod_empty, mul_one]

theorem powRep_E : ∀ n : ℕ, (powRep q qi hqi hij n).E = raiseOp q qi i j
  | 0 => by
      ext a b
      have hab : a = b := funext fun x => x.elim0
      subst hab
      simp [powRep, RepIn.map, RepIn.trivial, raiseOp, siteOp]
  | n + 1 => by
      ext a b
      rw [powRep_succ_E_apply, snocW_symm_apply, snocW_symm_apply]
      rw [Matrix.add_apply, Matrix.kronecker_apply, Matrix.kronecker_apply, powRep_E n]
      change _ = siteOp (Matrix.single j i (1 : R)) (kap q qi i j) a b
      rw [siteOp_succ_apply]
      change siteOp (Matrix.single j i (1 : R)) (kap q qi i j) (Fin.init a) (Fin.init b) * _ + _
        = _
      simp only [fundPair, Matrix.diagonal_apply, Matrix.one_apply]
      congr 1
      · by_cases h : a (Fin.last n) = b (Fin.last n)
        · rw [if_pos h, if_pos h, h]
        · rw [if_neg h, if_neg h]
      · by_cases h : Fin.init a = Fin.init b
        · rw [if_pos h, if_pos h, one_mul]
        · rw [if_neg h, if_neg h, zero_mul]

end Power

end QOU.SchurWeyl.QuantumGL
