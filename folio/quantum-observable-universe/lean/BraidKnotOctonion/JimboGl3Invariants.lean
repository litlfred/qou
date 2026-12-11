import BraidKnotOctonion.JimboGl3Singlet

/-!
# The colour singlets of `V^{⊗3}` are the `U_q(𝔤𝔩₃)`-invariants

Serves `prop:colour-singlet-invariants` (bean `qou-o6n0`).

`JimboGl3Singlet` characterises the singlet line `K·ε_q ⊂ V^{⊗3}`, `V = K³`, as the joint
`−q⁻¹`-eigenspace of the braid generators, and shows that the coproducts of `E_i`, `F_i` kill
`ε_q`. This file proves the converse that makes "colour singlet" mean "invariant":

* `invariant_unique` — over any field with `q ≠ 0`, every `w ∈ V^{⊗3}` killed by the three-fold
  coproducts `Δ²E_i` and `Δ²F_i` (`i = 1, 2`) is `w(e₁₂₃)·ε_q`;
* `invariants_eq_line` — so the subspace annihilated by all `Δ²E_i`, `Δ²F_i` is exactly `K·ε_q`.

No genericity beyond `q ≠ 0` is needed: the 27 components are solved one at a time, each from a
single annihilation equation whose coefficient on the new component is `±qᵏ`, a unit.

Not here: the `n`-strand statement. `jimboHeckeHom` (`GeneralNOcneanuMarkovTraceTower`, `d = 3`)
gives the Hecke, braid and far-commutation relations on `(K³)^{⊗(n+1)}` for Jimbo's matrix in the
reverse ordering of the basis (`q − qi` on `a < b`, where `Ř` here has it on `b < a`); identifying
the two by the relabelling `a ↦ 2 − a`, and the commutation with the `n`-fold coproducts, are not
formalised.

-- Ref: [jimbo1986] A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter equation
-- Ref: [leitner2026] bean qou-o6n0
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false

namespace QOU.Braiding.JimboGl3Singlet

