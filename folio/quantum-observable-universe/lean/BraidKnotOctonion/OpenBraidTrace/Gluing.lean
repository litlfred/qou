import BraidKnotOctonion.OpenBraidTrace.Fan
import QOU.MassTheory.NeumannZagierBloch
import QOU.MassTheory.TriangulationBlochClass

/-!
# The shapes solve the equations of `RⁿL`

`bundleSolution`: for every `n ≥ 3` the shapes of the fan solve the gluing and cusp equations `raA n`, `raB n` of the
punctured-torus bundle `RⁿL`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.OpenBraidTrace

open QOU.Archimedean.NeumannZagierBloch

theorem prod_ind {G : Type*} [CommGroup G] {n : ℕ} (w : ℕ → G) (c : ℤ) {p : ℕ} (hp : p ≤ n) :
    ∏ j : Fin (n + 1), w j ^ (c * ind p j) = w p ^ c := by
  rw [Finset.prod_eq_single (⟨p, by omega⟩ : Fin (n + 1))]
  · simp [ind]
  · intro b _ hb
    have : (b : ℕ) ≠ p := fun h => hb (Fin.ext h)
    simp [ind, this]
  · simp

/-- The rows of `RⁿL` for a sequence of shapes `w` with `w n` the letter before `w 0`. -/
theorem ra_rows {G : Type*} [CommGroup G] {n : ℕ} (hn : 3 ≤ n) (w v : ℕ → G)
    (h0 : w 0 ^ (-2 : ℤ) * v 0 ^ (2 : ℤ) * (w (n - 1) ^ (2 : ℤ) * v (n - 1) ^ (-2 : ℤ)) * (w n ^ (-2 : ℤ) * v n ^ (-2 : ℤ)) = 1)
    (h1 : w 0 ^ (-1 : ℤ) * v 0 ^ (1 : ℤ) * (w (n - 2) ^ (-1 : ℤ) * v (n - 2) ^ (1 : ℤ)) * (v (n - 1) ^ (-2 : ℤ) * v n ^ (-2 : ℤ)) = 1)
    (h2 : w 1 ^ (-1 : ℤ) * v 1 ^ (1 : ℤ) * (w n ^ (-1 : ℤ) * v n ^ (1 : ℤ)) * v 0 ^ (-2 : ℤ) = 1)
    (h3 : ∀ i, i + 3 ≤ n → w i ^ (-1 : ℤ) * v i ^ (1 : ℤ) * (w (i + 2) ^ (-1 : ℤ) * v (i + 2) ^ (1 : ℤ)) * v (i + 1) ^ (-2 : ℤ) = 1)
    (k : Fin (n + 1)) :
    ∏ j : Fin (n + 1), (w j ^ raA n k j * v j ^ raB n k j) = 1 := by
  obtain ⟨k, hk⟩ := k
  rw [Finset.prod_mul_distrib]
  rcases k with _ | _ | _ | i
  · rw [← h0]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0, hk⟩ j = w j ^ (-2 * ind 0 j) * w j ^ (2 * ind (n - 1) j) * w j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0, hk⟩ j = v j ^ (2 * ind 0 j) * v j ^ (-2 * ind (n - 1) j) * v j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind w _ le_rfl, prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h1]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0 + 1, hk⟩ j = w j ^ (-1 * ind 0 j) * w j ^ (-1 * ind (n - 2) j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0 + 1, hk⟩ j = v j ^ (1 * ind 0 j) * v j ^ (1 * ind (n - 2) j) * v j ^ (-2 * ind (n - 1) j) * v j ^ (-2 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h2]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨0 + 1 + 1, hk⟩ j = w j ^ (-1 * ind 1 j) * w j ^ (-1 * ind n j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨0 + 1 + 1, hk⟩ j = v j ^ (-2 * ind 0 j) * v j ^ (1 * ind 1 j) * v j ^ (1 * ind n j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ le_rfl, prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ le_rfl]
    simp only [mul_comm, mul_left_comm, mul_assoc]
  · rw [← h3 i (by omega)]
    have e1 : ∀ j : Fin (n + 1), w j ^ raA n ⟨i + 1 + 1 + 1, hk⟩ j = w j ^ (-1 * ind i j) * w j ^ (-1 * ind (i + 2) j) := by
      intro j; rw [← zpow_add]; congr 1; simp [raA]; ring
    have e2 : ∀ j : Fin (n + 1), v j ^ raB n ⟨i + 1 + 1 + 1, hk⟩ j = v j ^ (1 * ind i j) * v j ^ (-2 * ind (i + 1) j) * v j ^ (1 * ind (i + 2) j) := by
      intro j; rw [← zpow_add, ← zpow_add]; congr 1; simp [raB]; ring
    simp only [e1, e2, Finset.prod_mul_distrib]
    rw [prod_ind w _ (by omega), prod_ind w _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega), prod_ind v _ (by omega)]
    simp only [mul_comm, mul_left_comm, mul_assoc]

section Shapes
variable {F : Type*} [Field F]

theorem one_sub_fanShape {T X : F} (hT : T ≠ 0) (h1 : T - X ≠ 0) (h2 : 1 - T * X ≠ 0) :
    1 - fanShape T X = -(X * (1 - T) ^ 2) / ((T - X) * (1 - T * X)) := by
  have : 1 - X / T ≠ 0 := by rw [one_sub_div hT]; exact div_ne_zero h1 hT
  have h2' : 1 - X * T ≠ 0 := by rwa [mul_comm]
  rw [fanShape, one_sub_div hT, div_mul_eq_mul_div, div_div_eq_mul_div, eq_div_iff (mul_ne_zero h1 h2), sub_mul,
    div_mul_cancel₀ _ (mul_ne_zero h1 h2)]
  ring

/-- `1 - 1/z` is a square up to the factor `X / T`. -/
theorem fan_ratio {T X : F} (hT : T ≠ 0) (h0 : 1 - X ≠ 0) (h1 : T - X ≠ 0) (h2 : 1 - T * X ≠ 0) :
    (1 - fanShape T X) / fanShape T X = -(X * (1 - T) ^ 2) / (T * (1 - X) ^ 2) := by
  have : 1 - X / T ≠ 0 := by rw [one_sub_div hT]; exact div_ne_zero h1 hT
  have h2' : 1 - X * T ≠ 0 := by rwa [mul_comm]
  rw [one_sub_fanShape hT h1 h2, fanShape, one_sub_div hT]; field_simp

/-- **The edge equation inside the fan**, for three successive shapes. -/
theorem fan_edge {T X : F} (hT : T ≠ 0) (a0 : 1 - X ≠ 0) (a1 : T - X ≠ 0) (a2 : 1 - T * X ≠ 0)
    (a3 : 1 - T * (T * X) ≠ 0) (a4 : 1 - T * (T * (T * X)) ≠ 0) :
    (1 - fanShape T X) / fanShape T X * ((1 - fanShape T (T * (T * X))) / fanShape T (T * (T * X))) =
      (1 - fanShape T (T * X)) ^ 2 := by
  have b1 : T - T * X ≠ 0 := by rw [show T - T * X = T * (1 - X) by ring]; exact mul_ne_zero hT a0
  have b2 : T - T * (T * X) ≠ 0 := by rw [show T - T * (T * X) = T * (1 - T * X) by ring]; exact mul_ne_zero hT a2
  rw [fan_ratio hT a0 a1 a2, fan_ratio hT a3 b2 a4, one_sub_fanShape hT b1 a3,
    show T - T * X = T * (1 - X) by ring]
  field_simp

theorem fanShape_inv {T X Y : F} (hT : T ≠ 0) (h : X * Y = 1) : fanShape T Y = fanShape T X := by
  have hX : X ≠ 0 := left_ne_zero_of_mul_eq_one h
  obtain rfl : Y = X⁻¹ := eq_inv_of_mul_eq_one_right h
  have e1 : (1 - X⁻¹) ^ 2 = (1 - X) ^ 2 * (X⁻¹) ^ 2 := by field_simp; ring
  have e2 : (1 - X⁻¹ / T) * (1 - T * X⁻¹) = (1 - X / T) * (1 - T * X) * (X⁻¹) ^ 2 := by field_simp; ring
  rw [fanShape, fanShape, e1, e2, mul_div_mul_right _ _ (pow_ne_zero 2 (inv_ne_zero hX))]

end Shapes

section Groups
variable {G : Type*} [CommGroup G]

theorem grp0 (a b c : G) : a ^ (-2 : ℤ) * (b ^ 2 * a) ^ (2 : ℤ) * (c ^ (2 : ℤ) * b ^ (-2 : ℤ)) * (c ^ (-2 : ℤ) * b ^ (-2 : ℤ)) = 1 := by
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one]; module

