import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# The canonical `q`-Wedderburn weight (`prop:wedderburn-weight-canonical`)

For a Young diagram `μ` with `n` cells and real `q > 0`:

* `[k]_q` is the balanced quantum integer, written `q^{-(k-1)} Σ_{i<k} q^{2i}`
  (equal to `(q^k - q^{-k})/(q - q^{-1})` for `q ≠ 1`, and to `k` at `q = 1`);
* `dim_q μ = [n]_q! / ∏_{x ∈ μ} [h(x)]_q` (q-Frame–Robinson–Thrall);
* `w̃_μ(q) = dim_q(μ)² / [n]_q!`.

Proved: (Step 2) with `β = -½ w̃` and `C = w̃ · h/2`, `β h = -C`;
(Step 3) `w̃_μ(q) > 0`;
(Step 4) at `z = q³/(q²+1)`, `z₋ = z - (q - q⁻¹)`, the Ocneanu–Wenzl cell factor
`z q^c - z₋ q^{-c}` vanishes at content `c = -2`, so any weight given by Wenzl's
cell-product closed form (cited, \cite{wenzl1988}, taken as a hypothesis) is `0` on a
diagram with a third row and therefore differs from `w̃_μ(q)`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/wedderburn-weight-canonical.md
-/

namespace QOU.MassTheory.Backing.WedderburnWeightCanonical

open Finset

/-- Balanced quantum integer `[k]_q = q^{-(k-1)} Σ_{i<k} q^{2i}`. -/
noncomputable def qint (k : ℕ) (q : ℝ) : ℝ := (∑ i ∈ range k, q ^ (2 * i)) / q ^ (k - 1)

/-- Quantum factorial `[n]_q!`. -/
noncomputable def qfact (n : ℕ) (q : ℝ) : ℝ := ∏ k ∈ range n, qint (k + 1) q

/-- Hook length of the cell `(i, j)`. -/
def hook (μ : YoungDiagram) (x : ℕ × ℕ) : ℕ := μ.rowLen x.1 - x.2 + (μ.colLen x.2 - x.1) - 1

/-- Content `c(i, j) = j - i`. -/
def content (x : ℕ × ℕ) : ℤ := (x.2 : ℤ) - x.1

/-- `q`-dimension by the `q`-Frame–Robinson–Thrall formula. -/
noncomputable def dimq (μ : YoungDiagram) (q : ℝ) : ℝ :=
  qfact μ.cells.card q / ∏ x ∈ μ.cells, qint (hook μ x) q

/-- The canonical weight `w̃_μ(q) = dim_q(μ)² / [n]_q!`. -/
noncomputable def wt (μ : YoungDiagram) (q : ℝ) : ℝ := dimq μ q ^ 2 / qfact μ.cells.card q

lemma qint_pos {k : ℕ} (hk : 1 ≤ k) {q : ℝ} (hq : 0 < q) : 0 < qint k q := by
  unfold qint
  apply div_pos _ (pow_pos hq _)
  apply Finset.sum_pos (fun i _ => pow_pos hq _)
  exact ⟨0, Finset.mem_range.mpr (by omega)⟩

lemma qfact_pos (n : ℕ) {q : ℝ} (hq : 0 < q) : 0 < qfact n q :=
  Finset.prod_pos fun k _ => qint_pos (by omega) hq

lemma hook_pos {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) : 1 ≤ hook μ x := by
  have h1 : x.2 < μ.rowLen x.1 := (μ.mem_iff_lt_rowLen).mp hx
  have h2 : x.1 < μ.colLen x.2 := (μ.mem_iff_lt_colLen).mp hx
  unfold hook; omega

/-- Step 3: `w̃_μ(q) > 0` for real `q > 0`. -/
theorem wt_pos (μ : YoungDiagram) {q : ℝ} (hq : 0 < q) : 0 < wt μ q := by
  have hd : 0 < dimq μ q :=
    div_pos (qfact_pos _ hq) (Finset.prod_pos fun x hx => qint_pos (hook_pos hx) hq)
  exact div_pos (pow_pos hd 2) (qfact_pos _ hq)

/-- The Markov parameter `z = q³/(q²+1)`. -/
noncomputable def zM (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- Ocneanu–Wenzl numerator factor at a cell of content `c`. -/
noncomputable def ocneanuFactor (q : ℝ) (c : ℤ) : ℝ :=
  zM q * q ^ c - (zM q - (q - q⁻¹)) * q ^ (-c)

/-- The factor vanishes at content `-2`. -/
theorem ocneanuFactor_neg_two {q : ℝ} (hq : q ≠ 0) : ocneanuFactor q (-2) = 0 := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have hu : (q ^ 2 + 1) * (q ^ 2 + 1)⁻¹ = 1 := mul_inv_cancel₀ h1
  have hi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  simp only [ocneanuFactor, zM, neg_neg]
  rw [zpow_neg]; simp only [zpow_ofNat]
  rw [div_eq_mul_inv, ← inv_pow]
  linear_combination ((q ^ 2 + 1)⁻¹ * q * (q * q⁻¹ + 1) - q) * hi - q * (q ^ 2 - 1) * hu

/-- **Proposition (`prop:wedderburn-weight-canonical`).**  For real `q > 0` and every
Young diagram `μ`:
1. with `β = -½ w̃_μ` and `C = w̃_μ · h/2` (`h = q - q⁻¹`), `β h = -C`;
2. `w̃_μ(q) > 0` (so `β < 0`);
3. if `μ` has a third row and `y` is given by Wenzl's cell-product closed form
   `y = D · ∏_{x ∈ μ} (z q^{c(x)} - z₋ q^{-c(x)})` (cited), then `y = 0 ≠ w̃_μ(q)`. -/
theorem wedderburn_weight_canonical (μ : YoungDiagram) {q : ℝ} (hq : 0 < q) :
    (-(1 / 2) * wt μ q) * (q - q⁻¹) = -(wt μ q * ((q - q⁻¹) / 2)) ∧
    0 < wt μ q ∧ -(1 / 2) * wt μ q < 0 ∧
    ∀ (D y : ℝ), (2, 0) ∈ μ →
      y = D * ∏ x ∈ μ.cells, ocneanuFactor q (content x) → y = 0 ∧ y ≠ wt μ q := by
  have hw := wt_pos μ hq
  refine ⟨by ring, hw, by linarith, fun D y h3 hy => ?_⟩
  have hy0 : y = 0 := by
    rw [hy, Finset.prod_eq_zero (i := (2, 0)) h3]
    · ring
    · simpa [content] using ocneanuFactor_neg_two hq.ne'
  exact ⟨hy0, by rw [hy0]; exact hw.ne⟩

end QOU.MassTheory.Backing.WedderburnWeightCanonical
