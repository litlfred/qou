import QOU.MassTheory.MTower.KenyonChainKron
import QOU.MassTheory.MTower.MassiveKenyonChain

/-!
# The triangular strip and the lattice class of the colour ladder

Bean `qou-mx0b`, open proofs (owner, 2026-12-01: "work on all open prrofs"). Pre-registration
`computations/probes/mtower/mx0b/open_proofs_preregistration.md`.

**P1 (triangular strip).** The box `Fin (n+4) × Fin 3` of the triangular grid: the square grid of
`KenyonChainKron.lean` (K4) plus the diagonals `(i, r)–(i+1, r+1)`, with conductances `a`
(horizontal), `b` (vertical) and `d` (diagonal); every vertex off the middle row grounded. The
Dirichlet Laplacian on the middle row has diagonal `2(a + b + d)` and off-diagonal `−a`
(`tri_dirichlet_eq_ladder`). With Kenyon's critical weights `b = tan θ₂ = x`, `d = tan θ₃ = y` and
`a = tan θ₁ = (1 − xy)/(x + y)` (the triangle faces close: `θ₁ + θ₂ + θ₃ = π/2`, real layer), the
scaled reduction `a⁻¹ L` is the ladder `T` iff `2(x + y)² = m²(1 − xy)` (`tri_matches_iff`).

**P2 (lattice class).** The matching curve `2(x + y)² = m²(1 − xy)`, `x, y ≥ 0`:
* at `y = 0` it is the square strip, `2x² = m²` (`tri_curve_square`): one cross edge per side
  forces the angle;
* for every `y` with `2y² < m²` it has exactly one `x > 0` (`tri_curve_exists_unique`), so the
  triangular class is a one-parameter family;
* its mirror-symmetric point `x = y` is unique: `x² = m²/(8 + m²)` (`tri_curve_mirror`).
So the class is not fixed by the chain: a canonical member needs a chosen criterion (minimal
degree gives the square strip; mirror symmetry gives the isosceles strip).

**Bundle (`colour_ladder_massive_kenyon_chain`).** The statement of
`prop:colour-ladder-massive-kenyon-chain`, in one theorem, for `q > 1` in an ordered field: the
massive splitting and Green-function rows (`MassiveKenyonChain.lean`, G1), the coupling and diagonal
in terms of `c_k = cosBeta (q²) k` (G2), the exact rates and their geometric bounds, the fan
exclusion (G3, with the reduced rim couplings positive and the ladder having no triangle), the square strip (K4), the ground (K1, K2), the rhombic-strip gaps with
`[k+1] > 0` (K3), and the triangular strips (P1, P2) with uniqueness of the positive root.
NOT proved here (real layer or argued only): the evaluations at `q = e^λ` (`sinh`, `tanh`, the
hyperbolic right triangle, the angle of parallelism, `gd`), the angle readings `tan(β_k/2)`,
`α_k + α_{k+1} > π/2` and the limits, and the EXISTENCE of the positive root of the matching curve
(it needs a square root; over `ℝ` it is `tri_curve_exists_unique` in
`QOU/Transcendental/MassTheory/MTower/TriangularStripReal.lean`).

No `sorry`, no axiom.
-/

set_option linter.unusedSectionVars false

namespace QOU.MassTheory.MTower.KenyonChainKron

open Finset MathlibExt.Electrical

