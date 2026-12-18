import L6.EDefect
import L6.WLie
import QOU.BraidsAndKnots.RationalAssociator.TransportedDK4
open QOU.BraidsAndKnots.RationalAssociator.U4NF
open QOU.BraidsAndKnots.RationalAssociator
open QOU.BraidsAndKnots.RationalAssociator.Natural

/-!
# The degree-6 pentagon from the Lie form

`Φ = 1 + Φ₂ + Φ₄ + Φ₆` with `24Φ₂ = B₂`, `5760Φ₄ = B₄ + 5B₂²`,
`5806080Φ₆ = B₆ + 21(B₂B₄ + B₄B₂) + 70B₂³` (`L6.phiDeg2_lie` …). In `U4 7` a product of
filtration degrees summing to `≥ 7` vanishes, so the pentagon is the graded identity
`L6.defect_zero`, checked node by node on the Lie brackets (`L6.pieces`).
-/

namespace L6

local notation "U" => U4 7

theorem Fil_mono' {m n : ℕ} (h : m ≤ n) : Fil 7 n ≤ Fil 7 m :=
  Submodule.span_mono fun _ ⟨w, hw, e⟩ => ⟨w, le_trans h hw, e⟩

theorem wordA_mem_Fil {f : Fin 3 → U} (hf : ∀ i, f i ∈ Fil 7 1) :
    ∀ w : List (Fin 3), wordA f w ∈ Fil 7 w.length
  | [] => by simpa [wordA] using mem_Fil_zero (N := 7) 1
  | i :: w => by
    have := mul_mem_Fil (hf i) (wordA_mem_Fil hf w)
    simpa [wordA, Nat.add_comm] using this

abbrev hD : DK4 (t 7 0) (t 7 1) (t 7 2) (t 7 3) (t 7 4) (t 7 5) := dk4 7

theorem A_mem (i : Fin 3) : a hD i ∈ Fil 7 1 := by
  fin_cases i <;> simp [a] <;> exact t_mem_Fil_one _

theorem T_mem (i : Fin 3) : Tgen hD i ∈ Fil 7 1 := by
  fin_cases i <;> simp [Tgen]
  · exact t_mem_Fil_one _
  · exact t_mem_Fil_one _
  · exact add_mem (add_mem (t_mem_Fil_one _) (t_mem_Fil_one _)) (t_mem_Fil_one _)

theorem evM_mem (m : Mono) : evM (a hD) (Tgen hD) m ∈ Fil 7 (degM m) := by
  have := mul_mem_Fil (wordA_mem_Fil A_mem m.1) (wordA_mem_Fil T_mem m.2)
  simpa [evM, degM] using this

