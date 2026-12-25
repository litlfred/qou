import BraidKnotOctonion.SeminormalIrreducibles
import HeckeTemperleyLieb.OffDiagNonvanishing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hoefsmit's seminormal form, in Hoefsmit's basis

`seminormalRepEndOf` carries an entry table normalised for the braid relation: one of the two
off-diagonal entries of each block is `1`. Hoefsmit's formula is the symmetric-looking

  `σ_i v_T = a_ρ v_T + (q⁻¹ + a_ρ) v_{s_i T}`.

The two differ by an explicit diagonal rescaling. For a tableau `T` put
`D_T = ∏ g(c(y) − c(x))`, the product over all pairs of cells with the entry of `x` smaller than
the entry of `y`, where `g(d) = q⁻¹ + a_d` for `d > 0` and `g(d) = 1` otherwise. Swapping `k` and
`k + 1` changes one pair only, so `D` is computed at a swap by one factor (`rescale_swap`), and
`v_T = D_T e_T` satisfies Hoefsmit's formula (`seminormalRepEndOf_hoefsmitVec`).

`hoefsmit_seminormal_form` collects the whole statement: the formula, irreducibility, pairwise
inequivalence and completeness, the symmetric `2 × 2` block, and the matrices at `n = 3`.

## Base ring (§7c)

A commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units; the blocks are separated by
unit differences of central Murphy power sums. Over a field of characteristic zero with `q ≠ 0`
not a root of unity the separation is `contentPowSum_separates`.

LaTeX label: `prop:hoefsmit-seminormal-form`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HoefsmitForm

open QOU.Mathlib (StandardYoungTableau partitionShape)
open TableauCells Seminormal SeminormalRep GenericParameter

variable {R : Type*} [CommRing R] {μ : YoungDiagram}

/-- The pairs of cells `(x, y)` with the entry of `x` smaller than the entry of `y`. -/
def ascPairs (T : StandardYoungTableau μ) : Finset ((ℕ × ℕ) × (ℕ × ℕ)) :=
  (μ.cells ×ˢ μ.cells).filter fun p => T.entry p.1.1 p.1.2 < T.entry p.2.1 p.2.2

/-- Hoefsmit's off-diagonal coefficient `c_d = q⁻¹ + a_d`. -/
noncomputable def coeff (q : R) (d : ℤ) : R := Ring.inverse q + seminormalParam q d

/-- The rescaling factor of one pair of cells. -/
noncomputable def pairFactor (q : R) (d : ℤ) : R := if 0 < d then coeff q d else 1

theorem mem_ascPairs_swap (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    ascPairs (swapTableau T k hk hkn hadm)
      = insert (cellOf T (k + 1), cellOf T k)
          ((ascPairs T).erase (cellOf T k, cellOf T (k + 1))) := by
  have h0 : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have h1 : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  ext ⟨x, y⟩
  simp only [ascPairs, Finset.mem_filter, Finset.mem_product, Finset.mem_insert,
    Finset.mem_erase, swapTableau_entry, Prod.mk.injEq, ne_eq]
  constructor
  · rintro ⟨⟨hx, hy⟩, hlt⟩
    by_cases hxk : T.entry x.1 x.2 = k + 1 ∧ T.entry y.1 y.2 = k
    · exact Or.inl ⟨(cellOf_unique T hx hxk.1).symm, (cellOf_unique T hy hxk.2).symm⟩
    · refine Or.inr ⟨?_, ⟨hx, hy⟩, ?_⟩
      · rintro ⟨rfl, rfl⟩
        rw [entry_cellOf T h0, entry_cellOf T h1] at hlt
        unfold swapVal at hlt
        split_ifs at hlt <;> omega
      · unfold swapVal at hlt
        split_ifs at hlt <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨hne, ⟨hx, hy⟩, hlt⟩)
    · refine ⟨⟨cellOf_mem T h1, cellOf_mem T h0⟩, ?_⟩
      rw [entry_cellOf T h0, entry_cellOf T h1]
      unfold swapVal
      split_ifs <;> omega
    · refine ⟨⟨hx, hy⟩, ?_⟩
      have hno : ¬ (T.entry x.1 x.2 = k ∧ T.entry y.1 y.2 = k + 1) := fun h =>
        hne ⟨(cellOf_unique T hx h.1).symm, (cellOf_unique T hy h.2).symm⟩
      unfold swapVal
      split_ifs <;> omega

