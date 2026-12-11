/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.KohnoWeighted

set_option autoImplicit false

/-!
# Block assembly over the weight spaces of `V^{⊗N}`, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.KohnoIntertwiner`** (per-theorem
strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and
namespace; the transcendental module imports this one and keeps the KZ–Jimbo intertwiner and its
corollaries. There these were stated over `ℂ`; nothing in them uses analysis, so here they hold
over any commutative ring `R`.

* `asm`, `WP_asm`, `res_asm`, `asm_mul`, `asm_one`, `asmUnit`, `WP_asmUnit`, `asmUnit_val`:
  blocks on the weight spaces `V_k` assemble to a weight-preserving block-diagonal matrix, and
  units to a unit.
* `eq_of_res_eq`: two weight-preserving matrices with equal restrictions are equal.
* `asm_intertwines`: blockwise intertwiners assemble to an intertwiner.
* `WP_diag_cnt`, `commute_diag_cnt_of_WP`, `WP_iff_commute_wproj`,
  `weighted_trace_eq_of_intertwiner`: a weight-preserving unit intertwining two matrices gives
  equal weighted traces.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted Matrix

section Assemble

variable {N : ℕ} {R : Type*} [CommRing R]

/-- Two weight-preserving matrices with the same restriction to every weight space are equal. -/
theorem eq_of_res_eq {X Y : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R} (hX : WP X) (hY : WP Y)
    (h : ∀ k, res k X = res k Y) : X = Y := by
  ext a b
  by_cases hab : cnt a = cnt b
  · have e := congrFun (congrFun (h (cnt a)) ⟨a, rfl⟩) ⟨b, hab.symm⟩
    simpa [res] using e
  · rw [hX a b hab, hY a b hab]

/-- The block-diagonal matrix with block `B k` on the weight space `V_k`. -/
def asm (B : ∀ k, Matrix (Wt N k) (Wt N k) R) : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R :=
  fun a b => if h : cnt b = cnt a then B (cnt a) ⟨a, rfl⟩ ⟨b, h⟩ else 0

theorem WP_asm (B : ∀ k, Matrix (Wt N k) (Wt N k) R) : WP (asm B) := by
  intro a b hab
  simp only [asm, dif_neg (Ne.symm hab)]

theorem res_asm (B : ∀ k, Matrix (Wt N k) (Wt N k) R) (k : ℕ) : res k (asm B) = B k := by
  ext ⟨a, ha⟩ ⟨b, hb⟩
  subst ha
  simp only [res, Matrix.submatrix_apply, asm, dif_pos hb]

theorem asm_mul (B C : ∀ k, Matrix (Wt N k) (Wt N k) R) :
    asm (fun k => B k * C k) = asm B * asm C :=
  eq_of_res_eq (WP_asm _) ((wpSub (R := R) N).mul_mem (WP_asm B) (WP_asm C)) fun k => by
    rw [res_mul k (WP_asm B), res_asm, res_asm, res_asm]

theorem asm_one : asm (fun k => (1 : Matrix (Wt N k) (Wt N k) R)) = 1 :=
  eq_of_res_eq (WP_asm _) (wpSub (R := R) N).one_mem fun k => by
    rw [res_asm]
    ext a b
    simp [res, Matrix.one_apply, Subtype.ext_iff]

/-- Units on the weight spaces assemble to a unit on `V^{⊗N}`. -/
def asmUnit (U : ∀ k, (Matrix (Wt N k) (Wt N k) R)ˣ) : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ where
  val := asm fun k => (U k : Matrix (Wt N k) (Wt N k) R)
  inv := asm fun k => ((U k)⁻¹ : (Matrix (Wt N k) (Wt N k) R)ˣ)
  val_inv := by rw [← asm_mul]; simp_rw [Units.mul_inv]; exact asm_one
  inv_val := by rw [← asm_mul]; simp_rw [Units.inv_mul]; exact asm_one

theorem WP_asmUnit (U : ∀ k, (Matrix (Wt N k) (Wt N k) R)ˣ) :
    WP ((asmUnit U : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ) :
      Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) :=
  WP_asm (fun k => (U k : Matrix (Wt N k) (Wt N k) R))

theorem asmUnit_val (U : ∀ k, (Matrix (Wt N k) (Wt N k) R)ˣ) :
    ((asmUnit U : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ) :
      Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) = asm fun k => (U k : Matrix (Wt N k) (Wt N k) R) :=
  rfl

/-- Blockwise intertwiners assemble to an intertwiner of weight-preserving matrices. -/
theorem asm_intertwines {X Y : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R} (hX : WP X) (hY : WP Y)
    (U : ∀ k, (Matrix (Wt N k) (Wt N k) R)ˣ)
    (h : ∀ k, (U k : Matrix (Wt N k) (Wt N k) R) * res k X = res k Y * U k) :
    ((asmUnit U : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ) :
      Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) * X =
      Y * ((asmUnit U : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ) :
        Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) := by
  rw [asmUnit_val]
  exact eq_of_res_eq ((wpSub (R := R) N).mul_mem (WP_asm _) hX) ((wpSub (R := R) N).mul_mem hY (WP_asm _))
    fun k => by rw [res_mul k (WP_asm _), res_mul k hY, res_asm, h k]

/-- A weight-diagonal operator `diag(f(cnt a))` is weight-preserving. -/
theorem WP_diag_cnt (f : ℕ → R) : WP (Matrix.diagonal fun a : Fin N → Fin 2 => f (cnt a)) := by
  intro a b hab
  exact Matrix.diagonal_apply_ne _ fun h => hab (h ▸ rfl)

/-- A weight-preserving matrix commutes with every weight-diagonal operator. -/
theorem commute_diag_cnt_of_WP {X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R} (hX : WP X)
    (f : ℕ → R) : Commute (Matrix.diagonal fun a : Fin N → Fin 2 => f (cnt a)) X := by
  show Matrix.diagonal _ * X = X * Matrix.diagonal _
  ext a b
  rw [Matrix.diagonal_mul, Matrix.mul_diagonal]
  by_cases hab : cnt a = cnt b
  · rw [hab]; ring
  · rw [hX a b hab]; ring

/-- Weight-preservation is equivalent to commuting with every weight projector. -/
theorem WP_iff_commute_wproj (X : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R) :
    WP X ↔ ∀ k, Commute (wproj N k) X :=
  ⟨fun h k => commute_wproj_of_WP h k, WP_of_commute_wproj⟩

end Assemble

/-- **Weighted traces from the intertwiner.** If a weight-preserving unit `U` intertwines two
matrices, every weight-diagonal operator has the same weighted trace against both. -/
theorem weighted_trace_eq_of_intertwiner {R : Type*} [CommRing R] {N : ℕ}
    (U : (Matrix (Fin N → Fin 2) (Fin N → Fin 2) R)ˣ) (hU : WP (U : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R))
    {X Y : Matrix (Fin N → Fin 2) (Fin N → Fin 2) R}
    (h : (U : Matrix _ _ R) * X = Y * (U : Matrix _ _ R))
    (f : ℕ → R) :
    (Matrix.diagonal (fun a => f (cnt a)) * X).trace =
      (Matrix.diagonal (fun a => f (cnt a)) * Y).trace := by
  refine trace_eq_of_conj U ?_
  rw [← mul_assoc, ← (commute_diag_cnt_of_WP hU f).eq, mul_assoc, h, mul_assoc]

end QOU.Mass.KohnoIntertwiner
