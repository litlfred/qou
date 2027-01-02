import BraidKnotOctonion.ColourRelabel
import BraidKnotOctonion.QuantumWeylColourSwap
import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic

/-!
# Conjugates of the colour swap

Let a group act on a module `V` by `τ`, and let `U : V ≃ (A³)^{⊗3}` carry two operators that commute with the action to Jimbo's braidings `Ř₁₂`, `Ř₂₃`, and the action of one
element `s` to the explicit quantum Weyl element `Tw q`.

* **`conj_swap`**, `ConjugateSwap`: for every conjugate `g` of `s`, `U` carries the action of `g` to `G (Tw q) G⁻¹`, where `G` is invertible and commutes with `Ř₁₂` and `Ř₂₃`. This operator
  also commutes with `Ř₁₂` and `Ř₂₃`, and it fixes the colour singlet `ε_q`.
* `commuting_eps`: an operator that commutes with `Ř₁₂` and `Ř₂₃` multiplies `ε_q` by a scalar.

*Proof.* If `g = c s c⁻¹`, take `G = U τ(c) U⁻¹`. The operator `Tw q` multiplies `ε_q` by a scalar. The scalar is `1`, because the coordinate `(0,1,2)` of `Tw q ε_q` is
`-q · (-q⁻¹) = 1`. The same scalar belongs to every conjugate. ∎

Base ring: any commutative ring in which `q` and `q² + 1` are invertible.
-/

set_option autoImplicit false

namespace QOU.Braiding.ColourSwapConjugates

open QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap

variable {A : Type*} [CommRing A] {q : A}