/-- The rescaling factor of a tableau. -/
noncomputable def rescale (q : R) (T : StandardYoungTableau μ) : R :=
  ∏ p ∈ ascPairs T, pairFactor q (axialDistance p.1 p.2)

theorem axialDistance_swap (c d : ℕ × ℕ) : axialDistance d c = -axialDistance c d := by
  unfold axialDistance; ring

/-- A swap changes the rescaling factor at one pair of cells only. -/
theorem rescale_swap (q : R) (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) (hadm : SwapAdmissible T k) :
    rescale q (swapTableau T k hk hkn hadm) * pairFactor q (axialDist T k)
      = rescale q T * pairFactor q (-axialDist T k) := by
  have h0 : k ∈ Set.Icc 1 μ.cells.card := ⟨hk, by omega⟩
  have h1 : k + 1 ∈ Set.Icc 1 μ.cells.card := ⟨by omega, hkn⟩
  have hmem : (cellOf T k, cellOf T (k + 1)) ∈ ascPairs T := by
    simp only [ascPairs, Finset.mem_filter, Finset.mem_product]
    refine ⟨⟨cellOf_mem T h0, cellOf_mem T h1⟩, ?_⟩
    rw [entry_cellOf T h0, entry_cellOf T h1]; omega
  have hnot : (cellOf T (k + 1), cellOf T k)
      ∉ (ascPairs T).erase (cellOf T k, cellOf T (k + 1)) := by
    intro h
    have h' := (Finset.mem_filter.mp (Finset.mem_of_mem_erase h)).2
    simp only [] at h'
    rw [entry_cellOf T h0, entry_cellOf T h1] at h'
    omega
  unfold rescale
  rw [mem_ascPairs_swap T hk hkn hadm, Finset.prod_insert hnot,
    ← Finset.mul_prod_erase _ _ hmem]
  simp only []
  rw [axialDistance_swap (cellOf T k)]
  unfold axialDist
  ring

/-- `c_d · c_{−d} = 1 + a_d a_{−d}`: Hoefsmit's off-diagonal product. -/
theorem coeff_mul_neg {q : R} (hq : IsUnit q) (hq2 : GenericUnits q) {d : ℤ} (hd : d ≠ 0) :
    coeff q d * coeff q (-d) = 1 + seminormalParam q d * seminormalParam q (-d) := by
  have h := seminormalParam_add_neg_of_isUnit q d hq (hq2.isUnit (by omega))
  have hi := Ring.mul_inverse_cancel q hq
  unfold coeff
  linear_combination Ring.inverse q * h + hi

theorem isUnit_coeff_of_pos {q : R} (hq : IsUnit q) (hq2 : GenericUnits q) {d : ℤ} (hd : 0 < d) :
    IsUnit (coeff q d) := by
  rcases eq_or_ne d 1 with rfl | h1
  · have hi := Ring.mul_inverse_cancel q hq
    have h4 := hq2.isUnit (m := ((4 : ℕ) : ℤ)) (by norm_num)
    rw [rzpow_natCast] at h4
    have h2 : IsUnit (1 + q ^ 2) :=
      isUnit_of_mul_isUnit_left (y := 1 - q ^ 2) (by
        convert h4 using 1; ring)
    rw [coeff, seminormalParam_one_of_isUnit q hq (hq2.isUnit (by norm_num))]
    refine isUnit_of_mul_isUnit_right (x := q) ?_
    convert h2 using 1
    linear_combination hi
  · have h : IsUnit (offDiag q d * offDiag q (-d)) :=
      (isUnit_offDiag q hq hq2 (by omega)).mul (isUnit_offDiag q hq hq2 (by omega))
    rw [offDiag_mul_neg q (by omega), ← coeff_mul_neg hq hq2 (by omega)] at h
    exact isUnit_of_mul_isUnit_left h

theorem isUnit_pairFactor {q : R} (hq : IsUnit q) (hq2 : GenericUnits q) (d : ℤ) :
    IsUnit (pairFactor q d) := by
  unfold pairFactor
  split_ifs with h
  · exact isUnit_coeff_of_pos hq hq2 h
  · exact isUnit_one

theorem isUnit_rescale {q : R} (hq : IsUnit q) (hq2 : GenericUnits q)
    (T : StandardYoungTableau μ) : IsUnit (rescale q T) :=
  Finset.prod_induction _ IsUnit (fun _ _ => IsUnit.mul) isUnit_one
    fun _ _ => isUnit_pairFactor hq hq2 _

