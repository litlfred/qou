import BraidKnotOctonion.TwoRowMultiplicity
import BraidKnotOctonion.QuantumSl2SchurWeyl

/-!
# The commutant of `U_q(sl₂)` on `(R²)^{⊗n}` over a commutative ring

`centralizer_opAlg`: an operator that commutes with `E`, `F` and the weight projections is the action
of an element of the Hecke algebra. The coefficients of that element are read off on the vectors
`E_{S b} v`, `v` the highest-weight vector of a multiplicity space (`exists_coeff`); the two operators
then agree on `E_{S b} F^k v`, and these span.

## Base ring (§7c)

Any commutative ring in which `q^{2k} - 1`, `1 ≤ k ≤ n`, and `q + q⁻¹` are units.

LaTeX label: `prop:knot-eigenbasis-complete`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.TwoRow

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL rhoGL_σ raiseEnd lowerEnd weightEnd
  cartanEnd kSl2 sl2GensEnd)
open QOU.SchurWeyl.SeparatedRing Module.SplitIsotypic
open QuantumWeight QuantumWeight.QWt

noncomputable section

variable {R : Type*} [CommRing R] {q : Rˣ} {m l d : ℕ}

/-! ## Two-row shapes -/

/-- The length of the second row. -/
def rowB (lam : Nat.Partition (m + 1)) : ℕ := (partitionShape lam).rowLen 1

/-- The difference of the row lengths: twice the spin. -/
def rowD (lam : Nat.Partition (m + 1)) : ℕ :=
  (partitionShape lam).rowLen 0 - (partitionShape lam).rowLen 1

theorem twoRows {lam : Nat.Partition (m + 1)} (h : (partitionShape lam).colLen 0 ≤ 2) :
    TwoRows (partitionShape lam) m (rowB lam) (rowD lam) := by
  have h10 : (partitionShape lam).rowLen 1 ≤ (partitionShape lam).rowLen 0 :=
    (partitionShape lam).rowLen_anti 0 1 (by omega)
  have hmem : ∀ c : ℕ × ℕ, c ∈ (partitionShape lam).cells ↔
      c.1 = 0 ∧ c.2 < rowB lam + rowD lam ∨ c.1 = 1 ∧ c.2 < rowB lam := by
    rintro ⟨r, s⟩
    rw [YoungDiagram.mem_cells]
    unfold rowB rowD
    constructor
    · intro hc
      have h1 : r < (partitionShape lam).colLen 0 :=
        YoungDiagram.mem_iff_lt_colLen.1
          ((partitionShape lam).up_left_mem le_rfl (Nat.zero_le s) hc)
      have h2 := YoungDiagram.mem_iff_lt_rowLen.1 hc
      obtain rfl | rfl : r = 0 ∨ r = 1 := by omega
      · exact Or.inl ⟨rfl, by simp only; omega⟩
      · exact Or.inr ⟨rfl, h2⟩
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> simp only at h1 h2 <;> subst h1 <;>
        exact YoungDiagram.mem_iff_lt_rowLen.2 (by omega)
  refine ⟨hmem, ?_⟩
  have hcells : (partitionShape lam).cells
      = (Finset.range (rowB lam + rowD lam)).image (fun s => ((0 : ℕ), s))
        ∪ (Finset.range (rowB lam)).image (fun s => ((1 : ℕ), s)) := by
    ext ⟨r, s⟩
    rw [hmem]
    simp only [Finset.mem_union, Finset.mem_image, Finset.mem_range, Prod.mk.injEq]
    constructor
    · rintro (⟨rfl, h2⟩ | ⟨rfl, h2⟩)
      · exact Or.inl ⟨s, h2, rfl, rfl⟩
      · exact Or.inr ⟨s, h2, rfl, rfl⟩
    · rintro (⟨a, h2, rfl, rfl⟩ | ⟨a, h2, rfl, rfl⟩)
      · exact Or.inl ⟨rfl, h2⟩
      · exact Or.inr ⟨rfl, h2⟩
  have hcard := partitionShape_card lam
  rw [hcells, Finset.card_union_of_disjoint (by
      rw [Finset.disjoint_left]; intro y h1 h2
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 h1
      obtain ⟨b, -, h3⟩ := Finset.mem_image.1 h2
      simp at h3),
    Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2),
    Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2),
    Finset.card_range, Finset.card_range] at hcard
  omega

