/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.LinkCarrierConway
import QOU.StandardModel.MFWOcneanuInstance

/-!
# The genus bound for closed braids: the degree of the Conway polynomial

A braid word with `k` letters on `m + 1` strands has a Seifert surface made of `m + 1` discs, one
for each strand, joined by `k` half-twisted bands, one for each letter. Its Euler characteristic is
`χ = m + 1 − k`. This file proves the bound that such a surface puts on the Conway polynomial of
the closure:

  `∇` has `z`-degree at most `k − m = 1 − χ`,

for every braid word. When the closure is a knot, `1 − χ` is twice the genus of the surface.

* `conwayBraid`: the Conway polynomial of a braid, as the top coefficient, in the Markov
  parameter, of the Ocneanu trace. It needs `q · qi = 1` and no inverse of `z = q − qi`.
* `conwayBraid_step`: it does not change under the Markov moves, so it lives on closed braids
  (`conwayClosure`). When `z` is invertible it is the Conway polynomial `conway` of
  `QOU.BraidsAndKnots.LinkCarrierConway` (`conway_eq_conwayClosure`).
* `conwayTrace`: the family of top coefficients is a Markov trace in the sense of
  `MFWBraidedTraceDegree`, with loop value `δ = 0` and twist `a = 1`.
* `conway_word_mem`: for every filtration of the ring by `z`-degree, `∇` of the closure of a word
  with `k` letters on `m + 1` strands has degree at most `k − m`.
* `conway_window`: over `S[T, T⁻¹]` with `q = T`, every exponent of `∇` lies in
  `[−(k − m), k − m]`. In the variable `t = q²` of the Alexander polynomial the width is at most
  `k − m`.
* `conway_window_of_closure`: the same bound holds with the word of **any** closed braid
  presentation of the same link.
* `conway_eq_zero_of_short`: a word with fewer letters than `m` has `∇ = 0`; its closure is split.

The degree count is the general one of `MFWBraidedTraceDegree.trace_word_mem` (Morton 1986,
Franks and Williams 1987). The bound over surfaces that do not come from a braid word is the matrix
statement `Surface.span_le_of_sEquiv`.

Any commutative ring; no field, no division.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeColimit
open QOU.SchurWeyl.OcneanuTraceAnyRing QOU.SchurWeyl.HomflyMFW LaurentPolynomial
open QOU.StandardModel.MFWBraidedTraceDegree

variable {K : Type*} [CommRing K] (q qi : K)

/-! ## The Conway polynomial without inverting `z` -/

/-- The top coefficient of the Ocneanu trace on `m + 1` strands, in its Markov parameter. -/
noncomputable def topCoeff (m : ℕ) : Hecke K q qi m →ₗ[K] K :=
  Polynomial.lcoeff K m ∘ₗ ptr q qi m

theorem topCoeff_apply (m : ℕ) (x : Hecke K q qi m) :
    topCoeff q qi m x = (ptr q qi m x).coeff m := rfl

/-- A strand without a crossing closes to `0`. -/
theorem topCoeff_incl (m : ℕ) (x : Hecke K q qi m) :
    topCoeff q qi (m + 1) (heckeIncl K q qi m x) = 0 := by
  rw [topCoeff_apply, ptr_incl]
  exact Polynomial.coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_of_le (natDegree_ptr_le q qi m x))

theorem topCoeff_cyclic (m : ℕ) (x y : Hecke K q qi m) :
    topCoeff q qi m (x * y) = topCoeff q qi m (y * x) := by
  rw [topCoeff_apply, topCoeff_apply, ptr_cyclic]

/-- A strand with one crossing closes to `1`. -/
theorem topCoeff_top (m : ℕ) (x : Hecke K q qi m) :
    topCoeff q qi (m + 1) (heckeIncl K q qi m x * top q qi m) = topCoeff q qi m x := by
  rw [topCoeff_apply, ptr_incl_mul_top, Polynomial.coeff_X_mul, topCoeff_apply]

variable (hqi : q * qi = 1)

