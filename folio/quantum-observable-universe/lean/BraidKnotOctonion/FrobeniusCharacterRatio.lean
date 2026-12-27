import BraidKnotOctonion.GelfandZetlinTrace
import HeckeTemperleyLieb.SeminormalSigmaOnePower

/-!
# Frobenius' formula for the character of a transposition

For a Young diagram `μ` with `n ≥ 2` cells let `r` and `c` be the numbers of standard tableaux with
`2` to the right of `1` and below `1`. Then

`n (n − 1) (r − c) = 2 · c(μ) · f`,

with `f = r + c` the number of standard tableaux and `c(μ)` the content sum (`ratio`; Frobenius
1900, Ingram 1950). `r − c` is the value of the character `χ^μ` on a transposition, and `r`, `c` are
the multiplicities of the eigenvalues `q`, `−q⁻¹` of every Hecke generator on the block `μ`
(`SeminormalSigmaOne.trace_σ_zero_pow`), so they do not depend on `q`.

**Why.** Take the trace of the sum of all transpositions on the Specht module `S^μ` in two ways. The
sum acts by the scalar `c(μ)`, which gives `c(μ) f`. All transpositions are conjugate, so it is also
`n(n − 1)/2` times the trace of `(1 2)`. That transposition is the second Jucys–Murphy element,
which acts on the basis vector of a tableau by the content of the cell of `2`: `1` or `−1`.

The statement is about integers; the proof uses the Specht module over `ℚ`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FrobeniusCharacterRatio

open Equiv Finset Module
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.GelfandZetlinTrace
open QOU.BraidKnot.JucysMurphy (jucysMurphy cellContent)
open QOU.SchurWeyl.TableauCells (cellOf)

/-- The number of standard tableaux with `2` to the right of `1`. -/
noncomputable def rowCount (μ : YoungDiagram) : ℕ := #{T : SYT μ | cellOf T 2 = (0, 1)}

/-- The number of standard tableaux with `2` below `1`. -/
noncomputable def colCount (μ : YoungDiagram) : ℕ := #{T : SYT μ | cellOf T 2 = (1, 0)}

/-- The trace of a transposition does not depend on the transposition. -/
theorem trace_swap {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) {i j a b : Fin n} (hij : i ≠ j)
    (hab : a ≠ b) :
    LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) h (swap i j)) =
      LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) h (swap a b)) := by
  obtain ⟨g, hg⟩ := isConj_iff.1 (Perm.isConj_swap hab hij)
  have e : spechtRepAt (k := ℚ) h (swap i j) =
      spechtRepAt (k := ℚ) h (g * swap a b) * spechtRepAt (k := ℚ) h g⁻¹ := by rw [← map_mul, hg]
  rw [e, LinearMap.trace_mul_comm, ← map_mul, inv_mul_cancel_left]

/-- The second Jucys–Murphy element is the transposition of the first two labels. -/
theorem jucysMurphy_one {n : ℕ} (hn : 2 ≤ n) :
    jucysMurphy (k := ℚ) n ⟨1, hn⟩ = MonoidAlgebra.single (swap ⟨0, by omega⟩ ⟨1, hn⟩) 1 := by
  have e : univ.filter (fun j : Fin n => j.val < (⟨1, hn⟩ : Fin n).val) = {⟨0, by omega⟩} := by
    ext j; simp [Fin.ext_iff]
  rw [jucysMurphy, e, sum_singleton]

