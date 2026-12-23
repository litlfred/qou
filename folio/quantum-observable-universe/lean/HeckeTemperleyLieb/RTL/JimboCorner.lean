import HeckeTemperleyLieb.RTL.JimboTLKernel
import HeckeTemperleyLieb.RTL.JonesWenzlBlocks
import QOU.MassTheory.IdempotentTraceRigidity

/-!
# An idempotent that the in-block cups kill, of large enough rank, is the block Jones–Wenzl projector

On `(ℂ²)^{⊗(n+1)}`, `n + 1 = nb (k + 1)` sites in `nb` blocks of `k + 1`, let `P` be the product of
the Jones–Wenzl projectors of the blocks (`RTL.JW.pBlocks`) for Jimbo's Temperley–Lieb generators
`cupTL q qi` (`q qi = 1`, with `q^j ≠ qi^j` for `1 ≤ j ≤ k + 1`). **`eq_pBlocks`**: an idempotent `E`
that the in-block cups kill on both sides, and whose rank is at least the number of colourings
sorted in every block, is `P`.

`P E = E = E P` (`le_pBlocks`), so `rank E ≤ rank P`; the cups kill `P` (`kill_pBlocks`), so
`rank P` is at most the number of sorted colourings (`finrank_range_le_card_sorted`); the ranks are
equal, so are the traces, and `E = P` (`eq_of_le_of_trace_eq`).
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.Sl3JimboTower

open RTL.JW QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
  QOU.MassTheory.BridgeASl3Tower

variable {n : ℕ}

/-- The generators inside a block of `k + 1` sites. -/
def inBlockGens (n k : ℕ) : Finset (Fin n) := Finset.univ.filter fun g => (g.val + 1) % (k + 1) ≠ 0

theorem inBlockGens_decomp {k : ℕ} {g : Fin n} (hg : g ∈ inBlockGens n k) :
    g.val + 1 = (g.val + 1) / (k + 1) * (k + 1) + (g.val + 1) % (k + 1) ∧
      1 ≤ (g.val + 1) % (k + 1) ∧ (g.val + 1) % (k + 1) ≤ k := by
  simp only [inBlockGens, Finset.mem_filter, Finset.mem_univ, true_and] at hg
  refine ⟨(Nat.div_add_mod' _ _).symm, Nat.one_le_iff_ne_zero.mpr hg, ?_⟩
  have := Nat.mod_lt (g.val + 1) (Nat.succ_pos k)
  simp only [Nat.succ_eq_add_one] at this; omega

/-- **The block Jones–Wenzl projector is the only such idempotent.** -/
theorem eq_pBlocks {q qi : ℂ} (hqi : q * qi = 1) {k nb : ℕ} (hn : nb * (k + 1) = n + 1)
    (hq : ∀ j ≤ k, q ^ (j + 1) - qi ^ (j + 1) ≠ 0)
    {E : Module.End ℂ (V ℂ n 2)} (hE : IsIdempotentElem E)
    (hl : KillsLeft (cupTL q qi) k nb E) (hr : KillsRight (cupTL q qi) k nb E)
    (hrank : Fintype.card {c : ColorConfig n 2 // Sorted (inBlockGens n k) c} ≤
      Module.finrank ℂ (LinearMap.range E)) :
    E = pBlocks (q + qi) (cupTL q qi) k nb := by
  have hTL := tlRel_cupTL (n := n) (R := ℂ) hqi
  have hΔ : ∀ j ≤ k, IsUnit (Δ (q + qi) j) := fun j hj =>
    isUnit_Δ_pos hqi j (isUnit_iff_ne_zero.mpr (hq j hj))
  have hM : nb * (k + 1) ≤ n + 1 := hn.le
  set P := pBlocks (q + qi) (cupTL (n := n) q qi) k nb
  have hP := isIdempotentElem_pBlocks hTL hΔ hM
  obtain ⟨hPE, hEP⟩ := le_pBlocks (δ := q + qi) hl hr
  obtain ⟨hkl, -⟩ := kill_pBlocks hTL hΔ nb hM
  -- rank P ≤ #sorted
  have hPr : Module.finrank ℂ (LinearMap.range P) ≤
      Fintype.card {c : ColorConfig n 2 // Sorted (inBlockGens n k) c} := by
    refine finrank_range_le_card_sorted (q := q) (qi := qi) P fun g hg => ?_
    obtain ⟨hdec, h1, h2⟩ := inBlockGens_decomp hg
    have ha : (g.val + 1) / (k + 1) < nb := by
      have := g.isLt
      rw [Nat.div_lt_iff_lt_mul (Nat.succ_pos k), hn]; omega
    have := hkl _ ha _ h1 h2
    rw [← hdec, show cupTL (n := n) q qi (g.val + 1) = cup q qi g from cupTL_succ g] at this
    exact this
  -- rank E ≤ rank P
  have hEr : Module.finrank ℂ (LinearMap.range E) ≤ Module.finrank ℂ (LinearMap.range P) := by
    apply Submodule.finrank_mono
    rintro _ ⟨v, rfl⟩
    exact ⟨E v, by rw [← Module.End.mul_apply, hPE]⟩
  have htr : LinearMap.trace ℂ _ E = LinearMap.trace ℂ _ P := by
    rw [QOU.Mass.IdempotentTraceRigidity.trace_eq_rank E hE,
      QOU.Mass.IdempotentTraceRigidity.trace_eq_rank P hP]
    exact_mod_cast le_antisymm hEr (hPr.trans hrank)
  exact QOU.Mass.IdempotentTraceRigidity.eq_of_le_of_trace_eq hE hP hPE hEP htr

end HeckeTemperleyLieb.Sl3JimboTower
