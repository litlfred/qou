import HeckeTemperleyLieb.SeminormalRep
import HeckeTemperleyLieb.SeminormalHeckeRep

/-!
# The two seminormal forms are one construction

The repository carries the seminormal representation of `H_{n+1}(q)` twice.

* `SeminormalRep.seminormalRepOf` (and its `Module.End` reading `seminormalRepEndOf`) indexes
  by `StandardYoungTableau μ`, an entry map on the cells, with the generator entries `genMat`:
  diagonal `seminormalParam q (axialDist T k)`, off-diagonal `offDiag q (axialDist T k)`.
* `SeminormalGeneral.seminormalRep D μ m` indexes by `SeminormalGeneral.SYT μ (m+1)`, a filling
  `Fin (m+1) → μ.cells`, and is built for any `SeminormalData D`.

This file ties them together.

1. **The tableau bijection** `sytEquivFilling`: a standard tableau, read as the filling that
   puts entry `i + 1` in the cell `cellOf T (i + 1)`, with inverse the entry map of a filling.
   Under it the axial distance `axialDist T k` is the filling's `rho` at `k - 1, k`.

Base ring: generic `[CommRing K]`. No `Matrix`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells
open QOU.BraidKnot

namespace SeminormalBridge

variable {μ : YoungDiagram} {N : ℕ}

/-! ## The tableau bijection -/

/-- Entries in a standard tableau grow in the componentwise order on cells. -/
theorem entry_le_of_le (T : StandardYoungTableau μ) {c d : ℕ × ℕ} (hd : d ∈ μ)
    (h1 : c.1 ≤ d.1) (h2 : c.2 ≤ d.2) : T.entry c.1 c.2 ≤ T.entry d.1 d.2 := by
  have hcd : (c.1, d.2) ∈ μ := μ.up_left_mem h1 le_rfl hd
  exact le_trans (T.toSsyt.row_weak_of_le h2 hcd) (T.toSsyt.col_weak h1 hd)

theorem mem_Icc_of_lt (hN : μ.cells.card = N) (i : Fin N) :
    (i : ℕ) + 1 ∈ Set.Icc 1 μ.cells.card := by
  have := i.isLt; constructor <;> omega

/-- A standard tableau as a filling: entry `i + 1` sits in `cellOf T (i + 1)`. -/
noncomputable def toFilling (hN : μ.cells.card = N) (T : StandardYoungTableau μ) :
    SeminormalGeneral.Filling μ N :=
  fun i => ⟨cellOf T ((i : ℕ) + 1), by simpa using cellOf_mem T (mem_Icc_of_lt hN i)⟩

@[simp] theorem toFilling_coe (hN : μ.cells.card = N) (T : StandardYoungTableau μ) (i : Fin N) :
    ((toFilling hN T i : μ.cells) : ℕ × ℕ) = cellOf T ((i : ℕ) + 1) := rfl

theorem entry_toFilling (hN : μ.cells.card = N) (T : StandardYoungTableau μ) (i : Fin N) :
    T.entry (toFilling hN T i).1.1 (toFilling hN T i).1.2 = (i : ℕ) + 1 :=
  entry_cellOf T (mem_Icc_of_lt hN i)

theorem isStd_toFilling (hN : μ.cells.card = N) (T : StandardYoungTableau μ) :
    SeminormalGeneral.IsStd μ N (toFilling hN T) := by
  refine ⟨fun c => ?_, fun k l h1 h2 => ?_⟩
  · have hc : (c : ℕ × ℕ) ∈ (μ.cells : Set (ℕ × ℕ)) := by simp
    have hm := T.mapsTo_cells hc
    simp only [Set.mem_Icc] at hm
    refine ⟨⟨T.entry c.1.1 c.1.2 - 1, by omega⟩, Subtype.ext ?_⟩
    simp only [toFilling_coe]
    refine cellOf_unique T (by simp) ?_
    omega
  · have hl := entry_le_of_le T (by simpa using (toFilling hN T l).2) h1 h2
    rw [entry_toFilling, entry_toFilling] at hl
    exact Fin.le_iff_val_le_val.2 (by omega)

/-- The entry map of a standard filling: the cell `p k` carries `k + 1`, a non-cell `0`. -/
noncomputable def fillingEntry (p : SeminormalGeneral.SYT μ N) (i j : ℕ) : ℕ :=
  if h : (i, j) ∈ μ then
    ((Equiv.ofBijective p.1 (SeminormalGeneral.IsStd.bijective p.2)).symm
      ⟨(i, j), by simpa using h⟩ : ℕ) + 1
  else 0