theorem hz (m₁ m₂ : Mono) (h : 7 ≤ degM m₁ + degM m₂) :
    evM (a hD) (Tgen hD) m₁ * evM (a hD) (Tgen hD) m₂ = 0 :=
  eq_zero_of_mem_Fil (Fil_mono' h (mul_mem_Fil (evM_mem m₁) (evM_mem m₂)))

theorem ev_P12 : ev (a hD) (Tgen hD) P12 = t 7 0 := by
  have e : ∀ x : U, ((-1 : ℤ) : U) * x = -x := fun x => by push_cast; exact neg_one_mul x
  simp only [P12, ev, evM, wordA, Tgen, e]
  simp
  abel
theorem ev_P13 : ev (a hD) (Tgen hD) P13 = t 7 1 := by simp [P13, ev, evM, wordA, Tgen]
theorem ev_P23 : ev (a hD) (Tgen hD) P23 = t 7 3 := by simp [P23, ev, evM, wordA, Tgen]
theorem ev_P24 : ev (a hD) (Tgen hD) P24 = t 7 4 := by simp [P24, ev, evM, wordA, a]
theorem ev_P34 : ev (a hD) (Tgen hD) P34 = t 7 5 := by simp [P34, ev, evM, wordA, a]

/-! ### Evaluating Lie words -/

/-- The degree of a Lie word. -/
def BT.deg : BT → ℕ
  | .X => 1
  | .Y => 1
  | .br u v => BT.deg u + BT.deg v

theorem evBT_mem {x y : U} (hx : x ∈ Fil 7 1) (hy : y ∈ Fil 7 1) :
    ∀ u : BT, evBT x y u ∈ Fil 7 u.deg
  | .X => hx
  | .Y => hy
  | .br u v => by
    rw [evBT]
    show _ ∈ Fil 7 (u.deg + v.deg)
    have h2 := mul_mem_Fil (evBT_mem hx hy v) (evBT_mem hx hy u)
    rw [Nat.add_comm] at h2
    exact sub_mem (mul_mem_Fil (evBT_mem hx hy u) (evBT_mem hx hy v)) h2

theorem evL_mem {x y : U} (hx : x ∈ Fil 7 1) (hy : y ∈ Fil 7 1) (k : ℕ) :
    ∀ l : List (ℤ × BT), (∀ p ∈ l, p.2.deg = k) → evL x y l ∈ Fil 7 k
  | [] => fun _ => by simp [evL]
  | (c, u) :: l => fun h => by
    rw [evL]
    refine add_mem ?_ (evL_mem hx hy k l fun p hp => h p (List.mem_cons_of_mem _ hp))
    rw [← zsmul_eq_mul]
    exact Submodule.smul_of_tower_mem _ c (h (c, u) List.mem_cons_self ▸ evBT_mem hx hy u)

theorem deg_B2T : ∀ p ∈ B2T, p.2.deg = 2 := by decide
theorem deg_B4T : ∀ p ∈ B4T, p.2.deg = 4 := by decide
theorem deg_B6T : ∀ p ∈ B6T, p.2.deg = 6 := by decide

theorem eval_evBT {R : Type*} [Ring R] [Algebra ℚ R] (x y : R) (u : BT) :
    eval x y (evBT (FreeAlgebra.ι ℚ 0) (FreeAlgebra.ι ℚ 1) u) = evBT x y u := by
  induction u with
  | X => simp [evBT]
  | Y => simp [evBT]
  | br u v hu hv => simp [evBT, hu, hv]

theorem eval_Bf {R : Type*} [Ring R] [Algebra ℚ R] (x y : R) (l : List (ℤ × BT)) :
    eval x y (Bf l) = evL x y l := by
  induction l with
  | nil => simp [Bf, evL]
  | cons p l ih =>
    obtain ⟨c, u⟩ := p
    simp only [Bf, evL] at ih ⊢
    rw [map_add, map_mul, map_intCast, eval_evBT, ih]

/-! ### The graded expansion in `U4 7` -/

theorem mulF {a b c : ℕ} (h : a + b = c) {x y : U} (hx : x ∈ Fil 7 a) (hy : y ∈ Fil 7 b) :
    x * y ∈ Fil 7 c := h ▸ mul_mem_Fil hx hy

theorem eq_zero_of_K (z : U) (h : (5806080 : ℚ) • z = 0) : z = 0 := by
  rw [← one_smul ℚ z, ← inv_mul_cancel₀ (by norm_num : (5806080 : ℚ) ≠ 0), mul_smul, h, smul_zero]

theorem z0 {x y : U} {m n : ℕ} (hx : x ∈ Fil 7 m) (hy : y ∈ Fil 7 n) (h : 7 ≤ m + n) :
    x * y = 0 :=
  eq_zero_of_mem_Fil (Fil_mono' h (mul_mem_Fil hx hy))

theorem pair {a2 a4 a6 b2 b4 b6 : U} (ha2 : a2 ∈ Fil 7 2) (ha4 : a4 ∈ Fil 7 4)
    (ha6 : a6 ∈ Fil 7 6) (hb2 : b2 ∈ Fil 7 2) (hb4 : b4 ∈ Fil 7 4) (hb6 : b6 ∈ Fil 7 6) :
    (a2 + a4 + a6) * (b2 + b4 + b6) = a2 * b2 + a2 * b4 + a4 * b2 := by
  simp only [add_mul, mul_add, z0 ha2 hb6 (by norm_num), z0 ha4 hb4 (by norm_num),
    z0 ha4 hb6 (by norm_num), z0 ha6 hb2 (by norm_num), z0 ha6 hb4 (by norm_num),
    z0 ha6 hb6 (by norm_num)]
  abel

theorem triple {a2 a4 a6 b2 b4 b6 c2 c4 c6 : U} (ha2 : a2 ∈ Fil 7 2) (ha4 : a4 ∈ Fil 7 4)
    (ha6 : a6 ∈ Fil 7 6) (hb2 : b2 ∈ Fil 7 2) (hb4 : b4 ∈ Fil 7 4) (hb6 : b6 ∈ Fil 7 6)
    (hc2 : c2 ∈ Fil 7 2) (hc4 : c4 ∈ Fil 7 4) (hc6 : c6 ∈ Fil 7 6) :
    (a2 + a4 + a6) * (b2 + b4 + b6) * (c2 + c4 + c6) = a2 * b2 * c2 := by
  rw [pair ha2 ha4 ha6 hb2 hb4 hb6]
  have h22 := mul_mem_Fil ha2 hb2
  have h24 := mul_mem_Fil ha2 hb4
  have h42 := mul_mem_Fil ha4 hb2
  simp only [add_mul, mul_add, z0 h22 hc4 (by norm_num), z0 h22 hc6 (by norm_num),
    z0 h24 hc2 (by norm_num), z0 h24 hc4 (by norm_num), z0 h24 hc6 (by norm_num),
    z0 h42 hc2 (by norm_num), z0 h42 hc4 (by norm_num), z0 h42 hc6 (by norm_num)]
  abel


theorem graded_pent {a20 a40 a60 a21 a41 a61 a22 a42 a62 a23 a43 a63 a24 a44 a64 : U}
    (h20 : a20 ∈ Fil 7 2)
    (h40 : a40 ∈ Fil 7 4)
    (h60 : a60 ∈ Fil 7 6)
    (h21 : a21 ∈ Fil 7 2)
    (h41 : a41 ∈ Fil 7 4)
    (h61 : a61 ∈ Fil 7 6)
    (h22 : a22 ∈ Fil 7 2)
    (h42 : a42 ∈ Fil 7 4)
    (h62 : a62 ∈ Fil 7 6)
    (h23 : a23 ∈ Fil 7 2)
    (h43 : a43 ∈ Fil 7 4)
    (h63 : a63 ∈ Fil 7 6)
    (h24 : a24 ∈ Fil 7 2)
    (h44 : a44 ∈ Fil 7 4)
    (h64 : a64 ∈ Fil 7 6) :
    (1 + a20 + a40 + a60) * (1 + a21 + a41 + a61) - (1 + a22 + a42 + a62) * (1 + a23 + a43 + a63) * (1 + a24 + a44 + a64) =
      (a20 + a40 + a60) + (a21 + a41 + a61) + (a20 * a21 + a20 * a41 + a40 * a21) - ((a22 + a42 + a62) + (a23 + a43 + a63) + (a24 + a44 + a64) + (a22 * a23 + a22 * a43 + a42 * a23) + (a22 * a24 + a22 * a44 + a42 * a24) + (a23 * a24 + a23 * a44 + a43 * a24) + a22 * a23 * a24) := by
  have l : ∀ a b c d e f : U, (1 + a + b + c) * (1 + d + e + f) =
      1 + (a + b + c) + (d + e + f) + (a + b + c) * (d + e + f) := fun _ _ _ _ _ _ => by noncomm_ring
  have r : ∀ a b c d e f g h i : U, (1 + a + b + c) * (1 + d + e + f) * (1 + g + h + i) =
      1 + (a + b + c) + (d + e + f) + (g + h + i) + (a + b + c) * (d + e + f) +
        (a + b + c) * (g + h + i) + (d + e + f) * (g + h + i) +
        (a + b + c) * (d + e + f) * (g + h + i) := fun _ _ _ _ _ _ _ _ _ => by noncomm_ring
  rw [l, r, triple h22 h42 h62 h23 h43 h63 h24 h44 h64, pair h20 h40 h60 h21 h41 h61, pair h22 h42 h62 h23 h43 h63, pair h22 h42 h62 h24 h44 h64, pair h23 h43 h63 h24 h44 h64]
  abel

theorem ic (k : ℤ) (x : U) : (k : U) * x = (k : ℚ) • x := by
  rw [Algebra.smul_def, map_intCast]

theorem KE (b2 b4 b6 : U) : (5806080 : ℚ) • ((24 : ℚ)⁻¹ • b2 + (5760 : ℚ)⁻¹ • (b4 + (5 : ℚ) • (b2 * b2)) +
    (5806080 : ℚ)⁻¹ • (b6 + (21 : ℚ) • (b2 * b4) + (21 : ℚ) • (b4 * b2) + (70 : ℚ) • (b2 * b2 * b2))) =
    ((241920 : ℤ) : U) * b2 + ((1008 : ℤ) : U) * (b4 + ((5 : ℤ) : U) * (b2 * b2)) +
      (b6 + ((21 : ℤ) : U) * (b2 * b4) + ((21 : ℤ) : U) * (b4 * b2) + ((70 : ℤ) : U) * (b2 * b2 * b2)) := by
  simp only [ic]
  simp only [Int.cast_ofNat]
  module

theorem KP (x2 x4 y2 y4 : U) : (5806080 : ℚ) • ((24 : ℚ)⁻¹ • x2 * (24 : ℚ)⁻¹ • y2 +
    (24 : ℚ)⁻¹ • x2 * ((5760 : ℚ)⁻¹ • (y4 + (5 : ℚ) • (y2 * y2))) +
    (5760 : ℚ)⁻¹ • (x4 + (5 : ℚ) • (x2 * x2)) * (24 : ℚ)⁻¹ • y2) =
    ((10080 : ℤ) : U) * (x2 * y2) + ((42 : ℤ) : U) * (x2 * (y4 + ((5 : ℤ) : U) * (y2 * y2))) +
      ((42 : ℤ) : U) * ((x4 + ((5 : ℤ) : U) * (x2 * x2)) * y2) := by
  simp only [ic]
  simp only [Int.cast_ofNat, smul_mul_assoc, mul_smul_comm, smul_smul]
  module

theorem KT (x y z : U) : (5806080 : ℚ) • ((24 : ℚ)⁻¹ • x * (24 : ℚ)⁻¹ • y * (24 : ℚ)⁻¹ • z) =
    ((420 : ℤ) : U) * (x * y * z) := by
  simp only [ic]
  simp only [Int.cast_ofNat, smul_mul_assoc, mul_smul_comm, smul_smul]
  norm_num

theorem lin (x0 x1 p01 x2 x3 x4 p23 p24 p34 tt : U) :
    (5806080 : ℚ) • (x0 + x1 + p01 - (x2 + x3 + x4 + p23 + p24 + p34 + tt)) =
      (5806080 : ℚ) • x0 + (5806080 : ℚ) • x1 + (5806080 : ℚ) • p01 -
        ((5806080 : ℚ) • x2 + (5806080 : ℚ) • x3 + (5806080 : ℚ) • x4 + (5806080 : ℚ) • p23 +
          (5806080 : ℚ) • p24 + (5806080 : ℚ) • p34 + (5806080 : ℚ) • tt) := by
  simp only [smul_add, smul_sub]

end L6
