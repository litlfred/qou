import CompactQuantumMetrics.FourDCalculus.LeviCivita

set_option autoImplicit false

/-!
# No strict Levi-Civita connection
-/

namespace QOU.FourDCalculus

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

local notation "p" => ((q⁻¹ : Rˣ) : R)

theorem strict_eq1 {A B C D : R}
    (hs : Strict (capcap q) (conn q (tau q A B C D)) (tau q A B C D)) :
    A * D = 1 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h1 := hs (sg (𝟏, 𝟎)) (sg (𝟎, 𝟏)) (𝟎, 𝟏)
  rw [capcap_table, capcap_table] at h1
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, sg] at h1
  grind

theorem strict_eq2 {A B C D : R}
    (hs : Strict (capcap q) (conn q (tau q A B C D)) (tau q A B C D)) :
    A * B + C * D = (q + p) * (B * C) := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h1 := hs (sg (𝟏, 𝟎)) (sg (𝟎, 𝟎)) (𝟎, 𝟎)
  rw [capcap_table, capcap_table] at h1
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, sg] at h1
  grind

theorem strict_eq4 {A B C D : R}
    (hs : Strict (capcap q) (conn q (tau q A B C D)) (tau q A B C D)) :
    A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2 - (q + p) * ((A + D) * (B + C)) + (q + p) ^ 2 * (A * D) = 0 := by
  have h : (q : R) * p = 1 := q.mul_inv
  have h1 := hs (sg (𝟏, 𝟎)) (sg (𝟏, 𝟎)) (𝟏, 𝟎)
  rw [capcap_table, capcap_table] at h1
  simp [conn_apply, thL_apply, thR_apply, tau, pairs_apply, mid_apply, cup, sg] at h1
  grind

/-- A torsion-free strict Levi-Civita connection forces a polynomial equation on `d = [2]_q`. -/
theorem strict_poly {A B C D : R}
    (hs : Strict (capcap q) (conn q (tau q A B C D)) (tau q A B C D))
    (ht : TorsionFree q (conn q (tau q A B C D))) :
    ((q : R) + p) ^ 2 * ((q + p) ^ 2 + 2) * ((q + p) ^ 2 - 2) * ((q + p) ^ 2 - 4) = 0 := by
  obtain ⟨rfl, hA⟩ := (torsion_iff A B C D).1 ht
  have e1 := strict_eq1 q hs
  have e2 := strict_eq2 q hs
  have e4 := strict_eq4 q hs
  clear hs ht
  generalize (q : R) + p = d at *
  have b1 : B * D = B := by linear_combination e2 - B * hA
  have b2 : A * B = B := by linear_combination B * e1 - A * b1
  have b3 : d * B ^ 2 = 2 * B := by linear_combination b2 - B * hA
  have b4 : D = A := by linear_combination (D - 1) * hA + d * b1 - e1
  have b5 : A ^ 2 = 1 := by linear_combination e1 - A * b4
  have b6 : 2 + 2 * B ^ 2 - 4 * d * B + d ^ 2 = 0 := by
    rw [b4] at e4; linear_combination e4 - (2 + d ^ 2) * b5 + 4 * d * b2
  have x2 : (d * B) ^ 2 = 2 * (d * B) := by linear_combination d * b3
  have b7 : 4 * (d * B) * (d ^ 2 - 1) = d ^ 2 * (d ^ 2 + 2) := by
    linear_combination -d ^ 2 * b6 + 2 * x2
  linear_combination (-(d ^ 2 * (d ^ 2 + 2)) - 4 * (d * B) * (d ^ 2 - 1) + 8 * (d ^ 2 - 1)) * b7 +
    16 * (d ^ 2 - 1) ^ 2 * x2

theorem tau_neg (t : V × V → R) (x : V × V) :
    tau q (-1) 0 0 (-1) t x = -t x - capcap q t * mid q (q : R) (cc q) x := by
  have h1 := congrFun (tau_rank_one q t) x
  have h2 : tau q (-1) 0 0 (-1) t = (-1 : R) • t - tau q 0 0 0 1 t := by
    have : pairs q (-1 : R) 0 0 (-1) (mid q p t) =
        (-1 : R) • mid q p t - pairs q 0 0 0 1 (mid q p t) := by
      funext y; simp only [pairs_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    simp only [tau, LinearMap.comp_apply, this, map_sub, map_smul, mid_mid]
  rw [h2, Pi.sub_apply, h1, ginv]; simp

/-- The factor `[2]_q² + 2` in `strict_poly` cannot be dropped: if `[2]_q² = -2`, then the
connection with braiding `-(1 + cup cap ⊗ cup cap)` is torsion-free and strictly compatible with
the central metric. -/
theorem strict_neg_two (hd : ((q : R) + p) ^ 2 + 2 = 0) :
    Strict (capcap q) (conn q (tau q (-1) 0 0 (-1))) (tau q (-1 : R) 0 0 (-1)) ∧
      TorsionFree q (conn q (tau q (-1) 0 0 (-1))) := by
  have h : (q : R) * p = 1 := q.mul_inv
  refine ⟨?_, (torsion_iff _ _ _ _).2 ⟨rfl, by ring⟩⟩
  rintro v w ⟨a, b⟩
  rw [capcap_table, capcap_table]
  simp only [conn_apply, Pi.sub_apply, thL_apply, thR_apply, tau_neg]
  cases a <;> cases b <;> simp [capcap_table, mid_apply, cup, cc, thR_apply] <;> grind

end QOU.FourDCalculus
