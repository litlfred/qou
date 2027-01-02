import HeckeTemperleyLieb.MarkovMoveInvariance
import MathlibContrib.LowDimTopology.Braids.BraidHeckeFactor

/-!
# `5₁` and `10₁₃₂` have the same value for every skein functional

It is well known that the torus knot `5₁` and the hyperbolic knot `10₁₃₂` have the same HOMFLY
polynomial. Here `10₁₃₂` is the closure of `σ₀³ σ₁⁻¹ σ₀⁻² σ₁⁻¹ σ₂⁻¹ σ₁ σ₂⁻²` on four strands and `5₁` that of `σ₀⁻⁵` on
two strands. `skein_pair` derives the equality from the skein relation and the Markov moves alone, over every commutative
ring, with both parameters free. So it holds for the closed trace of every fundamental colour, in particular for `V`
and for `W`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.FiveOneTenOneThirtyTwo

open QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
  QOU.Mass.BraidHeckeFactor

variable {R : Type*} [CommRing R]

/-- A Markov-invariant function with the HOMFLY skein relation `u P(σ) - u⁻¹ P(σ⁻¹) = z P(1)`, and the value `d` for a
free strand. -/
structure Skein (P : (Σ n, BraidGroup n) → R) (u u' z d : R) : Prop where
  unit : u * u' = 1
  loop : z * d = u - u'
  markov : ∀ {a b}, MarkovStep a b → P a = P b
  skein : ∀ (n : ℕ) (x : BraidGroup n) (i : Fin n), u * P ⟨n, x * σ i⟩ - u' * P ⟨n, x * (σ i)⁻¹⟩ = z * P ⟨n, x⟩
  free : ∀ (n : ℕ) (x : BraidGroup n), P ⟨n + 1, incl n x⟩ = d * P ⟨n, x⟩

namespace Skein

variable {P : (Σ n, BraidGroup n) → R} {u u' z d : R} (h : Skein P u u' z d)
include h

theorem cyc (n : ℕ) (x y : BraidGroup n) : P ⟨n, x * y⟩ = P ⟨n, y * x⟩ := by
  rw [h.markov (MarkovStep.conj n (x * y) y)]; congr 2; group

/-- Two inverse crossings in a row. -/
theorem inv_inv (n : ℕ) (x : BraidGroup n) (i : Fin n) :
    P ⟨n, x * (σ i)⁻¹ * (σ i)⁻¹⟩ = u ^ 2 * P ⟨n, x⟩ - u * z * P ⟨n, x * (σ i)⁻¹⟩ := by
  have e := h.skein n (x * (σ i)⁻¹) i
  rw [inv_mul_cancel_right] at e
  linear_combination (-u) * e - P ⟨n, x * (σ i)⁻¹ * (σ i)⁻¹⟩ * h.unit

theorem stabInv (n : ℕ) (x : BraidGroup n) : P ⟨n + 1, incl n x * (σ (Fin.last n))⁻¹⟩ = P ⟨n, x⟩ :=
  (h.markov (MarkovStep.stabInv n x)).symm

/-- Two crossings in a row. -/
theorem pos_pos (n : ℕ) (x : BraidGroup n) (i : Fin n) :
    P ⟨n, x * σ i * σ i⟩ = u' ^ 2 * P ⟨n, x⟩ + u' * z * P ⟨n, x * σ i⟩ := by
  have e := h.skein n (x * σ i) i
  rw [mul_inv_cancel_right] at e
  linear_combination u' * e - P ⟨n, x * σ i * σ i⟩ * h.unit

omit [CommRing R] h in
theorem congr {n : ℕ} {x y : BraidGroup n} (e : x = y) : P ⟨n, x⟩ = P ⟨n, y⟩ := by rw [e]

omit h in
/-- The braid relation for inverse crossings. -/
theorem braid_inv {n : ℕ} {p q : BraidGroup n} (e : p * q * p = q * p * q) : q⁻¹ * p⁻¹ * q⁻¹ = p⁻¹ * q⁻¹ * p⁻¹ := by
  have := congrArg Inv.inv e
  simp only [mul_inv_rev, ← mul_assoc] at this
  rw [this]

/-- The word `σ₀³ σ₁⁻¹ σ₀⁻² σ₁⁻¹` on three strands. -/
def head : BraidGroup 2 := σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹

theorem three_strands (t : R) (ht : P ⟨0, 1⟩ = t) :
    P ⟨2, σ 1 * head⟩ = t ∧
    P ⟨2, head⟩ = u ^ 2 * ((u ^ 2 * d - u * z) * P ⟨1, σ 0 ^ 3⟩) - u * z * t ∧
    P ⟨2, (σ 1)⁻¹ * head * (σ 1)⁻¹⟩ = u ^ 2 * (u ^ 2 * ((u ^ 2 * d - u * z) * P ⟨1, σ 0 ^ 3⟩) -
      u * z * (u ^ 2 * P ⟨1, σ 0 ^ 3⟩ - u * z * ((u ^ 2 * d - u * z) * P ⟨1, σ 0 ^ 3⟩))) - u * z * t := by
  have hb : (σ 1 : BraidGroup 2)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ = (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹ := braid_inv (σ_braid_rel (0 : Fin 2) (by decide))
  have i3 : incl 1 (σ 0 ^ 3) = (σ 0 : BraidGroup 2) ^ 3 := by rw [map_pow, incl_σ]; rfl
  have i1 : incl 1 (σ 0) = (σ 0 : BraidGroup 2) := by rw [incl_σ]; rfl
  have c1 : P ⟨1, σ 0⟩ = t := by
    have := h.markov (MarkovStep.stab 0 1)
    rw [map_one, one_mul] at this
    rw [← ht, this]; rfl
  have cm : P ⟨1, (σ 0)⁻¹⟩ = t := by
    have := h.stabInv 0 1
    rw [map_one, one_mul] at this
    rw [← ht, ← this]; rfl
  have r0 : P ⟨2, σ 0 ^ 3⟩ = d * P ⟨1, σ 0 ^ 3⟩ := by rw [← i3]; exact h.free 1 _
  have r1 : P ⟨2, σ 0 ^ 3 * (σ 1)⁻¹⟩ = P ⟨1, σ 0 ^ 3⟩ := by rw [← i3]; exact h.stabInv 1 _
  have r2 := h.inv_inv 2 (σ 0 ^ 3) 1
  have r3 := h.inv_inv 2 (σ 0 ^ 3 * (σ 1)⁻¹) 1
  have r4 := h.inv_inv 2 (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 1)⁻¹) 1
  have s1 : P ⟨2, σ 0 * (σ 1)⁻¹⟩ = t := by
    have := h.stabInv 1 (σ 0)
    rw [i1] at this; rw [← c1, ← this]; rfl
  have sm : P ⟨2, (σ 0)⁻¹ * (σ 1)⁻¹⟩ = t := by
    have := h.stabInv 1 (σ 0)⁻¹
    rw [map_inv, i1] at this; rw [← cm, ← this]; rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [h.cyc, ← s1, head, congr (P := P) (show σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ * σ 1 =
      (σ 0 * (σ 0 * σ 0 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹) : BraidGroup 2) by rw [pow_three]; group), h.cyc]
    rw [congr (P := P) (show (σ 0 * σ 0 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * σ 0 : BraidGroup 2) =
      (σ 0 * σ 0 * (σ 1)⁻¹) * (σ 0)⁻¹ by group), h.cyc]
    exact congr (P := P) (by group)
  · have e1 := h.inv_inv 2 ((σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹) 0
    have e2 : P ⟨2, head⟩ = P ⟨2, (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹⟩ := by
      rw [head, h.cyc]; exact congr (P := P) (by group)
    have e3 : P ⟨2, (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹⟩ = P ⟨2, σ 0 ^ 3 * (σ 1)⁻¹ * (σ 1)⁻¹⟩ := by
      rw [mul_assoc, h.cyc]
    have e4 : P ⟨2, (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹⟩ = t := by
      rw [congr (P := P) (show ((σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ : BraidGroup 2) = (σ 1)⁻¹ * (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹) by group),
        h.cyc, congr (P := P) (show (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ : BraidGroup 2) =
          σ 0 ^ 3 * ((σ 1)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹) by group), hb,
        congr (P := P) (show (σ 0 ^ 3 * ((σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹) : BraidGroup 2) = (σ 0 ^ 2 * (σ 1)⁻¹) * (σ 0)⁻¹ by group), h.cyc, ← s1]
      exact congr (P := P) (by group)
    rw [e2, e1, e3, e4, r2, r0, r1]; ring
  · have e1 := h.inv_inv 2 ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹) 0
    have e2 : P ⟨2, (σ 1)⁻¹ * head * (σ 1)⁻¹⟩ =
        P ⟨2, (σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹⟩ := by
      rw [congr (P := P) (show ((σ 1)⁻¹ * head * (σ 1)⁻¹ : BraidGroup 2) =
        (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * ((σ 1)⁻¹ * (σ 1)⁻¹) by rw [head]; group), h.cyc]
      exact congr (P := P) (by group)
    have e3 : P ⟨2, (σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹⟩ =
        P ⟨2, σ 0 ^ 3 * (σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹⟩ := by
      rw [congr (P := P) (show ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ : BraidGroup 2) =
        ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹) * (σ 0 ^ 3 * (σ 1)⁻¹) by group), h.cyc]
      exact congr (P := P) (by group)
    have e4 : P ⟨2, (σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹⟩ = t := by
      rw [congr (P := P) (show ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹ * σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ : BraidGroup 2) =
          ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹) * (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹) by group), h.cyc,
        congr (P := P) (show (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * ((σ 1)⁻¹ * (σ 1)⁻¹ * (σ 1)⁻¹) : BraidGroup 2) =
          σ 0 ^ 3 * ((σ 1)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹) * (σ 1)⁻¹ * (σ 1)⁻¹ by group), hb,
        congr (P := P) (show (σ 0 ^ 3 * ((σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹) * (σ 1)⁻¹ * (σ 1)⁻¹ : BraidGroup 2) =
          σ 0 ^ 2 * ((σ 1)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹) * (σ 1)⁻¹ by group), hb,
        congr (P := P) (show (σ 0 ^ 2 * ((σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹) * (σ 1)⁻¹ : BraidGroup 2) =
          σ 0 * ((σ 1)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹) by group), hb,
        congr (P := P) (show (σ 0 * ((σ 0)⁻¹ * (σ 1)⁻¹ * (σ 0)⁻¹) : BraidGroup 2) = (σ 1)⁻¹ * (σ 0)⁻¹ by group), h.cyc, sm]
    rw [e2, e1, e3, e4, r4, r3, r2, r0, r1]; ring

/-- **`5₁` and `10₁₃₂` have the same value**, for every skein functional over every commutative ring. -/
theorem skein_pair :
    P ⟨3, σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹ * σ 1 * (σ 2)⁻¹ * (σ 2)⁻¹⟩ =
      P ⟨1, (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹⟩ := by
  obtain ⟨X, Y, W⟩ := h.three_strands _ rfl
  have hb : (σ 2 : BraidGroup 3)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹ = (σ 1)⁻¹ * (σ 2)⁻¹ * (σ 1)⁻¹ := braid_inv (σ_braid_rel (1 : Fin 3) (by decide))
  have j1 : incl 2 (σ 1) = (σ 1 : BraidGroup 3) := by rw [incl_σ]; rfl
  have j0 : incl 2 (σ 0) = (σ 0 : BraidGroup 3) := by rw [incl_σ]; rfl
  have jh : incl 2 head = (σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ : BraidGroup 3) := by
    simp only [head, map_mul, map_inv, map_pow, j0, j1]
  have st : ∀ x : BraidGroup 2, P ⟨3, incl 2 x * (σ 2)⁻¹⟩ = P ⟨2, x⟩ := fun x => h.stabInv 2 x
  rw [← jh]
  have a1 := h.inv_inv 3 (incl 2 head * (σ 2)⁻¹ * σ 1) 2
  have a2 : P ⟨3, incl 2 head * (σ 2)⁻¹ * σ 1⟩ = P ⟨0, 1⟩ := by
    rw [h.cyc, ← X, ← st, map_mul, j1]; exact congr (P := P) (by group)
  have a3 := h.skein 3 ((σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹) 1
  have a4 : P ⟨3, incl 2 head * (σ 2)⁻¹ * σ 1 * (σ 2)⁻¹⟩ = P ⟨3, (σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹ * σ 1⟩ := by
    rw [h.cyc]; exact congr (P := P) (by group)
  have a5 : P ⟨3, (σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹ * (σ 1)⁻¹⟩ = P ⟨2, (σ 1)⁻¹ * head * (σ 1)⁻¹⟩ := by
    rw [congr (P := P) (show ((σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹ * (σ 1)⁻¹ : BraidGroup 3) =
        (σ 2)⁻¹ * (incl 2 head * (σ 2)⁻¹ * (σ 1)⁻¹) by group), h.cyc,
      congr (P := P) (show (incl 2 head * (σ 2)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹ : BraidGroup 3) =
        incl 2 head * ((σ 2)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹) by group), hb,
      congr (P := P) (show (incl 2 head * ((σ 1)⁻¹ * (σ 2)⁻¹ * (σ 1)⁻¹) : BraidGroup 3) =
        (incl 2 head * (σ 1)⁻¹ * (σ 2)⁻¹) * (σ 1)⁻¹ by group), h.cyc, ← st, map_mul, map_mul, map_inv, j1]
    exact congr (P := P) (by group)
  have a6 : P ⟨3, (σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹⟩ = P ⟨3, incl 2 head * (σ 2)⁻¹ * (σ 2)⁻¹⟩ := by rw [mul_assoc, h.cyc]
  have a7 := h.inv_inv 3 (incl 2 head) 2
  have a8 := h.free 2 head
  -- two strands
  have c1 : P ⟨1, σ 0⟩ = P ⟨0, 1⟩ := by
    have := h.markov (MarkovStep.stab 0 1)
    rw [map_one, one_mul] at this; rw [this]; rfl
  have cm : P ⟨1, (σ 0)⁻¹⟩ = P ⟨0, 1⟩ := by
    have := h.stabInv 0 1
    rw [map_one, one_mul] at this; rw [← this]; rfl
  have c0 : P ⟨1, 1⟩ = d * P ⟨0, 1⟩ := by have := h.free 0 1; rwa [map_one] at this
  have b2 := h.pos_pos 1 1 0
  have b3 := h.pos_pos 1 (σ 0) 0
  have b3' : P ⟨1, σ 0 ^ 3⟩ = P ⟨1, σ 0 * σ 0 * σ 0⟩ := congr (P := P) (by rw [pow_three, mul_assoc])
  have m2 := h.inv_inv 1 1 0
  have m3 := h.inv_inv 1 (σ 0)⁻¹ 0
  have m4 := h.inv_inv 1 ((σ 0)⁻¹ * (σ 0)⁻¹) 0
  have m5 := h.inv_inv 1 ((σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹) 0
  rw [one_mul] at b2 m2
  have a9 : P ⟨3, incl 2 head * (σ 2)⁻¹ * σ 1 * (σ 2)⁻¹⟩ =
      u' ^ 2 * P ⟨2, (σ 1)⁻¹ * head * (σ 1)⁻¹⟩ + u' * z * (u ^ 2 * (d * P ⟨2, head⟩) - u * z * P ⟨2, head⟩) := by
    rw [a5, a6, a7, a8, st] at a3
    rw [a4]
    linear_combination u' * a3 - P ⟨3, (σ 2)⁻¹ * incl 2 head * (σ 2)⁻¹ * σ 1⟩ * h.unit
  rw [a1, a2, a9, W, Y, b3', b3, b2, m5, m4, m3, m2, c1, cm, c0]
  linear_combination P ⟨0, 1⟩ * (-d ^ 3 * u ^ 6 * u' ^ 3 * z ^ 3 - d ^ 3 * u ^ 5 * u' ^ 2 * z ^ 3 - d ^ 3 * u ^ 4 * u' * z ^ 3 - d ^ 3 *
      u ^ 3 * z ^ 3 - d ^ 2 * u ^ 6 * u' ^ 4 * z ^ 4 - d ^ 2 * u ^ 6 * u' ^ 4 * z ^ 2 - d ^ 2 * u ^ 6 * u' ^ 2
      * z ^ 4 - d ^ 2 * u ^ 6 * u' ^ 2 * z ^ 2 + d ^ 2 * u ^ 5 * u' ^ 3 * z ^ 4 - d ^ 2 * u ^ 5 * u' ^ 3 * z ^
      2 - d ^ 2 * u ^ 5 * u' * z ^ 4 - d ^ 2 * u ^ 5 * u' * z ^ 2 + d ^ 2 * u ^ 4 * u' ^ 2 * z ^ 4 - d ^ 2 * u
      ^ 4 * u' ^ 2 * z ^ 2 - d ^ 2 * u ^ 4 * z ^ 4 - d ^ 2 * u ^ 4 * z ^ 2 + d ^ 2 * u ^ 3 * u' * z ^ 4 - d ^
      2 * u ^ 3 * u' * z ^ 2 + d ^ 2 * u ^ 2 * z ^ 4 - d * u ^ 6 * u' ^ 3 * z ^ 5 - 2 * d * u ^ 6 * u' ^ 3 * z
      ^ 3 - d * u ^ 6 * u' ^ 3 * z + d * u ^ 5 * u' ^ 4 * z ^ 5 + 2 * d * u ^ 5 * u' ^ 4 * z ^ 3 + d * u ^ 5 *
      u' ^ 2 * z ^ 5 - d * u ^ 5 * u' ^ 2 * z + 2 * d * u ^ 4 * u' ^ 3 * z ^ 3 + d * u ^ 4 * u' * z ^ 5 - d *
      u ^ 4 * u' * z + 2 * d * u ^ 3 * u' ^ 2 * z ^ 3 + d * u ^ 3 * z ^ 5 + 2 * d * u ^ 3 * z ^ 3 + d * u ^ 3
      * z + 2 * d * u ^ 2 * u' * z ^ 3 + d * u * z ^ 3 + u ^ 5 * u' ^ 3 * z ^ 6 + 3 * u ^ 5 * u' ^ 3 * z ^ 4 +
      2 * u ^ 5 * u' ^ 3 * z ^ 2 + 2 * u ^ 4 * u' ^ 2 * z ^ 4 + 2 * u ^ 4 * u' ^ 2 * z ^ 2 + 2 * u ^ 3 * u' *
      z ^ 4 + 2 * u ^ 3 * u' * z ^ 2 - u ^ 2 * z ^ 2 - u ^ 2 + u * u' * z ^ 2) * h.unit +
    P ⟨0, 1⟩ * (-d ^ 2 * u ^ 3 * z ^ 2 - d * u ^ 4 * z ^ 3 - 2 * d * u ^ 4 * z + d * u ^ 2 * z ^ 3 + u ^ 3 * z ^ 4 + 3 *
      u ^ 3 * z ^ 2 + u ^ 3 + u * z ^ 2) * h.loop

/-- **The common value**, as a multiple of the value of the unknot. It follows from the five
crossings of `5₁` on two strands. -/
theorem skein_value :
    P ⟨3, σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹ * σ 1 * (σ 2)⁻¹ *
        (σ 2)⁻¹⟩ =
      u ^ 4 * (3 - 2 * u ^ 2 + (4 - u ^ 2) * z ^ 2 + z ^ 4) * P ⟨0, 1⟩ := by
  have p1 : P ⟨1, (σ 0)⁻¹⟩ = P ⟨0, 1⟩ := by
    have e := h.stabInv 0 1
    rw [map_one, one_mul] at e
    exact e
  have p0 : P ⟨1, 1⟩ = d * P ⟨0, 1⟩ := by
    have e := h.free 0 1
    rwa [map_one] at e
  have p2 := h.inv_inv 1 1 0
  rw [one_mul, p0, p1] at p2
  have p3 := h.inv_inv 1 (σ 0)⁻¹ 0
  rw [p1, p2] at p3
  have p4 := h.inv_inv 1 ((σ 0)⁻¹ * (σ 0)⁻¹) 0
  rw [p2, p3] at p4
  have p5 := h.inv_inv 1 ((σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹) 0
  rw [p3, p4] at p5
  rw [h.skein_pair, p5]
  linear_combination P ⟨0, 1⟩ * (-u ^ 5 * z ^ 2 - 2 * u ^ 5) * h.loop +
    P ⟨0, 1⟩ * (u ^ 4 * z ^ 2 + 2 * u ^ 4) * h.unit

end Skein

/-! ### The Markov trace of the Hecke algebras is such a functional -/

section Hecke

open QOU.MathlibExt.Braid QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {A : Type*} [Ring A] [Algebra R A] (T : MarkovTrace R A) [BraidedTower T] {s t : Rˣ} {h : R}

/-- **The normalised Markov trace satisfies the skein relation**, when the generators are quadratic: `g - g⁻¹ = h`. -/
theorem skein_normTr (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv) (h1 : T.tr 1 = 1)
    (hq : ∀ i, T.g i - T.ginv i = h • 1) :
    Skein (normTr T s t) ((s * t⁻¹ : Rˣ) : R) ((t * s⁻¹ : Rˣ) : R) h ((s⁻¹ * t⁻¹ : Rˣ) : R) where
  unit := by rw [← Units.val_mul]; simp
  loop := by
    have e := congrArg T.tr (hq 0)
    have m1 := T.markov 0 1 (one_mem _)
    have m2 := T.markov_inv 0 1 (one_mem _)
    rw [one_mul, h1, mul_one, ← hs] at m1
    rw [one_mul, h1, mul_one, ← ht] at m2
    rw [map_sub, map_smul, h1, m1, m2, smul_eq_mul, mul_one] at e
    have hs' := s.mul_inv
    have ht' := t.mul_inv
    simp only [Units.val_mul]
    linear_combination (-(s⁻¹ : Rˣ) * (t⁻¹ : Rˣ) : R) * e + (s : R) * (t⁻¹ : Rˣ) * hs' - (t : R) * (s⁻¹ : Rˣ) * ht'
  markov := normTr_step T hs ht
  skein n x i := by
    have e : T.tr (rep T n (x * σ i) : A) - T.tr (rep T n (x * (σ i)⁻¹) : A) = h * T.tr (rep T n x : A) := by
      rw [map_mul, map_mul, map_inv, rep_σ, Units.val_mul, Units.val_mul, ← map_sub, ← mul_sub]
      change T.tr (_ * (T.g i - T.ginv i)) = _
      rw [hq, mul_smul_comm, mul_one, map_smul, smul_eq_mul]
    have e1 : ∀ a b : ℤ, (s * t⁻¹ * (s ^ (-(a + (b + 1))) * t ^ (-(a - (b + 1)))) : Rˣ) = s ^ (-(a + b)) * t ^ (-(a - b)) := by
      intro a b
      rw [show -(a + (b + 1)) = -(a + b) + -1 by ring, show -(a - (b + 1)) = -(a - b) + 1 by ring, zpow_add, zpow_add]
      simp only [zpow_neg_one, zpow_one]; rw [mul_mul_mul_comm]
      rw [mul_comm s, inv_mul_cancel_right, mul_comm t⁻¹, mul_inv_cancel_right]
    have e2 : ∀ a b : ℤ, (t * s⁻¹ * (s ^ (-(a + (b + -1))) * t ^ (-(a - (b + -1)))) : Rˣ) = s ^ (-(a + b)) * t ^ (-(a - b)) := by
      intro a b
      rw [show -(a + (b + -1)) = -(a + b) + 1 by ring, show -(a - (b + -1)) = -(a - b) + -1 by ring, zpow_add, zpow_add]
      simp only [zpow_neg_one, zpow_one]
      rw [mul_comm t, mul_mul_mul_comm, mul_comm s⁻¹, mul_inv_cancel_right, mul_comm t, inv_mul_cancel_right]
    simp only [normTr, writhe_mul, writhe_inv, writhe_σ]
    rw [← mul_assoc, ← mul_assoc, ← Units.val_mul, ← Units.val_mul, e1, e2, ← mul_sub, e]
    ring
  free n x := by
    have e1 : ∀ a b : ℤ, (s ^ (-(a + 1 + b)) * t ^ (-(a + 1 - b)) : Rˣ) = s⁻¹ * t⁻¹ * (s ^ (-(a + b)) * t ^ (-(a - b))) := by
      intro a b
      rw [show -(a + 1 + b) = -1 + -(a + b) by ring, show -(a + 1 - b) = -1 + -(a - b) by ring, zpow_add, zpow_add,
        zpow_neg_one, zpow_neg_one, mul_mul_mul_comm]
    simp only [normTr, writhe_incl, rep_incl]
    rw [Nat.cast_succ, e1, Units.val_mul _ (_ * _), mul_assoc]

/-- **`5₁` and `10₁₃₂` have the same normalised Markov trace**, with both parameters of the Hecke algebra free. -/
theorem normTr_pair (hs : (s : R) ^ 2 = T.z) (ht : (t : R) ^ 2 = T.zinv) (h1 : T.tr 1 = 1)
    (hq : ∀ i, T.g i - T.ginv i = h • 1) :
    normTr T s t ⟨3, σ 0 ^ 3 * (σ 1)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 1)⁻¹ * (σ 2)⁻¹ * σ 1 * (σ 2)⁻¹ * (σ 2)⁻¹⟩ =
      normTr T s t ⟨1, (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹ * (σ 0)⁻¹⟩ :=
  (skein_normTr T hs ht h1 hq).skein_pair

end Hecke

end BraidKnotOctonion.FiveOneTenOneThirtyTwo