/-- A two-row shape is determined by its second row. -/
theorem eq_of_rowB_eq {lam mu : Nat.Partition (m + 1)} (h : (partitionShape lam).colLen 0 ≤ 2)
    (h' : (partitionShape mu).colLen 0 ≤ 2) (e : rowB lam = rowB mu) : lam = mu := by
  refine partitionShape_injective (YoungDiagram.ext (Finset.ext fun c => ?_))
  have h1 := twoRows h
  have h2 := twoRows h'
  have : rowD lam = rowD mu := by have := h1.card; have := h2.card; omega
  rw [h1.mem, h2.mem, e, this]

/-! ## The commutant -/

theorem comm_act {u : Module.End R (Tensor R 2 (m + 1))} (hu : u ∈ opAlg (R := R) q m)
    (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) : act 2 m q a * u = u * act 2 m q a := by
  have hle : opAlg (R := R) q m ≤ Subalgebra.centralizer R {act 2 m q a} := by
    refine Algebra.adjoin_le ?_
    rintro Y hY
    refine (Subalgebra.mem_centralizer_iff R).2 ?_
    rintro _ rfl
    refine QuantumGLRing.rhoGL_commute_of (d := 2) (q : R) ((q⁻¹ : Rˣ) : R) (Units.mul_inv q) m Y
      (fun i => LinearMap.ext fun x => ?_) a
    rcases hY with (rfl | rfl) | ⟨ν, rfl⟩
    · exact (comm_E i x).symm
    · exact (comm_F i x).symm
    · exact (comm_P ν i x).symm
  exact (Subalgebra.mem_centralizer_iff R).1 (hle hu) _ rfl

/-- A block with more than two rows acts by zero. -/
theorem E_eq_zero (h : QIntUnits (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hl : 2 < (partitionShape lam).colLen 0)
    (S T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (x : Tensor R 2 (m + 1)) :
    E (wed h) (act 2 m q) lam S T x = 0 := by
  have h0 : act 2 m q (idem h lam) = 0 := LinearMap.range_eq_bot.1 (block_eq_bot (d := 2) h lam hl)
  have h1 : idem h lam * unitA (wed h) lam S T = unitA (wed h) lam S T := by
    rw [idem_eq_sum, Finset.sum_mul, Finset.sum_eq_single S]
    · exact unitA_mul_unitA_same _ _ _ _ _
    · exact fun U _ hU => unitA_mul_unitA_of_ne _ _ _ _ _ _ hU
    · exact fun hn => absurd (Finset.mem_univ _) hn
  rw [Module.SplitIsotypic.E, ← h1, map_mul, h0, zero_mul, LinearMap.zero_apply]

/-- `topProj` picks out the coefficient of `v`. -/
theorem topProj_cupSpace (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) (hc : 2 * l + d = m + 1) {l' : ℕ}
    (hl' : 2 * l' ≤ m + 1) {x : Tensor R 2 (m + 1)} (hx : x ∈ cupSpace (R := R) q m l') :
    ∃ c : R, topProj q m l d x = if l' = l then c • hwVec q m l else 0 := by
  have hc' : 2 * l' + (m + 1 - 2 * l') = m + 1 := by omega
  by_cases hll : l' = l
  · subst hll
    have hl : 2 * l' ≤ m + 1 := hl'
    let B := cupBasis h h2 hc hl
    refine ⟨B.repr ⟨x, hx⟩ 0, ?_⟩
    have e := congrArg Subtype.val (B.sum_repr ⟨x, hx⟩)
    simp only [AddSubmonoidClass.coe_finset_sum, Submodule.coe_smul] at e
    rw [if_pos rfl]
    conv_lhs => rw [← e]
    rw [map_sum, Finset.sum_eq_single 0]
    · rw [map_smul, cupBasis_apply, topProj_fVec h h2 hc hc _ (by omega), if_pos ⟨rfl, rfl⟩]
      rfl
    · intro k _ hk
      rw [map_smul, cupBasis_apply, topProj_fVec h h2 hc hc _ (by omega), if_neg, smul_zero]
      exact fun e => hk (Fin.ext e.2)
    · exact fun hn => absurd (Finset.mem_univ _) hn
  · refine ⟨0, ?_⟩
    rw [if_neg hll]
    refine (eq_on_cupSpace h h2 hc' (Z := 0) (fun k hk => ?_) hx).trans rfl
    rw [topProj_fVec h h2 hc hc' k hk, if_neg (fun e => hll e.1)]; rfl

/-- The tableau `b_λ` with columns `1 2 | 3 4 | …` and then a row. -/
def colTab {lam : Nat.Partition (m + 1)} (hl : (partitionShape lam).colLen 0 ≤ 2) :
    SeminormalGeneral.SYT (partitionShape lam) (m + 1) := cupTab (twoRows hl)

theorem E_colTab_mem (h : SeparatedUpTo (R := R) q (m + 1)) {lam : Nat.Partition (m + 1)}
    (hl : (partitionShape lam).colLen 0 ≤ 2)
    (T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (x : Tensor R 2 (m + 1)) :
    E (wed h.qIntUnits) (act 2 m q) lam (colTab hl) T x ∈ cupSpace q m (rowB lam) :=
  E_mem_cupSpace h.qIntUnits (twoRows hl) T x

/-- An operator that commutes with `U_q(sl₂)` sends `E_{S b} v` to a combination of the
`E_{T b} v`. -/
theorem exists_coeff (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {Y : Module.End R (Tensor R 2 (m + 1))}
    (hY : ∀ u ∈ opAlg (R := R) q m, u * Y = Y * u) {lam : Nat.Partition (m + 1)}
    (hl : (partitionShape lam).colLen 0 ≤ 2)
    (S : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    ∃ c : SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R,
      Y (E (wed h.qIntUnits) (act 2 m q) lam S (colTab hl) (hwVec q m (rowB lam)))
        = ∑ T, c T • E (wed h.qIntUnits) (act 2 m q) lam T (colTab hl) (hwVec q m (rowB lam)) := by
  have hT := twoRows hl
  have hc := hT.card
  have hp := topProj_mem (R := R) (q := q) (m := m) (rowB lam) (rowD lam)
  -- `topProj` commutes with the matrix units
  have hcomm : ∀ (mu : Nat.Partition (m + 1)) U V (x : Tensor R 2 (m + 1)),
      topProj q m (rowB lam) (rowD lam) (E (wed h.qIntUnits) (act 2 m q) mu U V x)
        = E (wed h.qIntUnits) (act 2 m q) mu U V (topProj q m (rowB lam) (rowD lam) x) := fun mu U V x =>
    (LinearMap.congr_fun (comm_act hp (unitA (wed h.qIntUnits) mu U V)) x).symm
  have htop : topProj q m (rowB lam) (rowD lam) (hwVec q m (rowB lam))
      = (hwVec q m (rowB lam) : Tensor R 2 (m + 1)) := by
    have := topProj_fVec (R := R) h h2 hc hc 0 (Nat.zero_le _)
    rwa [if_pos ⟨rfl, rfl⟩] at this
  set z := Y (E (wed h.qIntUnits) (act 2 m q) lam S (colTab hl) (hwVec q m (rowB lam))) with hz
  have hfix : topProj q m (rowB lam) (rowD lam) z = z := by
    rw [hz, ← Module.End.mul_apply, hY _ hp, Module.End.mul_apply, hcomm, htop]
  have hcoef : ∀ T, ∃ c : R, topProj q m (rowB lam) (rowD lam)
      (E (wed h.qIntUnits) (act 2 m q) lam (colTab hl) T z) = c • hwVec q m (rowB lam) := fun T => by
    obtain ⟨c, hc'⟩ := topProj_cupSpace h h2 hc hT.le (E_colTab_mem h hl T z)
    exact ⟨c, by rw [hc', if_pos rfl]⟩
  choose c hcc using hcoef
  refine ⟨c, ?_⟩
  conv_lhs => rw [← hfix, ← sum_E_diag (wed h.qIntUnits) (act 2 m q) z, map_sum]
  rw [Finset.sum_eq_single lam]
  · rw [map_sum]
    refine Finset.sum_congr rfl fun T _ => ?_
    rw [← E_E_same (wed h.qIntUnits) (act 2 m q) lam T (colTab hl) T z, hcomm, hcc, map_smul]
  · intro mu _ hmu
    rw [map_sum]
    refine Finset.sum_eq_zero fun T _ => ?_
    by_cases hm : (partitionShape mu).colLen 0 ≤ 2
    · obtain ⟨c', hc'⟩ := topProj_cupSpace h h2 hc (twoRows hm).le (E_colTab_mem h hm T z)
      rw [← E_E_same (wed h.qIntUnits) (act 2 m q) mu T (colTab hm) T z, hcomm, hc',
        if_neg (fun e => hmu (eq_of_rowB_eq hm hl e)), map_zero]
    · rw [E_eq_zero h.qIntUnits (by omega), map_zero]
  · exact fun hn => absurd (Finset.mem_univ _) hn

/-- The element of the Hecke algebra with the given entries in every block. -/
def blockElt (h : SeparatedUpTo (R := R) q (m + 1))
    (c : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) →
      SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m :=
  ∑ lam, ∑ S, ∑ T, c lam S T • unitA (wed h.qIntUnits) lam T S

theorem act_blockElt (h : SeparatedUpTo (R := R) q (m + 1))
    (c : ∀ lam : Nat.Partition (m + 1), SeminormalGeneral.SYT (partitionShape lam) (m + 1) →
      SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R) (lam : Nat.Partition (m + 1))
    (S U : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (x : Tensor R 2 (m + 1)) :
    act 2 m q (blockElt h c) (E (wed h.qIntUnits) (act 2 m q) lam S U x)
      = ∑ T, c lam S T • E (wed h.qIntUnits) (act 2 m q) lam T U x := by
  have ha : ∀ y, act 2 m q (blockElt h c) y
      = ∑ lam, ∑ S, ∑ T, c lam S T • E (wed h.qIntUnits) (act 2 m q) lam T S y := fun y => by
    simp only [blockElt, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply,
      Module.SplitIsotypic.E]
  rw [ha, Finset.sum_eq_single lam, Finset.sum_eq_single S]
  · exact Finset.sum_congr rfl fun T _ => by rw [E_E_same]
  · intro U' _ hU
    exact Finset.sum_eq_zero fun T _ => by
      rw [E_E_of_ne (wed h.qIntUnits) (act 2 m q) lam T U' S U hU, smul_zero]
  · exact fun hn => absurd (Finset.mem_univ _) hn
  · intro mu _ hmu
    exact Finset.sum_eq_zero fun U' _ => Finset.sum_eq_zero fun T _ => by
      rw [E_E_of_ne_block (wed h.qIntUnits) (act 2 m q) hmu, smul_zero]
  · exact fun hn => absurd (Finset.mem_univ _) hn

/-- Agreement on the vectors `E_{S b} v` gives agreement on `E_{S b} F^k v`. -/
theorem act_eq_of_top (h : SeparatedUpTo (R := R) q (m + 1))
    {Y : Module.End R (Tensor R 2 (m + 1))} (hY : ∀ u ∈ opAlg (R := R) q m, u * Y = Y * u)
    (a : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) m) {lam : Nat.Partition (m + 1)}
    (S U : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) (l : ℕ)
    (he : act 2 m q a (E (wed h.qIntUnits) (act 2 m q) lam S U (hwVec q m l))
      = Y (E (wed h.qIntUnits) (act 2 m q) lam S U (hwVec q m l))) (k : ℕ) :
    act 2 m q a (E (wed h.qIntUnits) (act 2 m q) lam S U (fVec q m l k))
      = Y (E (wed h.qIntUnits) (act 2 m q) lam S U (fVec q m l k)) := by
  have hF := pow_mem (F_mem (R := R) (q := q) (m := m)) k
  have hFE : E (wed h.qIntUnits) (act 2 m q) lam S U (fVec q m l k)
      = ((tens 1 q (m + 1)).F 0 ^ k) (E (wed h.qIntUnits) (act 2 m q) lam S U (hwVec q m l)) := by
    rw [← F_pow_fVec]
    exact LinearMap.congr_fun (comm_act hF (unitA (wed h.qIntUnits) lam S U)) _
  rw [hFE]
  have h1 := LinearMap.congr_fun (comm_act hF a) (E (wed h.qIntUnits) (act 2 m q) lam S U (hwVec q m l))
  have h3 := LinearMap.congr_fun (hY _ hF) (E (wed h.qIntUnits) (act 2 m q) lam S U (hwVec q m l))
  simp only [Module.End.mul_apply] at h1 h3
  rw [h1, ← h3, he]

/-- **The operators that commute with `U_q(sl₂)` are the image of the Hecke algebra.** -/
theorem mem_range_act (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) {Y : Module.End R (Tensor R 2 (m + 1))}
    (hY : ∀ u ∈ opAlg (R := R) q m, u * Y = Y * u) : Y ∈ (act 2 m q).range := by
  have hex : ∀ (lam : Nat.Partition (m + 1))
      (S : SeminormalGeneral.SYT (partitionShape lam) (m + 1)),
      ∃ c : SeminormalGeneral.SYT (partitionShape lam) (m + 1) → R,
        ∀ hl : (partitionShape lam).colLen 0 ≤ 2,
          Y (E (wed h.qIntUnits) (act 2 m q) lam S (colTab hl) (hwVec q m (rowB lam)))
            = ∑ T, c T • E (wed h.qIntUnits) (act 2 m q) lam T (colTab hl) (hwVec q m (rowB lam)) := by
    intro lam S
    by_cases hl : (partitionShape lam).colLen 0 ≤ 2
    · obtain ⟨c, hc⟩ := exists_coeff h h2 hY hl S
      exact ⟨c, fun _ => hc⟩
    · exact ⟨0, fun h' => absurd h' hl⟩
  choose c hc using hex
  have key : ∀ (lam : Nat.Partition (m + 1)) S (x : Tensor R 2 (m + 1)),
      act 2 m q (blockElt h c) (E (wed h.qIntUnits) (act 2 m q) lam S S x)
        = Y (E (wed h.qIntUnits) (act 2 m q) lam S S x) := by
    intro lam S x
    by_cases hl : (partitionShape lam).colLen 0 ≤ 2
    swap
    · rw [E_eq_zero h.qIntUnits (by omega), map_zero, map_zero]
    rw [← E_E_same (wed h.qIntUnits) (act 2 m q) lam S (colTab hl) S x]
    exact eq_on_cupSpace (Y := act 2 m q (blockElt h c) * E (wed h.qIntUnits) (act 2 m q) lam S (colTab hl))
      (Z := Y * E (wed h.qIntUnits) (act 2 m q) lam S (colTab hl)) h h2 (twoRows hl).card
      (fun k _ => act_eq_of_top h hY _ S _ _ (by rw [act_blockElt, hc lam S hl]) k)
      (E_colTab_mem h hl S x)
  refine ⟨blockElt h c, LinearMap.ext fun x => ?_⟩
  change act 2 m q (blockElt h c) x = Y x
  rw [← sum_E_diag (wed h.qIntUnits) (act 2 m q) x]
  simp only [map_sum]
  exact Finset.sum_congr rfl fun lam _ => Finset.sum_congr rfl fun S _ => key lam S x

/-- **The commutant of `U_q(sl₂)` is the image of the Hecke algebra.** -/
theorem centralizer_opAlg (h : SeparatedUpTo (R := R) q (m + 1))
    (h2 : IsUnit ((q : R) + ((q⁻¹ : Rˣ) : R))) :
    Subalgebra.centralizer R (opAlg (R := R) q m : Set (Module.End R (Tensor R 2 (m + 1))))
      = (act 2 m q).range := by
  refine le_antisymm (fun Y hY => mem_range_act h h2 fun u hu =>
    (Subalgebra.mem_centralizer_iff R).1 hY u hu) ?_
  rintro _ ⟨a, rfl⟩
  exact (Subalgebra.mem_centralizer_iff R).2 fun u hu => (comm_act hu a).symm

end

end QOU.SchurWeyl.TwoRow