theorem two_mul_sum_card (n : ℕ) :
    2 * ∑ s : Fin n, (#(univ.filter fun j : Fin n => j.val < s.val) : ℚ) = n * (n - 1) := by
  have e : ∀ s : Fin n, #(univ.filter fun j : Fin n => j.val < s.val) = s.val := fun s => by
    have : (univ.filter fun j : Fin n => j.val < s.val) = Finset.Iio s := by
      ext j; rw [mem_filter, mem_Iio]; exact ⟨fun h => h.2, fun h => ⟨mem_univ _, h⟩⟩
    rw [this, Fin.card_Iio]
  simp_rw [e]
  rw [Fin.sum_univ_eq_sum_range (fun i => (i : ℚ)) n]
  clear e
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring

/-- `r + c = f`. -/
theorem rowCount_add_colCount {μ : YoungDiagram} (hn : 2 ≤ nOf μ) :
    rowCount μ + colCount μ = Fintype.card (SYT μ) := by
  rw [rowCount, colCount, ← card_union_of_disjoint, ← card_univ]
  · congr 1
    ext T
    simpa using QOU.SchurWeyl.Fig8SeminormalTrace.cellOf_two T hn
  · rw [disjoint_filter]
    intro T _ h1 h2
    rw [h1] at h2
    simp at h2

/-- `Σ_T c_T(2) = r − c`. -/
theorem sum_content_two {μ : YoungDiagram} (hn : 2 ≤ nOf μ) :
    ∑ T : SYT μ, (contentVec T 1 : ℚ) = rowCount μ - colCount μ := by
  have e : ∀ T : SYT μ, (contentVec T 1 : ℚ) =
      (if cellOf T 2 = (0, 1) then 1 else 0) - (if cellOf T 2 = (1, 0) then 1 else 0) := by
    intro T
    rw [contentVec]
    rcases QOU.SchurWeyl.Fig8SeminormalTrace.cellOf_two T hn with h | h <;> rw [h] <;>
      simp [cellContent]
  rw [sum_congr rfl fun T _ => e T, sum_sub_distrib, sum_boole, sum_boole]
  rfl

/-- **Frobenius' formula**: `n(n − 1)(r − c) = 2 c(μ) f`. -/
theorem ratio {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) (hn : 2 ≤ n) :
    (n : ℤ) * (n - 1) * ((rowCount μ : ℤ) - colCount μ) =
      2 * (∑ x ∈ μ.cells, cellContent x) * Fintype.card (SYT μ) := by
  set t := LinearMap.trace ℚ _ (spechtRepAt (k := ℚ) h (swap ⟨0, by omega⟩ ⟨1, hn⟩)) with ht
  have h1 : t = rowCount μ - colCount μ := by
    have e := (actsBy_jucysMurphy (k := ℚ) (⟨1, hn⟩ : Fin n)).trace ⟨μ, h⟩
    rw [jucysMurphy_one hn, Representation.asAlgebraHom_single, one_smul] at e
    exact e.trans (sum_content_two (h ▸ hn))
  have h2 : LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) h).asAlgebraHom (∑ s, jucysMurphy n s)) =
      ((∑ x ∈ μ.cells, cellContent x : ℤ) : ℚ) * Fintype.card (SYT μ) := by
    have e : (spechtRepAt (k := ℚ) h).asAlgebraHom (∑ s, jucysMurphy n s) =
        ((∑ x ∈ μ.cells, cellContent x : ℤ) : ℚ) • 1 :=
      LinearMap.ext fun v => sum_jucysMurphy_acts h v
    rw [e, map_smul, LinearMap.trace_one, finrank_eq_card_basis (exists_basis (k := ℚ) μ).choose,
      smul_eq_mul]
  have h3 : LinearMap.trace ℚ _ ((spechtRepAt (k := ℚ) h).asAlgebraHom (∑ s, jucysMurphy n s)) =
      (∑ s : Fin n, (#(univ.filter fun j : Fin n => j.val < s.val) : ℚ)) * t := by
    rw [map_sum, map_sum, sum_mul]
    refine sum_congr rfl fun s _ => ?_
    rw [jucysMurphy, map_sum, map_sum, ← nsmul_eq_mul, ← sum_const]
    refine sum_congr rfl fun j hj => ?_
    rw [Representation.asAlgebraHom_single, one_smul]
    exact trace_swap h (fun e => absurd (mem_filter.1 hj).2 (by rw [e]; exact lt_irrefl _))
      (by simp [Fin.ext_iff])
  have h4 := two_mul_sum_card n
  have : ((n : ℤ) * (n - 1) * ((rowCount μ : ℤ) - colCount μ) : ℚ) =
      2 * ((∑ x ∈ μ.cells, cellContent x : ℤ) : ℚ) * Fintype.card (SYT μ) := by
    push_cast at h2 h3 h4 ⊢
    rw [← h1]
    linear_combination -t * h4 - 2 * h3 + 2 * h2
  exact_mod_cast this

/-! ### Bond sums in the Hecke algebra -/

section Hecke

open QOU.SchurWeyl.SeminormalSigmaOne QOU.SchurWeyl.SeminormalEnd QOU.SchurWeyl.SeminormalRep
open QOU.SchurWeyl (Hecke)
open QOU.SchurWeyl hiding cellContent

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)
  (hq2 : GenericParameter.GenericUnits q) {μ : YoungDiagram} (m : ℕ) (hN : μ.cells.card = m + 1 + 1)

/-- The trace of a Hecke generator on the block `μ` is `q r − q⁻¹ c`. -/
theorem trace_generator :
    LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN (Hecke.σ K q qi (m + 1) 0)) =
      q * rowCount μ - qi * colCount μ := by
  have h := trace_σ_zero_pow q qi hqi hq2 m hN 1
  rw [pow_one, sum_eig_pow q qi (by omega), pow_one, pow_one] at h
  rw [h, rowCount, colCount]
  ring