/-- Evaluate one component of a coproduct equation. -/
local macro "ev" " at " h:ident : tactic =>
  `(tactic| simp (config := {decide := true}) only [DE3, DF3, kd, ite_true, ite_false, zero_add,
    add_zero, mul_one, one_mul, inv_inv, inv_one, Fin.succ_zero_eq_one, Fin.castSucc_zero,
    Fin.succ_one_eq_two, Fin.castSucc_one] at $h:ident)

variable {K : Type*} [Field K]

/-- **Invariants are singlets.** Every `w ∈ V^{⊗3}` killed by `Δ²E_i` and `Δ²F_i` is a multiple
of `ε_q`. -/
theorem invariant_unique (q : K) (hq : q ≠ 0) (w : T3 K)
    (hE : ∀ i, DE3 q i w = 0) (hF : ∀ i, DF3 q i w = 0) :
    w = fun a b c => w 0 1 2 * eps q a b c := by
  have hqr : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have p000 : w 0 0 0 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 0 0 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*q⁻¹*(w 0 0 0) - (w 0 0 0)) * hqr
  have p102 : w 1 0 2 = (-q⁻¹) * w 0 1 2 := by
    have h : DE3 q 0 w 0 0 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q⁻¹) * h + (-(w 1 0 2)) * hqr
  have p111 : w 1 1 1 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 0 1 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*q⁻¹*(w 1 1 1) - (w 1 1 1)) * hqr
  have p112 : w 1 1 2 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 0 1 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 1 2)) * hqr
  have p002 : w 0 0 2 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 0 1 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 0 2)) * hqr
  have p121 : w 1 2 1 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 0 2 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 2 1)) * hqr
  have p020 : w 0 2 0 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 0 2 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 2 0)) * hqr
  have p122 : w 1 2 2 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 0 2 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p022 : w 0 2 2 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 1 2 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p211 : w 2 1 1 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 2 0 1 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 2 1 1)) * hqr
  have p200 : w 2 0 0 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 2 0 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (q) * h + (-(w 2 0 0)) * hqr
  have p212 : w 2 1 2 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 2 0 2 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p202 : w 2 0 2 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 2 1 2 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p221 : w 2 2 1 = (0) * w 0 1 2 := by
    have h : DE3 q 0 w 2 2 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (1) * h
  have p220 : w 2 2 0 = (0) * w 0 1 2 := by
    have h : DF3 q 0 w 2 2 1 = 0 := by rw [hF 0]; rfl
    ev at h
    linear_combination (1) * h
  have p001 : w 0 0 1 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 0 0 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p021 : w 0 2 1 = (-q⁻¹) * w 0 1 2 := by
    have h : DE3 q 1 w 0 1 1 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (q⁻¹) * h + (-(w 0 2 1)) * hqr
  have p011 : w 0 1 1 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 0 1 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 0 1 1)) * hqr
  have p010 : w 0 1 0 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 0 2 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p201 : w 2 0 1 = (q⁻¹ ^2) * w 0 1 2 := by
    have h : DE3 q 1 w 1 0 1 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (q⁻¹) * h + (-q⁻¹) * p102 + (-(w 2 0 1)) * hqr
  have p101 : w 1 0 1 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 1 0 2 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 0 1)) * hqr
  have p110 : w 1 1 0 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 1 2 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (q) * h + (-(w 1 1 0)) * hqr
  have p222 : w 2 2 2 = (0) * w 0 1 2 := by
    have h : DE3 q 1 w 1 2 2 = 0 := by rw [hE 1]; rfl
    ev at h
    linear_combination (q ^2) * h + (-q*q⁻¹*(w 2 2 2) - (w 2 2 2)) * hqr
  have p100 : w 1 0 0 = (0) * w 0 1 2 := by
    have h : DF3 q 1 w 2 0 0 = 0 := by rw [hF 1]; rfl
    ev at h
    linear_combination (1) * h
  have p120 : w 1 2 0 = (q⁻¹ ^2) * w 0 1 2 := by
    have h : DE3 q 0 w 0 2 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q⁻¹) * h + (-q⁻¹) * p021 + (-(w 1 2 0)) * hqr
  have p210 : w 2 1 0 = (-q⁻¹ ^3) * w 0 1 2 := by
    have h : DE3 q 0 w 2 0 0 = 0 := by rw [hE 0]; rfl
    ev at h
    linear_combination (q⁻¹) * h + (-q⁻¹) * p201 + (-(w 2 1 0)) * hqr
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp (config := {decide := true}) [eps, p000, p001, p002, p010, p011, p020, p021, p022, p100, p101, p102, p110, p111, p112, p120, p121, p122, p200, p201, p202, p210, p211, p212, p220, p221, p222] <;> ring

/-- **The invariant subspace of `V^{⊗3}` is the singlet line.** `w` is killed by every `Δ²E_i`
and `Δ²F_i` if and only if `w` is a multiple of `ε_q`. -/
theorem invariants_eq_line (q : K) (hq : q ≠ 0) (w : T3 K) :
    ((∀ i, DE3 q i w = 0) ∧ (∀ i, DF3 q i w = 0)) ↔ ∃ c : K, w = fun a b c' => c * eps q a b c' := by
  constructor
  · rintro ⟨hE, hF⟩
    exact ⟨w 0 1 2, invariant_unique q hq w hE hF⟩
  · rintro ⟨c, rfl⟩
    have hE0 := E_eps q hq
    have hF0 := F_eps q hq
    refine ⟨fun i => ?_, fun i => ?_⟩
    · have := hE0 i
      funext a b c'
      have h := congrFun (congrFun (congrFun this a) b) c'
      simp only [DE3, Pi.zero_apply] at h ⊢
      split_ifs at h ⊢ <;> linear_combination c * h
    · have := hF0 i
      funext a b c'
      have h := congrFun (congrFun (congrFun this a) b) c'
      simp only [DF3, Pi.zero_apply] at h ⊢
      split_ifs at h ⊢ <;> linear_combination c * h

end QOU.Braiding.JimboGl3Singlet
