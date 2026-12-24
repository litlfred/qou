import MathlibExt.OrbitChains
import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Abel
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The volume chain of a coloured braid word

A group `G` acts on a set `X` with an equivariant map `μ : X → G` (`μ (g x) = g μ(x) g⁻¹`) such that
`μ x` fixes `x`; for a link group, `X` is the set of meridians. A colouring of the strands of a braid
is a sequence `c : ℕ → X`, and the crossing `σ_i` changes `(a, b)` at the places `i, i+1` to
`(b, μ(b)⁻¹ a)`. The region to the left of strand `k` has a colour that is moved by `μ` when a strand
is crossed: it is `g⁻¹ r` with `g = μ(c 0) ⋯ μ(c (k-1))`.

A crossing with colours `a, b` and left region `r` gives the chain of Inoue and Kabaya
(arXiv:1012.2923, §3.2)
`(p, r, a, b) - (p, a⁻¹r, a, b) - (p, b⁻¹r, b⁻¹a, b) + (p, (ab)⁻¹r, b⁻¹a, b)`,
and `Z` is the sum over the crossings of a word. For a closed colouring:

* `Z_cycle`: `Z` is a cycle up to the relations;
* `Z_base`: up to `bd`, `Z` does not depend on the points `p` and `r`.

Both follow from one formula, `d_Z`: the boundary of `Z` with front vertices `U` is the alternating
sum of the `Z` with one front vertex left out, plus a term that depends on the colours of the strands
only and cancels when the braid is closed.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains

/-- A set of colours: a `G`-set with an equivariant map to `G` whose values fix their points. -/
class Colours (G : Type) [Group G] (X : Type) [MulAction G X] where
  /-- the group element of a colour -/
  μ : X → G
  μ_smul : ∀ (g : G) (x : X), μ (g • x) = g * μ x * g⁻¹
  μ_fix : ∀ x : X, μ x • x = x

open Colours

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

/-- A braid word: places and signs of the crossings. -/
abbrev Word := List (ℕ × Bool)

/-- All crossings are between the strands `0, …, N`. -/
def Valid (N : ℕ) (w : Word) : Prop := ∀ l ∈ w, l.1 < N

variable (G) in
/-- The colours after one crossing. -/
def act (l : ℕ × Bool) (c : ℕ → X) : ℕ → X := fun k =>
  if k = l.1 then (if l.2 then c (l.1 + 1) else (μ (c l.1) : G) • c (l.1 + 1))
  else if k = l.1 + 1 then (if l.2 then (μ (c (l.1 + 1)) : G)⁻¹ • c l.1 else c l.1)
  else c k

variable (G) in
/-- The colours after a word. -/
def actW : Word → (ℕ → X) → ℕ → X
  | [], c => c
  | l :: w, c => actW w (act G l c)

variable (G) in
/-- The product of the first `k` colours. -/
def P (c : ℕ → X) : ℕ → G
  | 0 => 1
  | k + 1 => P c k * μ (c k)

