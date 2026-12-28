import BraidKnotOctonion.FrobeniusCharacterRatio
import QOU.Nuclear.FrobeniusTwoRow

/-!
# The mean of a sum of crossings on a shape: every item in one theorem

`bond_sum_every_item` states together, for a shape `μ` with `m + 2` boxes over a commutative ring in
which every `q^a - 1`, `a ≠ 0`, is a unit: Frobenius's count of the standard tableaux with `2` to the
right of `1` and below `1`, the trace of a sum of conjugates of the first generator on the seminormal
module, and the mean of that sum on a shape with at most two rows, in terms of `T = (a - b)/2`.
-/

namespace QOU.BraidKnot.FrobeniusCharacterRatio

open Finset QOU.BraidKnot QOU.BraidKnot.Specht
open QOU.BraidKnot.GelfandZetlinTrace (SYT)
open QOU.BraidKnot.JucysMurphy (cellContent)
open QOU.SchurWeyl.SeminormalEnd QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl (Hecke)
open QOU.SchurWeyl hiding cellContent
open QOU.Nuclear.FrobeniusTwoRow

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
  (hq2 : GenericParameter.GenericUnits q)

/-- **Sums of crossings on a shape.** -/
theorem bond_sum_every_item (m : ℕ) :
    (∀ μ : YoungDiagram, μ.cells.card = m + 1 + 1 →
      rowCount μ + colCount μ = Fintype.card (SYT μ) ∧
      ((m + 2 : ℕ) : ℤ) * ((m + 2 : ℕ) - 1) * ((rowCount μ : ℤ) - colCount μ) =
        2 * (∑ x ∈ μ.cells, cellContent x) * Fintype.card (SYT μ)) ∧
    (∀ (μ : YoungDiagram) (hN : μ.cells.card = m + 1 + 1) {ι : Type*} (E : Finset ι)
      (g : ι → (Hecke K q qi (m + 1))ˣ),
      2 * (((m : K) + 2) * (m + 1)) *
        LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
          (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹)) =
        #E * Fintype.card (SYT μ) * (((m : K) + 2) * (m + 1) * (q - qi) +
          2 * (q + qi) * ((∑ x ∈ μ.cells, cellContent x : ℤ) : K))) ∧
    (∀ (a b : ℕ) (h : b ≤ a) (hN : (twoRow a b h).cells.card = m + 1 + 1) (T t v w : K),
      2 * t = 1 → T = t * (a - b) → ((m : K) + 2) * (m + 1) * v = 1 →
      (Fintype.card (SYT (twoRow a b h)) : K) * w = 1 →
      4 * ((∑ x ∈ (twoRow a b h).cells, cellContent x : ℤ) : K) =
          4 * (T * (T + 1)) + ((m : K) + 2) * ((m : K) + 2 - 4) ∧
      ∀ {ι : Type*} (E : Finset ι) (g : ι → (Hecke K q qi (m + 1))ˣ),
        w * LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
          (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹)) =
          #E * t * (q - qi) + #E * (q + qi) * v *
            (T * (T + 1) + t * t * (((m : K) + 2) * ((m : K) + 2 - 4)))) := by
  refine ⟨fun μ hN => ?_, fun μ hN ι E g => ?_, fun a b h hN T t v w ht hT hv hw => ?_⟩
  · exact ⟨rowCount_add_colCount (by rw [show nOf μ = m + 1 + 1 from hN]; omega),
      ratio (n := m + 2) hN (by omega)⟩
  · linear_combination trace_bond_sum q qi hqi hq2 m hN E g
  · have hn : ((a + b : ℕ) : K) = (m : K) + 2 := by
      have : a + b = m + 2 := by rw [← card_twoRow a b h]; exact hN
      rw [this]; push_cast; ring
    have h4 := four_mul_content a b h T (by linear_combination 2 * hT + ((a : K) - b) * ht)
    rw [hn] at h4
    refine ⟨h4, fun {ι} E g => ?_⟩
    rw [mean_bond_sum q qi hqi hq2 m hN E g ht hv hw]
    linear_combination (#E * (q + qi) * v) * ((t * t) * h4 -
      ((∑ x ∈ (twoRow a b h).cells, cellContent x : ℤ) : K) * (2 * t + 1) * ht +
      (T * (T + 1)) * (2 * t + 1) * ht)

end QOU.BraidKnot.FrobeniusCharacterRatio
