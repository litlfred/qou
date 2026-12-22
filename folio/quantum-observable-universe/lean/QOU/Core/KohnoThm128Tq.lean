import QOU.Core.KohnoAssemblyGL
import BraidKnotOctonion.TensorEmbeddingGL
import Mathlib.Data.Complex.Basic

/-!
# Kohno, Theorem 1.2.8: the matrix `T(q)` for `sl(d)`

**Coordinate part, moved out of `QOU.Transcendental.MassTheory.KohnoThm128`** (owner card
2026-12-22, "Move them, grant the exception"; issue #13939). The declarations keep their names
and namespace; the transcendental module imports this one.

* `kohnoT`, `K0`–`K2`, `kohnoT_lin`: `T(q) = K₀ + q K₁ + (1 − q²) K₂`, Kohno's eq. (1.2.9).
* `kohnoT_eq_rCheckN`: `T(q) = q · Ř^{rev}(q⁻¹)`, against the corpus's Jimbo matrix.
* `kohnoT_sq`: the Hecke relation `T² = (1 − q²) T + q²`; `kohnoT_one`: `T(1)` is the flip.
* `siteProd`, `multiDiag`, `cartanK`: the `U_q(sl_d)` diagonal action on `(ℂ^d)^{⊗n}`.
* `Tsite`, `Tsite_lin`: `T(q)` at the sites `j, j+1`.

These are statements about coordinate matrices over `ℂ`, with no analysis. They sit in their own
module under a one-off exception to the matrix-use ratchet, so that the basis-free
`QOU.Core.KohnoThm128Algebra` stays free of `Matrix`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoThm128

/-! ## Kohno's `T(q)`: the coordinate statements

Moved from `QOU.Transcendental.MassTheory.KohnoThm128` (owner card 2026-12-22, "Move them,
grant the exception"): `T(q)` and its lemmas are matrix algebra over `ℂ`, with no analysis.
Names and namespace are unchanged. -/

section Tq

open Matrix
open QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL

variable {d : ℕ}

/-! ## Kohno's `T(q)` for `sl(d)`, eq. (1.2.9) -/

/-- `T(q) = Σ_α E_αα ⊗ E_αα + q Σ_{α≠β} E_αβ ⊗ E_βα + (1 − q²) Σ_{α>β} E_αα ⊗ E_ββ`. -/
def kohnoT (q : ℂ) : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  Matrix.of fun a b =>
    (if a = b ∧ a.1 = a.2 then 1 else 0) + (if a.1 ≠ a.2 ∧ b = (a.2, a.1) then q else 0) +
      (if a = b ∧ a.2 < a.1 then 1 - q ^ 2 else 0)

/-- The three constant matrices of `T(q) = K₀ + q K₁ + (1 − q²) K₂`. -/
def K0 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  Matrix.of fun a b => if a = b ∧ a.1 = a.2 then 1 else 0
def K1 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  Matrix.of fun a b => if a.1 ≠ a.2 ∧ b = (a.2, a.1) then 1 else 0
def K2 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  Matrix.of fun a b => if a = b ∧ a.2 < a.1 then 1 else 0

theorem kohnoT_lin (q : ℂ) : kohnoT (d := d) q = K0 + q • K1 + (1 - q ^ 2) • K2 := by
  ext a b
  simp only [kohnoT, K0, K1, K2, of_apply, add_apply, smul_apply, smul_eq_mul, mul_ite,
    mul_one, mul_zero]

/-- Reversal of the order of `Fin d`, on both tensor factors. -/
def rev2 : Fin d × Fin d ≃ Fin d × Fin d := Equiv.prodCongr Fin.revPerm Fin.revPerm

/-- **(1.2.9) against the corpus's Jimbo matrix.** `T(q) = q · Ř^{rev}(q⁻¹)`. -/
theorem kohnoT_eq_rCheckN {q : ℂ} (hq : q ≠ 0) :
    kohnoT (d := d) q = q • (rCheckN (d := d) q⁻¹ q).submatrix rev2 rev2 := by
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kohnoT, of_apply, smul_apply, submatrix_apply, rCheckN_apply, rev2,
    Equiv.prodCongr_apply, Prod.map, Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj,
    Fin.rev_lt_rev, smul_eq_mul, ne_eq]
  by_cases hab : a1 = b1 ∧ a2 = b2
  · obtain ⟨rfl, rfl⟩ := hab
    rcases lt_trichotomy a1 a2 with h | rfl | h
    · simp [h.ne, not_lt.mpr h.le]
    · simp [hq]
    · simp [h.ne', h, mul_sub, hq]; ring
  · by_cases hc : a1 = b2 ∧ a2 = b1
    · obtain ⟨rfl, rfl⟩ := hc
      have hne : a1 ≠ a2 := fun h => hab ⟨h, h.symm⟩
      simp [hne, hne.symm]
    · have hc' : ¬ (b1 = a2 ∧ b2 = a1) := fun h => hc ⟨h.2.symm, h.1.symm⟩
      rw [if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a1 = a2) from fun h => hab h.1),
        if_neg (show ¬(¬a1 = a2 ∧ b1 = a2 ∧ b2 = a1) from fun h => hc' h.2),
        if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a2 < a1) from fun h => hab h.1), if_neg hab,
        if_neg hc]
      simp