theorem act_of_ne (l : ℕ × Bool) (c : ℕ → X) {k : ℕ} (h : k ≠ l.1) (h' : k ≠ l.1 + 1) :
    act G l c k = c k := by simp [act, h, h']

/-- The two colours at a crossing have the same product before and after. -/
theorem act_pair (l : ℕ × Bool) (c : ℕ → X) :
    (μ (act G l c l.1) * μ (act G l c (l.1 + 1)) : G) = μ (c l.1) * μ (c (l.1 + 1)) := by
  obtain ⟨i, b⟩ := l
  cases b <;> simp [act, μ_smul, mul_assoc]

theorem P_congr {c c' : ℕ → X} {k : ℕ} (h : ∀ j < k, c j = c' j) : P G c k = P G c' k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [P, P, ih fun j hj => h j (by omega), h k (by omega)]

theorem P_add (c : ℕ → X) (n k : ℕ) : P G c (n + k) = P G c n * P G (fun j => c (n + j)) k := by
  induction k with
  | zero => simp [P]
  | succ k ih => rw [← add_assoc, P, P, ih, mul_assoc]

theorem P_act (l : ℕ × Bool) (c : ℕ → X) {k : ℕ} (h : k ≠ l.1 + 1) :
    P G (act G l c) k = P G c k := by
  rcases Nat.lt_or_ge l.1 k with hk | hk
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (show l.1 + 2 ≤ k by omega)
    have h2 : P G (act G l c) (l.1 + 2) = P G c (l.1 + 2) := by
      rw [P, P, P, P, mul_assoc, act_pair, mul_assoc,
        P_congr fun j hj => act_of_ne l c (by omega) (by omega)]
    rw [P_add _ (l.1 + 2) m, P_add _ (l.1 + 2) m, h2, P_congr fun j _ => act_of_ne l c (by omega) (by omega)]
  · exact P_congr fun j hj => act_of_ne l c (by omega) (by omega)

theorem actW_of_lt {N : ℕ} {w : Word} (hw : Valid N w) (c : ℕ → X) {k : ℕ} (hk : N < k) :
    actW G w c k = c k := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih =>
    have hl := hw l (by simp)
    rw [actW, ih (fun l h => hw l (by simp [h])), act_of_ne l c (by omega) (by omega)]

theorem P_actW {N : ℕ} {w : Word} (hw : Valid N w) (c : ℕ → X) :
    P G (actW G w c) (N + 1) = P G c (N + 1) := by
  induction w generalizing c with
  | nil => rfl
  | cons l w ih =>
    have hl := hw l (by simp)
    rw [actW, ih (fun l h => hw l (by simp [h])), P_act l c (by omega)]

/-! ### The chain of a word -/

variable (R) in
/-- The simplex with front `s` and last vertices `a, b`. -/
def cell {k : ℕ} (s : Fin k → X) (a b : X) : C R X (k + 2) := single (sn (sn s a) b) 1

variable (R) in
/-- The chain of a positive crossing with colours `a, b`; `g` is the product of the colours to the
left, and `U` the front vertices as a function of that product. -/
def K {k : ℕ} (U : G → Fin k → X) (g : G) (a b : X) : C R X (k + 2) :=
  cell R (U g) a b - cell R (U (g * μ a)) a b - cell R (U (g * μ b)) ((μ b : G)⁻¹ • a) b
    + cell R (U (g * μ a * μ b)) ((μ b : G)⁻¹ • a) b

variable (R) in
/-- The chain of a crossing: a negative crossing is a positive one read backwards. -/
def Kl {k : ℕ} (U : G → Fin k → X) (c : ℕ → X) (l : ℕ × Bool) : C R X (k + 2) :=
  if l.2 then K R U (P G c l.1) (c l.1) (c (l.1 + 1))
  else - K R U (P G c l.1) ((μ (c l.1) : G) • c (l.1 + 1)) (c l.1)

variable (R) in
/-- The chain of a word. -/
def Z {k : ℕ} (U : G → Fin k → X) : (ℕ → X) → Word → C R X (k + 2)
  | _, [] => 0
  | c, l :: w => Kl R U c l + Z U (act G l c) w

variable (R) in
/-- The boundary term of a strand of colour `x`. -/
def A {k : ℕ} (U : G → Fin k → X) (g : G) (x : X) : C R X (k + 1) :=
  single (sn (U g) x) 1 - single (sn (U (g * μ x)) x) 1

variable (R) in
/-- The boundary terms of the strands `0, …, N`. -/
def S {k : ℕ} (U : G → Fin k → X) (N : ℕ) (c : ℕ → X) : C R X (k + 1) :=
  ∑ k ∈ Finset.range (N + 1), A R U (P G c k) (c k)

theorem dS_cell {k : ℕ} (s : Fin (k + 1) → X) (a b : X) :
    d R X (k + 2) (cell R s a b) = ∑ j : Fin (k + 1), (-1 : R) ^ (j : ℕ) •
      cell R (s ∘ j.succAbove) a b + (-1 : R) ^ (k + 1) • single (sn s b) 1
        - (-1 : R) ^ (k + 1) • single (sn s a) 1 := by
  rw [cell, d_single, dS_sn, dS_sn, map_add, map_smul, J_single, dS, map_sum, map_sum]
  simp only [map_smul, J_single, cell]
  rw [pow_succ (-1 : R) (k + 1)]
  module

theorem d_K {k : ℕ} (U : G → Fin (k + 1) → X) (g : G) (a b : X) :
    d R X (k + 2) (K R U g a b) = ∑ j : Fin (k + 1), (-1 : R) ^ (j : ℕ) •
      K R (fun g => U g ∘ j.succAbove) g a b + (-1 : R) ^ (k + 1) •
        ((A R U g b + A R U (g * μ b) ((μ b : G)⁻¹ • a)) - (A R U g a + A R U (g * μ a) b)) := by
  have e1 : g * μ b * μ ((μ b : G)⁻¹ • a) = g * μ a * μ b := by rw [μ_smul]; group
  simp only [K, A, map_add, map_sub, dS_cell, e1, smul_add, smul_sub, Finset.sum_add_distrib,
    Finset.sum_sub_distrib]
  abel

theorem S_act {k : ℕ} (U : G → Fin k → X) {N : ℕ} {l : ℕ × Bool} (hl : l.1 < N) (c : ℕ → X) :
    S R U N (act G l c) - S R U N c =
      (A R U (P G c l.1) (act G l c l.1)
        + A R U (P G c l.1 * μ (act G l c l.1)) (act G l c (l.1 + 1)))
      - (A R U (P G c l.1) (c l.1) + A R U (P G c l.1 * μ (c l.1)) (c (l.1 + 1))) := by
  rw [S, S, ← Finset.sum_sub_distrib, Finset.sum_eq_add l.1 (l.1 + 1) (by omega)]
  · rw [P_act l c (by omega), P, P, P_act l c (by omega)]; abel
  · rintro j - ⟨h1, h2⟩
    rw [P_act l c h2, act_of_ne l c h1 h2, sub_self]
  · intro h; exact absurd (Finset.mem_range.2 (by omega)) h
  · intro h; exact absurd (Finset.mem_range.2 (by omega)) h

theorem d_Kl {k : ℕ} (U : G → Fin (k + 1) → X) {N : ℕ} {l : ℕ × Bool} (hl : l.1 < N) (c : ℕ → X) :
    d R X (k + 2) (Kl R U c l) = ∑ j : Fin (k + 1), (-1 : R) ^ (j : ℕ) •
      Kl R (fun g => U g ∘ j.succAbove) c l
        + (-1 : R) ^ (k + 1) • (S R U N (act G l c) - S R U N c) := by
  rw [S_act U hl]
  obtain ⟨i, b⟩ := l
  cases b
  · have e1 : ((μ (c i) : G)⁻¹ • (μ (c i) : G) • c (i + 1)) = c (i + 1) := inv_smul_smul _ _
    simp only [Kl, act, Bool.false_eq_true, if_false, if_true, map_neg, d_K, e1, smul_neg,
      Finset.sum_neg_distrib, Nat.add_eq_left, one_ne_zero]
    module
  · simp only [Kl, act, if_true, d_K]
    simp

/-- **The boundary of the chain of a word.** -/
theorem d_Z {k : ℕ} (U : G → Fin (k + 1) → X) {N : ℕ} {w : Word} (hw : Valid N w) (c : ℕ → X) :
    d R X (k + 2) (Z R U c w) = ∑ j : Fin (k + 1), (-1 : R) ^ (j : ℕ) •
      Z R (fun g => U g ∘ j.succAbove) c w
        + (-1 : R) ^ (k + 1) • (S R U N (actW G w c) - S R U N c) := by
  induction w generalizing c with
  | nil => simp [Z, actW]
  | cons l w ih =>
    simp only [Z, actW, map_add, smul_add, Finset.sum_add_distrib]
    rw [ih (fun l h => hw l (by simp [h])), d_Kl U (hw l (by simp))]
    module

theorem S_congr {k : ℕ} (U : G → Fin k → X) {N : ℕ} {c c' : ℕ → X} (h : ∀ j ≤ N, c j = c' j) :
    S R U N c = S R U N c' :=
  Finset.sum_congr rfl fun j hj => by
    have := Finset.mem_range.1 hj
    rw [h j (by omega), P_congr fun i hi => h i (by omega)]

/-! ### Fronts that move with the group, and constant fronts -/

omit [Colours G X] in
theorem cell_smul_mem {k : ℕ} (g : G) (s : Fin k → X) (a b : X) :
    cell R (g • s) (g • a) (g • b) - cell R s a b ∈ rel R G X (k + 2) := by
  have : sn (sn (g • s) (g • a)) (g • b) = g • sn (sn s a) b := by
    funext j
    refine Fin.lastCases ?_ (fun j => ?_) j
    · simp [sn]
    · refine Fin.lastCases ?_ (fun j => ?_) j <;> simp [sn]
  rw [cell, this]
  exact smul_mem_rel _ _

theorem K_mem_of_moving {k : ℕ} {U : G → Fin k → X} (hU : ∀ g h, U (g * h) = h⁻¹ • U g) (g : G)
    (a b : X) : K R U g a b ∈ rel R G X (k + 2) := by
  have hb : (μ b : G)⁻¹ • b = b := by rw [inv_smul_eq_iff, μ_fix]
  have h1 := cell_smul_mem (R := R) (μ b : G)⁻¹ (U g) a b
  have h2 := cell_smul_mem (R := R) (μ b : G)⁻¹ (U (g * μ a)) a b
  rw [hb, ← hU] at h1 h2
  have : K R U g a b = (cell R (U (g * μ a * μ b)) ((μ b : G)⁻¹ • a) b - cell R (U (g * μ a)) a b)
      - (cell R (U (g * μ b)) ((μ b : G)⁻¹ • a) b - cell R (U g) a b) := by rw [K]; abel
  rw [this]
  exact Submodule.sub_mem _ h2 h1

theorem K_of_const {k : ℕ} {U : G → Fin k → X} (hU : ∀ g h, U g = U h) (g : G) (a b : X) :
    K R U g a b = 0 := by
  rw [K, hU (g * μ a) g, hU (g * μ b) g, hU (g * μ a * μ b) g]; abel

theorem Z_mem {k : ℕ} {U : G → Fin k → X} {V : Submodule R (C R X (k + 2))}
    (h : ∀ g a b, K R U g a b ∈ V) (c : ℕ → X) (w : Word) : Z R U c w ∈ V := by
  induction w generalizing c with
  | nil => exact V.zero_mem
  | cons l w ih =>
    refine V.add_mem ?_ (ih _)
    rw [Kl]
    split
    · exact h _ _ _
    · exact V.neg_mem (h _ _ _)

/-- The front `(p, r)`: the point `p` is fixed, and `r` is the colour of the leftmost region. -/
def front (p r : X) : G → Fin 2 → X := fun g => ![p, g⁻¹ • r]

variable (R G) in
/-- **The volume chain** of a coloured word, with base points `p` and `r`. -/
def vol (p r : X) (c : ℕ → X) (w : Word) : C R X 4 := Z R (front (G := G) p r) c w

/-- **The volume chain of a closed braid is a cycle**, up to the relations. -/
theorem Z_cycle {N : ℕ} {w : Word} (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N, actW G w c j = c j) (p r : X) : d R X 3 (vol R G p r c w) ∈ rel R G X 3 := by
  rw [vol, d_Z _ hw, S_congr _ hc, sub_self, smul_zero, add_zero, Fin.sum_univ_two]
  refine Submodule.add_mem _ (Submodule.smul_mem _ _ (Z_mem (K_mem_of_moving fun g h => ?_) _ _))
    (Submodule.smul_mem _ _ (Z_mem (fun g a b => ?_) _ _))
  · funext j; fin_cases j; simp [front, mul_smul]
  · rw [K_of_const (fun g h => ?_)]
    · exact Submodule.zero_mem _
    · funext j; fin_cases j; simp [front]

/-- The volume chain does not depend on the colour of the leftmost region. -/
theorem vol_region {N : ℕ} {w : Word} (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N, actW G w c j = c j) (p r r' : X) :
    vol R G p r c w - vol R G p r' c w ∈ bd R G X 4 := by
  have h := d_Z (R := R) (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r']) hw c
  rw [S_congr _ hc, sub_self, smul_zero, add_zero, Fin.sum_univ_three] at h
  have e1 : (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r'] ∘ (1 : Fin 3).succAbove) = front p r' := by
    funext g j; fin_cases j <;> rfl
  have e2 : (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r'] ∘ (2 : Fin 3).succAbove) = front p r := by
    funext g j; fin_cases j <;> rfl
  have h0 : Z R (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r'] ∘ (0 : Fin 3).succAbove) c w
      ∈ bd R G X 4 := by
    refine rel_le_bd _ (Z_mem (K_mem_of_moving fun g h => ?_) _ _)
    funext j; fin_cases j <;> simp [mul_smul]
  rw [e1, e2] at h
  have h' := d_mem_bd (G := G) (Z R (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r']) c w)
  have : vol R G p r c w - vol R G p r' c w
      = d R X 4 (Z R (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r']) c w)
        - Z R (fun g : G => ![p, g⁻¹ • r, g⁻¹ • r'] ∘ (0 : Fin 3).succAbove) c w := by
    rw [h, vol, vol]; simp; abel
  rw [this]
  exact Submodule.sub_mem _ h' h0

/-- The volume chain does not depend on the fixed point. -/
theorem vol_point {N : ℕ} {w : Word} (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N, actW G w c j = c j) (p p' r : X) :
    vol R G p r c w - vol R G p' r c w ∈ bd R G X 4 := by
  have h := d_Z (R := R) (fun g : G => ![p, p', g⁻¹ • r]) hw c
  rw [S_congr _ hc, sub_self, smul_zero, add_zero, Fin.sum_univ_three] at h
  have e0 : (fun g : G => ![p, p', g⁻¹ • r] ∘ (0 : Fin 3).succAbove) = front p' r := by
    funext g j; fin_cases j <;> rfl
  have e1 : (fun g : G => ![p, p', g⁻¹ • r] ∘ (1 : Fin 3).succAbove) = front p r := by
    funext g j; fin_cases j <;> rfl
  have h2 : Z R (fun g : G => ![p, p', g⁻¹ • r] ∘ (2 : Fin 3).succAbove) c w
      ∈ (⊥ : Submodule R (C R X 4)) :=
    Z_mem (fun g a b => by
      rw [K_of_const (fun g h => by funext j; fin_cases j <;> rfl)]; exact Submodule.zero_mem _) _ _
  rw [e0, e1, (Submodule.mem_bot R).1 h2] at h
  have h' := d_mem_bd (G := G) (Z R (fun g : G => ![p, p', g⁻¹ • r]) c w)
  have : vol R G p r c w - vol R G p' r c w
      = - d R X 4 (Z R (fun g : G => ![p, p', g⁻¹ • r]) c w) := by
    rw [h, vol, vol]; simp [sub_eq_add_neg]
  rw [this]
  exact Submodule.neg_mem _ h'

/-- **The class of the volume chain does not depend on the base points.** -/
theorem Z_base {N : ℕ} {w : Word} (hw : Valid N w) {c : ℕ → X}
    (hc : ∀ j ≤ N, actW G w c j = c j) (p r p' r' : X) :
    vol R G p r c w - vol R G p' r' c w ∈ bd R G X 4 := by
  have := Submodule.add_mem _ (vol_point (R := R) hw hc p p' r) (vol_region (R := R) hw hc p' r r')
  rwa [sub_add_sub_cancel] at this

end MathlibExt.CrossingChains