theorem grp1 (a b : G) : a ^ (-1 : ℤ) * (b ^ 2 * a) ^ (1 : ℤ) * (a ^ (-1 : ℤ) * (b ^ 2 * a) ^ (1 : ℤ)) * (b ^ (-2 : ℤ) * b ^ (-2 : ℤ)) = 1 := by
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one]; module

theorem grp3 {a b c a' b' : G} (h : a' * b' = c ^ 2 * (a * b)) :
    a ^ (-1 : ℤ) * a' ^ (1 : ℤ) * (b ^ (-1 : ℤ) * b' ^ (1 : ℤ)) * c ^ (-2 : ℤ) = 1 := by
  have h := congrArg Additive.ofMul h
  apply Additive.ofMul.injective; simp only [ofMul_mul, ofMul_zpow, ofMul_pow, ofMul_one] at h ⊢
  linear_combination (norm := module) h

theorem grp2 {a b c a' b' : G} (h : b' * a' = c ^ 2 * (b * a)) :
    a ^ (-1 : ℤ) * a' ^ (1 : ℤ) * (b ^ (-1 : ℤ) * b' ^ (1 : ℤ)) * c ^ (-2 : ℤ) = 1 :=
  grp3 (by rw [mul_comm, h, mul_comm a])

end Groups