/-- **The Conway polynomial of a braid.** -/
noncomputable def conwayBraid (b : AnyBraid) : K :=
  topCoeff q qi b.1 (heckeRep q qi hqi b.1 b.2)

theorem conwayBraid_step {a b : AnyBraid} (h : MarkovStep a b) :
    conwayBraid q qi hqi a = conwayBraid q qi hqi b := by
  cases h with
  | conj m g b =>
      simp only [conwayBraid]
      rw [_root_.map_mul, _root_.map_mul, _root_.map_inv, Units.val_mul, Units.val_mul,
        topCoeff_cyclic q qi, ← mul_assoc, Units.inv_mul, one_mul]
  | stabPos m b =>
      have hw : (heckeRep q qi hqi (m + 1) (stab m b * σlast m) : Hecke K q qi (m + 1))
          = heckeIncl K q qi m (heckeRep q qi hqi m b) * top q qi m := by
        rw [_root_.map_mul, Units.val_mul, heckeRep_stab, σlast, heckeRep_σ]
      simp only [conwayBraid]
      rw [hw, topCoeff_top]
  | stabNeg m b =>
      have hw : (heckeRep q qi hqi (m + 1) (stab m b * (σlast m)⁻¹) : Hecke K q qi (m + 1))
          = heckeIncl K q qi m (heckeRep q qi hqi m b) * top q qi m
            - (q - qi) • heckeIncl K q qi m (heckeRep q qi hqi m b) := by
        rw [_root_.map_mul, _root_.map_inv, Units.val_mul, heckeRep_stab, σlast]
        simp [heckeRep, σUnit, σInv, top, mul_sub]
      simp only [conwayBraid]
      rw [hw, map_sub, map_smul, topCoeff_top, topCoeff_incl, smul_zero, sub_zero]

/-- **The Conway polynomial of a closed braid**, over any ring with `q · qi = 1`. -/
noncomputable def conwayClosure : BraidClosure → K :=
  Quot.lift (conwayBraid q qi hqi) fun _ _ h => conwayBraid_step q qi hqi h

@[simp] theorem conwayClosure_close (b : AnyBraid) :
    conwayClosure q qi hqi (close b) = conwayBraid q qi hqi b := rfl

@[simp] theorem conwayClosure_unknot : conwayClosure q qi hqi unknot = 1 := by
  rw [unknot, conwayClosure_close, conwayBraid]
  simp [topCoeff_apply, ptr, HeckeCoset.symTrace_one]