theorem commuting_eps (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (Φ : T3 A →ₗ[A] T3 A) (h12 : ∀ w, R12 q (Φ w) = Φ (R12 q w)) (h23 : ∀ w, R23 q (Φ w) = Φ (R23 q w)) :
    Φ (eps q) = Φ (eps q) 0 1 2 • eps q := by
  have h1 : R12 q (eps q) = (-Ring.inverse q) • eps q := R12_eps q hq
  have h3 : R23 q (eps q) = (-Ring.inverse q) • eps q := R23_eps q hq
  apply singlet_unique q hq h2
  · rw [h12, h1, map_smul]; rfl
  · rw [h23, h3, map_smul]; rfl

/-- `M` is a conjugate of the colour swap by an operator that commutes with both braidings; it commutes with both braidings, and it fixes the colour singlet. -/
structure ConjugateSwap (q : A) (M : T3 A → T3 A) : Prop where
  conj : ∃ G : T3 A ≃ₗ[A] T3 A, (∀ w, G (R12 q w) = R12 q (G w)) ∧ (∀ w, G (R23 q w) = R23 q (G w)) ∧ ∀ w, M w = G (Tw q (G.symm w))
  comm12 : ∀ w, R12 q (M w) = M (R12 q w)
  comm23 : ∀ w, R23 q (M w) = M (R23 q w)
  singlet : M (eps q) = eps q

variable {Γ V : Type*} [Group Γ] [AddCommGroup V] [Module A V]

theorem conj_swap (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (τ : Γ →* (Module.End A V)ˣ) {s g : Γ} (hg : IsConj s g) {a b : Module.End A V}
    (ha : ∀ g, Commute a (τ g)) (hb : ∀ g, Commute b (τ g)) (U : V ≃ₗ[A] T3 A) (h12 : ∀ v, U (a v) = R12 q (U v)) (h23 : ∀ v, U (b v) = R23 q (U v))
    (hs : ∀ v, U ((τ s : Module.End A V) v) = Tw q (U v)) :
    ConjugateSwap q fun w => U ((τ g : Module.End A V) (U.symm w)) := by
  have h12' : ∀ g w, R12 q (U ((τ g : Module.End A V) (U.symm w))) = U ((τ g : Module.End A V) (U.symm (R12 q w))) := fun g w => by
    have e : U.symm (R12 q w) = a (U.symm w) := U.symm_apply_eq.2 (by rw [h12, U.apply_symm_apply])
    rw [← h12, e]; exact congrArg U (LinearMap.congr_fun (ha g).eq _)
  have h23' : ∀ g w, R23 q (U ((τ g : Module.End A V) (U.symm w))) = U ((τ g : Module.End A V) (U.symm (R23 q w))) := fun g w => by
    have e : U.symm (R23 q w) = b (U.symm w) := U.symm_apply_eq.2 (by rw [h23, U.apply_symm_apply])
    rw [← h23, e]; exact congrArg U (LinearMap.congr_fun (hb g).eq _)
  obtain ⟨c, hc⟩ := isConj_iff.1 hg
  let G : T3 A ≃ₗ[A] T3 A := (U.symm.trans (LinearMap.GeneralLinearGroup.toLinearEquiv (τ c))).trans U
  have hG : ∀ w, G w = U ((τ c : Module.End A V) (U.symm w)) := fun _ => rfl
  have hG' : ∀ v, G (U v) = U ((τ c : Module.End A V) v) := fun v => by rw [hG, U.symm_apply_apply]
  have key : ∀ v, U ((τ g : Module.End A V) v) = G (Tw q (G.symm (U v))) := fun v => by
    have e : (τ g : Module.End A V) ((τ c : Module.End A V) (U.symm (G.symm (U v)))) = (τ c : Module.End A V) ((τ s : Module.End A V) (U.symm (G.symm (U v)))) := by
      have : g * c = c * s := by rw [← hc, inv_mul_cancel_right]
      have h := congrArg (fun x => ((τ x : (Module.End A V)ˣ) : Module.End A V) (U.symm (G.symm (U v)))) this
      simpa only [map_mul, Units.val_mul, Module.End.mul_apply] using h
    have e2 : (τ c : Module.End A V) (U.symm (G.symm (U v))) = v := U.injective (by rw [← hG, G.apply_symm_apply])
    rw [e2] at e
    rw [e, ← hG', hs, U.apply_symm_apply]
  have hTw : Tw q (eps q) = eps q := by
    have h := commuting_eps hq h2 (U.toLinearMap ∘ₗ (τ s : Module.End A V) ∘ₗ U.symm.toLinearMap) (h12' s) (h23' s)
    have e : (U.toLinearMap ∘ₗ (τ s : Module.End A V) ∘ₗ U.symm.toLinearMap) (eps q) = Tw q (eps q) := (hs _).trans (congrArg (Tw q) (U.apply_symm_apply _))
    have h1 : Tw q (eps q) 0 1 2 = 1 := by
      have := Ring.mul_inverse_cancel q hq
      simp [Tw, eps, this]
    rw [e, h1, one_smul] at h
    exact h
  have g12 : ∀ w, G (R12 q w) = R12 q (G w) := fun w => (h12' c w).symm
  have g23 : ∀ w, G (R23 q w) = R23 q (G w) := fun w => (h23' c w).symm
  refine ⟨⟨G, g12, g23, fun w => (key _).trans (by rw [U.apply_symm_apply])⟩, h12' g, h23' g, ?_⟩
  have s12 : ∀ w, R12 q (G.symm w) = G.symm (R12 q w) := fun w => (G.symm_apply_eq.2 (by rw [g12, G.apply_symm_apply])).symm
  have s23 : ∀ w, R23 q (G.symm w) = G.symm (R23 q w) := fun w => (G.symm_apply_eq.2 (by rw [g23, G.apply_symm_apply])).symm
  have e := commuting_eps hq h2 G.symm.toLinearMap s12 s23
  have hl : ∀ (r : A), Tw q (r • eps q) = r • eps q := fun r => by
    have := hs (U.symm (r • eps q))
    rw [U.apply_symm_apply] at this
    rw [← this, map_smul, map_smul, map_smul, hs, U.apply_symm_apply, hTw]
  change U _ = _
  rw [key, U.apply_symm_apply]
  have e' : G.symm (eps q) = _ := e
  rw [G.symm_apply_eq] at e'
  rw [show G.symm (eps q) = _ from e, hl]
  exact e'.symm

end QOU.Braiding.ColourSwapConjugates