/-- **The trace of a bond sum**: `|E|` conjugates of the generator `σ₁` have total trace, on
the block `μ` with `n = m + 2` cells and `f` standard tableaux,

`n(n − 1) · 2 tr(Σ_E g_e σ₁ g_e⁻¹) = |E| f (n(n − 1)(q − q⁻¹) + 2 (q + q⁻¹) c(μ))`.

It is linear in the content sum at every generic `q`. -/
theorem trace_bond_sum {ι : Type*} (E : Finset ι) (g : ι → (Hecke K q qi (m + 1))ˣ) :
    ((m : K) + 2) * (m + 1) * (2 * LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
        (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹))) =
      #E * Fintype.card (SYT μ) * ((m + 2) * (m + 1) * (q - qi) +
        2 * (q + qi) * ((∑ x ∈ μ.cells, cellContent x : ℤ) : K)) := by
  have h1 : LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
      (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹)) =
      #E * (q * rowCount μ - qi * colCount μ) := by
    rw [map_sum, map_sum, ← trace_generator q qi hqi hq2 m hN, ← nsmul_eq_mul, ← sum_const]
    refine sum_congr rfl fun e _ => ?_
    rw [map_mul, LinearMap.trace_mul_comm, ← map_mul, Units.inv_mul_cancel_left]
  have h2 : ((rowCount μ : K) + colCount μ) = Fintype.card (SYT μ) := by
    exact_mod_cast congrArg (Nat.cast (R := K)) (rowCount_add_colCount (μ := μ) (by
      change 2 ≤ μ.cells.card; omega))
  have h3 := congrArg (Int.cast (R := K)) (ratio (μ := μ) (n := m + 1 + 1) hN (by omega))
  push_cast at h3 ⊢
  rw [h1]
  linear_combination (#E : K) * (m + 2) * (m + 1) * (q - qi) * h2 + (#E : K) * (q + qi) * h3

/-- **The mean of a bond sum** over the block `μ`: if `2`, `n(n − 1)` and `f` are units of `K`, with
inverses `t`, `v` and `w`, then

`tr(Σ_E g_e σ₁ g_e⁻¹) / f = |E| ((q − q⁻¹)/2 + (q + q⁻¹) c(μ) / (n(n − 1)))`. -/
theorem mean_bond_sum {ι : Type*} (E : Finset ι) (g : ι → (Hecke K q qi (m + 1))ˣ) {t v w : K}
    (ht : 2 * t = 1) (hv : ((m : K) + 2) * (m + 1) * v = 1) (hw : (Fintype.card (SYT μ) : K) * w = 1) :
    w * LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
        (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹)) =
      #E * (t * (q - qi) + v * (q + qi) * ((∑ x ∈ μ.cells, cellContent x : ℤ) : K)) := by
  have h := trace_bond_sum q qi hqi hq2 m hN E g
  generalize LinearMap.trace K _ (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
    (∑ e ∈ E, g e * Hecke.σ K q qi (m + 1) 0 * ↑(g e)⁻¹)) = z at h ⊢
  generalize ((∑ x ∈ μ.cells, cellContent x : ℤ) : K) = c at h ⊢
  linear_combination w * t * v * h - w * z * (2 * t * hv + ht) +
    (#E : K) * t * (q - qi) * (Fintype.card (SYT μ) * w * hv + hw) +
    (#E : K) * v * (q + qi) * c * (Fintype.card (SYT μ) * w * ht + hw)

end Hecke

end QOU.BraidKnot.FrobeniusCharacterRatio