/-- The rescaling turns the entry table into Hoefsmit's coefficient. -/
theorem rescale_mul_offDiag {q : R} (hq : IsUnit q) (hq2 : GenericUnits q)
    (T : StandardYoungTableau μ) {k : ℕ} (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (hadm : SwapAdmissible T k) :
    rescale q T * offDiag q (axialDist T k)
      = coeff q (axialDist T k) * rescale q (swapTableau T k hk hkn hadm) := by
  have hb := two_le_natAbs_axialDist T ⟨hk, by omega⟩ ⟨by omega, hkn⟩ hadm
  have hs := rescale_swap q T hk hkn hadm
  have hc := coeff_mul_neg hq hq2 (d := axialDist T k) (by omega)
  generalize axialDist T k = d at *
  rcases lt_or_gt_of_ne (show d ≠ 0 by omega) with h | h
  · rw [pairFactor, pairFactor, if_neg (by omega), if_pos (by omega), mul_one] at hs
    rw [offDiag, if_pos h, hs, ← hc]; ring
  · rw [pairFactor, pairFactor, if_pos h, if_neg (by omega), mul_one] at hs
    rw [offDiag_of_not_neg q (by omega), mul_one, ← hs]; ring

/-- Hoefsmit's basis vector `v_T`. -/
noncomputable def hoefsmitVec (q : R) (T : StandardYoungTableau μ) : StandardYoungTableau μ → R :=
  rescale q T • Pi.single T 1

/-- **Hoefsmit's formula.** `σ_i v_T = a_ρ v_T + (q⁻¹ + a_ρ) v_{s_i T}`, with `v_{s_i T} := 0`
when `s_i T` is not standard. -/
theorem seminormalRepEndOf_hoefsmitVec (q qi : R) (hqi : q * qi = 1) (hq2 : GenericUnits q)
    (n : ℕ) (hN : μ.cells.card = n + 1) (i : Fin n) (T : StandardYoungTableau μ) :
    seminormalRepEndOf q qi hqi hq2 n hN (Hecke.σ R q qi n i) (hoefsmitVec q T)
      = seminormalParam q (axialDist T (i + 1)) • hoefsmitVec q T
        + if h : SwapAdmissible T (i + 1) then
            (qi + seminormalParam q (axialDist T (i + 1))) •
              hoefsmitVec q (swapTableau T (i + 1) (by omega) (by have := i.isLt; omega) h)
          else 0 := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have hkn : (i : ℕ) + 1 + 1 ≤ μ.cells.card := by have := i.isLt; omega
  rw [seminormalRepEndOf_σ, hoefsmitVec, map_smul]
  funext U
  have hcol : (LinearMap.toMatrixAlgEquiv'.symm (seminormalGen q n hN i))
      (Pi.single T 1) U = genMat q ((i : ℕ) + 1) (by omega) hkn U T := by
    have h := LinearMap.toMatrixAlgEquiv'_apply
      (LinearMap.toMatrixAlgEquiv'.symm (seminormalGen q n hN i)) U T
    rw [AlgEquiv.apply_symm_apply] at h
    have e : (Pi.single T 1 : StandardYoungTableau μ → R) = fun j => if j = T then 1 else 0 :=
      funext fun j => Pi.single_apply T 1 j
    rw [e] at h ⊢; exact h.symm
  rw [Pi.smul_apply, hcol]
  by_cases h : SwapAdmissible T (i + 1)
  · have hk := rescale_mul_offDiag hq hq2 T (by omega) hkn h
    have hne := swapTableau_ne T (by omega) hkn h
    rw [dif_pos h]
    simp only [hoefsmitVec, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [coeff, hinv] at hk
    rcases eq_or_ne U T with rfl | hUT
    · rw [genMat_diag, Pi.single_eq_same, Pi.single_eq_of_ne hne.symm]; ring
    · rcases eq_or_ne U (swapTableau T (i + 1) (by omega) hkn h) with rfl | hUs
      · rw [genMat_swap q _ _ _ h hne, hk, Pi.single_eq_same, Pi.single_eq_of_ne hUT]; ring
      · rw [genMat_apply_of_ne q _ _ _ hUT h hUs, Pi.single_eq_of_ne hUT,
          Pi.single_eq_of_ne hUs]; ring
  · rw [dif_neg h]
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    rcases eq_or_ne U T with rfl | hUT
    · rw [genMat_diag, Pi.single_eq_same]; ring
    · rw [genMat_of_not_admissible q _ _ _ hUT h, Pi.single_eq_of_ne hUT]; ring

/-- The endomorphism `(x, y) ↦ (a x + b y, b x + a' y)` of `R × R`: a symmetric `2 × 2` block. -/
def symBlock (a b a' : R) : Module.End R (R × R) :=
  (a • LinearMap.fst R R R + b • LinearMap.snd R R R).prod
    (b • LinearMap.fst R R R + a' • LinearMap.snd R R R)

@[simp] theorem symBlock_apply (a b a' : R) (v : R × R) :
    symBlock a b a' v = (a * v.1 + b * v.2, b * v.1 + a' * v.2) := rfl

/-- A symmetric block of trace `q − q⁻¹` and determinant `−1` satisfies the Hecke relation. -/
theorem symBlock_hecke {q qi a b a' : R} (h : a + a' = q - qi) (hb : b ^ 2 = a * a' + 1) :
    symBlock a b a' * symBlock a b a' = (q - qi) • symBlock a b a' + 1 := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, symBlock_apply, Prod.smul_mk, Prod.fst_add, Prod.snd_add, smul_eq_mul]
  · linear_combination v.1 * (hb + a * h) + v.2 * b * h
  · linear_combination v.1 * b * h + v.2 * (hb + a' * h)

theorem param_add_neg {q qi : R} (hqi : q * qi = 1) (hq2 : GenericUnits q) {d : ℤ} (hd : d ≠ 0) :
    seminormalParam q d + seminormalParam q (-d) = q - qi := by
  have h := seminormalParam_add_neg_of_isUnit q d (IsUnit.of_mul_eq_one (a := q) qi hqi)
    (hq2.isUnit (by omega))
  rwa [inverse_eq_of_mul_eq_one hqi] at h

/-- `a_{−2} (1 + q²) = −q⁻¹`. -/
theorem seminormalParam_neg_two {q qi : R} (hqi : q * qi = 1) (hq2 : GenericUnits q) :
    seminormalParam q (-2) * (1 + q ^ 2) = -qi := by
  have hu := Ring.mul_inverse_cancel _ (hq2.isUnit (m := -2 * -2) (by norm_num))
  have h4 : rzpow q (-2 * -2) = q ^ 4 := rzpow_natCast q 4
  rw [seminormalParam, inverse_eq_of_mul_eq_one hqi]
  rw [h4] at hu ⊢
  linear_combination (-qi) * hu - q * (1 + q ^ 2) * Ring.inverse (1 - q ^ 4) * hqi

/-- **The braid relation at `n = 3`**, shape `(2,1)`, for the symmetric matrices. -/
theorem symBlock_braid {q qi : R} (hqi : q * qi = 1) (hq2 : GenericUnits q) (b : R)
    (hb : b ^ 2 = seminormalParam q (-2) * seminormalParam q 2 + 1) :
    symBlock q 0 (-qi) * symBlock (seminormalParam q (-2)) b (seminormalParam q 2)
        * symBlock q 0 (-qi)
      = symBlock (seminormalParam q (-2)) b (seminormalParam q 2) * symBlock q 0 (-qi)
          * symBlock (seminormalParam q (-2)) b (seminormalParam q 2) := by
  have h : seminormalParam q (-2) + seminormalParam q 2 = q - qi :=
    param_add_neg hqi hq2 (d := -2) (by norm_num)
  have h2 := seminormalParam_neg_two hqi hq2
  generalize seminormalParam q (-2) = a at *
  have h3 : seminormalParam q 2 = q - qi - a := by linear_combination h
  rw [h3] at hb ⊢
  -- `a q − a₂ q⁻¹ + 1 = 0`
  have key : a * q - (q - qi - a) * qi + 1 = 0 := by
    linear_combination qi * h2 - (a * q + 1) * hqi
  refine LinearMap.ext fun v => Prod.ext ?_ ?_ <;>
    simp only [Module.End.mul_apply, symBlock_apply]
  · linear_combination v.1 * (h2 - a * key + qi * hb) + v.2 * ((-b) * key - b * hqi)
  · linear_combination v.1 * ((-b) * key - b * hqi) + v.2 * ((qi + a * (q * qi + 1)) * hqi
      - qi ^ 2 * h2 - (q - qi - a) * key - q * hb)

/-- **Hoefsmit's seminormal form.** For every `n`:

* (i) in the basis `v_T = D_T e_T` (`D_T` a unit) each `ρ_λ` acts by Hoefsmit's formula; each `ρ_λ`
  is onto `End(V_λ)`, so irreducible; different `λ` are not isomorphic; and together they give an
  algebra isomorphism `H_{n+1}(q) ≅ ∏_λ End(V_λ)`, so they are all of the irreducibles;
* (ii) on a pair `{T, s_i T}` the off-diagonal entries multiply to `a_ρ a_{−ρ} + 1`, and the
  symmetric block with `b² = a_ρ a_{−ρ} + 1` satisfies the Hecke relation;
* (iii) at `n = 3` the matrices `diag(q, −q⁻¹)` and the symmetric block at `ρ = −2` satisfy the
  Hecke and braid relations, and the scalars `q`, `−q⁻¹` the Hecke relation. -/
theorem hoefsmit_seminormal_form [Nontrivial R] (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m)) :
    ((∀ (μ : YoungDiagram) (hN : μ.cells.card = n + 1) (T : StandardYoungTableau μ),
        IsUnit (rescale q T) ∧ ∀ i : Fin n,
          seminormalRepEndOf q qi hqi hq2 n hN (Hecke.σ R q qi n i) (hoefsmitVec q T)
            = seminormalParam q (axialDist T (i + 1)) • hoefsmitVec q T
              + if h : SwapAdmissible T (i + 1) then
                  (qi + seminormalParam q (axialDist T (i + 1))) •
                    hoefsmitVec q (swapTableau T (i + 1) (by omega) (by have := i.isLt; omega) h)
                else 0)
      ∧ (∀ lam : Nat.Partition (n + 1),
          Function.Surjective (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam)))
      ∧ (∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
          ¬ EndRepEquiv (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam))
              (seminormalRepEndOf q qi hqi hq2 n (partitionShape_card_succ lam')))
      ∧ Function.Bijective (heckeProductEndOf q qi hqi hq2 n))
    ∧ (∀ d : ℤ, d ≠ 0 →
        (qi + seminormalParam q d) * (qi + seminormalParam q (-d))
            = seminormalParam q d * seminormalParam q (-d) + 1
          ∧ ∀ b : R, b ^ 2 = seminormalParam q d * seminormalParam q (-d) + 1 →
            symBlock (seminormalParam q d) b (seminormalParam q (-d))
                * symBlock (seminormalParam q d) b (seminormalParam q (-d))
              = (q - qi) • symBlock (seminormalParam q d) b (seminormalParam q (-d)) + 1)
    ∧ (symBlock q 0 (-qi) * symBlock q 0 (-qi) = (q - qi) • symBlock q 0 (-qi) + 1
      ∧ (∀ b : R, b ^ 2 = seminormalParam q (-2) * seminormalParam q 2 + 1 →
          symBlock q 0 (-qi) * symBlock (seminormalParam q (-2)) b (seminormalParam q 2)
              * symBlock q 0 (-qi)
            = symBlock (seminormalParam q (-2)) b (seminormalParam q 2) * symBlock q 0 (-qi)
                * symBlock (seminormalParam q (-2)) b (seminormalParam q 2))
      ∧ q ^ 2 = (q - qi) * q + 1 ∧ (-qi) ^ 2 = (q - qi) * (-qi) + 1) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  refine ⟨⟨fun μ hN T => ⟨isUnit_rescale hq hq2 T,
      fun i => seminormalRepEndOf_hoefsmitVec q qi hqi hq2 n hN i T⟩,
    seminormal_irreducibles q qi hqi hq2 n hsep⟩,
    fun d hd => ⟨?_, fun b => symBlock_hecke (param_add_neg hqi hq2 hd)⟩,
    symBlock_hecke (by ring) (by linear_combination hqi),
    symBlock_braid hqi hq2, by linear_combination hqi, by linear_combination hqi⟩
  have h := coeff_mul_neg hq hq2 hd
  rw [coeff, coeff, inverse_eq_of_mul_eq_one hqi] at h
  rw [h]; ring

end QOU.SchurWeyl.HoefsmitForm
