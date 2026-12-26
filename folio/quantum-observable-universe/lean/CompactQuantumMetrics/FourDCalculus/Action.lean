import CompactQuantumMetrics.FourDCalculus.TwoForms
import CompactQuantumMetrics.FourDCalculus.Coaction

set_option autoImplicit false

/-!
# The family `tau` consists of morphisms

`tau_hom`: every `tau A B C D` commutes with the action and the coaction. With `hom_VV` this makes
the morphisms `V ⊗ V → V ⊗ V` exactly the four-parameter family `tau` (`hom_VV_iff`).
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

theorem frame_act00 (t : P × P → R) (a b : P) :
    mid q p (actVV q 𝟎 𝟎 (mid q (q : R) t)) (a, b) = pw q (ones b - ones a) * t (a, b) -
      (q - p) ^ 2 * Fr q (fun x => Er q (fun y => t (x, y)) b) a := by
  have h : (q : R) * p = 1 := q.mul_inv
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [mid_apply, cup, actVV, actT_apply, tmap_apply, actV_apply, Fr, Er, ones, pw_zero,
      pw_one, pw_two, pw_neg_one, pw_neg_two] <;> grind

/-- The action in the separated frame. -/
def frameAct (i j : E) (t : P × P → R) : P × P → R := fun x =>
  match i, j with
  | 𝟎, 𝟎 => pw q (ones x.2 - ones x.1) * t x -
      (q - p) ^ 2 * Fr q (fun a => Er q (fun b => t (a, b)) x.2) x.1
  | 𝟎, 𝟏 => (q - p) * (pw q (-ones x.2) * Fr q (fun a => t (a, x.2)) x.1)
  | 𝟏, 𝟎 => (q - p) * (-(pw q (ones x.1) * Er q (fun b => t (x.1, b)) x.2))
  | 𝟏, 𝟏 => pw q (ones x.1 - ones x.2) * t x

theorem frame_act (i j : E) (t : P × P → R) :
    mid q p (actVV q i j (mid q (q : R) t)) = frameAct q i j t := by
  funext ⟨a, b⟩
  cases i <;> cases j
  exacts [frame_act00 q t a b, frame_act01 q t a b, frame_act10 q t a b, frame_act11 q t a b]

theorem pairs_frameAct (A B C D : R) (i j : E) (t : P × P → R) :
    pairs q A B C D (frameAct q i j t) = frameAct q i j (pairs q A B C D t) := by
  have h : (q : R) * p = 1 := q.mul_inv
  funext ⟨⟨a1, a2⟩, ⟨b1, b2⟩⟩
  cases i <;> cases j <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;>
    simp [pairs_apply, frameAct, cup, Fr, Er, ones, pw_zero, pw_one, pw_two, pw_neg_one,
      pw_neg_two] <;> grind

theorem tau_act (A B C D : R) (i j : E) (t : V × V → R) :
    tau q A B C D (actVV q i j t) = actVV q i j (tau q A B C D t) := by
  have h1 : mid q p (actVV q i j t) = frameAct q i j (mid q p t) := by
    rw [← frame_act, mid_mid]
  have h2 : ∀ s, mid q (q : R) (frameAct q i j s) = actVV q i j (mid q (q : R) s) := fun s => by
    rw [← frame_act, mid_mid]
  simp only [tau, LinearMap.comp_apply, h1, pairs_frameAct, h2]

theorem tau_hom (A B C D : R) :
    IsHom q (actVV q) (coVV q) (actVV q) (coVV q) (tau q A B C D) :=
  ⟨fun i j v => tau_act q A B C D i j v, colin_tau A B C D⟩

variable {q} in
/-- **The morphisms `V ⊗ V → V ⊗ V` are the maps `tau A B C D`.** -/
theorem hom_VV_iff (hq : Generic q) (T : (V × V → R) →ₗ[R] (V × V → R)) :
    IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T ↔ ∃ A B C D : R, T = tau q A B C D :=
  ⟨hom_VV hq, by rintro ⟨A, B, C, D, rfl⟩; exact tau_hom q A B C D⟩

end QOU.FourDCalculus
