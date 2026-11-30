import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Star
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# M_tower front F3e: links 1–2 of the def → polylog map

Probe-side Lean (epic `qou-mfx2`, front F3e; owner, 2026-11-30: *"Formalise links 1–2 in Lean:
E_k, piece locality, and Stokes as face gluing."*). Not a content block. No `sorry`, no axiom.

* **L1, link 1 (def = pexp).** `hol w` is the ordered product of the letters of `w`
  (`def:mass-identity`). It is multiplicative under concatenation (`hol_append`), and its
  adjoint is the reversed, starred word (`star_hol`).
* **L2, the abstract Markov tower.** `MarkovTower A n` is a real star algebra `A`, a trace `τ`,
  a filtration `S 0 = ⊥ ≤ S 1 ≤ … ≤ S n = ⊤` and maps `E k : A → S k`. Each `E k` fixes `S k`,
  is an `S k`-bimodule map, preserves `τ` and commutes with `star`. From these fields and
  nondegeneracy of `τ` on each level (`Nondeg`, a named hypothesis), the file proves:
  - `E_comp_le`: `E j ∘ E k = E j` for `j ≤ k`;
  - `pair_E_left`, `pair_E_right`: `E k` is self-adjoint for `⟨x, y⟩ = τ(x† y)`;
  - `E_zero`: `E 0 x = τ(x)·1`;
  - `pythagoras`: `N(E_k x) = N(E_j x) + N(E_k x − E_j x)`, hence `cos_sq`:
    `1/R = ⟨E_j x, E_k x⟩² / (N(E_j x) N(E_k x)) = cos² θ`;
  - `telescope_prod`: `∏_{k<n} R_k = τ(x†x)/τ(x)²`, and `Z_eq`:
    `Z = ∏ 1/R_k = τ(x)²/τ(x†x)`.
  Here `R_k = N(E_{k+1} x)/N(E_k x)` and `N y = τ(y† y)`. This is the brief's `R_{k+1}`; the
  index shift puts `E_0 = τ` at `k = 0`.
* **L3, piece locality.** `E_indep`: if `τ(c b) = τ(c) τ(b)` for every `c ∈ S m`, then
  `E_k b = τ(b)·1` for `k ≤ m`. For `x = a b` with `a ∈ S m` and `b` in a subalgebra `B` that
  factorises against `S m` and that each `E k` with `k ≥ m` maps into itself:
  `ratio_below`: `R_k(ab) = R_k(a)` below the cut; `ratio_above`: `R_k(ab) = R_k(b)` above it;
  `ratio_mul`, `Z_mul`: Z is multiplicative across the cut.
* **L4, Stokes as face gluing.** `gluing_pairing`: if `e y e = δ E_k(y) e` on `S (k+1)`,
  `τ(e w) = τ(e) τ(w)` on `S (k+1)`, and `δ τ(e) = 1`, then
  `τ(e y† e y) = N(E_k y)`. Hence `ratio_gluing`: `R_k(x) = τ(y† y)/τ(e y† e y)` with
  `y = E_{k+1} x`. `markov_norm_convD` shows that `δ τ(e) = 1` holds at convention D, with
  `e = q − σ`, `δ = [2]`, `τ(e) = q − z_D`. This is the normalisation of `f3b_jones_gluing.lean`.

What the corpus discharges, and what stays a hypothesis, is listed at the end of the file.
-/

namespace QOU.MTowerF3e

open scoped BigOperators

/-! ## L1: the holonomy is the ordered product of letters -/

section L1
variable {A ι : Type*}

/-- `hol w`: the path-ordered product of the letters of the word `w`. -/
def hol [Monoid A] (letter : ι → A) (w : List ι) : A := (w.map letter).prod

theorem hol_nil [Monoid A] (letter : ι → A) : hol letter [] = 1 := rfl

/-- **Link 1, multiplicativity.** Concatenating words multiplies holonomies. -/
theorem hol_append [Monoid A] (letter : ι → A) (w w' : List ι) :
    hol letter (w ++ w') = hol letter w * hol letter w' := by
  simp [hol, List.prod_append]

/-- The adjoint of a holonomy is the holonomy of the reversed word with starred letters. -/
theorem star_hol [Monoid A] [StarMul A] (letter : ι → A) (w : List ι) :
    star (hol letter w) = hol (fun i => star (letter i)) w.reverse := by
  induction w with
  | nil => simp [hol]
  | cons i w ih =>
    simp only [hol, List.map_cons, List.prod_cons, List.reverse_cons, List.map_append,
      List.prod_append, List.map_nil, List.prod_nil, mul_one, star_mul] at ih ⊢
    rw [ih]

end L1

/-! ## L2: the abstract Markov tower with conditional expectations -/

/-- A real star algebra with a trace and a filtration `⊥ = S 0 ≤ … ≤ S n = ⊤` with conditional
expectations `E k : A → S k`. Each field is a property of the Jones conditional expectations of a
Markov tower. -/
structure MarkovTower (A : Type*) [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (n : ℕ) where
  τ : A →ₗ[ℝ] ℝ
  tau_one : τ 1 = 1
  tau_comm : ∀ a b, τ (a * b) = τ (b * a)
  S : ℕ → Subalgebra ℝ A
  mono : Monotone S
  bot : S 0 = ⊥
  top : S n = ⊤
  E : ℕ → A →ₗ[ℝ] A
  E_mem : ∀ k x, E k x ∈ S k
  E_fix : ∀ k a, a ∈ S k → E k a = a
  E_left : ∀ k a x, a ∈ S k → E k (a * x) = a * E k x
  E_right : ∀ k a x, a ∈ S k → E k (x * a) = E k x * a
  tau_E : ∀ k x, τ (E k x) = τ x
  E_star : ∀ k x, E k (star x) = star (E k x)

namespace MarkovTower

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A] {n : ℕ}
variable (T : MarkovTower A n)

/-- Nondegeneracy of the trace form on level `k` (named hypothesis). -/
def Nondeg (k : ℕ) : Prop := ∀ d ∈ T.S k, (∀ c ∈ T.S k, T.τ (c * d) = 0) → d = 0

/-- The Frobenius pairing `⟨x, y⟩ = τ(x† y)`. -/
def P (x y : A) : ℝ := T.τ (star x * y)

/-- The Frobenius norm square `N x = τ(x† x)`. -/
def N (x : A) : ℝ := T.P x x

/-- The telescoping ratio `R_k(x) = N(E_{k+1} x) / N(E_k x)`. -/
noncomputable def ratio (k : ℕ) (x : A) : ℝ := T.N (T.E (k + 1) x) / T.N (T.E k x)

theorem E_idem (k : ℕ) (x : A) : T.E k (T.E k x) = T.E k x := T.E_fix _ _ (T.E_mem _ _)

theorem star_mem (k : ℕ) {a : A} (ha : a ∈ T.S k) : star a ∈ T.S k := by
  rw [← T.E_fix k a ha, ← T.E_star]; exact T.E_mem _ _

/-- `τ(c E_k x) = τ(c x)` for `c ∈ S k`. -/
theorem tau_mul_E (k : ℕ) {c : A} (hc : c ∈ T.S k) (x : A) :
    T.τ (c * T.E k x) = T.τ (c * x) := by
  rw [← T.E_left k c x hc, T.tau_E]

theorem algebraMap_mem (k : ℕ) (r : ℝ) : algebraMap ℝ A r ∈ T.S k :=
  (T.S k).algebraMap_mem r

theorem tau_algebraMap (r : ℝ) : T.τ (algebraMap ℝ A r) = r := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, T.tau_one, smul_eq_mul, mul_one]

/-- **The tower property, derived.** `E j ∘ E k = E j` for `j ≤ k`, given nondegeneracy on `S j`. -/
theorem E_comp_le {j k : ℕ} (hnd : T.Nondeg j) (hjk : j ≤ k) (x : A) :
    T.E j (T.E k x) = T.E j x := by
  have hd := hnd (T.E j (T.E k x) - T.E j x) (sub_mem (T.E_mem _ _) (T.E_mem _ _)) (by
    intro c hc
    rw [mul_sub, map_sub, T.tau_mul_E j hc, T.tau_mul_E j hc, T.tau_mul_E k (T.mono hjk hc),
      sub_self])
  exact sub_eq_zero.mp hd

theorem E_comp_ge {j k : ℕ} (hjk : j ≤ k) (x : A) : T.E k (T.E j x) = T.E j x :=
  T.E_fix _ _ (T.mono hjk (T.E_mem _ _))

/-- `E_k` is self-adjoint for the pairing (left slot). -/
theorem pair_E_left (k : ℕ) (x y : A) : T.P (T.E k x) y = T.P (T.E k x) (T.E k y) := by
  unfold P
  have hs : star (T.E k x) ∈ T.S k := T.star_mem k (T.E_mem _ _)
  rw [← T.tau_mul_E k hs]

/-- `E_k` is self-adjoint for the pairing (right slot). -/
theorem pair_E_right (k : ℕ) (x y : A) : T.P x (T.E k y) = T.P (T.E k x) (T.E k y) := by
  unfold P
  rw [← T.tau_E k (star x * T.E k y), T.E_right k _ _ (T.E_mem _ _), T.E_star]

/-- `E_0 = τ`: the bottom expectation is the trace. -/
theorem E_zero (x : A) : T.E 0 x = algebraMap ℝ A (T.τ x) := by
  have h := T.E_mem 0 x
  rw [T.bot, Algebra.mem_bot] at h
  obtain ⟨r, hr⟩ := h
  have : r = T.τ x := by rw [← T.tau_E 0 x, ← hr, T.tau_algebraMap]
  rw [← hr, this]

theorem E_top (x : A) : T.E n x = x := T.E_fix _ _ (by rw [T.top]; trivial)

theorem N_algebraMap (r : ℝ) : T.N (algebraMap ℝ A r) = r ^ 2 := by
  unfold N P
  rw [← algebraMap_star_comm, star_trivial, ← map_mul, T.tau_algebraMap, sq]

theorem N_E_zero (x : A) : T.N (T.E 0 x) = T.τ x ^ 2 := by rw [T.E_zero, T.N_algebraMap]

theorem N_smul (r : ℝ) (y : A) : T.N (r • y) = r ^ 2 * T.N y := by
  unfold N P
  rw [star_smul, star_trivial, smul_mul_smul_comm, map_smul, smul_eq_mul, sq]

/-- **Pythagoras.** For `j ≤ k`, `N(E_k x) = N(E_j x) + N(E_k x − E_j x)`. -/
theorem pythagoras {j k : ℕ} (hnd : T.Nondeg j) (hjk : j ≤ k) (x : A) :
    T.N (T.E k x) = T.N (T.E j x) + T.N (T.E k x - T.E j x) := by
  have h1 : T.P (T.E j x) (T.E k x) = T.N (T.E j x) := by
    rw [T.pair_E_left, T.E_comp_le hnd hjk]; rfl
  have h2 : T.P (T.E k x) (T.E j x) = T.N (T.E j x) := by
    rw [T.pair_E_right j (T.E k x) x, T.E_comp_le hnd hjk]; rfl
  unfold N P at *
  rw [star_sub, sub_mul, mul_sub, mul_sub, map_sub, map_sub, map_sub, h1, h2]
  ring

/-- The cross pairing is the smaller norm: `⟨E_j x, E_k x⟩ = N(E_j x)` for `j ≤ k`. -/
theorem pair_E_le {j k : ℕ} (hnd : T.Nondeg j) (hjk : j ≤ k) (x : A) :
    T.P (T.E j x) (T.E k x) = T.N (T.E j x) := by
  rw [T.pair_E_left, T.E_comp_le hnd hjk]; rfl

/-- **`1/R = cos² θ`.** `N(E_j x)/N(E_k x) = ⟨E_j x, E_k x⟩² / (N(E_j x) N(E_k x))`. -/
theorem cos_sq {j k : ℕ} (hnd : T.Nondeg j) (hjk : j ≤ k) (x : A)
    (hj : T.N (T.E j x) ≠ 0) (hk : T.N (T.E k x) ≠ 0) :
    T.N (T.E j x) / T.N (T.E k x)
      = T.P (T.E j x) (T.E k x) ^ 2 / (T.N (T.E j x) * T.N (T.E k x)) := by
  rw [T.pair_E_le hnd hjk]
  field_simp

/-- `1/R_k = cos² θ_k` for the telescoping ratio. -/
theorem inv_ratio_cos_sq (k : ℕ) (hnd : T.Nondeg k) (x : A)
    (hj : T.N (T.E k x) ≠ 0) (hk : T.N (T.E (k + 1) x) ≠ 0) :
    (T.ratio k x)⁻¹
      = T.P (T.E k x) (T.E (k + 1) x) ^ 2 / (T.N (T.E k x) * T.N (T.E (k + 1) x)) := by
  rw [ratio, inv_div, T.cos_sq hnd (Nat.le_succ k) x hj hk]

/-- A telescoping product over a field. -/
theorem telescope (f : ℕ → ℝ) (m : ℕ) (hf : ∀ k ≤ m, f k ≠ 0) :
    ∏ k ∈ Finset.range m, f (k + 1) / f k = f m / f 0 := by
  induction m with
  | zero => simp [div_self (hf 0 le_rfl)]
  | succ m ih =>
    rw [Finset.prod_range_succ, ih (fun k hk => hf k (by omega))]
    have := hf m (by omega)
    field_simp

/-- **Telescoping.** `∏_{k<n} R_k(x) = τ(x†x)/τ(x)²` when every `N(E_k x)` is nonzero. -/
theorem telescope_prod (x : A) (hne : ∀ k ≤ n, T.N (T.E k x) ≠ 0) :
    ∏ k ∈ Finset.range n, T.ratio k x = T.N x / T.τ x ^ 2 := by
  unfold ratio
  rw [telescope (fun k => T.N (T.E k x)) n hne, T.E_top, T.N_E_zero]

/-- **`Z = ∏ 1/R_k = |τ x|²/τ(x†x)`** (F3c's convention). -/
theorem Z_eq (x : A) (hne : ∀ k ≤ n, T.N (T.E k x) ≠ 0) :
    ∏ k ∈ Finset.range n, (T.ratio k x)⁻¹ = T.τ x ^ 2 / T.N x := by
  rw [Finset.prod_inv_distrib, T.telescope_prod x hne, inv_div]

/-! ## L3: piece locality -/

/-- **Independence forces a scalar expectation.** If `τ(c b) = τ(c) τ(b)` for every `c ∈ S m`
and `τ` is nondegenerate on `S m`, then `E_m b = τ(b)·1`. -/
theorem E_indep {m : ℕ} (hnd : T.Nondeg m) {b : A}
    (hb : ∀ c ∈ T.S m, T.τ (c * b) = T.τ c * T.τ b) :
    T.E m b = algebraMap ℝ A (T.τ b) := by
  have hd := hnd (T.E m b - algebraMap ℝ A (T.τ b))
    (sub_mem (T.E_mem _ _) (T.algebraMap_mem _ _)) (by
      intro c hc
      rw [mul_sub, map_sub, T.tau_mul_E m hc, ← Algebra.commutes, ← Algebra.smul_def,
        map_smul, hb c hc, smul_eq_mul, mul_comm, sub_self])
  exact sub_eq_zero.mp hd

section locality

variable {m : ℕ} (hnd : ∀ k, T.Nondeg k) (B : Subalgebra ℝ A)
  (hBfac : ∀ c ∈ T.S m, ∀ y ∈ B, T.τ (c * y) = T.τ c * T.τ y)
  (hBE : ∀ k, m ≤ k → ∀ y ∈ B, T.E k y ∈ B)
  (hBstar : ∀ y ∈ B, star y ∈ B)
include hnd hBfac

/-- Below the cut the right piece is a scalar: `E_k b = τ(b)·1` for `k ≤ m`, `b ∈ B`. -/
theorem E_piece_scalar {k : ℕ} (hk : k ≤ m) {b : A} (hb : b ∈ B) :
    T.E k b = algebraMap ℝ A (T.τ b) :=
  T.E_indep (hnd k) (fun c hc => hBfac c (T.mono hk hc) b hb)

/-- Below the cut: `E_k(a b) = τ(b) E_k(a)` for `a ∈ S m`, `b ∈ B`, `k ≤ m`. -/
theorem E_mul_below {k : ℕ} (hk : k ≤ m) {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B) :
    T.E k (a * b) = T.τ b • T.E k a := by
  rw [← T.E_comp_le (hnd k) hk, T.E_left m a b ha,
    T.E_piece_scalar hnd B hBfac le_rfl hb, ← Algebra.commutes, ← Algebra.smul_def, map_smul]

/-- **Piece locality below the cut.** `R_k(a b) = R_k(a)` for `k + 1 ≤ m`, if `τ b ≠ 0`. -/
theorem ratio_below {k : ℕ} (hk : k + 1 ≤ m) {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B)
    (htb : T.τ b ≠ 0) : T.ratio k (a * b) = T.ratio k a := by
  unfold ratio
  rw [T.E_mul_below hnd B hBfac hk ha hb, T.E_mul_below hnd B hBfac (by omega) ha hb,
    T.N_smul, T.N_smul]
  exact mul_div_mul_left _ _ (pow_ne_zero 2 htb)

/-- The right piece has trivial ratios below the cut: `R_k(b) = 1` for `k + 1 ≤ m`. -/
theorem ratio_piece_below {k : ℕ} (hk : k + 1 ≤ m) {b : A} (hb : b ∈ B) (htb : T.τ b ≠ 0) :
    T.ratio k b = 1 := by
  unfold ratio
  rw [T.E_piece_scalar hnd B hBfac hk hb, T.E_piece_scalar hnd B hBfac (by omega) hb,
    T.N_algebraMap]
  exact div_self (pow_ne_zero 2 htb)

include hBstar in
omit hnd in
/-- Factorisation of the norm across the cut: `N(a y) = N(a) N(y)` for `a ∈ S m`, `y ∈ B`. -/
theorem N_mul_across {a y : A} (ha : a ∈ T.S m) (hy : y ∈ B) :
    T.N (a * y) = T.N a * T.N y := by
  unfold N P
  have hC : star a * a ∈ T.S m := mul_mem (T.star_mem m ha) ha
  have h1 : star (a * y) * (a * y) = star y * ((star a * a) * y) := by
    rw [star_mul]; simp only [mul_assoc]
  rw [h1, T.tau_comm, mul_assoc, hBfac _ hC _ (mul_mem hy (hBstar y hy)), T.tau_comm y]

include hBE hBstar

omit hnd in
/-- **Piece locality above the cut.** `R_k(a b) = R_k(b)` for `m ≤ k`, if `N a ≠ 0`. -/
theorem ratio_above {k : ℕ} (hk : m ≤ k) {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B)
    (hNa : T.N a ≠ 0) : T.ratio k (a * b) = T.ratio k b := by
  unfold ratio
  have ha1 : a ∈ T.S k := T.mono hk ha
  have ha2 : a ∈ T.S (k + 1) := T.mono (by omega) ha
  rw [T.E_left k a b ha1, T.E_left (k + 1) a b ha2,
    T.N_mul_across B hBfac hBstar ha (hBE _ (by omega) _ hb),
    T.N_mul_across B hBfac hBstar ha (hBE _ hk _ hb)]
  exact mul_div_mul_left _ _ hNa

omit hnd hBfac hBE hBstar in
/-- The left piece has trivial ratios above the cut: `R_k(a) = 1` for `m ≤ k`. -/
theorem ratio_piece_above {k : ℕ} (hk : m ≤ k) {a : A} (ha : a ∈ T.S m) (hNa : T.N a ≠ 0) :
    T.ratio k a = 1 := by
  unfold ratio
  rw [T.E_fix k a (T.mono hk ha), T.E_fix (k + 1) a (T.mono (by omega) ha)]
  exact div_self hNa

/-- **Each ratio splits:** `R_k(a b) = R_k(a) · R_k(b)` for every `k`. -/
theorem ratio_mul (k : ℕ) {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B)
    (htb : T.τ b ≠ 0) (hNa : T.N a ≠ 0) :
    T.ratio k (a * b) = T.ratio k a * T.ratio k b := by
  rcases Nat.lt_or_ge k m with h | h
  · rw [T.ratio_below hnd B hBfac h ha hb htb, T.ratio_piece_below hnd B hBfac h hb htb,
      mul_one]
  · rw [T.ratio_above B hBfac hBE hBstar h ha hb hNa, T.ratio_piece_above h ha hNa, one_mul]

/-- **Z is multiplicative across the cut:** `Z(a b) = Z(a) Z(b)`. -/
theorem Z_mul {a b : A} (ha : a ∈ T.S m) (hb : b ∈ B) (htb : T.τ b ≠ 0) (hNa : T.N a ≠ 0) :
    ∏ k ∈ Finset.range n, (T.ratio k (a * b))⁻¹
      = (∏ k ∈ Finset.range n, (T.ratio k a)⁻¹) * ∏ k ∈ Finset.range n, (T.ratio k b)⁻¹ := by
  rw [← Finset.prod_mul_distrib]
  refine Finset.prod_congr rfl (fun k _ => ?_)
  rw [T.ratio_mul hnd B hBfac hBE hBstar k ha hb htb hNa, mul_inv]

end locality

/-! ## L4: Stokes as face gluing -/

section gluing

variable (k : ℕ) (e : A) (δ : ℝ)
  (habs : ∀ y ∈ T.S (k + 1), e * y * e = δ • (T.E k y * e))
  (hmarkov : ∀ w ∈ T.S (k + 1), T.τ (e * w) = T.τ e * T.τ w)
  (hnorm : δ * T.τ e = 1)
include habs hmarkov hnorm

/-- **Face gluing computes the lower pairing.** With `e y e = δ E_k(y) e`, the Markov property
of `e` and `δ τ(e) = 1`: `τ(e y† e y) = N(E_k y)` for `y ∈ S (k+1)`. -/
theorem gluing_pairing {y : A} (hy : y ∈ T.S (k + 1)) :
    T.τ (e * star y * e * y) = T.N (T.E k y) := by
  have hsE : star (T.E k y) ∈ T.S (k + 1) :=
    T.mono (Nat.le_succ k) (T.star_mem k (T.E_mem _ _))
  rw [habs (star y) (T.star_mem _ hy), T.E_star, smul_mul_assoc, map_smul, smul_eq_mul,
    mul_assoc, T.tau_comm, mul_assoc, hmarkov _ (mul_mem hy hsE), ← mul_assoc, hnorm, one_mul,
    T.tau_comm]
  show T.P (T.E k y) y = T.P (T.E k y) (T.E k y)
  exact T.pair_E_left k y y

/-- **Stokes as face gluing.** `R_k(x) = τ(y† y)/τ(e y† e y)` with `y = E_{k+1} x`. -/
theorem ratio_gluing (hnd : T.Nondeg k) (x : A) :
    T.ratio k x = T.N (T.E (k + 1) x)
      / T.τ (e * star (T.E (k + 1) x) * e * T.E (k + 1) x) := by
  rw [T.gluing_pairing k e δ habs hmarkov hnorm (T.E_mem _ _),
    T.E_comp_le hnd (Nat.le_succ k)]
  rfl

end gluing

end MarkovTower

/-! ## The convention-D normalisation of the gluing face -/

/-- **`δ τ(e) = 1` at convention D.** With `e = q − σ`, `δ = [2] = q + q⁻¹` and
`τ(σ) = z_D = q³/(q²+1)`: `[2] (q − z_D) = 1`. Same normalisation as `glue_sq`,
`convD_tl_value` in `f3b_jones_gluing.lean`.

Cross-reference (PR #10498, not imported): `QOU.BraidsAndKnots.HeckeASEP` derives this `z_D`
from exclusion plus the Markov property (`markovPartialTrace_scalar_iff` forces the site weight
`t = q²`; `markovPartialTrace_zD` gives `q t/(1 + t) = z_D`; remark
`rem:exclusion-forces-convention-d`). Together with this lemma, the face-gluing normalisation
`hnorm` holds at the convention that exclusion forces. -/
theorem markov_norm_convD {R : Type*} [Field R] (q : R) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    (q + q⁻¹) * (q - q ^ 3 / (q ^ 2 + 1)) = 1 := by
  field_simp
  ring

/-!
## What is discharged, and what stays a hypothesis

Discharged in the corpus or in the F3b probe:
* `habs` on basis words of `TL_3`, `TL_4` with `δ = [2]`: `jones_TL3_*`, `jones_TL4_*` in
  `f3b_jones_gluing.lean`; `e² = δ e` for `e = q − σ` is `glue_sq` there.
* `hnorm`: `markov_norm_convD` above.
* Nondegeneracy of the TL Markov trace at generic `δ`: corpus
  `HeckeTemperleyLieb/TemperleyLiebMarkovNondegenerate.lean` (its own `MarkovTower` structure).

Still hypotheses here:
* The conditional expectations `E k` with all their fields on `H_n(q)`. In the corpus this is the
  OPEN class `HeckeConditionalExpectation` (bean `qou-iri6`). On `H_3 ⊃ H_2` it has an instance,
  `heckeConditionalExpectation_H2_H3`.
* `hmarkov` for general `w ∈ S (k+1)`, beyond the convention-D value on generators.
* The cut hypotheses `hBfac`, `hBE`, `hBstar` of piece locality. The F1 and F3b probes check them
  numerically (to 2e-68); here they are not proved.
-/

end QOU.MTowerF3e