/-- **The Hecke relation** `T² = (1 − q²) T + q²`. -/
theorem kohnoT_sq {q : ℂ} (hq : q ≠ 0) :
    kohnoT (d := d) q * kohnoT q = (1 - q ^ 2) • kohnoT q + q ^ 2 • 1 := by
  have hR := rCheckN_sq (d := d) q⁻¹ q (inv_mul_cancel₀ hq)
  set S := (rCheckN (d := d) q⁻¹ q).submatrix rev2 rev2 with hSdef
  have hs : S * S = (q⁻¹ - q) • S + 1 := by
    calc S * S = ((q⁻¹ - q) • rCheckN (d := d) q⁻¹ q + 1).submatrix rev2 rev2 := by
          rw [hSdef, submatrix_mul_equiv, hR]
      _ = (q⁻¹ - q) • S + (1 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ).submatrix rev2 rev2 :=
          rfl
      _ = (q⁻¹ - q) • S + 1 := by rw [submatrix_one_equiv]
  rw [kohnoT_eq_rCheckN hq, smul_mul_smul_comm, hs, smul_add, smul_smul, smul_smul]
  have e : q * q * (q⁻¹ - q) = (1 - q ^ 2) * q := by
    rw [mul_sub, mul_assoc q q q⁻¹, mul_inv_cancel₀ hq]; ring
  rw [e, sq]

/-- `T(1)` is the flip, i.e. the corpus's `Ř(1)`. -/
theorem kohnoT_one : kohnoT (d := d) 1 = rCheckN 1 1 := by
  rw [kohnoT_eq_rCheckN one_ne_zero, inv_one, one_smul]
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [submatrix_apply, rCheckN_one_apply, rev2, Equiv.prodCongr_apply, Prod.map,
    Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj]

/-! ## The `U_q(sl_d)` diagonal action -/

/-- The tensor product `A_0 ⊗ ⋯ ⊗ A_{n−1}` on `(ℂ^d)^{⊗n}`. -/
def siteProd {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  Matrix.of fun a b => ∏ k, A k (a k) (b k)

/-- Kohno's multi-diagonal map, `Δ^{(n)}(X) = Σ_k K ⊗ ⋯ ⊗ K ⊗ X ⊗ K⁻¹ ⊗ ⋯ ⊗ K⁻¹`
(`X` at site `k`), from `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`, `K = q^{h/2}`. -/
noncomputable def multiDiag {n : ℕ} (K Kinv X : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  ∑ k : Fin n, siteProd fun l => if l < k then K else if l = k then X else Kinv

/-- `q^{h_i/2} = diag(s^{h_i})`, `s² = q`, `h_i = E_ii − E_{i+1,i+1}`. -/
noncomputable def cartanK (s : ℂ) (i : Fin d) (hi : (i : ℕ) + 1 < d) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.diagonal fun a => if a = i then s else if (a : ℕ) = i + 1 then s⁻¹ else 1

/-- `T(q)` on the sites `j, j+1` of `(ℂ^d)^{⊗(N+1)}`. -/
def Tsite (N : ℕ) (j : Fin N) (q : ℂ) :
    Matrix (Fin (N + 1) → Fin d) (Fin (N + 1) → Fin d) ℂ :=
  embedPair j.castSucc j.succ (kohnoT (d := d) q)

lemma Tsite_lin (q : ℂ) :
    Tsite (d := d) 1 0 q = embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K0 +
      q • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K1 +
      (1 - q ^ 2) • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K2 := by
  rw [Tsite, kohnoT_lin, embedPair_add, embedPair_add, embedPair_smul, embedPair_smul]

end Tq

end QOU.Mass.KohnoThm128
