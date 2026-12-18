import HeckeTemperleyLieb.OcneanuWeight
import Mathlib.Tactic.LinearCombination

/-!
# The quantum involution on the Markov weights: `y_λ(h − z) = y_{λ′}(z)`

For the Ocneanu weight (the corpus Markov weight), replacing the Markov parameter `z` by
`h − z`, with `q·h = q² − 1` (that is `h = q − q⁻¹`), transposes the Young diagram. Exact and for
all diagrams, over a generic commutative ring.
-/
namespace QOU.SchurWeyl
open YoungDiagram Finset

theorem hookLength_transpose (mu : YoungDiagram) (c : ℕ × ℕ) (hc : c ∈ mu) :
    hookLength mu.transpose c.swap = hookLength mu c := by
  unfold hookLength
  -- transposed arm ↔ weak column count of mu; transposed leg ↔ strict row count of mu
  have hB : (mu.transpose.cells.filter (fun d => d.1 = c.swap.1 ∧ c.swap.2 ≤ d.2)).card
      = (mu.cells.filter (fun d => d.2 = c.2 ∧ c.1 ≤ d.1)).card := by
    apply Finset.card_bij (fun d _ => d.swap)
    · intro d hd
      simp only [Finset.mem_filter, mem_cells, mem_transpose, Prod.fst_swap, Prod.snd_swap] at hd ⊢
      exact ⟨hd.1, hd.2.1, hd.2.2⟩
    · intro a _ b _ h; simpa using h
    · intro b hb
      refine ⟨b.swap, ?_, by simp⟩
      simp only [Finset.mem_filter, mem_cells, mem_transpose, Prod.fst_swap, Prod.snd_swap,
        Prod.swap_swap] at hb ⊢
      exact ⟨hb.1, hb.2.1, hb.2.2⟩
  have hA : (mu.transpose.cells.filter (fun d => d.2 = c.swap.2 ∧ c.swap.1 < d.1)).card
      = (mu.cells.filter (fun d => d.1 = c.1 ∧ c.2 < d.2)).card := by
    apply Finset.card_bij (fun d _ => d.swap)
    · intro d hd
      simp only [Finset.mem_filter, mem_cells, mem_transpose, Prod.fst_swap, Prod.snd_swap] at hd ⊢
      exact ⟨hd.1, hd.2.1, hd.2.2⟩
    · intro a _ b _ h; simpa using h
    · intro b hb
      refine ⟨b.swap, ?_, by simp⟩
      simp only [Finset.mem_filter, mem_cells, mem_transpose, Prod.fst_swap, Prod.snd_swap,
        Prod.swap_swap] at hb ⊢
      exact ⟨hb.1, hb.2.1, hb.2.2⟩
  have hc' : c ∈ mu.cells := (mem_cells c).2 hc
  have eA : (mu.cells.filter (fun d => d.1 = c.1 ∧ c.2 ≤ d.2))
      = insert c (mu.cells.filter (fun d => d.1 = c.1 ∧ c.2 < d.2)) := by
    ext d; simp only [Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨hd, h1, h2⟩
      rcases h2.eq_or_lt with h | h
      · left; exact Prod.ext (by omega) (by omega)
      · right; exact ⟨hd, h1, h⟩
    · rintro (rfl | ⟨hd, h1, h2⟩)
      · exact ⟨hc', rfl, le_rfl⟩
      · exact ⟨hd, h1, h2.le⟩
  have eB : (mu.cells.filter (fun d => d.2 = c.2 ∧ c.1 ≤ d.1))
      = insert c (mu.cells.filter (fun d => d.2 = c.2 ∧ c.1 < d.1)) := by
    ext d; simp only [Finset.mem_filter, Finset.mem_insert]
    constructor
    · rintro ⟨hd, h1, h2⟩
      rcases h2.eq_or_lt with h | h
      · left; exact Prod.ext (by omega) (by omega)
      · right; exact ⟨hd, h1, h⟩
    · rintro (rfl | ⟨hd, h1, h2⟩)
      · exact ⟨hc', rfl, le_rfl⟩
      · exact ⟨hd, h1, h2.le⟩
  have nA : c ∉ mu.cells.filter (fun d => d.1 = c.1 ∧ c.2 < d.2) := by simp
  have nB : c ∉ mu.cells.filter (fun d => d.2 = c.2 ∧ c.1 < d.1) := by simp
  rw [hB, hA, eA, eB, Finset.card_insert_of_notMem nA, Finset.card_insert_of_notMem nB]
  omega

/-- **Dual-trace identity.** `y_λ(h − z) = y_{λ′}(z)` whenever `q h = q² − 1`. -/
theorem ocneanuWeight_dual {R : Type*} [CommRing R] (q z hh : R) (hq : q * hh = q ^ 2 - 1)
    (mu : YoungDiagram) :
    ocneanuWeight q (hh - z) mu = ocneanuWeight q z mu.transpose := by
  unfold ocneanuWeight
  have hbij : ∀ (f : ℕ × ℕ → R), ∏ c ∈ mu.transpose.cells, f c = ∏ c ∈ mu.cells, f c.swap := by
    intro f
    symm
    apply Finset.prod_bij (fun c _ => c.swap)
    · intro c hc; simpa [mem_cells, mem_transpose] using hc
    · intro a _ b _ h; simpa using h
    · intro b hb; exact ⟨b.swap, by simpa [mem_cells, mem_transpose] using hb, by simp⟩
    · intro a _; rfl
  rw [hbij, hbij]
  congr 1
  · apply Finset.prod_congr rfl
    intro c _
    simp only [Prod.fst_swap, Prod.snd_swap]
    linear_combination (q ^ (2 * c.2) - q ^ (2 * c.1)) * hq
  · congr 1
    apply Finset.prod_congr rfl
    intro c _
    rw [hookLength_transpose mu c ((mem_cells c).1 ‹_›)]

/-- **Both traces kill every diagram with at least three rows AND at least three columns.**
Under convention D (`z_D = q³/(q²+1)`), `y_μ(z_D) = 0` when `μ` has a third row, and the dual trace
`y_μ(h − z_D) = y_{μ′}(z_D) = 0` when `μ` has a third column. In particular the colour-singlet
rectangle `(A,A,A)` has weight `0` under both for `A ≥ 3`: the quantum involution does not supply
the missing singlet weight beyond `A = 2`. -/
theorem ocneanuWeight_dual_conventionD_eq_zero_of_three_columns {R : Type*} [CommRing R]
    (q hh zD : R) (hh_eq : q * hh = q ^ 2 - 1) (hz : zD * (q ^ 2 + 1) = q ^ 3)
    (mu : YoungDiagram) (h : (0, 2) ∈ mu) :
    ocneanuWeight q (hh - zD) mu = 0 := by
  rw [ocneanuWeight_dual q zD hh hh_eq mu]
  have hmem : (2, 0) ∈ mu.transpose.cells := by
    rw [mem_cells, mem_transpose]; simpa using h
  unfold ocneanuWeight
  have : ∏ c ∈ mu.transpose.cells,
      (q ^ (2 * c.1) * (q ^ 2 - 1 - q * zD) + q ^ (2 * c.2 + 1) * zD) = 0 := by
    apply Finset.prod_eq_zero hmem
    show q ^ (2 * 2) * (q ^ 2 - 1 - q * zD) + q ^ (2 * 0 + 1) * zD = 0
    linear_combination (-q * (q ^ 2 - 1)) * hz
  rw [this, zero_mul]

end QOU.SchurWeyl
