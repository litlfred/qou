import BraidKnotOctonion.CoCasimirTau0NotDescend
import BraidKnotOctonion.QuantumGLDualityRing
import BraidKnotOctonion.TraceQuotGeneric

/-!
# The dimensions of the endomorphism spaces of `V^{⊗n}`

Let `V = R^d` over a commutative ring `R` in which `q` and the `1 - q^m`, `m ≠ 0`, are units. The
operators on `V^{⊗n}` that commute with `U_q(gl_d)` form a free module (`free_commutant`) of rank
`∑ (f^λ)²`, over the partitions `λ` of `n` with at most `d` rows (`finrank_commutant`). Hence:

* `n ≤ d`: the rank is `n!` (`finrank_commutant_of_le`), all of the Hecke algebra;
* `n = d + 1`: the rank is `n! - 1` (`finrank_commutant_succ`), since only the column is missing;
* `d = 2`: the rank is the Catalan number `C_n` (`finrank_commutant_two`).

For `d = 3` this gives `6` for `n = 3` and `23` for `n = 4`, against `5` and `14` for `d = 2`
(`web_space_dimensions`). These are the dimensions of the `A₂` web spaces and of the Temperley–Lieb
algebras in `rem:kuperberg-a2-web-space-dimension-readings`.

-- Ref: [jimbo1986]; [kuperberg1996].
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.WebSpaceDimensions

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.QuantumGLRing
open QOU.SchurWeyl.JimboGL QOU.SchurWeyl.DualityRing
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.MassTheory.CoCasimirHecke (colLen_zero_partitionShape)

/-! ### Counting tableaux -/

/-- A diagram with one column has one standard tableau. -/
theorem subsingleton_of_column {μ : YoungDiagram} (h : μ.colLen 0 = μ.card) :
    Subsingleton (StandardYoungTableau μ) := by
  have hc : (range μ.card).image (fun i => (i, 0)) = μ.cells := by
    refine eq_of_subset_of_card_le (fun c hc => ?_) ?_
    · obtain ⟨i, hi, rfl⟩ := mem_image.1 hc
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen, h]
      exact mem_range.1 hi
    · rw [card_image_of_injective _ fun a b h => congrArg Prod.fst h, card_range]
  have hmem : ∀ i j, (i, j) ∈ μ ↔ i < μ.card ∧ j = 0 := fun i j => by
    rw [← YoungDiagram.mem_cells, ← hc]
    simp only [mem_image, mem_range, Prod.mk.injEq]
    constructor
    · rintro ⟨a, ha, rfl, rfl⟩; exact ⟨ha, rfl⟩
    · rintro ⟨hi, rfl⟩; exact ⟨i, hi, rfl, rfl⟩
  have hcell : ∀ i, i < μ.card → (i, 0) ∈ μ := fun i h => (hmem i 0).2 ⟨h, rfl⟩
  have key : ∀ (T : StandardYoungTableau μ) i, i < μ.card → T.entry i 0 = i + 1 := by
    intro T
    have bd : ∀ i, i < μ.card → 1 ≤ T.entry i 0 ∧ T.entry i 0 ≤ μ.card := fun i hi =>
      T.mapsTo_cells (StandardYoungTableau.mem_coe_cells (hcell i hi))
    have st : ∀ i, i + 1 < μ.card → T.entry i 0 < T.entry (i + 1) 0 := fun i hi =>
      T.toSsyt.col_strict (Nat.lt_succ_self i) (hcell _ hi)
    have lo : ∀ i, i < μ.card → i + 1 ≤ T.entry i 0 := fun i => by
      induction i with
      | zero => exact fun h => (bd 0 h).1
      | succ i ih =>
        intro hi
        have h1 := ih (by omega)
        have h2 := st i hi
        omega
    have hi : ∀ k i, i + k + 1 = μ.card → T.entry i 0 ≤ i + 1 := fun k => by
      induction k with
      | zero =>
        intro i hi
        have := (bd i (by omega)).2
        omega
      | succ k ih =>
        intro i hi
        have h1 := ih (i + 1) (by omega)
        have h2 := st i (by omega)
        omega
    exact fun i h => le_antisymm (hi (μ.card - 1 - i) i (by omega)) (lo i h)
  refine ⟨fun S T => StandardYoungTableau.encode_injective (funext fun c => Fin.ext ?_)⟩
  obtain ⟨⟨i, j⟩, hij⟩ := c
  obtain ⟨hi, rfl⟩ := (hmem i j).1 ((YoungDiagram.mem_cells _).1 hij)
  exact (key S i hi).trans (key T i hi).symm

