import CompactQuantumMetrics.FourDCalculus.Commutant

set_option autoImplicit false

/-!
# Every morphism `V ⊗ V → V ⊗ V` is `tau A B C D`

The entry relations given by `u 0 1` and `u 1 0`, and the classification `hom_VV`.
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] {q : Rˣ} {T : (V × V → R) →ₗ[R] (V × V → R)}

local notation "p" => ((q⁻¹ : Rˣ) : R)

section
attribute [local irreducible] frame mid actVV

/-- The relation given by `u 0 1` on the first pair. -/
theorem frame_first (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T)
    (a c b' b : P) (hb : ones b' = ones b) :
    Fr q (sg c) (𝟎, 𝟏) * frame q T (sg ((𝟎, 𝟏), b)) (a, b') +
      Fr q (sg c) (𝟏, 𝟎) * frame q T (sg ((𝟏, 𝟎), b)) (a, b') +
      Fr q (sg c) (𝟏, 𝟏) * frame q T (sg ((𝟏, 𝟏), b)) (a, b') =
      Fr q (fun x => frame q T (sg (c, b)) (x, b')) a := by
  have h := congrFun ((congrArg (frame q T) (single01 c b)).symm.trans
    (frame_comm hT 𝟎 𝟏 (sg (c, b)))) (a, b')
  rw [frame_act01, hb] at h
  simp only [map_smul, map_add, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at h
  have hp : (pw q (ones b) * pw q (-ones b) : R) = 1 := by rw [← pw_add]; simp [pw]
  refine sub_eq_zero.mp (hq.sub ?_)
  linear_combination pw q (ones b) * h - (q - p) *
    (Fr q (sg c) (𝟎, 𝟏) * frame q T (sg ((𝟎, 𝟏), b)) (a, b') +
      Fr q (sg c) (𝟏, 𝟎) * frame q T (sg ((𝟏, 𝟎), b)) (a, b') +
      Fr q (sg c) (𝟏, 𝟏) * frame q T (sg ((𝟏, 𝟏), b)) (a, b') -
      Fr q (fun x => frame q T (sg (c, b)) (x, b')) a) * hp

theorem frame_second (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T)
    (a c b' b : P) (hb : ones b' = ones b) :
    Er q (sg c) (𝟎, 𝟎) * frame q T (sg (b, (𝟎, 𝟎))) (b', a) +
      Er q (sg c) (𝟎, 𝟏) * frame q T (sg (b, (𝟎, 𝟏))) (b', a) +
      Er q (sg c) (𝟏, 𝟎) * frame q T (sg (b, (𝟏, 𝟎))) (b', a) =
      Er q (fun x => frame q T (sg (b, c)) (b', x)) a := by
  have h := congrFun ((congrArg (frame q T) (single10 c b)).symm.trans
    (frame_comm hT 𝟏 𝟎 (sg (b, c)))) (b', a)
  rw [frame_act10, hb] at h
  simp only [map_smul, map_add, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at h
  have hp : (pw q (-ones b) * pw q (ones b) : R) = 1 := by rw [← pw_add]; simp [pw]
  refine sub_eq_zero.mp (hq.sub ?_)
  linear_combination -pw q (-ones b) * h - (q - p) *
    (Er q (sg c) (𝟎, 𝟎) * frame q T (sg (b, (𝟎, 𝟎))) (b', a) +
      Er q (sg c) (𝟎, 𝟏) * frame q T (sg (b, (𝟎, 𝟏))) (b', a) +
      Er q (sg c) (𝟏, 𝟎) * frame q T (sg (b, (𝟏, 𝟎))) (b', a) -
      Er q (fun x => frame q T (sg (b, c)) (b', x)) a) * hp

/-- First pair: the entries of a morphism are `1` and `cup cap` with coefficients read off at two
entries. -/
theorem frame_left (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T)
    (a c b' b : P) : frame q T (sg (c, b)) (a, b') =
      frame q T (sg ((𝟎, 𝟎), b)) ((𝟎, 𝟎), b') * (if a = c then 1 else 0) +
        frame q T (sg ((𝟎, 𝟏), b)) ((𝟏, 𝟎), b') * ee q a c := by
  by_cases hb : ones b' = ones b
  · refine pair_lower hq (fun a c => frame q T (sg (c, b)) (a, b'))
      (fun l k h => frame_zero hq hT _ _ (Or.inl h)) ?_ ?_ ?_ ?_ a c
    · have := frame_first hq hT (𝟎, 𝟏) (𝟎, 𝟎) b' b hb
      simp [Fr, sg] at this; linear_combination -this
    · have := frame_first hq hT (𝟏, 𝟎) (𝟎, 𝟎) b' b hb
      simp [Fr, sg] at this; linear_combination -this
    · have := frame_first hq hT (𝟏, 𝟏) (𝟎, 𝟏) b' b hb
      simp [Fr, sg] at this; linear_combination -this
    · have := frame_first hq hT (𝟏, 𝟏) (𝟏, 𝟎) b' b hb
      simp [Fr, sg] at this; linear_combination -this
  · rw [frame_zero hq hT _ _ (Or.inr hb), frame_zero hq hT _ _ (Or.inr hb),
      frame_zero hq hT _ _ (Or.inr hb)]
    ring

theorem frame_right (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T)
    (a c b' b : P) : frame q T (sg (b, c)) (b', a) =
      frame q T (sg (b, (𝟎, 𝟎))) (b', (𝟎, 𝟎)) * (if a = c then 1 else 0) +
        frame q T (sg (b, (𝟎, 𝟏))) (b', (𝟏, 𝟎)) * ee q a c := by
  by_cases hb : ones b' = ones b
  · refine pair_raise hq (fun a c => frame q T (sg (b, c)) (b', a))
      (fun l k h => frame_zero hq hT _ _ (Or.inr h)) ?_ ?_ ?_ ?_ a c
    · have := frame_second hq hT (𝟎, 𝟏) (𝟏, 𝟏) b' b hb
      simp [Er, sg] at this; linear_combination -this
    · have := frame_second hq hT (𝟏, 𝟎) (𝟏, 𝟏) b' b hb
      simp [Er, sg] at this; linear_combination -this
    · have := frame_second hq hT (𝟎, 𝟎) (𝟎, 𝟏) b' b hb
      simp [Er, sg] at this; linear_combination -this
    · have := frame_second hq hT (𝟎, 𝟎) (𝟏, 𝟎) b' b hb
      simp [Er, sg] at this; linear_combination -this
  · rw [frame_zero hq hT _ _ (Or.inl hb), frame_zero hq hT _ _ (Or.inl hb),
      frame_zero hq hT _ _ (Or.inl hb)]
    ring

end

theorem pairs_sg (A B C D : R) (l k : P × P) : pairs q A B C D (sg k) l =
    A * ((if l.1 = k.1 then 1 else 0) * (if l.2 = k.2 then 1 else 0)) +
      B * (ee q l.1 k.1 * (if l.2 = k.2 then 1 else 0)) +
      C * ((if l.1 = k.1 then 1 else 0) * ee q l.2 k.2) + D * (ee q l.1 k.1 * ee q l.2 k.2) := by
  obtain ⟨a, b⟩ := l; obtain ⟨c, d⟩ := k
  have hs : ∀ x y : P, (sg (c, d) : P × P → R) (x, y) = sg c x * sg d y := by
    intro x y; by_cases h1 : x = c <;> by_cases h2 : y = d <;> simp [sg, h1, h2]
  have he : ∀ x y : P, ee q x y = cup q x * (sg y (𝟏, 𝟎) - p * sg y (𝟎, 𝟏)) := by
    rintro x ⟨y1, y2⟩; cases y1 <;> cases y2 <;> simp [ee, sg]
  have hd : ∀ x y : P, (if x = y then (1 : R) else 0) = sg y x := fun x y => rfl
  simp only [pairs_apply, hs, he, hd]
  ring

theorem frame_eq (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T) :
    ∃ A B C D : R, ∀ t, frame q T t = pairs q A B C D t := by
  refine ⟨frame q T (sg ((𝟎, 𝟎), (𝟎, 𝟎))) ((𝟎, 𝟎), (𝟎, 𝟎)),
    frame q T (sg ((𝟎, 𝟏), (𝟎, 𝟎))) ((𝟏, 𝟎), (𝟎, 𝟎)),
    frame q T (sg ((𝟎, 𝟎), (𝟎, 𝟏))) ((𝟎, 𝟎), (𝟏, 𝟎)),
    frame q T (sg ((𝟎, 𝟏), (𝟎, 𝟏))) ((𝟏, 𝟎), (𝟏, 𝟎)), fun t => ?_⟩
  funext y
  rw [apply_sum (frame q T), apply_sum (pairs q _ _ _ _)]
  refine Finset.sum_congr rfl fun x _ => congrArg _ ?_
  obtain ⟨a, b'⟩ := y; obtain ⟨c, b⟩ := x
  rw [pairs_sg, frame_left hq hT a c b' b, frame_right hq hT b' b (𝟎, 𝟎) (𝟎, 𝟎),
    frame_right hq hT b' b (𝟏, 𝟎) (𝟎, 𝟏)]
  ring

/-- **Morphisms of bicovariant bimodules `V ⊗ V → V ⊗ V`.** If no `qⁿ - 1` is a zero divisor,
they all lie in the four-parameter family `tau`. -/
theorem hom_VV (hq : Generic q) (hT : IsHom q (actVV q) (coVV q) (actVV q) (coVV q) T) :
    ∃ A B C D : R, T = tau q A B C D := by
  obtain ⟨A, B, C, D, h⟩ := frame_eq hq hT
  refine ⟨A, B, C, D, LinearMap.ext fun t => ?_⟩
  have := h (mid q p t)
  simp only [frame, LinearMap.comp_apply, mid_mid] at this
  rw [tau, LinearMap.comp_apply, LinearMap.comp_apply, ← this, mid_mid]

end QOU.FourDCalculus