noncomputable section Bundle
open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch

variable {F : Type*} [Field F] [DecidableEq F]

/-- **The shapes solve the gluing and cusp equations of `RⁿL`**, for every `n ≥ 3`. -/
def bundleSolution {n : ℕ} (hn : 3 ≤ n) {T g : F} (hT : T ≠ 0) (hT1 : T ≠ 1) (hg : g ≠ 0)
    (eT : T * (g * (g + 1)) = g - 1) (en : T ^ n = g ^ 4) (hfan : ∀ i ≤ n, T ^ i ≠ -g ^ 2) :
    NZSolution F (Fin (n + 1)) (raA n) (raB n) := by
  have hg2 : g ^ 2 ≠ 0 := pow_ne_zero 2 hg
  have hi : ∀ i ≤ n, g ^ 2 + T ^ i ≠ 0 := fun i h h' => hfan i h (by linear_combination h')
  have hi' : T * g ^ 2 + 1 ≠ 0 := by
    intro h
    have h1 : g ^ 2 + 1 = 0 := by linear_combination (g + 1) * h - g * eT
    exact hi 0 (by omega) (by rw [pow_zero]; exact h1)
  have hi1 : g ^ 2 + T ^ (n + 1) ≠ 0 := by
    rw [pow_succ T n, en, show g ^ 2 + g ^ 4 * T = g ^ 2 * (T * g ^ 2 + 1) by ring]; exact mul_ne_zero hg2 hi'
  have hj : ∀ i ≤ n + 1, g ^ 2 + T ^ i ≠ 0 := fun i h => by
    rcases Nat.lt_or_ge n i with h1 | h1
    · obtain rfl : i = n + 1 := by omega
      exact hi1
    · exact hi i h1
  -- positions `y i = - T ^ i / g ^ 2`
  let y : ℕ → F := fun i => -(T ^ i / g ^ 2)
  have y0 : ∀ i, y i ≠ 0 := fun i => neg_ne_zero.2 (div_ne_zero (pow_ne_zero _ hT) hg2)
  have ys : ∀ i, y (i + 1) = T * y i := fun i => by simp only [y]; rw [pow_succ]; ring
  have a0 : ∀ i ≤ n + 1, 1 - y i ≠ 0 := fun i h => by
    have : 1 - y i = (g ^ 2 + T ^ i) / g ^ 2 := by simp only [y]; field_simp; ring
    rw [this]; exact div_ne_zero (hj i h) hg2
  have a2 : ∀ i ≤ n, 1 - T * y i ≠ 0 := fun i h => by rw [← ys]; exact a0 _ (by omega)
  have a1 : ∀ i ≤ n, T - y i ≠ 0 := fun i h => by
    rcases i with _ | i
    · have : T - y 0 = (T * g ^ 2 + 1) / g ^ 2 := by simp only [y]; field_simp; simp
      rw [this]; exact div_ne_zero hi' hg2
    · rw [ys, show T - T * y i = T * (1 - y i) by ring]; exact mul_ne_zero hT (a0 i (by omega))
  let z : ℕ → F := fun i => fanShape T (y i)
  have z0 : ∀ i ≤ n, z i ≠ 0 := fun i h => by
    have : 1 - y i / T ≠ 0 := by rw [one_sub_div hT]; exact div_ne_zero (a1 i h) hT
    exact div_ne_zero (pow_ne_zero 2 (a0 i (by omega))) (mul_ne_zero this (a2 i h))
  have z1 : ∀ i ≤ n, 1 - z i ≠ 0 := fun i h => by
    simp only [z]; rw [one_sub_fanShape hT (a1 i h) (a2 i h)]
    exact div_ne_zero (neg_ne_zero.2 (mul_ne_zero (y0 i) (pow_ne_zero 2 (sub_ne_zero.2 hT1.symm))))
      (mul_ne_zero (a1 i h) (a2 i h))
  have edge : ∀ i, i + 2 ≤ n → (1 - z i) / z i * ((1 - z (i + 2)) / z (i + 2)) = (1 - z (i + 1)) ^ 2 := fun i h => by
    have := fan_edge hT (a0 i (by omega)) (a1 i (by omega)) (a2 i (by omega))
      (by rw [← ys]; exact a2 _ (by omega)) (by rw [← ys, ← ys]; exact a2 _ (by omega))
    rw [← ys, ← ys] at this; exact this
  have inv : ∀ i j, i + j = n → z i = z j := fun i j h => by
    refine fanShape_inv hT ?_
    have : T ^ j * T ^ i = g ^ 4 := by rw [← pow_add, add_comm, h, en]
    simp only [y]; field_simp; linear_combination this
  have hs : 1 - z 0 = g * (1 - T) / (g ^ 2 + T) := by
    have h1 := hi 1 (by omega)
    rw [pow_one] at h1
    simp only [z]; rw [one_sub_fanShape hT (a1 0 (by omega)) (a2 0 (by omega))]
    have e1 : T - y 0 = g * (1 - T) / g ^ 2 := by simp only [y]; field_simp; linear_combination eT
    have e2 : 1 - T * y 0 = (g ^ 2 + T) / g ^ 2 := by simp only [y]; field_simp; simp
    have h3 : (1 : F) - T ≠ 0 := sub_ne_zero.2 hT1.symm
    rw [e1, e2]; simp only [y]; field_simp
  have hr : (1 - z 1) / z 1 = (1 - z 0) ^ 2 := by
    have h1 := hi 1 (by omega)
    rw [pow_one] at h1
    rw [hs]; simp only [z]
    rw [fan_ratio hT (a0 1 (by omega)) (a1 1 (by omega)) (a2 1 (by omega))]
    have e1 : 1 - y 1 = (g ^ 2 + T) / g ^ 2 := by simp only [y]; field_simp; simp
    rw [e1]; simp only [y]; field_simp
  let p : ℕ → ℕ := fun j => if j = n then 0 else j + 1
  have hp : ∀ j, j ≤ n → p j ≤ n := fun j h => by simp only [p]; split_ifs <;> omega
  let W : ℕ → Fˣ := fun j => if h : j ≤ n then Units.mk0 (z (p j)) (z0 _ (hp j h)) else 1
  let V : ℕ → Fˣ := fun j => if h : j ≤ n then Units.mk0 (1 - z (p j)) (z1 _ (hp j h)) else 1
  have hW : ∀ j, j ≤ n → (W j : F) = z (p j) := fun j h => by simp only [W, dite_eq_left h, Units.val_mk0]
  have hV : ∀ j, j ≤ n → (V j : F) = 1 - z (p j) := fun j h => by simp only [V, dite_eq_left h, Units.val_mk0]
  exact
    { w := fun j => W j
      w' := fun j => V j
      hw' := fun j => by rw [hW _ (by omega), hV _ (by omega)]
      rows := by
        have pn : p n = 0 := ite_eq_left rfl
        have pl : ∀ j, j < n → p j = j + 1 := fun j h => ite_eq_right (by omega)
        have cW : ∀ i j, i ≤ n → j ≤ n → z (p i) = z (p j) → W i = W j := fun i j h h' e =>
          Units.ext (by rw [hW i h, hW j h', e])
        have cV : ∀ i j, i ≤ n → j ≤ n → z (p i) = z (p j) → V i = V j := fun i j h h' e =>
          Units.ext (by rw [hV i h, hV j h', e])
        have l : z (p (n - 1)) = z (p n) := by rw [pn, pl _ (by omega)]; exact inv _ _ (by omega)
        have l' : z (p (n - 2)) = z (p 0) := by rw [pl _ (by omega), pl _ (by omega)]; exact inv _ _ (by omega)
        have r0 : V 0 = V n ^ 2 * W 0 := Units.ext (by
          rw [Units.val_mul, Units.val_pow_eq_pow_val, hV _ (by omega), hV _ le_rfl, hW _ (by omega), pn,
            pl _ (by omega), ← hr, div_mul_cancel₀ _ (z0 1 (by omega))])
        have ed : ∀ i j k, i ≤ n → j ≤ n → k ≤ n → p j = p i + 1 → p k = p i + 2 →
            V i * V k = V j ^ 2 * (W i * W k) := fun i j k h1 h2 h3 e1 e2 => Units.ext (by
          simp only [Units.val_mul, Units.val_pow_eq_pow_val]
          have q1 := z0 _ (hp i h1)
          have q2 := z0 _ (hp k h3)
          rw [hV i h1, hV j h2, hV k h3, hW i h1, hW k h3]
          rw [e2] at q2 ⊢
          rw [e1, ← edge (p i) (by rw [← e2]; exact hp k h3)]
          field_simp)
        refine ra_rows hn W V ?_ ?_ ?_ ?_
        · rw [cW (n - 1) n (by omega) le_rfl l, cV (n - 1) n (by omega) le_rfl l, r0]; exact grp0 _ _ _
        · rw [cW (n - 2) 0 (by omega) (by omega) l', cV (n - 2) 0 (by omega) (by omega) l',
            cV (n - 1) n (by omega) le_rfl l, r0]; exact grp1 _ _
        · refine grp2 (ed n 0 1 le_rfl (by omega) (by omega) ?_ ?_) <;> simp [pn, pl _ (show 0 < n by omega), pl _ (show 1 < n by omega)]
        · intro i h
          rcases Nat.lt_or_ge (i + 2) n with h1 | h1
          · refine grp3 (ed i (i + 1) (i + 2) (by omega) (by omega) (by omega) ?_ ?_) <;>
              rw [pl _ (by omega), pl _ (by omega)]
          · omega }

/-- The class of the solution is the sum over the fan and the last letter. -/
theorem nzClass_bundleSolution {n : ℕ} (hn : 3 ≤ n) {T g : F} (hT : T ≠ 0) (hT1 : T ≠ 1) (hg : g ≠ 0)
    (eT : T * (g * (g + 1)) = g - 1) (en : T ^ n = g ^ 4) (hfan : ∀ i ≤ n, T ^ i ≠ -g ^ 2) :
    nzClass (bundleSolution hn hT hT1 hg eT en hfan) =
      ∑ i ∈ Finset.range n, cls (fanShape T (-(T ^ (i + 1) / g ^ 2))) + cls (fanShape T (-(1 / g ^ 2))) := by
  have h : ∀ j : Fin (n + 1), ((bundleSolution hn hT hT1 hg eT en hfan).w j : F) =
      if (j : ℕ) = n then fanShape T (-(1 / g ^ 2)) else fanShape T (-(T ^ ((j : ℕ) + 1) / g ^ 2)) := by
    intro j
    have hj : (j : ℕ) ≤ n := by omega
    simp only [bundleSolution, dite_eq_left hj, Units.val_mk0]
    split_ifs <;> simp
  rw [nzClass, nzSum]
  simp only [h]
  rw [Fin.sum_univ_eq_sum_range (fun j : ℕ => gen (if j = n then fanShape T (-(1 / g ^ 2)) else
    fanShape T (-(T ^ (j + 1) / g ^ 2)))), Finset.sum_range_succ, ite_eq_left rfl,
    Finset.sum_congr rfl fun i hi => by rw [ite_eq_right (Finset.mem_range.1 hi).ne]]
  exact map_add (QuotientAddGroup.mk' _) _ _ |>.trans (by rw [map_sum]; rfl)

end Bundle

end BraidKnotOctonion.OpenBraidTrace
