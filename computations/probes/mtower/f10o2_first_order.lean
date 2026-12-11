/-
Front F10o-2 (epic qou-mfx2): R̂_k(n) vs R̂_k(p) for ALL colours k, at leading order in ℏ = ln q.
Formalised before the numerical check (owner rule #10604 "formalize first").

NAMED PREMISE `P_first_order` (standard Drinfeld–Kohno / Casimir expansion; NOT proved here; checked numerically
against F7's engine in f10o2_check.py). On 3 strands, colour k (d = k+1), the def's unframed Hecke letter
(1−λ)σ_g + λσ_g⁻¹ is P_g(1 + ε ℏ (t_{g,g+1} − C_k)) + O(ℏ²) with ε = 1 − 2λ, t the split Casimir and C_k = k(k+2)/2
(the unframing fixes the constant: the closure of one crossing is the unknot). Since tr(t_{ab} P_σ) = C_k d^{c(σ)}
when a, b share a cycle of σ and 0 otherwise, the unframed trace is
    J_k(W) = d^c (1 − ℏ C_k N(W)) + O(ℏ²),   N(W) = Σ_i ε_i [g_i, g_i+1 in different cycles of ρ_i],
with ρ_i the rotated product s_{g_{i+1}}⋯s_{g_m} s_{g_1}⋯s_{g_i} (reversing the order inverts a product of
involutions, so the cycles, and N, do not depend on the composition convention).
Consequence (proved below as an exact identity in x = ℏC_k): R̂_k = d^{6−2c}(1 − 2ℏC_k(E − N)) + O(ℏ²) for W†W (c = 3),
E = Σ ε_i. For the production words, E − N = 0 (p), −1 (n), +1 (electron), all with c = 2, so
    R̂_k(n) − R̂_k(p) = ℏ (k+1)² k(k+2) + O(ℏ²) > 0 for every k ≥ 1 at small ℏ (the O(ℏ²) depends on k).
-/
import Mathlib.Tactic

namespace QOU.MTowerF10o2

/-- Letter: generator g ∈ {0,1} and ε = 1 − 2λ ∈ {1, 0, −1} (λ = 0, ½, 1). -/
abbrev Letter := Fin 2 × ℤ

def s : Fin 2 → Equiv.Perm (Fin 3)
  | 0 => Equiv.swap 0 1
  | 1 => Equiv.swap 1 2

def lo : Fin 2 → Fin 3
  | 0 => 0
  | 1 => 1

def hi : Fin 2 → Fin 3
  | 0 => 1
  | 1 => 2

def prodPerm (l : List Letter) : Equiv.Perm (Fin 3) := (l.map (fun x => s x.1)).prod

/-- On Fin 3 every cycle has length ≤ 3, so b lies in the cycle of a iff b ∈ {a, σa, σ²a}. -/
def sameCyc (σ : Equiv.Perm (Fin 3)) (a b : Fin 3) : Bool :=
  decide (b = a ∨ b = σ a ∨ b = σ (σ a))

/-- Rotated product after letter i: letters i+1, …, m−1, then 0, …, i. -/
def rot (w : List Letter) (i : ℕ) : Equiv.Perm (Fin 3) :=
  prodPerm (w.drop (i + 1) ++ w.take (i + 1))

def N (w : List Letter) : ℤ :=
  ((List.range w.length).map (fun i =>
    match w[i]? with
    | some (g, ε) => if sameCyc (rot w i) (lo g) (hi g) then 0 else ε
    | none => 0)).sum

def E (w : List Letter) : ℤ := (w.map (·.2)).sum

def dag (w : List Letter) : List Letter := w.reverse

/-- Production words (F2C.WP, F2C.WN; ε from λ ∈ {0, 1, ½}) and the electron σ₀σ₁σ₀. -/
def wP : List Letter :=
  [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (0, 0), (1, 0), (0, 1), (0, 1)]
def wN : List Letter :=
  [(0, 1), (1, -1), (0, 1), (1, -1), (0, 1), (1, -1), (0, 0), (0, 0), (1, -1), (0, 1), (0, 1)]
def wE : List Letter := [(0, 1), (1, 1), (0, 1)]

-- The combinatorial data: E, N(W), N(W†W).
set_option maxRecDepth 100000 in
theorem data :
    (E wP, N wP, N (dag wP ++ wP)) = (3, 3, 6) ∧
    (E wN, N wN, N (dag wN ++ wN)) = (1, 2, 2) ∧
    (E wE, N wE, N (dag wE ++ wE)) = (3, 2, 6) := by
  decide

-- W†W is the identity at q = 1, so every crossing of W†W joins different cycles: N(W†W) = E(W†W) = 2E(W).
set_option maxRecDepth 100000 in
theorem dagger_full : N (dag wP ++ wP) = 2 * E wP ∧ N (dag wN ++ wN) = 2 * E wN ∧
    N (dag wE ++ wE) = 2 * E wE := by
  decide

/-- Exact identity behind the first-order R̂: with x = ℏC,
    (1 − 2xE) = (1 − 2x(E − N))(1 − xN)² + x²(3N² − 4NE) + 2x³N²(E − N)... rearranged:
    (1 − 2xE) − (1 − 2x(E−N))(1 − xN)² = x²(3N² − 4NE) + 2x³N²(E − N). -/
theorem rhat_first_order_identity (x E N : ℝ) :
    (1 - 2 * x * E) - (1 - 2 * x * (E - N)) * (1 - x * N) ^ 2
      = x ^ 2 * (3 * N ^ 2 - 4 * N * E) + 2 * x ^ 3 * N ^ 2 * (E - N) := by
  ring

/-- First-order coefficients: (E − N) = 0, −1, +1 for p, n, e. -/
theorem e_minus_n : E wP - N wP = 0 ∧ E wN - N wN = -1 ∧ E wE - N wE = 1 := by
  decide

/-- Leading coefficient of R̂_k(n) − R̂_k(p) in ℏ: d² · 2C_k · ((E−N)_p − (E−N)_n) = (k+1)² k(k+2) > 0 for all k ≥ 1. -/
theorem leading_gap_pos (k : ℕ) (hk : 1 ≤ k) :
    0 < ((k : ℝ) + 1) ^ 2 * (2 * ((k : ℝ) * (k + 2) / 2)) * (((E wP - N wP : ℤ) : ℝ) - ((E wN - N wN : ℤ) : ℝ)) := by
  obtain ⟨h1, h2, -⟩ := e_minus_n
  rw [h1, h2]
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  norm_num
  positivity

end QOU.MTowerF10o2

/-
CHECK (f10o2_check.py → f10o2_check.out.txt, run AFTER this file was committed): s_k = (R̂_k/(k+1)² − 1)/ℏ at
q = 1.00001 gives n: 3.0001, 8.0007, 15.0023, 24.0058, 35.0124, 48.0232 (predicted k(k+2) = 3, 8, 15, 24, 35, 48);
e: the negatives; p: 5e-5 … 1e-2 → 0 linearly in ℏ (predicted 0), for k = 1…6. At q₀ the first order has the right sign
for k ≤ 6 but underestimates the gap (k = 3: 25.0 vs 95.4), so the theorem is leading-order only, not uniform in k.
-/
