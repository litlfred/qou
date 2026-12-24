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
  operators on the weight spaces `V_k` assemble to a weight-preserving block-diagonal operator
  `Σ_k incl_k ∘ B_k ∘ restr_k`, and units to a unit.
* `eq_of_res_eq`: two weight-preserving operators with equal restrictions are equal.
* `asm_intertwines`: blockwise intertwiners assemble to an intertwiner.
* `WP_diag_cnt`, `commute_diag_cnt_of_WP`, `WP_iff_commute_wproj`,
  `weighted_trace_eq_of_intertwiner`: a weight-preserving unit intertwining two operators gives
  equal weighted traces.

Everything is stated for operators in `Module.End R (V^{⊗N})` (`skills/local/matrix-to-end.md`):
blocks are compressions `restr ∘ X ∘ incl`, not submatrices, and traces are `LinearMap.trace`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KohnoIntertwiner

open QOU.Mass.KohnoWeighted

section Assemble

variable {N : ℕ} {R : Type*} [CommRing R]

/-- A weight-preserving operator is the sum of its blocks. -/
theorem eq_sum_blocks {X : Module.End R (Vt R N)} (hX : WP X) :
    X = ∑ k ∈ Finset.range (N + 1), incl k ∘ₗ res k X ∘ₗ restr k := by
  conv_lhs => rw [← one_mul X, ← sum_wproj, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => wproj_mul_of_WP k hX

/-- Two weight-preserving operators with the same restriction to every weight space are
equal. -/
theorem eq_of_res_eq {X Y : Module.End R (Vt R N)} (hX : WP X) (hY : WP Y)
    (h : ∀ k, res k X = res k Y) : X = Y := by
  rw [eq_sum_blocks hX, eq_sum_blocks hY]
  exact Finset.sum_congr rfl fun k _ => by rw [h k]

/-- The block-diagonal operator with block `B k` on the weight space `V_k`. -/
def asm (B : ∀ k, Module.End R (Wt N k → R)) : Module.End R (Vt R N) :=
  ∑ k ∈ Finset.range (N + 1), incl k ∘ₗ B k ∘ₗ restr k

theorem WP_asm (B : ∀ k, Module.End R (Wt N k → R)) : WP (asm B) := by
  intro j
  simp only [Commute, SemiconjBy, asm, Finset.mul_sum, Finset.sum_mul, Module.End.mul_eq_comp]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hjk : j = k
  · subst hjk
    rw [← LinearMap.comp_assoc, wproj_comp_incl, LinearMap.comp_assoc, LinearMap.comp_assoc,
      restr_comp_wproj]
  · rw [← LinearMap.comp_assoc, wproj_comp_incl_of_ne k hjk, LinearMap.zero_comp,
      LinearMap.comp_assoc, LinearMap.comp_assoc, restr_comp_wproj_of_ne k hjk,
      LinearMap.comp_zero, LinearMap.comp_zero]

theorem res_asm (B : ∀ k, Module.End R (Wt N k → R)) (k : ℕ) : res k (asm B) = B k := by
  by_cases hk : k ∈ Finset.range (N + 1)
  · have hv : ∀ v : Wt N k → R, restr k (incl k v) = v := fun v =>
      LinearMap.congr_fun (restr_comp_incl (R := R) (N := N) k) v
    refine LinearMap.ext fun v => funext fun b => ?_
    simp only [res, asm, LinearMap.comp_apply, LinearMap.coeFn_sum, Finset.sum_apply,
      restr_apply]
    rw [Finset.sum_eq_single k]
    · rw [incl_apply, dif_pos b.2, hv]
    · intro j _ hjk
      rw [incl_apply, dif_neg (by rw [b.2]; exact Ne.symm hjk)]
    · exact fun h => absurd hk h
  · haveI := isEmpty_Wt hk
    exact LinearMap.ext fun v => funext fun b => isEmptyElim b

theorem asm_mul (B C : ∀ k, Module.End R (Wt N k → R)) :
    asm (fun k => B k * C k) = asm B * asm C :=
  eq_of_res_eq (WP_asm _) ((wpSub (R := R) N).mul_mem (WP_asm B) (WP_asm C)) fun k => by
    rw [res_mul k (WP_asm B), res_asm, res_asm, res_asm]

theorem asm_one : asm (fun k => (1 : Module.End R (Wt N k → R))) = 1 :=
  eq_of_res_eq (WP_asm _) (wpSub (R := R) N).one_mem fun k => by
    rw [res_asm, res]
    exact ((congrArg (restr k ∘ₗ ·) (LinearMap.id_comp (incl (R := R) (N := N) k))).trans
      (restr_comp_incl k)).symm

/-- Units on the weight spaces assemble to a unit on `V^{⊗N}`. -/
def asmUnit (U : ∀ k, (Module.End R (Wt N k → R))ˣ) : (Module.End R (Vt R N))ˣ where
  val := asm fun k => (U k : Module.End R (Wt N k → R))
  inv := asm fun k => ((U k)⁻¹ : (Module.End R (Wt N k → R))ˣ)
  val_inv := by rw [← asm_mul]; simp_rw [Units.mul_inv]; exact asm_one
  inv_val := by rw [← asm_mul]; simp_rw [Units.inv_mul]; exact asm_one

theorem WP_asmUnit (U : ∀ k, (Module.End R (Wt N k → R))ˣ) :
    WP ((asmUnit U : (Module.End R (Vt R N))ˣ) : Module.End R (Vt R N)) :=
  WP_asm (fun k => (U k : Module.End R (Wt N k → R)))

theorem asmUnit_val (U : ∀ k, (Module.End R (Wt N k → R))ˣ) :
    ((asmUnit U : (Module.End R (Vt R N))ˣ) : Module.End R (Vt R N)) =
      asm fun k => (U k : Module.End R (Wt N k → R)) :=
  rfl

/-- Blockwise intertwiners assemble to an intertwiner of weight-preserving operators. -/
theorem asm_intertwines {X Y : Module.End R (Vt R N)} (hX : WP X) (hY : WP Y)
    (U : ∀ k, (Module.End R (Wt N k → R))ˣ)
    (h : ∀ k, (U k : Module.End R (Wt N k → R)) * res k X = res k Y * U k) :
    ((asmUnit U : (Module.End R (Vt R N))ˣ) : Module.End R (Vt R N)) * X =
      Y * ((asmUnit U : (Module.End R (Vt R N))ˣ) : Module.End R (Vt R N)) := by
  rw [asmUnit_val]
  exact eq_of_res_eq ((wpSub (R := R) N).mul_mem (WP_asm _) hX)
    ((wpSub (R := R) N).mul_mem hY (WP_asm _))
    fun k => by rw [res_mul k (WP_asm _), res_mul k hY, res_asm, h k]

/-- A weight-diagonal operator is weight-preserving. -/
theorem WP_diag_cnt (f : ℕ → R) : WP (wdiag (N := N) f) :=
  WP_wdiag f

/-- A weight-preserving operator commutes with every weight-diagonal operator. -/
theorem commute_diag_cnt_of_WP {X : Module.End R (Vt R N)} (hX : WP X) (f : ℕ → R) :
    Commute (wdiag f) X :=
  commute_wdiag_of_WP hX f

/-- Weight-preservation is commuting with every weight projector. -/
theorem WP_iff_commute_wproj (X : Module.End R (Vt R N)) :
    WP X ↔ ∀ k, Commute (wproj N k) X :=
  Iff.rfl

end Assemble

/-- **Weighted traces from the intertwiner.** If a weight-preserving unit `U` intertwines two
operators, every weight-diagonal operator has the same weighted trace against both. -/
theorem weighted_trace_eq_of_intertwiner {R : Type*} [CommRing R] {N : ℕ}
    (U : (Module.End R (Vt R N))ˣ) (hU : WP (U : Module.End R (Vt R N)))
    {X Y : Module.End R (Vt R N)}
    (h : (U : Module.End R (Vt R N)) * X = Y * (U : Module.End R (Vt R N)))
    (f : ℕ → R) :
    LinearMap.trace R _ (wdiag f * X) = LinearMap.trace R _ (wdiag f * Y) := by
  refine trace_eq_of_conj U ?_
  rw [← mul_assoc, ← (commute_diag_cnt_of_WP hU f).eq, mul_assoc, h, mul_assoc]

end QOU.Mass.KohnoIntertwiner