theorem card_le_sum : ∀ s : Multiset ℕ, (∀ a ∈ s, 0 < a) → Multiset.card s ≤ s.sum := by
  intro s h
  simpa using Multiset.card_nsmul_le_sum (s := s) (a := 1) h

theorem colLen_le {m : ℕ} (lam : Nat.Partition (m + 1)) : (partitionShape lam).colLen 0 ≤ m + 1 := by
  rw [colLen_zero_partitionShape]
  exact (card_le_sum _ fun _ => lam.parts_pos).trans lam.parts_sum.le

/-- The partition with one column is `(1, …, 1)`. -/
theorem parts_of_column {m : ℕ} {lam : Nat.Partition (m + 1)}
    (h : (partitionShape lam).colLen 0 = m + 1) : lam.parts = Multiset.replicate (m + 1) 1 := by
  rw [colLen_zero_partitionShape] at h
  refine Multiset.eq_replicate.2 ⟨h, fun a ha => ?_⟩
  obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem ha
  have h1 := card_le_sum t fun b hb => lam.parts_pos (ht ▸ Multiset.mem_cons_of_mem hb)
  have h2 := lam.parts_sum
  have h3 := lam.parts_pos ha
  rw [ht, Multiset.card_cons] at h
  rw [ht, Multiset.sum_cons] at h2
  omega

/-- `∑ (f^λ)² = (m + 1)!` when `d` is at least the number of cells. -/
theorem sum_sq_of_le {d m : ℕ} (h : m + 1 ≤ d) :
    ∑ lam : RowCapIdx d m, Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2
      = (m + 1).factorial := by
  rw [← sum_dLambda_sq m]
  exact Fintype.sum_equiv (Equiv.subtypeUnivEquiv fun lam => (colLen_le lam).trans h) _ _ fun _ => rfl

/-- `∑ (f^λ)² = (m + 1)! - 1` over the partitions of `m + 1` with at most `m` rows. -/
theorem sum_sq_succ (m : ℕ) :
    ∑ lam : RowCapIdx m m, Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2
      = (m + 1).factorial - 1 := by
  classical
  let f : Nat.Partition (m + 1) → ℕ := fun lam =>
    Fintype.card (StandardYoungTableau (partitionShape lam)) ^ 2
  let c : Nat.Partition (m + 1) := ⟨Multiset.replicate (m + 1) 1,
    fun h => by rw [Multiset.eq_of_mem_replicate h]; exact one_pos,
    by rw [Multiset.sum_replicate, smul_eq_mul, mul_one]⟩
  have hc : (partitionShape c).colLen 0 = m + 1 := by
    rw [colLen_zero_partitionShape]; exact Multiset.card_replicate _ _
  have hf : f c = 1 := by
    haveI := subsingleton_of_column (μ := partitionShape c)
      (hc.trans (partitionShape_card_succ c).symm)
    have h0 : Fintype.card (StandardYoungTableau (partitionShape c)) = 1 :=
      le_antisymm (Fintype.card_le_one_iff_subsingleton.2 inferInstance)
        (Fintype.card_pos_iff.2 inferInstance)
    change _ ^ 2 = 1
    rw [h0, one_pow]
  have h1 : ∑ lam, f lam = (m + 1).factorial := sum_dLambda_sq m
  have h2 : (univ.filter fun lam : Nat.Partition (m + 1) => (partitionShape lam).colLen 0 ≤ m)
      = univ.erase c := by
    ext lam
    simp only [mem_filter, mem_univ, true_and, mem_erase, and_true]
    constructor
    · rintro h rfl; omega
    · intro h
      by_contra h3
      refine h (Nat.Partition.ext (parts_of_column ?_))
      have := colLen_le lam
      omega
  have h3 : ∑ lam : RowCapIdx m m, f lam.1 = ∑ lam ∈ univ.erase c, f lam := by
    rw [← h2]
    exact (sum_subtype _ (fun lam => by simp) f).symm
  have h4 := add_sum_erase univ f (mem_univ c)
  change ∑ lam : RowCapIdx m m, f lam.1 = _
  omega