/-- The Conway skein relation `∇(L₊) − ∇(L₋) = z ∇(L₀)`. -/
theorem conwayClosure_skein (m : ℕ) (β γ : Braid m) (i : Fin m) :
    conwayClosure q qi hqi (close ⟨m, β * σ i * γ⟩)
        - conwayClosure q qi hqi (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = (q - qi) * conwayClosure q qi hqi (close ⟨m, β * γ⟩) := by
  simp only [conwayClosure_close, conwayBraid]
  have h : (heckeRep q qi hqi m (β * (σ i)⁻¹ * γ) : Hecke K q qi m)
      = heckeRep q qi hqi m (β * σ i * γ)
        - (q - qi) • (heckeRep q qi hqi m (β * γ) : Hecke K q qi m) := by
    rw [_root_.map_mul, _root_.map_mul, _root_.map_mul, _root_.map_mul, _root_.map_mul,
      _root_.map_inv]
    simp [heckeRep, σUnit, σInv, mul_sub, sub_mul]
  rw [h, map_sub, map_smul, smul_eq_mul]
  ring

/-- Where `z` is invertible this is the Conway polynomial `conway`. -/
theorem conway_eq_conwayClosure (zinv : K) (hz : (q - qi) * zinv = 1) :
    conwayClosure q qi hqi = conway q qi zinv hqi hz :=
  conway_unique q qi zinv hqi hz (fun m β γ i => conwayClosure_skein q qi hqi m β γ i)
    (conwayClosure_unknot q qi hqi)

/-! ## The top coefficients are a Markov trace -/

/-- The Ocneanu trace as a polynomial in its parameter, on the union of all levels. -/
noncomputable def ptrLim : HeckeLim K q qi →ₗ[K] Polynomial K :=
  DirectLimit.Module.lift K ℕ (Hecke K q qi) (heckeF K q qi) (ptr q qi) fun i j hij x => by
    show ptr q qi j (heckeInclLE K q qi i j hij x) = ptr q qi i x
    induction j, hij using Nat.le_induction with
    | base => rw [heckeInclLE_self]; rfl
    | succ n hn ih => rw [heckeInclLE_succ K q qi i n hn, AlgHom.comp_apply, ptr_incl, ih]

@[simp] theorem ptrLim_ofLim (n : ℕ) (x : Hecke K q qi n) :
    ptrLim q qi (ofLimₐ K q qi n x) = ptr q qi n x :=
  DirectLimit.Module.lift_of (f := heckeF K q qi) _ _ x

/-- The union of the Hecke algebras as a `HeckeTower` with parameter `z = q − qi`. -/
noncomputable def limTower : HeckeTower K (HeckeLim K q qi) where
  z := q - qi
  σ := gLim K q qi
  quad i := by rw [gLim_quadratic, hqi, one_smul]
  far i j hij := (gLim_far K q qi j i (by omega)).symm
  braid i := (gLim_braid K q qi i).symm

theorem limTower_lvl {m : ℕ} {x : HeckeLim K q qi} (hx : Lvl (limTower q qi hqi) m x) :
    ∃ y : Hecke K q qi m, ofLimₐ K q qi m y = x := by
  suffices h : x ∈ H K q qi m from h
  induction hx with
  | one => exact Subalgebra.one_mem _
  | sig i hi => exact H_mono K q qi (Nat.succ_le_of_lt hi) (gLim_mem K q qi i)
  | mul _ _ a b => exact Subalgebra.mul_mem _ a b
  | add _ _ a b => exact Subalgebra.add_mem _ a b
  | smul r _ a => exact Subalgebra.smul_mem _ a r

theorem ofLim_step (m : ℕ) (y : Hecke K q qi m) :
    ofLimₐ K q qi (m + 1) (heckeIncl K q qi m y) = ofLimₐ K q qi m y := by
  have := ofLimₐ_comp K q qi (Nat.le_succ m) y
  rw [← this, heckeInclLE_succ K q qi m m le_rfl, AlgHom.comp_apply, heckeInclLE_self]
  rfl

/-- **The Conway polynomial is a Markov trace** with loop value `0` and twist `1`. -/
noncomputable def conwayTrace :
    QOU.StandardModel.MFWBraidedTraceDegree.MarkovTrace (limTower q qi hqi) where
  G m x := (ptrLim q qi x).coeff m
  a := 1
  δ := 0
  map_add m x y := by rw [map_add, Polynomial.coeff_add]
  map_smul m r x := by rw [map_smul, Polynomial.coeff_smul, smul_eq_mul]
  map_one := by
    rw [← map_one (ofLimₐ K q qi 0), ptrLim_ofLim]
    simp [ptr, HeckeCoset.symTrace_one]
  close_id m x hx := by
    obtain ⟨y, rfl⟩ := limTower_lvl q qi hqi hx
    rw [zero_mul, ptrLim_ofLim]
    exact Polynomial.coeff_eq_zero_of_natDegree_lt
      (Nat.lt_succ_of_le (natDegree_ptr_le q qi m y))
  close_sigma m x y hx hy := by
    obtain ⟨x, rfl⟩ := limTower_lvl q qi hqi hx
    obtain ⟨y, rfl⟩ := limTower_lvl q qi hqi hy
    have hσ : (limTower q qi hqi).σ m = ofLimₐ K q qi (m + 1) (top q qi m) := rfl
    rw [hσ, ← ofLim_step q qi m x, ← ofLim_step q qi m y, ← map_mul, ← map_mul, ← map_mul,
      ← map_mul, ofLim_step, ptrLim_ofLim, ptrLim_ofLim, ptr_cyclic, ← mul_assoc, ← map_mul,
      ptr_incl_mul_top, Polynomial.coeff_X_mul, ptr_cyclic, one_mul]

/-! ## The degree bound -/

/-- A signed braid word on `m + 1` strands, as a braid. -/
def signedWordBraid {m : ℕ} (ω : List (Fin m × Bool)) : Braid m :=
  (ω.map fun l => if l.2 then σ l.1 else (σ l.1)⁻¹).prod

theorem ofLim_heckeRep_word {m : ℕ} (ω : List (Fin m × Bool)) :
    ofLimₐ K q qi m (heckeRep q qi hqi m (signedWordBraid ω))
      = wordElem (limTower q qi hqi) (ω.map fun l => ((l.1 : ℕ), l.2)) := by
  have hl : ∀ l : Fin m × Bool,
      ofLimₐ K q qi m (heckeRep q qi hqi m (if l.2 then σ l.1 else (σ l.1)⁻¹))
        = letter (limTower q qi hqi) ((l.1 : ℕ), l.2) := by
    rintro ⟨i, s⟩
    have hg : ofLimₐ K q qi m (Hecke.σ K q qi m i) = gLim K q qi i :=
      (gLim_eq K q qi i m i.2).symm
    cases s
    · have hi : ((heckeRep q qi hqi m (σ i)⁻¹ : (Hecke K q qi m)ˣ) : Hecke K q qi m)
          = Hecke.σ K q qi m i - (q - qi) • (1 : Hecke K q qi m) := by
        rw [_root_.map_inv]; simp [heckeRep, σUnit, σInv]
      simp only [letter, Bool.false_eq_true, if_false]
      rw [hi, map_sub, map_smul, map_one, hg]
      rfl
    · simp only [letter, if_true]
      rw [heckeRep_σ, hg]
      rfl
  have hfold : ∀ (ω : List (Fin m × Bool)) (x : HeckeLim K q qi),
      (ω.map fun l => ((l.1 : ℕ), l.2)).foldl (fun x l => x * letter (limTower q qi hqi) l) x
        = x * ofLimₐ K q qi m (heckeRep q qi hqi m (signedWordBraid ω)) := by
    intro ω
    induction ω with
    | nil =>
      intro x
      have h1 : signedWordBraid ([] : List (Fin m × Bool)) = 1 := by simp [signedWordBraid]
      rw [h1, map_one, Units.val_one, map_one, mul_one]; rfl
    | cons l ω ih =>
      intro x
      have hc : signedWordBraid (l :: ω) = (if l.2 then σ l.1 else (σ l.1)⁻¹) * signedWordBraid ω := by
        simp [signedWordBraid]
      rw [List.map_cons, List.foldl_cons, ih, hc, _root_.map_mul, Units.val_mul, map_mul, hl,
        mul_assoc]
  rw [wordElem, hfold, one_mul]

/-- **The genus bound for closed braids.** For a word with `k` letters on `m + 1` strands, the
Conway polynomial of the closure has `z`-degree at most `k − m`, that is `1 − χ` for the surface of
`m + 1` discs and `k` bands. `F` is any filtration of the ring by `z`-degree. -/
theorem conway_word_mem (F : ZFiltration K) (hz : q - qi ∈ F.D 1) {m : ℕ}
    (ω : List (Fin m × Bool)) :
    conwayClosure q qi hqi (close ⟨m, signedWordBraid ω⟩) ∈ F.D (ω.length - m) := by
  have h := trace_word_mem (F := F) (conwayTrace q qi hqi) hz F.one_mem (F.zero_mem _)
    (m := m) (ω.map fun l => ((l.1 : ℕ), l.2)) (by
      intro l hl
      obtain ⟨l', _, rfl⟩ := List.mem_map.1 hl
      exact l'.1.2)
  rw [← ofLim_heckeRep_word, List.length_map] at h
  have e : (conwayTrace q qi hqi).G m (ofLimₐ K q qi m (heckeRep q qi hqi m (signedWordBraid ω)))
      = conwayClosure q qi hqi (close ⟨m, signedWordBraid ω⟩) := by
    show (ptrLim q qi _).coeff m = _
    rw [ptrLim_ofLim]; rfl
  rwa [e] at h

/-! ## Laurent polynomials -/

section Laurent

variable (S : Type*) [CommRing S]

/-- The filtration of `S[T, T⁻¹]` by the symmetric windows `[−j, j]`. -/
def windowFiltration : ZFiltration S[T;T⁻¹] where
  D j := {p | ∀ i, p.coeff i ≠ 0 → -j ≤ i ∧ i ≤ j}
  zero_mem j i h := absurd rfl h
  one_mem i h := by
    rw [← T_zero, T_apply] at h
    have : (0 : ℤ) = i := by by_contra hn; exact h (if_neg hn)
    omega
  add_mem {j x y} hx hy i h := by
    by_cases hxi : x.coeff i = 0
    · refine hy i fun hyi => h ?_
      rw [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hxi, hyi, add_zero]
    · exact hx i hxi
  neg_mem {j x} hx i h := hx i fun hxi => h (by rw [AddMonoidAlgebra.coeff_neg, Finsupp.neg_apply, hxi, neg_zero])
  mono {j j'} hj x hx i h := by have := hx i h; omega
  mul_mem {j j' x y} hx hy i h := by
    classical
    have hs := AddMonoidAlgebra.support_coeff_mul_subset x y (Finsupp.mem_support_iff.2 h)
    obtain ⟨a, ha, b, hb, rfl⟩ := Finset.mem_add.1 hs
    have h1 := hx a (Finsupp.mem_support_iff.1 ha)
    have h2 := hy b (Finsupp.mem_support_iff.1 hb)
    omega

theorem T_mul_T_neg : (T 1 : S[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp

/-- The Conway polynomial of a closed braid as a Laurent polynomial in `q`, `z = q − q⁻¹`. -/
noncomputable def conwayLaurent : BraidClosure → S[T;T⁻¹] :=
  conwayClosure (T 1) (T (-1)) (T_mul_T_neg S)

/-- **The width of the Conway polynomial.** For a word with `k` letters on `m + 1` strands, every
exponent of `q` in the Conway polynomial of the closure lies in `[−(k − m), k − m]`. -/
theorem conway_window {m : ℕ} (ω : List (Fin m × Bool)) (i : ℤ)
    (h : (conwayLaurent S (close ⟨m, signedWordBraid ω⟩)).coeff i ≠ 0) :
    -((ω.length : ℤ) - m) ≤ i ∧ i ≤ (ω.length : ℤ) - m := by
  refine conway_word_mem (T 1 : S[T;T⁻¹]) (T (-1)) (T_mul_T_neg S) (windowFiltration S) ?_ ω i h
  intro i hi
  by_contra hn
  refine hi ?_
  rw [AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply, T_apply, T_apply, if_neg (by omega), if_neg (by omega),
    sub_zero]

/-- **The bound holds for every braid presentation of the link.** -/
theorem conway_window_of_closure (c : BraidClosure) {m : ℕ} (ω : List (Fin m × Bool))
    (hc : close ⟨m, signedWordBraid ω⟩ = c) (i : ℤ) (h : (conwayLaurent S c).coeff i ≠ 0) :
    -((ω.length : ℤ) - m) ≤ i ∧ i ≤ (ω.length : ℤ) - m := by
  subst hc; exact conway_window S ω i h

/-- A word with fewer than `m` letters on `m + 1` strands has zero Conway polynomial. -/
theorem conway_eq_zero_of_short {m : ℕ} (ω : List (Fin m × Bool)) (hω : ω.length < m) :
    conwayLaurent S (close ⟨m, signedWordBraid ω⟩) = 0 := by
  ext i
  by_contra h
  have := conway_window S ω i h
  omega

end Laurent

end QOU.LinkCarrier