section Tri

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Diagonal conductances `(i, r)–(i+1, r+1)` on the `(n+4) × 3` box. -/
def diagC (n : ℕ) (d : K) (x y : Fin (n + 4) × Fin 3) : K :=
  if ((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2) ∨ ((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2)
    then d else 0

/-- Triangular-grid conductances: the square grid plus the diagonals. -/
def triC (n : ℕ) (a b d : K) (x y : Fin (n + 4) × Fin 3) : K :=
  stripC n a b x y + diagC n d x y

/-- The triangular box as a network (`a, b, d ≥ 0`). -/
def tri (n : ℕ) (a b d : K) (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d) :
    Network (Fin (n + 4) × Fin 3) K where
  c := triC n a b d
  symm x y := by
    have hs := (strip n a b ha hb).symm x y
    have e3 : (((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2) ∨
        ((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2)) ↔
        (((y.1 : ℕ) + 1 = x.1 ∧ (y.2 : ℕ) + 1 = x.2) ∨
        ((x.1 : ℕ) + 1 = y.1 ∧ (x.2 : ℕ) + 1 = y.2)) := Or.comm
    unfold triC diagC
    simp only [strip] at hs
    rw [hs, if_congr e3 rfl rfl]
  nonneg x y := by
    have hs := (strip n a b ha hb).nonneg x y
    simp only [strip] at hs
    unfold triC diagC
    split_ifs <;> linarith

/-- Diagonal conductances from a kept vertex `(k+1, 1)`: two point masses. -/
theorem diagC_keep (n : ℕ) (d : K) (k : Fin (n + 2)) (z : Fin (n + 4) × Fin 3) :
    diagC n d (keep n k) z =
      (if z = (⟨k, by omega⟩, 0) then d else 0) + (if z = (⟨k + 2, by omega⟩, 2) then d else 0) := by
  obtain ⟨⟨i, hi⟩, ⟨r, hr⟩⟩ := z
  obtain ⟨k, hk⟩ := k
  have h0 : ((0 : Fin 3) : ℕ) = 0 := rfl
  have h1 : ((1 : Fin 3) : ℕ) = 1 := rfl
  have h2 : ((2 : Fin 3) : ℕ) = 2 := rfl
  simp only [diagC, keep, Prod.mk.injEq, Fin.ext_iff, h0, h1, h2]
  by_cases e1 : i = k + 2 ∧ r = 2
  · rw [if_pos (Or.inl ⟨by omega, by omega⟩), if_neg (by omega), if_pos e1]; ring
  · by_cases e2 : i = k ∧ r = 0
    · rw [if_pos (Or.inr ⟨by omega, by omega⟩), if_pos e2, if_neg e1]; ring
    · rw [if_neg (by omega), if_neg e2, if_neg e1]; ring

/-- Conductances from a kept vertex `(k+1, 1)`, as six point masses. -/
theorem triC_keep (n : ℕ) (a b d : K) (k : Fin (n + 2)) (z : Fin (n + 4) × Fin 3) :
    triC n a b d (keep n k) z =
      (if z = (⟨k, by omega⟩, 1) then a else 0) + (if z = (⟨k + 2, by omega⟩, 1) then a else 0) +
      (if z = (⟨k + 1, by omega⟩, 0) then b else 0) +
      (if z = (⟨k + 1, by omega⟩, 2) then b else 0) +
      ((if z = (⟨k, by omega⟩, 0) then d else 0) +
        (if z = (⟨k + 2, by omega⟩, 2) then d else 0)) := by
  rw [triC, stripC_keep, diagC_keep]

theorem triC_sum_keep (n : ℕ) (a b d : K) (k : Fin (n + 2)) :
    ∑ z, triC n a b d (keep n k) z = 2 * a + 2 * b + 2 * d := by
  simp only [triC_keep, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  ring

theorem triC_keep_keep (n : ℕ) (a b d : K) (k l : Fin (n + 2)) :
    triC n a b d (keep n k) (keep n l) =
      if (k : ℕ) + 1 = l ∨ (l : ℕ) + 1 = k then a else 0 := by
  have hd : diagC n d (keep n k) (keep n l) = 0 := by
    unfold diagC
    rw [if_neg]
    simp only [keep]
    have : ((1 : Fin 3) : ℕ) = 1 := rfl
    rw [this]; omega
  rw [triC, hd, add_zero, stripC_keep_keep]

/-- **P1.** The Dirichlet Laplacian of the triangular box on its middle row, scaled by `σ`, is the
ladder with diagonal `σ·2(a + b + d)` and coupling `σa`; with `σ = a⁻¹` and
`2(b + d) = ([2] − 2) a` it is the colour ladder `T`. -/
theorem tri_dirichlet_eq_ladder (n : ℕ) (q a b d : K) (ha : 0 < a) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hmass : 2 * (b + d) = (q + q⁻¹ - 2) * a) (k l : Fin (n + 2)) :
    a⁻¹ * (tri n a b d ha.le hb hd).lapM (keep n k) (keep n l) = ladder (q + q⁻¹) n k l := by
  have ha0 : a ≠ 0 := ha.ne'
  simp only [Network.lapM, tri, triC_sum_keep, triC_keep_keep, ladder]
  by_cases hkl : k = l
  · subst hkl
    simp only [if_true]
    rw [if_neg (by omega)]
    linear_combination a⁻¹ * hmass + (q + q⁻¹) * inv_mul_cancel₀ ha0
  · have hne : keep n k ≠ keep n l := by
      intro h; apply hkl; ext
      have := congrArg (fun x => (x.1 : ℕ)) h
      simp [keep] at this; exact this
    rw [if_neg hne, if_neg hkl]
    split_ifs <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> first | ring1 | (linear_combination (norm := ring1) (-1) * (mul_inv_cancel₀ ha0))

/-- With critical weights `b = x`, `d = y`, `a = (1 − xy)/(x + y)`, the matching condition
`2(b + d) = m² a` is `2(x + y)² = m²(1 − xy)`. -/
theorem tri_matches_iff (m2 x y : K) (hxy : 0 < x + y) :
    2 * (x + y) = m2 * ((1 - x * y) / (x + y)) ↔ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  have h : x + y ≠ 0 := hxy.ne'
  constructor
  · intro e; rw [mul_div_assoc', eq_div_iff h] at e; linear_combination e
  · intro e; rw [mul_div_assoc', eq_div_iff h]; linear_combination e

/-! ### P2 — the matching curve -/

/-- At `y = 0` the curve is the square strip `2x² = m²`. -/
theorem tri_curve_square (m2 x : K) :
    2 * (x + 0) ^ 2 = m2 * (1 - x * 0) ↔ 2 * x ^ 2 = m2 := by
  constructor <;> intro h <;> linear_combination h

/-- The mirror point `x = y` of the curve is `x²(8 + m²) = m²`. -/
theorem tri_curve_mirror (m2 x : K) :
    2 * (x + x) ^ 2 = m2 * (1 - x * x) ↔ x ^ 2 * (8 + m2) = m2 := by
  constructor <;> intro h <;> linear_combination h

open MathlibExt.Electrical.Ladder QOU.MassTheory.MTower.MassiveKenyonChain in
/-- **`prop:colour-ladder-massive-kenyon-chain`, bundled.** For `q > 1` in an ordered field,
with `[n] = qIntBal q n`, `[2] = q + q⁻¹`, `Q = q²` and `c_k = cosBeta Q k`:
(1) the massive splitting, the mass, the Dirichlet and infinite Green-function rows;
(2) the pivot-normalised coupling and diagonal in terms of `c_k`, and in `Q`-form;
(3) the exact rates and their geometric bounds;
(4) the fan is excluded: eliminating the hub joins every pair of rim vertices (positively, for
positive conductances), while among any three distinct ladder sites some pair is uncoupled, so
with three or more rim vertices the reduction is not the ladder; (5) the square strip realises `T`;
(6) no ungrounded network does, and the mass is the ground conductance;
(7) the rhombic-strip gaps; (8) the triangular strips. -/
theorem colour_ladder_massive_kenyon_chain (q : K) (hq : 1 < q) :
    -- (1) massive chain
    ((q + q⁻¹ = 2 + (q + q⁻¹ - 2) ∧ q + q⁻¹ - 2 = (q - 1) ^ 2 / q ∧ 0 < q + q⁻¹ - 2) ∧
      (∀ k : ℕ, (q + q⁻¹) * qIntBal q (k + 1) - qIntBal q k - qIntBal q (k + 2) = 0) ∧
      (∀ a b : ℕ, ((q + q⁻¹) * qIntBal q (a + 1) * qIntBal q (b + 1)
          - qIntBal q a * qIntBal q (b + 1) - qIntBal q (a + 1) * qIntBal q b)
            / qIntBal q (a + b + 2) = 1) ∧
      (q + q⁻¹) * (1 / (q - q⁻¹)) - 2 * (q⁻¹ / (q - q⁻¹)) = 1 ∧
      (∀ x : ℕ, (q + q⁻¹) * q⁻¹ ^ (x + 1) - q⁻¹ ^ x - q⁻¹ ^ (x + 2) = 0)) ∧
    -- (2) coupling and diagonal
    (∀ k : ℕ,
      qIntBal q k / qIntBal q (k + 2) = (1 - cosBeta (q ^ 2) k) / (1 + cosBeta (q ^ 2) k) ∧
      (q + q⁻¹) * qIntBal q k / qIntBal q (k + 1)
        = (q + q⁻¹) ^ 2 * ((1 - cosBeta (q ^ 2) k) / 2) ∧
      (1 - cosBeta (q ^ 2) k) / (1 + cosBeta (q ^ 2) k)
        = q ^ 2 * ((q ^ 2) ^ k - 1) / ((q ^ 2) ^ (k + 2) - 1) ∧
      (q + q⁻¹) * qIntBal q k / qIntBal q (k + 1)
        = (q ^ 2 + 1) * ((q ^ 2) ^ k - 1) / ((q ^ 2) ^ (k + 1) - 1)) ∧
    -- (3) rates
    (∀ k : ℕ,
      (q ^ 2) * ((q ^ 2) ^ k - 1) / ((q ^ 2) ^ (k + 2) - 1) - 1 / q ^ 2
          = -((q ^ 2) ^ 2 - 1) / (q ^ 2 * ((q ^ 2) ^ (k + 2) - 1)) ∧
      (q ^ 2 + 1) * ((q ^ 2) ^ k - 1) / ((q ^ 2) ^ (k + 1) - 1) - (1 + 1 / q ^ 2)
          = -((q ^ 2) ^ 2 - 1) / (q ^ 2 * ((q ^ 2) ^ (k + 1) - 1)) ∧
      cosBeta (q ^ 2) k - (q ^ 2 - 1) / (q ^ 2 + 1)
          = 2 * (q ^ 2 - 1) / ((q ^ 2 + 1) * ((q ^ 2) ^ (k + 1) - 1)) ∧
      ((q ^ 2) ^ 2 - 1) / (q ^ 2 * ((q ^ 2) ^ (k + 2) - 1)) ≤ (q ^ 2 + 1) / (q ^ 2) ^ (k + 2) ∧
      ((q ^ 2) ^ 2 - 1) / (q ^ 2 * ((q ^ 2) ^ (k + 1) - 1)) ≤ (q ^ 2 + 1) / (q ^ 2) ^ (k + 1)) ∧
    (1 + 1 / q ^ 2) - 2 * (1 / q) = (q + q⁻¹ - 2) / q ∧
    -- (4) the fan
    (∀ {V : Type} [Fintype V] [DecidableEq V] (c : V → V → K) (u a b : V) (dinv : K),
      c a b = 0 → c a u ≠ 0 → c u b ≠ 0 → dinv ≠ 0 → starMesh c u dinv a b ≠ 0) ∧
    (∀ {V : Type} [Fintype V] [DecidableEq V] (c : V → V → K) (u a b : V) (dinv : K),
      0 ≤ c a b → 0 < c a u → 0 < c u b → 0 < dinv → 0 < starMesh c u dinv a b) ∧
    (∀ (n : ℕ) (k l m : Fin (n + 2)), k ≠ l → l ≠ m → k ≠ m →
      ladder (q + q⁻¹) n k l = 0 ∨ ladder (q + q⁻¹) n l m = 0 ∨ ladder (q + q⁻¹) n k m = 0) ∧
    -- (5) the square strip
    (∀ (n : ℕ) (t : K) (ht : 0 < t), 2 * t ^ 2 = q + q⁻¹ - 2 →
      (∀ k l : Fin (n + 2),
        t * (strip n t⁻¹ t (inv_nonneg.mpr ht.le) ht.le).lapM (keep n k) (keep n l)
          = ladder (q + q⁻¹) n k l) ∧
      1 / (1 + t ^ 2) = 2 / (q + q⁻¹)) ∧
    -- (6) a ground is necessary
    (∀ (n : ℕ) (N : Network (Fin (n + 2)) K), ladder (q + q⁻¹) n ≠ N.lapM) ∧
    (∀ {V : Type} [Fintype V] [DecidableEq V] (N : Network V K) (S : Finset V) (a : V),
      a ∈ S → ∑ y ∈ S, N.lapM a y = ∑ z ∈ Sᶜ, N.c a z) ∧
    -- (7) the rhombic strip
    (∀ k : ℕ, 0 < qIntBal q (k + 1)) ∧
    (∀ k : ℕ,
      qIntBal q (k + 2) * qIntBal q (k + 3) - qIntBal q k * qIntBal q (k + 1)
          = qIntBal q 2 * qIntBal q (2 * k + 3) ∧
      qIntBal q (k + 1) * qIntBal q (k + 2) - qIntBal q k * qIntBal q (k + 3) = qIntBal q 2 ∧
      qIntBal q (k + 2) - q ^ 2 * qIntBal q k = qIntBal q 2 * (q ^ k)⁻¹ ∧
      (1 ≤ k → 1 + qIntBal q (k + 2) / qIntBal q k
          = (q + q⁻¹) * qIntBal q (k + 1) / qIntBal q k)) ∧
    -- (8) the triangular strips
    (∀ (n : ℕ) (a b d : K) (ha : 0 < a) (hb : 0 ≤ b) (hd : 0 ≤ d),
      2 * (b + d) = (q + q⁻¹ - 2) * a → ∀ k l : Fin (n + 2),
        a⁻¹ * (tri n a b d ha.le hb hd).lapM (keep n k) (keep n l) = ladder (q + q⁻¹) n k l) ∧
    (∀ m2 x y : K, 0 < x + y →
      (2 * (x + y) = m2 * ((1 - x * y) / (x + y)) ↔ 2 * (x + y) ^ 2 = m2 * (1 - x * y))) ∧
    (∀ m2 y x x' : K, 0 ≤ m2 → 0 ≤ y → 0 < x → 0 < x' →
      2 * (x + y) ^ 2 = m2 * (1 - x * y) → 2 * (x' + y) ^ 2 = m2 * (1 - x' * y) → x = x') ∧
    (∀ m2 x : K, 2 * (x + 0) ^ 2 = m2 * (1 - x * 0) ↔ 2 * x ^ 2 = m2) ∧
    (∀ m2 x : K, 2 * (x + x) ^ 2 = m2 * (1 - x * x) ↔ x ^ 2 * (8 + m2) = m2) := by
  have hq0' : 0 < q := lt_trans one_pos hq
  have hq0 : q ≠ 0 := hq0'.ne'
  have hinv : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hqi : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hqi0 : 0 < q⁻¹ := inv_pos.mpr hq0'
  have hq1 : q - q⁻¹ ≠ 0 := by intro h; linarith
  have hu : IsUnit q := hq0.isUnit
  have hu1 : IsUnit (q - Ring.inverse q) := by rw [Ring.inverse_eq_inv']; exact hq1.isUnit
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  have hQ : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hQ1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hQn : ∀ n : ℕ, n ≠ 0 → (q ^ 2) ^ n - 1 ≠ 0 := fun n hn =>
    (sub_pos.mpr (one_lt_pow₀ hQ hn)).ne'
  have hmass : 0 < q + q⁻¹ - 2 := by
    have : q + q⁻¹ - 2 = (q - 1) ^ 2 * q⁻¹ := by linear_combination (2 - q) * hinv
    rw [this]; exact mul_pos (pow_pos (sub_pos.mpr hq) 2) hqi0
  have hpos : ∀ k : ℕ, 0 < qIntBal q (k + 1) := by
    intro k
    rw [qIntBal_eq_div]
    apply div_pos
    · have h1 : 1 < q ^ (k + 1) := one_lt_pow₀ hq (by omega)
      have h2' : q⁻¹ ^ (k + 1) < 1 := pow_lt_one₀ hqi0.le hqi (by omega)
      linarith
    · linarith
  -- a rate bound over the ordered field
  have rate : ∀ n : ℕ, 1 ≤ n →
      ((q ^ 2) ^ 2 - 1) / (q ^ 2 * ((q ^ 2) ^ n - 1)) ≤ (q ^ 2 + 1) / (q ^ 2) ^ n := by
    intro n hn
    set Q := q ^ 2
    have hP : Q ≤ Q ^ n := by
      calc Q = Q ^ 1 := (pow_one Q).symm
        _ ≤ Q ^ n := pow_le_pow_right₀ hQ.le hn
    have hP1 : 0 < Q ^ n - 1 := by linarith
    have hQ0 : 0 < Q := by linarith
    rw [div_le_div_iff₀ (mul_pos hQ0 hP1) (by positivity)]
    nlinarith [mul_nonneg (by linarith : (0 : K) ≤ Q + 1) (sub_nonneg.mpr hP)]
  -- the pivot-normalised diagonal in `Q`-form
  have hs : q ^ 2 - 1 ≠ 0 := (sub_pos.mpr hQ).ne'
  have diagQ : ∀ k : ℕ, (q + q⁻¹) * qIntBal q k / qIntBal q (k + 1)
      = (q ^ 2 + 1) * ((q ^ 2) ^ k - 1) / ((q ^ 2) ^ (k + 1) - 1) := by
    intro k
    rw [div_eq_div_iff (hpos k).ne' (hQn _ (by omega))]
    apply mul_right_cancel₀ (mul_ne_zero hs (pow_ne_zero (k + 1) hq0))
    have a := qIntBal_Qform q hu hu1 k
    have b := qIntBal_Qform q hu hu1 (k + 1)
    linear_combination ((q ^ k) ^ 2 * q ^ 4 + (q ^ k) ^ 2 * q ^ 3 * q⁻¹ - q ^ 2 - q * q⁻¹) * a
      + (-(q ^ k) ^ 2 * q ^ 2 - (q ^ k) ^ 2 + q ^ 2 + 1) * b
      + ((q ^ k) ^ 4 * q ^ 3 - (q ^ k) ^ 2 * q ^ 3 - (q ^ k) ^ 2 * q + q) * hinv
  refine ⟨⟨⟨by ring, by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using mass_sq q hu, hmass⟩,
      fun k => by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          green_row_off q hu k,
      fun a b => by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          green_row_diag q hu hu1 a b (hpos (a + b + 1)).ne'.isUnit,
      by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          green_infinite_centre q hu1,
      fun x => by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          green_infinite_tail q hu x⟩,
    fun k => ⟨by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          coupling_sq_eq_tan_sq q k hu hu1 h2.isUnit hQ1.isUnit (hQn _ (by omega)).isUnit
            (hQn _ (by omega)).isUnit,
      by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          diag_eq_sin_sq q k hu hu1 h2.isUnit hQ1.isUnit (hQn _ (by omega)).isUnit,
      by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          tan_sq_half (q ^ 2) k h2.isUnit hQ1.isUnit (hQn _ (by omega)).isUnit
            (hQn _ (by omega)).isUnit, diagQ k⟩,
    fun k => ⟨by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          coupling_sq_rate (q ^ 2) k (hu.pow 2) (hQn _ (by omega)).isUnit,
      by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          diag_rate (q ^ 2) k (hu.pow 2) (hQn _ (by omega)).isUnit,
      by
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using
          cos_rate (q ^ 2) k hQ1.isUnit (hQn _ (by omega)).isUnit,
      rate _ (by omega), rate _ (by omega)⟩,
    ?_, ?_, ?_, ?_, ?_, fun n N => by
      have h : lapEntry N = N.lapM := rfl
      rw [← h]
      simpa only [Ring.inverse_eq_inv'] using colour_ladder_ne_lapM q hq0' hu n N,
    fun N S a ha => lapM_partial_row_sum N S ha, hpos,
    fun k => ⟨flat_strip_gap q hu k, step_decrease_gap q hu hu1 k, by
        simpa only [Ring.inverse_eq_inv', inv_pow] using step_limit_gap q k,
      fun hk => by
        have hk0 : IsUnit (qIntBal q k) := by
          obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
          exact (hpos j).ne'.isUnit
        simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using one_add_tan_sq_step q hu k hk0⟩,
    fun n a b d ha hb hd hm k l => tri_dirichlet_eq_ladder n q a b d ha hb hd hm k l,
    fun m2 x y hxy => tri_matches_iff m2 x y hxy, ?_,
    fun m2 x => tri_curve_square m2 x, fun m2 x => tri_curve_mirror m2 x⟩
  · -- limiting shunt
    rw [one_div, one_div, div_eq_mul_inv, ← inv_pow]
    linear_combination -hinv
  · intro V _ _ c u a b dinv hab hau hub hd
    exact fan_kron_not_ladder c u a b dinv hab hau hub hd
  · -- with positive hub conductances every pair of rim vertices is joined after elimination
    intro V _ _ c u a b dinv hab hau hub hd
    unfold MathlibExt.Electrical.starMesh
    have := mul_pos (mul_pos hau hub) hd
    linarith
  · -- the ladder couples only consecutive sites: among three distinct sites some pair is not
    intro n k l m hkl hlm hkm
    have e1 : (k : ℕ) ≠ l := Fin.val_ne_of_ne hkl
    have e2 : (l : ℕ) ≠ m := Fin.val_ne_of_ne hlm
    have e3 : (k : ℕ) ≠ m := Fin.val_ne_of_ne hkm
    simp only [ladder, if_neg hkl, if_neg hlm, if_neg hkm]
    by_cases a1 : (k : ℕ) + 1 = l ∨ (l : ℕ) + 1 = k
    · by_cases a2 : (l : ℕ) + 1 = m ∨ (m : ℕ) + 1 = l
      · right; right; rw [if_neg (by omega)]
      · right; left; rw [if_neg a2]
    · left; rw [if_neg a1]
  · intro n t ht ht2
    refine ⟨fun k l => by
      simpa only [lapEntry, Network.lapM, Ring.inverse_eq_inv'] using
        strip_dirichlet_eq_ladder n q t ht ht.ne'.isUnit
          (by simpa only [Ring.inverse_eq_inv'] using ht2) k l, ?_⟩
    have hb : (0 : K) < q + q⁻¹ := by linarith
    rw [div_eq_div_iff (by positivity) hb.ne']
    linear_combination -ht2
  · intro m2 y x x' hm hy hx hx' h h'
    have e : (x - x') * (2 * (x + x') + 4 * y + m2 * y) = 0 := by linear_combination h - h'
    have hpos2 : 0 < 2 * (x + x') + 4 * y + m2 * y := by
      have := mul_nonneg hm hy; linarith
    have := (mul_eq_zero.mp e).resolve_right hpos2.ne'
    linarith

end Tri

end QOU.MassTheory.MTower.KenyonChainKron