/-! ### The dimensions -/

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) (hq : GenericUnits q) {d m : ℕ}

/-- The operators on `V^{⊗(m+1)}` that commute with `U_q(gl_d)`. -/
abbrev commutantOf (d : ℕ) (q qi : R) (m : ℕ) : Submodule R (Module.End R (Tensor R d (m + 1))) :=
  Subalgebra.toSubmodule
    (Subalgebra.centralizer R (uImage d q qi m : Set (Module.End R (Tensor R d (m + 1)))))

include hqi hq

theorem commutantOf_eq [NeZero d] :
    commutantOf d q qi m = LinearMap.range (rhoGL (d := d) q qi hqi m).toLinearMap := by
  rw [commutantOf, ← range_eq_centralizer hqi hq]
  rfl

theorem free_commutant [NeZero d] : Module.Free R (commutantOf d q qi m) := by
  rw [commutantOf_eq hqi hq]
  exact free_range_rhoGL hqi hq

variable [Nontrivial R]

/-- **The dimension of `End(V^{⊗(m+1)})`** for `U_q(gl_d)`. -/
theorem finrank_commutant [NeZero d] : Module.finrank R (commutantOf d q qi m)
      = ∑ lam : RowCapIdx d m, Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2 := by
  rw [commutantOf_eq hqi hq]
  exact finrank_range_rhoGL hqi hq

theorem finrank_commutant_of_le (h : m + 1 ≤ d) :
    Module.finrank R (commutantOf d q qi m) = (m + 1).factorial := by
  haveI : NeZero d := ⟨by omega⟩
  rw [finrank_commutant hqi hq, sum_sq_of_le h]

theorem finrank_commutant_succ (hm : m ≠ 0) :
    Module.finrank R (commutantOf m q qi m) = (m + 1).factorial - 1 := by
  haveI : NeZero m := ⟨hm⟩
  rw [finrank_commutant hqi hq, sum_sq_succ m]

theorem finrank_commutant_two : Module.finrank R (commutantOf 2 q qi m) = catalan (m + 1) := by
  rw [finrank_commutant hqi hq]
  have h := TraceQuotGeneric.sum_twoRow_card_sq_eq_catalan m
  have hr : ∀ μ : YoungDiagram, μ.colLen 0 ≤ 2 ↔ μ.rowLen 2 = 0 := fun μ => by
    have h1 := YoungDiagram.mem_iff_lt_colLen (μ := μ) (i := 2) (j := 0)
    have h2 := YoungDiagram.mem_iff_lt_rowLen (μ := μ) (i := 2) (j := 0)
    rw [h1] at h2
    omega
  refine Eq.trans ?_ (Nat.cast_injective h)
  exact Fintype.sum_equiv (Equiv.subtypeEquivRight fun lam => hr (partitionShape lam)) _ _
    fun lam => sq _

/-- **The dimensions `6` and `23` of the `A₂` web spaces** `End(V^{⊗3})`, `End(V^{⊗4})`, `V = R³`,
and `5`, `14` for `V = R²`. -/
theorem web_space_dimensions :
    Module.finrank R (commutantOf 3 q qi 2) = 6 ∧ Module.finrank R (commutantOf 3 q qi 3) = 23 ∧
      Module.finrank R (commutantOf 2 q qi 2) = 5 ∧ Module.finrank R (commutantOf 2 q qi 3) = 14 := by
  refine ⟨finrank_commutant_of_le hqi hq le_rfl, finrank_commutant_succ hqi hq (by decide), ?_, ?_⟩
  · rw [finrank_commutant_succ hqi hq (by decide)]; rfl
  · rw [finrank_commutant_two hqi hq, show 3 + 1 = 4 from rfl, catalan_eq_centralBinom_div]; decide

end QOU.SchurWeyl.WebSpaceDimensions
