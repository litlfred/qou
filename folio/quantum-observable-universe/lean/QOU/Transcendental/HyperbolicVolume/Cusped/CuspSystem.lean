import QOU.Transcendental.HyperbolicVolume.Cusped.HoroLipschitz
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroRay
import QOU.Transcendental.HyperbolicVolume.Cusped.HoroSmulH
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspidalVolume
import QOU.Transcendental.MathlibExt.CuspSmearing.Horo

/-!
# Cusps of a group of isometries of `H³`

A group `Γ` acts on `H³` through elements `φ γ` of `SL₂(ℂ)`, and on a set `S` of cusps. Each cusp `c` has
an ideal point `pt c` and a horoball there, given by the null vector `κ c · liftB (pt c)`. `CuspSystem`
states that `Γ` permutes the horoballs, that they are disjoint, and that the part of `H³` outside them is
compact modulo `Γ`. This is the thick-thin decomposition of a hyperbolic 3-manifold of finite volume.

Then distinct cusps have distinct ideal points, and the signed distances to the horoballs form a system
of disjoint horoballs in the sense of `MathlibExt.CuspChains.Horo`.

Archimedean step: T3 CuspSystem.toHoro
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- The null vector of the horoball at a cusp. -/
def cuspVec {S : Type} (pt : S → Option ℂ) (κ : S → ℝ) (c : S) : ℝ × ℂ × ℝ := κ c • liftB (pt c)

theorem Q_cuspVec {S : Type} (pt : S → Option ℂ) (κ : S → ℝ) (c : S) : Q (cuspVec pt κ c) = 0 := by
  rw [cuspVec, Q_smul, Q_liftB, mul_zero]

/-- Disjoint horoballs at the cusps, permuted by `Γ`, and cocompact outside. -/
structure CuspSystem {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] (φ : Γ → SL2)
    (pt : S → Option ℂ) (κ : S → ℝ) : Prop where
  act : ∀ γ y, smulH (φ γ) y = γ • y
  pos : ∀ c, 0 < κ c
  equi : ∀ γ c, cuspVec pt κ (γ • c) = hermAct (ent (φ γ)) (cuspVec pt κ c)
  disj : ∀ c c' y, horo (cuspVec pt κ c) y < 0 → horo (cuspVec pt κ c') y < 0 → c = c'
  thick : ∃ A : Set H3, IsCompact A ∧ ∀ y, (∀ c, 0 ≤ horo (cuspVec pt κ c) y) → ∃ γ : Γ, γ • y ∈ A

variable {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
  {pt : S → Option ℂ} {κ : S → ℝ}

namespace CuspSystem

variable (h : CuspSystem φ pt κ)
include h

theorem causal (c : S) : Causal (cuspVec pt κ c) := (causal_liftB _).smul (h.pos c).le

theorem ne_zero (c : S) : cuspVec pt κ c ≠ 0 := smul_ne_zero (h.pos c).ne' (liftB_ne_zero _)

/-- The signed distances to the horoballs form a system of disjoint horoballs. -/
theorem toHoro : Horo Γ fun c => horo (cuspVec pt κ c) where
  inv γ c y := by
    show horo (cuspVec pt κ (γ • c)) (γ • y) = _
    rw [h.equi, ← h.act, horo_smulH]
  lip c y y' := horo_le (h.causal c) (h.ne_zero c) y y'
  ray c y t := exists_horo_add (h.causal c) (h.ne_zero c) (Q_cuspVec pt κ c) y t
  disj := h.disj
  thick := h.thick

/-- The ideal points are permuted by `Γ`. -/
theorem pt_smul (γ : Γ) (c : S) : pt (γ • c) = smulB (φ γ) (pt c) := by
  obtain ⟨q, hq, e⟩ := liftB_smulB (φ γ) (pt c)
  refine liftB_smul_injective (r := κ (γ • c)) (r' := κ c * q⁻¹) (h.pos _).ne' ?_
  have := h.equi γ c
  rw [cuspVec, cuspVec, hermAct_smul] at this
  rw [this, e, smul_smul, mul_assoc, inv_mul_cancel₀ hq.ne', mul_one]

/-- Distinct cusps have distinct ideal points. -/
theorem pt_injective : Function.Injective pt := by
  intro c c' hcc
  have hb : ∀ y : H3, 0 < Bf (liftB (pt c)) (hypVec y) := fun y =>
    Bf_pos (causal_liftB _) (liftB_ne_zero _) (causal_hyp y) (by rw [Q_hyp]; exact one_pos)
  have hv : ∀ (d : S), pt d = pt c → ∀ y, horo (cuspVec pt κ d) y =
      Real.log (κ d) + Real.log (2 * Bf (liftB (pt c)) (hypVec y)) := fun d hd y => by
    rw [QOU.HyperbolicVolume.horo, cuspVec, hd, Bf_smul_left, mul_left_comm,
      Real.log_mul (h.pos d).ne' (mul_pos two_pos (hb y)).ne']
  let y₀ : H3 := basePt
  obtain ⟨y, -, hy⟩ := h.toHoro.ray c y₀ (-|horo (cuspVec pt κ c) y₀| -
    |Real.log (κ c') - Real.log (κ c)| - 1)
  have h1 := le_abs_self (horo (cuspVec pt κ c) y₀)
  have h2 := le_abs_self (Real.log (κ c') - Real.log (κ c))
  have h3 := abs_nonneg (Real.log (κ c') - Real.log (κ c))
  have h4 := hv c rfl y
  have h5 := hv c' hcc.symm y
  exact h.disj c c' y (by linarith) (by linarith)

/-- An element of a freely acting group that fixes two cusps is trivial: it fixes a point between
them. -/
theorem free2 (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) : Free2 Γ S := by
  intro γ c c' hne h1 h2
  have e1 : hermAct (ent (φ γ)) (cuspVec pt κ c) = cuspVec pt κ c := by rw [← h.equi, h1]
  have e2 : hermAct (ent (φ γ)) (cuspVec pt κ c') = cuspVec pt κ c' := by rw [← h.equi, h2]
  have hQ : 0 < Q (cuspVec pt κ c + cuspVec pt κ c') := by
    rw [Q_add, Q_cuspVec, Q_cuspVec, cuspVec, cuspVec, Bf_smul]
    have := Bf_liftB_pos fun e => hne (h.pt_injective e)
    have := h.pos c
    have := h.pos c'
    positivity
  refine hfree γ (rayPt _ ((h.causal c).add (h.causal c')) hQ) ?_
  rw [← h.act, smulH_rayPt]
  exact rayPt_congr (by rw [hermAct_add, e1, e2]) _ _ _ _

end CuspSystem

end QOU.HyperbolicVolume