theorem fillingEntry_apply (p : SeminormalGeneral.SYT μ N) (k : Fin N) :
    fillingEntry p (p.1 k).1.1 (p.1 k).1.2 = (k : ℕ) + 1 := by
  have hm : ((p.1 k).1.1, (p.1 k).1.2) ∈ μ := by simpa using (p.1 k).2
  rw [fillingEntry, dif_pos hm]
  congr 2
  apply (Equiv.ofBijective p.1 (SeminormalGeneral.IsStd.bijective p.2)).symm_apply_eq.2
  exact Subtype.ext rfl

/-- `fillingEntry` at a cell: the index of the entry that the filling puts there. -/
theorem fillingEntry_of_mem (p : SeminormalGeneral.SYT μ N) {c : ℕ × ℕ} (hc : c ∈ μ) :
    ∃ k : Fin N, (p.1 k : ℕ × ℕ) = c ∧ fillingEntry p c.1 c.2 = (k : ℕ) + 1 := by
  obtain ⟨k, hk⟩ := p.2.1 ⟨c, by simpa using hc⟩
  refine ⟨k, by rw [hk], ?_⟩
  have := fillingEntry_apply p k
  rw [hk] at this
  exact this

/-- A standard filling as a semistandard tableau. -/
noncomputable def fillingSsyt (p : SeminormalGeneral.SYT μ N) :
    _root_.SemistandardYoungTableau μ where
  entry := fillingEntry p
  row_weak' := by
    intro i j1 j2 hj h2
    have h1 : (i, j1) ∈ μ := μ.up_left_mem le_rfl hj.le h2
    obtain ⟨k1, hk1, e1⟩ := fillingEntry_of_mem p h1
    obtain ⟨k2, hk2, e2⟩ := fillingEntry_of_mem p h2
    simp only at e1 e2
    rw [e1, e2]
    have := p.2.2 k1 k2 (by rw [hk1, hk2]) (by rw [hk1, hk2]; exact hj.le)
    exact Nat.succ_le_succ (Fin.le_iff_val_le_val.1 this)
  col_strict' := by
    intro i1 i2 j hi h2
    have h1 : (i1, j) ∈ μ := μ.up_left_mem hi.le le_rfl h2
    obtain ⟨k1, hk1, e1⟩ := fillingEntry_of_mem p h1
    obtain ⟨k2, hk2, e2⟩ := fillingEntry_of_mem p h2
    simp only at e1 e2
    rw [e1, e2]
    have hle := p.2.2 k1 k2 (by rw [hk1, hk2]; exact hi.le) (by rw [hk1, hk2])
    have hne : k1 ≠ k2 := by
      rintro rfl
      rw [hk1] at hk2
      exact absurd (congrArg Prod.fst hk2) hi.ne
    have := lt_of_le_of_ne hle hne
    exact Nat.succ_lt_succ (Fin.lt_iff_val_lt_val.1 this)
  zeros' := by
    intro i j h
    simp [fillingEntry, h]

/-- A standard filling as a standard tableau. -/
noncomputable def ofFilling (hN : μ.cells.card = N) (p : SeminormalGeneral.SYT μ N) :
    StandardYoungTableau μ where
  toSsyt := fillingSsyt p
  bijOn := by
    refine ⟨fun c hc => ?_, fun c hc d hd h => ?_, fun m hm => ?_⟩
    · obtain ⟨k, -, e⟩ := fillingEntry_of_mem p (by simpa using hc)
      show fillingEntry p c.1 c.2 ∈ _
      rw [e]; have := k.isLt; constructor <;> omega
    · obtain ⟨k, hk, e⟩ := fillingEntry_of_mem p (by simpa using hc)
      obtain ⟨l, hl, f⟩ := fillingEntry_of_mem p (by simpa using hd)
      have h' : fillingEntry p c.1 c.2 = fillingEntry p d.1 d.2 := h
      rw [e, f] at h'
      have : k = l := Fin.ext (by omega)
      rw [← hk, ← hl, this]
    · simp only [Set.mem_Icc] at hm
      refine ⟨(p.1 ⟨m - 1, by omega⟩ : ℕ × ℕ), by simp, ?_⟩
      show fillingEntry p _ _ = m
      rw [fillingEntry_apply]
      simp only
      omega

@[simp] theorem ofFilling_entry (hN : μ.cells.card = N) (p : SeminormalGeneral.SYT μ N)
    (i j : ℕ) : (ofFilling hN p).entry i j = fillingEntry p i j := rfl

theorem toFilling_ofFilling (hN : μ.cells.card = N) (p : SeminormalGeneral.SYT μ N) :
    toFilling hN (ofFilling hN p) = p.1 := by
  funext i
  apply Subtype.ext
  simp only [toFilling_coe]
  refine cellOf_unique _ (by simpa using (p.1 i).2) ?_
  rw [ofFilling_entry, fillingEntry_apply]

theorem StandardYoungTableau.ext' {T T' : StandardYoungTableau μ}
    (h : ∀ i j, T.entry i j = T'.entry i j) : T = T' := by
  obtain ⟨S, hS⟩ := T
  obtain ⟨S', hS'⟩ := T'
  have : S = S' := SemistandardYoungTableau.ext h
  subst this
  rfl

theorem ofFilling_toFilling (hN : μ.cells.card = N) (T : StandardYoungTableau μ) :
    ofFilling hN ⟨toFilling hN T, isStd_toFilling hN T⟩ = T := by
  refine StandardYoungTableau.ext' fun i j => ?_
  rw [ofFilling_entry]
  by_cases h : (i, j) ∈ μ
  · obtain ⟨k, hk, e⟩ := fillingEntry_of_mem (μ := μ) ⟨toFilling hN T, isStd_toFilling hN T⟩ h
    simp only at e
    rw [e]
    have := entry_toFilling hN T k
    have hk' : ((toFilling hN T k : μ.cells) : ℕ × ℕ) = (i, j) := hk
    rw [hk'] at this
    exact this.symm
  · rw [fillingEntry, dif_neg h]
    exact (T.toSsyt.zeros h).symm

/-- **The tableau bijection**: standard tableaux as entry maps and as standard fillings. -/
noncomputable def sytEquivFilling (hN : μ.cells.card = N) :
    StandardYoungTableau μ ≃ SeminormalGeneral.SYT μ N where
  toFun T := ⟨toFilling hN T, isStd_toFilling hN T⟩
  invFun := ofFilling hN
  left_inv := ofFilling_toFilling hN
  right_inv p := Subtype.ext (toFilling_ofFilling hN p)

/-- Under the bijection, entry `i + 1` of `T` sits in the cell the filling assigns to `i`. -/
@[simp] theorem sytEquivFilling_apply (hN : μ.cells.card = N) (T : StandardYoungTableau μ)
    (i : Fin N) :
    (((sytEquivFilling hN T).1 i : μ.cells) : ℕ × ℕ) = cellOf T ((i : ℕ) + 1) := rfl

/-- **The axial distance is the filling's `rho`**: for `σ_k` (`1 ≤ k`, `k + 1 ≤ N`),
`axialDist T k` is `rho` at the positions `k - 1, k` of the filling. -/
theorem rho_sytEquivFilling (hN : μ.cells.card = N) (T : StandardYoungTableau μ)
    (i j : Fin N) (hij : (j : ℕ) = i + 1) :
    SeminormalGeneral.rho (sytEquivFilling hN T).1 i j = axialDist T ((i : ℕ) + 1) := by
  simp only [SeminormalGeneral.rho, sytEquivFilling_apply, axialDist, hij,
    SeminormalGeneral.cont, axialDistance, cellContent]

/-! ## The matrix form's scalars as seminormal data -/

section Data

open Seminormal SeminormalRep GenericParameter

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)

/-- `q` as a unit, with inverse `qi`. -/
def qUnit : Kˣ := ⟨q, qi, hqi, by rw [mul_comm]; exact hqi⟩

/-- `qpow2` of the unit is `rzpow q (2x)`. -/
theorem qpow2_qUnit (x : ℤ) :
    SeminormalGeneral.qpow2 (qUnit q qi hqi) x = rzpow q (2 * x) := by
  have hq0 : IsUnit q := (qUnit q qi hqi).isUnit
  have hu : hq0.unit = qUnit q qi hqi := Units.ext rfl
  rw [rzpow_eq_units hq0, hu]
  rfl

/-- The inverses `d x = (q^{2x} − 1)⁻¹` that Hoefsmit's scalars are built from. -/
noncomputable def dInv (x : ℤ) : K :=
  Ring.inverse (SeminormalGeneral.qpow2 (qUnit q qi hqi) x - 1)

variable (hq2 : GenericUnits q)

include hq2 in
theorem qpow2_sub_one_mul_dInv {x : ℤ} (hx : x ≠ 0) :
    (SeminormalGeneral.qpow2 (qUnit q qi hqi) x - 1) * dInv q qi hqi x = 1 := by
  have hu : IsUnit (SeminormalGeneral.qpow2 (qUnit q qi hqi) x - 1) := by
    have h := (hq2.isUnit (by omega : (2 * x : ℤ) ≠ 0)).neg
    rwa [neg_sub, ← qpow2_qUnit] at h
  exact Ring.mul_inverse_cancel _ hu

include hq2 in
/-- **Hoefsmit's diagonal scalar is `seminormalParam`**: `h q^{2x}/(q^{2x} − 1)` and
`h/(1 − q^{−2x})` agree, also at `x = 0` where both are `0`. -/
theorem aR_eq_seminormalParam (x : ℤ) :
    SeminormalGeneral.aR (qUnit q qi hqi) (dInv q qi hqi) x = seminormalParam q x := by
  have hinv : Ring.inverse q = qi := inverse_eq_of_mul_eq_one hqi
  have hqi' : ((qUnit q qi hqi)⁻¹ : Kˣ) = qi := rfl
  simp only [SeminormalGeneral.aR, seminormalParam, hinv, hqi']
  rcases eq_or_ne x 0 with rfl | hx
  · simp [dInv, SeminormalGeneral.qpow2]
  have hq0 : IsUnit q := (qUnit q qi hqi).isUnit
  have hP : rzpow q (-2 * x) * rzpow q (2 * x) = 1 := by
    rw [mul_comm, show (-2 * x : ℤ) = -(2 * x) by ring]; exact rzpow_mul_neg hq0 _
  have key : Ring.inverse (1 - rzpow q (-2 * x))
      = SeminormalGeneral.qpow2 (qUnit q qi hqi) x * dInv q qi hqi x := by
    apply inverse_eq_of_mul_eq_one
    have hd := qpow2_sub_one_mul_dInv q qi hqi hq2 hx
    rw [qpow2_qUnit] at hd ⊢
    linear_combination hd - dInv q qi hqi x * hP
  have hqq : ((qUnit q qi hqi : Kˣ) : K) = q := rfl
  rw [key, hqq]; ring

/-- **The scalars of the matrix form as seminormal data**: Hoefsmit's `a` (which is
`seminormalParam`) and `e x = q^{2x}`, with the coupling `c = offDiag`, set to `0` at the
scalar distances `±1`, where no swap exists and the entry is never read. -/
noncomputable def seminormalRepData : SeminormalGeneral.SeminormalData K :=
  { SeminormalGeneral.hoefsmitData (qUnit q qi hqi)
      (fun _ hx => qpow2_sub_one_mul_dInv q qi hqi hq2 hx) with
    c := fun x => if x = 1 ∨ x = -1 then 0 else offDiag q x
    c_one := by simp
    c_neg_one := by simp
    c_mul := fun x hx => by
      show (if x = 1 ∨ x = -1 then 0 else offDiag q x)
          * (if -x = 1 ∨ -x = -1 then 0 else offDiag q (-x))
        = SeminormalGeneral.aR (qUnit q qi hqi) (dInv q qi hqi) x
          * SeminormalGeneral.aR (qUnit q qi hqi) (dInv q qi hqi) (-x) + 1
      rw [aR_eq_seminormalParam q qi hqi hq2, aR_eq_seminormalParam q qi hqi hq2]
      by_cases h : x = 1 ∨ x = -1
      · rw [if_pos h, zero_mul]
        have := one_add_seminormalParam_mul_neg_of_scalar_of_isUnit q
          (qUnit q qi hqi).isUnit hq2 h
        linear_combination -this
      · rw [if_neg h, if_neg (by omega), offDiag_mul_neg q hx]
        ring }

@[simp] theorem seminormalRepData_q : (seminormalRepData q qi hqi hq2).q = q := rfl
@[simp] theorem seminormalRepData_qi : (seminormalRepData q qi hqi hq2).qi = qi := rfl
@[simp] theorem seminormalRepData_a (x : ℤ) :
    (seminormalRepData q qi hqi hq2).a x = seminormalParam q x :=
  aR_eq_seminormalParam q qi hqi hq2 x
theorem seminormalRepData_c (x : ℤ) :
    (seminormalRepData q qi hqi hq2).c x = if x = 1 ∨ x = -1 then 0 else offDiag q x := rfl

end Data

end SeminormalBridge

end QOU.SchurWeyl
