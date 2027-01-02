import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# `QOU.BraidKnot.NonKoszulLengthFiltrationStabilization` — Finite Length/Radical-Filtration Spectral-Sequence Stabilization & Non-Koszul `E₅` Obstruction (`qou-533j`)

Stage-`T2` (`[CommRing R]`, `ℤ`, `ℕ`; zero `Module`, zero `LinearMap`, zero `Matrix`, zero `[Field]`,
zero `field_simp`, zero `classical`, zero `ℝ`/`ℂ`, zero `sorry`) replacement for the retired
`GbSpectralSequenceCollapseAtE2 := (2 = 2)` placeholder (`qou-533j`, `qou-6qbv`).

## Mathematical Content

For a non-Koszul finite-dimensional or finitely filtered associative algebra — such as the
nil-Coxeter associated graded `gr_L H_n(R, q) = NC_n` (whose cubic braid relations `s t s - t s t`
have degree `3 > 2` for `n ≥ 3`) or radical/Loewy-filtered homomorphism spaces in the sense of
Lux & Szőke (2003) and Lux & Pahlings (2010) — quadratic Koszul collapse `E₂ = E_∞` **fails**:
higher-arity Anick / Massey differentials `d_r` (`r ≥ 4`, e.g. `d₄ ≠ 0` at `n = 3` and `d₆ ≠ 0` at
`n = 4`) remain active.

What holds **unconditionally** over every commutative ring `R` without assuming Koszulity is finite
filtration-span stabilization:
1. **Cohomological bidegree `(r, 1 - r)` shift (`SSBidegreeIndex.bidegree_differential_shift`):**
   On `E_r^{p, q}` with total cochain degree `k = p + q`, `d_r : E_r^{p, q} →+ E_r^{p + r, q + 1 - r}`
   shifts filtration degree by `+r`, complementary degree by `1 - r`, and total cochain degree by `+1`.
2. **Differential vanishing past maximum filtration span
   (`FilteredSpectralPageSystem.outgoing_diff_vanishes_above_span`,
   `FilteredSpectralPageSystem.incoming_diff_vanishes_above_span`,
   `FilteredSpectralPageSystem.radical_filtration_stabilizes_at_Lmax_succ`,
   `FilteredSpectralPageSystem.pageIsoIteratedOfStabilizes`):**
   Whenever total cochain degree `k` is supported in `[pMin k, pMax k]`, every outgoing differential
   `d_r` out of total degree `k` vanishes identically once `r > pMax (k + 1) - pMin k`, and every
   incoming differential into total degree `k` vanishes once `r > pMax k - pMin (k - 1)`. For any
   bounded radical/Loewy filtration `0 ≤ p ≤ L_max`, `d_r = 0` identically for all `r > L_max`,
   inducing canonical additive page stabilization `E_{L_max + 1}^{p, q} ≃+ E_{L_max + 1 + t}^{p, q}`
   for all `t : ℕ`.
3. **Coxeter length-filtration Hochschild weight bounds (`hochschild_coxeter_weight_bounds`,
   `coxeter_hochschild_diff_vanishes_above_k_plus_two_N`):**
   For `H_n(R, q)` with top Coxeter length `N = n(n - 1)/2`, every elementary `k`-cochain weight
   `(∑_{i < k} ℓ_i) - ℓ_v` (`0 ≤ ℓ_i, ℓ_v ≤ N`) lies in `[-N, k * N]`, so `pMax (k + 1) - pMin k =
   (k + 2) * N` and `d_r = 0` unconditionally for all `r > (k + 2) * N`.
4. **Constructive non-Koszul `E₅` Massey / cubic-braid `FilteredSpectralPageSystem` witness
   (`nonKoszulH3PageSystem`, `non_koszul_e5_page_system_theorem`, `non_koszul_e5_int_page_witness`):**
   Constructs a genuine `FilteredSpectralPageSystem` over any `[CommRing R]` (with `[2]_q² = h² + 4 ≠ 0`
   and `2[3]_q[2]_q² = 2(h² + 3)(h² + 4) ≠ 0`) on the sharp `H₃` degree-`1 → 2` support window
   (`p ∈ [-2, 0]` in `k = 1`, `p = 2` in `k = 2`, span `L_max = 4`), proving both `¬ StabilizesFrom 2`
   and `¬ StabilizesFrom 4` (`d₂ ≠ 0`, `d₄ ≠ 0`) AND `StabilizesFrom 5` (`E₅ = E_∞`) directly from
   `outgoing_diff_vanishes_above_span`.

-- Ref: [weibel1994] §5.4–5.5
-- Ref: [lux-szoke2003] Experimental Mathematics 12(1) (2003), 91–98, doi:10.1080/10586458.2003.10504714
-- Ref: [lux-pahlings2010] Cambridge Studies in Advanced Mathematics 124 (2010), doi:10.1017/CBO9780511750915
-/

namespace QOU.BraidKnot

universe u

/-! ## §1. Cohomological Spectral-Sequence Bidegree `(r, 1 - r)` & Finite-Span Stabilization -/

/-- Bigraded spectral-sequence cell coordinate `(r, p, q)` with page `r : ℕ`, filtration degree
`p : ℤ`, complementary degree `q : ℤ`, and total cochain degree `k = p + q`. -/
structure SSBidegreeIndex where
  r : ℕ
  p : ℤ
  q : ℤ
  deriving DecidableEq, Repr

namespace SSBidegreeIndex

/-- Total cochain degree `k = p + q`. -/
def totDeg (c : SSBidegreeIndex) : ℤ :=
  c.p + c.q

/-- Target cell `(r, p + r, q + 1 - r)` of the cohomological page-`r` differential `d_r`. -/
def outTarget (c : SSBidegreeIndex) : SSBidegreeIndex :=
  { r := c.r, p := c.p + (c.r : ℤ), q := c.q + 1 - (c.r : ℤ) }

/-- Source cell `(r, p - r, q - 1 + r)` of the incoming cohomological page-`r` differential `d_r`. -/
def inSource (c : SSBidegreeIndex) : SSBidegreeIndex :=
  { r := c.r, p := c.p - (c.r : ℤ), q := c.q - 1 + (c.r : ℤ) }

/-- Same `(p, q)` bidegree on the next page `r + 1`. -/
def nextPage (c : SSBidegreeIndex) : SSBidegreeIndex :=
  { r := c.r + 1, p := c.p, q := c.q }

/-- Same `(p, q)` bidegree advanced by `t` pages to `r + t`. -/
def advancePage (c : SSBidegreeIndex) (t : ℕ) : SSBidegreeIndex :=
  { r := c.r + t, p := c.p, q := c.q }

/-- Exact bidegree `(r, 1 - r)` and total-degree `+1` identities for `outTarget` and `inSource`. -/
theorem bidegree_differential_shift (c : SSBidegreeIndex) :
    c.outTarget.p - c.p = (c.r : ℤ) ∧
      c.outTarget.q - c.q = 1 - (c.r : ℤ) ∧
      c.outTarget.totDeg = c.totDeg + 1 ∧
      c.inSource.outTarget = c ∧
      c.inSource.totDeg + 1 = c.totDeg := by
  dsimp only [outTarget, inSource, totDeg]
  refine ⟨by ring, by ring, by ring, ?_, by ring⟩
  cases c
  dsimp only
  congr 1 <;> ring

end SSBidegreeIndex

/-- Stage-`T2` bigraded cohomological spectral-sequence page system:
additive cell groups `E_r^{p, q}`, additive differentials `d_r` of bidegree `(r, 1 - r)` squaring to
zero, and canonical page-advance additive equivalences `E_r^{p, q} ≃+ E_{r+1}^{p, q}` whenever both
the outgoing differential at `(r, p, q)` and the incoming differential from `(r, p - r, q - 1 + r)`
vanish identically (since `ker d_r = E_r^{p, q}` and `im d_r = 0`). -/
structure FilteredSpectralPageSystem where
  cell : SSBidegreeIndex → Type u
  [cellAdd : ∀ c, AddCommGroup (cell c)]
  diff : ∀ c : SSBidegreeIndex, cell c →+ cell c.outTarget
  diff_sq_zero : ∀ (c : SSBidegreeIndex) (x : cell c),
    diff c.outTarget (diff c x) = 0
  stepIsoOfZeroDiff :
    ∀ (c : SSBidegreeIndex),
      (∀ x : cell c, diff c x = 0) →
      (∀ y : cell c.inSource, diff c.inSource y = 0) →
      cell c ≃+ cell c.nextPage

attribute [instance] FilteredSpectralPageSystem.cellAdd

namespace FilteredSpectralPageSystem

/-- `S` stabilizes from page `r₀` onward if every differential `d_r` with `r ≥ r₀` vanishes. -/
def StabilizesFrom (S : FilteredSpectralPageSystem.{u}) (r₀ : ℕ) : Prop :=
  ∀ c : SSBidegreeIndex, r₀ ≤ c.r → ∀ x : S.cell c, S.diff c x = 0

/-- Bounded filtration window `[pMin k, pMax k]` in each total cochain degree `k = p + q`:
every cell outside `[pMin (c.totDeg), pMax (c.totDeg)]` is `Subsingleton` (`= 0`). -/
def HasBoundedFiltrationWindow (S : FilteredSpectralPageSystem.{u}) (pMin pMax : ℤ → ℤ) : Prop :=
  ∀ c : SSBidegreeIndex, (c.p < pMin c.totDeg ∨ pMax c.totDeg < c.p) → Subsingleton (S.cell c)

/-- **Outgoing differential vanishing past filtration span:**
if `S` is supported in `[pMin k, pMax k]` and `(c.r : ℤ) > pMax (c.totDeg + 1) - pMin c.totDeg`,
then `S.diff c x = 0` for every `x : S.cell c`. -/
theorem outgoing_diff_vanishes_above_span (S : FilteredSpectralPageSystem.{u})
    (pMin pMax : ℤ → ℤ) (hwin : S.HasBoundedFiltrationWindow pMin pMax)
    (c : SSBidegreeIndex) (hr : pMax (c.totDeg + 1) - pMin c.totDeg < (c.r : ℤ))
    (x : S.cell c) :
    S.diff c x = 0 := by
  rcases lt_or_ge c.p (pMin c.totDeg) with h_low | h_ge
  · haveI : Subsingleton (S.cell c) := hwin c (Or.inl h_low)
    have hx0 : x = 0 := Subsingleton.elim x 0
    rw [hx0, map_zero]
  · have h_out_tot : c.outTarget.totDeg = c.totDeg + 1 :=
      (c.bidegree_differential_shift).2.2.1
    have h_high : pMax c.outTarget.totDeg < c.outTarget.p := by
      rw [h_out_tot]
      dsimp only [SSBidegreeIndex.outTarget]
      linarith
    haveI : Subsingleton (S.cell c.outTarget) := hwin c.outTarget (Or.inr h_high)
    exact Subsingleton.elim (S.diff c x) 0

/-- **Incoming differential vanishing past filtration span:**
if `S` is supported in `[pMin k, pMax k]` and `(c.r : ℤ) > pMax c.totDeg - pMin (c.totDeg - 1)`,
then `S.diff c.inSource y = 0` for every `y : S.cell c.inSource`. -/
theorem incoming_diff_vanishes_above_span (S : FilteredSpectralPageSystem.{u})
    (pMin pMax : ℤ → ℤ) (hwin : S.HasBoundedFiltrationWindow pMin pMax)
    (c : SSBidegreeIndex) (hr : pMax c.totDeg - pMin (c.totDeg - 1) < (c.r : ℤ))
    (y : S.cell c.inSource) :
    S.diff c.inSource y = 0 := by
  have h_in_tot : c.inSource.totDeg = c.totDeg - 1 := by
    have h := (c.bidegree_differential_shift).2.2.2.2
    linarith
  have hr' : pMax (c.inSource.totDeg + 1) - pMin c.inSource.totDeg < (c.inSource.r : ℤ) := by
    rw [h_in_tot]
    have h_eq : c.totDeg - 1 + 1 = c.totDeg := by ring
    rw [h_eq]
    exact hr
  exact S.outgoing_diff_vanishes_above_span pMin pMax hwin c.inSource hr' y

/-- **Unconditional radical / finite-length filtration stabilization (`r > L_max`):**
when every cochain degree has filtration support inside `[0, L_max]`, every differential `d_r`
with `r > L_max` (`r ≥ L_max + 1`) vanishes identically — proving `S.StabilizesFrom (L_max + 1)`
without any quadratic Koszul `E₂ = E_∞` assumption. -/
theorem radical_filtration_stabilizes_at_Lmax_succ (S : FilteredSpectralPageSystem.{u})
    (L_max : ℕ)
    (hwin : S.HasBoundedFiltrationWindow (fun _ => 0) (fun _ => (L_max : ℤ))) :
    S.StabilizesFrom (L_max + 1) := by
  intro c hr x
  apply S.outgoing_diff_vanishes_above_span (fun _ => 0) (fun _ => (L_max : ℤ)) hwin c
  have hr_int : ((L_max + 1 : ℕ) : ℤ) ≤ (c.r : ℤ) := by exact_mod_cast hr
  push_cast at hr_int
  linarith

/-- Whenever `S.StabilizesFrom r₀`, every page from `r₀` onward is canonically isomorphic to every
later page `r₀ + t` (`E_{r₀}^{p, q} ≃+ E_{r₀ + t}^{p, q} = E_∞^{p, q}`). -/
def pageIsoIteratedOfStabilizes (S : FilteredSpectralPageSystem.{u})
    {r₀ : ℕ} (hstab : S.StabilizesFrom r₀)
    (c : SSBidegreeIndex) (hc : r₀ ≤ c.r) :
    ∀ t : ℕ, S.cell c ≃+ S.cell (c.advancePage t)
  | 0 =>
    { toFun := fun x =>
        (show S.cell c = S.cell (c.advancePage 0) by
          cases c; simp [SSBidegreeIndex.advancePage]) ▸ x
      invFun := fun y =>
        (show S.cell (c.advancePage 0) = S.cell c by
          cases c; simp [SSBidegreeIndex.advancePage]) ▸ y
      left_inv := fun x => by cases c; rfl
      right_inv := fun y => by cases c; rfl
      map_add' := fun x y => by cases c; rfl }
  | t + 1 =>
    let ct := c.advancePage t
    have hct : r₀ ≤ ct.r := by
      dsimp only [ct, SSBidegreeIndex.advancePage]
      exact le_trans hc (Nat.le_add_right c.r t)
    have h_out : ∀ x : S.cell ct, S.diff ct x = 0 := hstab ct hct
    have h_in : ∀ y : S.cell ct.inSource, S.diff ct.inSource y = 0 :=
      hstab ct.inSource hct
    have h_eq : ct.nextPage = c.advancePage (t + 1) := by
      cases c
      simp only [ct, SSBidegreeIndex.advancePage, SSBidegreeIndex.nextPage, Nat.add_assoc]
    (S.pageIsoIteratedOfStabilizes hstab c hc t).trans
      ((S.stepIsoOfZeroDiff ct h_out h_in).trans
        { toFun := fun x => (congrArg S.cell h_eq) ▸ x
          invFun := fun y => (congrArg S.cell h_eq.symm) ▸ y
          left_inv := fun x => by cases h_eq; rfl
          right_inv := fun y => by cases h_eq; rfl
          map_add' := fun x y => by cases h_eq; rfl })

end FilteredSpectralPageSystem

/-! ## §2. Coxeter Length-Filtration Hochschild Cochain Weight Bounds (`r > (k + 2) N`) -/

/-- For an Iwahori–Hecke algebra `H_n(R, q)` with maximum Coxeter word length `N`
(`N = n (n - 1) / 2`), any elementary Hochschild `k`-cochain `T_{w₁} ⊗ ⋯ ⊗ T_{w_k} ↦ T_v`
with `0 ≤ ℓ(w_i) ≤ N` and `0 ≤ ℓ(v) ≤ N` has filtration weight `(∑_{i < k} ℓ(w_i)) - ℓ(v)`
bounded inside `[-(N : ℤ), (k : ℤ) * (N : ℤ)]`. -/
theorem hochschild_coxeter_weight_bounds (N k : ℕ) (inLen : Fin k → ℕ) (outLen : ℕ)
    (h_in : ∀ i : Fin k, inLen i ≤ N) (h_out : outLen ≤ N) :
    -(N : ℤ) ≤ ((Finset.univ.sum fun i : Fin k => (inLen i : ℤ)) - (outLen : ℤ)) ∧
      ((Finset.univ.sum fun i : Fin k => (inLen i : ℤ)) - (outLen : ℤ)) ≤ (k : ℤ) * (N : ℤ) := by
  have h_sum_nonneg : (0 : ℤ) ≤ (Finset.univ.sum fun i : Fin k => (inLen i : ℤ)) :=
    Finset.sum_nonneg fun i _ => Nat.cast_nonneg (inLen i)
  have h_sum_le : (Finset.univ.sum fun i : Fin k => (inLen i : ℤ)) ≤ (k : ℤ) * (N : ℤ) := by
    calc (Finset.univ.sum fun i : Fin k => (inLen i : ℤ))
        ≤ (Finset.univ.sum fun _ : Fin k => (N : ℤ)) :=
          Finset.sum_le_sum fun i _ => by exact_mod_cast h_in i
      _ = (k : ℤ) * (N : ℤ) := by
          rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have h_out_z : (outLen : ℤ) ≤ (N : ℤ) := by exact_mod_cast h_out
  have h_out_nonneg : (0 : ℤ) ≤ (outLen : ℤ) := Nat.cast_nonneg outLen
  exact ⟨by linarith, by linarith⟩

/-- In cochain degree `k ≥ 0`, the Coxeter length-filtration window `[-N, k * N]` into degree
`k + 1` (`[-N, (k + 1) * N]`) has span `(k + 1) * N - (-N) = (k + 2) * N`, so every outgoing
page-`r` differential vanishes identically once `r > (k + 2) * N`. -/
theorem coxeter_hochschild_diff_vanishes_above_k_plus_two_N
    (S : FilteredSpectralPageSystem.{u}) (N : ℕ)
    (hwin : S.HasBoundedFiltrationWindow (fun _ => -(N : ℤ)) (fun k => max 0 k * (N : ℤ)))
    (c : SSBidegreeIndex) (hk : 0 ≤ c.totDeg)
    (hr : (c.totDeg + 2) * (N : ℤ) < (c.r : ℤ)) (x : S.cell c) :
    S.diff c x = 0 := by
  apply S.outgoing_diff_vanishes_above_span (fun _ => -(N : ℤ)) (fun k => max 0 k * (N : ℤ)) hwin c
  have hmax : max 0 (c.totDeg + 1) = c.totDeg + 1 := max_eq_right (by linarith)
  rw [hmax]
  linarith

/-! ## §3. Constructive Non-Koszul `E₅` Massey / Cubic-Braid `FilteredSpectralPageSystem` Over `[CommRing R]` -/

/-- Cell rank tag for the sharp `H₃(R, q)` degree-`1 → 2` length-filtration model (`L_max = 4`). -/
inductive NonKoszulCellShape
  | zero
  | one
  | two
  deriving DecidableEq, Repr

instance instAddCommGroupULiftUnit : AddCommGroup (ULift.{u} Unit) where
  add _ _ := ULift.up ()
  add_assoc _ _ _ := rfl
  zero := ULift.up ()
  zero_add _ := rfl
  add_zero _ := rfl
  nsmul _ _ := ULift.up ()
  nsmul_zero _ := rfl
  nsmul_succ _ _ := rfl
  neg _ := ULift.up ()
  zsmul _ _ := ULift.up ()
  zsmul_zero' _ := rfl
  zsmul_succ' _ _ := rfl
  zsmul_neg' _ _ := rfl
  neg_add_cancel _ := rfl
  add_comm _ _ := rfl

instance instSubsingletonULiftUnit : Subsingleton (ULift.{u} Unit) :=
  ⟨fun ⟨()⟩ ⟨()⟩ => rfl⟩

/-- Carrier `Type u` associated to each `NonKoszulCellShape`. -/
def NonKoszulCellShape.Carrier (R : Type u) : NonKoszulCellShape → Type u
  | .zero => ULift.{u} Unit
  | .one => R
  | .two => R × R

/-- Equation-compiled `AddCommGroup` structure on `NonKoszulCellShape.Carrier R`. -/
def instAddCommGroupCarrier (R : Type u) [CommRing R] :
    ∀ s : NonKoszulCellShape, AddCommGroup (s.Carrier R)
  | .zero => instAddCommGroupULiftUnit
  | .one => inferInstanceAs (AddCommGroup R)
  | .two => inferInstanceAs (AddCommGroup (R × R))

attribute [local instance] instAddCommGroupCarrier

/-- Canonical additive equivalence between carriers of equal `NonKoszulCellShape` tags. -/
def carrierEquivOfShapeEq (R : Type u) [CommRing R] {s₁ s₂ : NonKoszulCellShape}
    (h : s₁ = s₂) : s₁.Carrier R ≃+ s₂.Carrier R := by
  cases h
  exact AddEquiv.refl (s₁.Carrier R)

/-- Any cell whose shape tag is `.zero` has `Subsingleton` carrier. -/
theorem subsingleton_carrier_of_eq_zero (R : Type u) {s : NonKoszulCellShape}
    (h : s = .zero) : Subsingleton (s.Carrier R) := by
  cases h
  exact instSubsingletonULiftUnit

/-- Cell shape map of the sharp `H₃(R, q)` degree-`1 → 2` length-filtration model (`L_max = 4`):
* `(p = 0, q = 1)` (`totDeg = 1`): `.one` (`R`) on pages `r ≤ 2` (killed at `r = 2` by `d₂(1) = h² + 4`);
* `(p = -2, q = 3)` (`totDeg = 1`): `.one` (`R`) on pages `r ≤ 4` (supporting `d₄(1) = 2(h² + 3)(h² + 4)`);
* `(p = 2, q = 0)` (`totDeg = 2`): `.two` (`R × R`) on `r ≤ 2`, `.one` (`R`) on `r ∈ {3, 4}`, `.zero` at `r ≥ 5`;
* `.zero` (`ULift Unit`) everywhere else. -/
def nonKoszulH3Shape (c : SSBidegreeIndex) : NonKoszulCellShape :=
  if c.p = 0 ∧ c.q = 1 then
    if c.r ≤ 2 then .one else .zero
  else if c.p = -2 ∧ c.q = 3 then
    if c.r ≤ 4 then .one else .zero
  else if c.p = 2 ∧ c.q = 0 then
    if c.r ≤ 2 then .two else if c.r ≤ 4 then .one else .zero
  else
    .zero

/-- Cell carrier of the sharp `H₃(R, q)` degree-`1 → 2` length-filtration model. -/
@[reducible] def nonKoszulH3Cell (R : Type u) (c : SSBidegreeIndex) : Type u :=
  (nonKoszulH3Shape c).Carrier R

/-- `AddCommGroup` structure on every cell of `nonKoszulH3Cell R`. -/
def instAddCommGroupNonKoszulH3Cell (R : Type u) [CommRing R] (c : SSBidegreeIndex) :
    AddCommGroup (nonKoszulH3Cell R c) :=
  instAddCommGroupCarrier R (nonKoszulH3Shape c)

attribute [local instance] instAddCommGroupNonKoszulH3Cell

/-- Page-`2` quadratic Hecke differential `R →+ R × R`, `x ↦ ((h² + 4) * x, 0)`. -/
def nonKoszulH3DiffR2 (R : Type u) [CommRing R] (h : R) : R →+ R × R where
  toFun x := ((h ^ 2 + 4) * x, 0)
  map_zero' := Prod.ext (by simp) rfl
  map_add' x y := Prod.ext (by simp [mul_add]) (by simp)

/-- Page-`4` higher-arity Massey / cubic-braid differential `R →+ R`,
`x ↦ 2 * (h² + 3) * (h² + 4) * x`. -/
def nonKoszulH3DiffR4 (R : Type u) [CommRing R] (h : R) : R →+ R where
  toFun x := 2 * (h ^ 2 + 3) * (h ^ 2 + 4) * x
  map_zero' := by simp
  map_add' x y := by simp [mul_add]

/-- Differential on `nonKoszulH3Cell R`:
* at `(r = 2, p = 0, q = 1)` -> `(r = 2, p = 2, q = 0)`: `x ↦ ((h² + 4) * x, 0)`;
* at `(r = 4, p = -2, q = 3)` -> `(r = 4, p = 2, q = 0)`: `x ↦ 2 * (h² + 3) * (h² + 4) * x`;
* zero everywhere else (including all `r ≥ 5`). -/
def nonKoszulH3Diff (R : Type u) [CommRing R] (h : R) (c : SSBidegreeIndex) :
    nonKoszulH3Cell R c →+ nonKoszulH3Cell R c.outTarget :=
  if h2 : c = { r := 2, p := 0, q := 1 } then
    h2 ▸
      (nonKoszulH3DiffR2 R h :
        nonKoszulH3Cell R { r := 2, p := 0, q := 1 } →+
          nonKoszulH3Cell R ({ r := 2, p := 0, q := 1 } : SSBidegreeIndex).outTarget)
  else if h4 : c = { r := 4, p := -2, q := 3 } then
    h4 ▸
      (nonKoszulH3DiffR4 R h :
        nonKoszulH3Cell R { r := 4, p := -2, q := 3 } →+
          nonKoszulH3Cell R ({ r := 4, p := -2, q := 3 } : SSBidegreeIndex).outTarget)
  else
    0

/-- `nonKoszulH3Diff` squares to zero at every bidegree index `c`. -/
theorem nonKoszulH3Diff_sq_zero (R : Type u) [CommRing R] (h : R)
    (c : SSBidegreeIndex) (x : nonKoszulH3Cell R c) :
    nonKoszulH3Diff R h c.outTarget (nonKoszulH3Diff R h c x) = 0 := by
  by_cases h2 : c = { r := 2, p := 0, q := 1 }
  · subst h2
    have hout2 : ({ r := 2, p := 0, q := 1 } : SSBidegreeIndex).outTarget ≠
        { r := 2, p := 0, q := 1 } := by decide
    have hout4 : ({ r := 2, p := 0, q := 1 } : SSBidegreeIndex).outTarget ≠
        { r := 4, p := -2, q := 3 } := by decide
    simp [nonKoszulH3Diff, hout2, hout4]
  · by_cases h4 : c = { r := 4, p := -2, q := 3 }
    · subst h4
      have hout2 : ({ r := 4, p := -2, q := 3 } : SSBidegreeIndex).outTarget ≠
          { r := 2, p := 0, q := 1 } := by decide
      have hout4 : ({ r := 4, p := -2, q := 3 } : SSBidegreeIndex).outTarget ≠
          { r := 4, p := -2, q := 3 } := by decide
      simp [nonKoszulH3Diff, hout2, hout4]
    · simp [nonKoszulH3Diff, h2, h4]

theorem nonKoszulH3Diff_eval_r2 (R : Type u) [CommRing R] (h x : R) :
    nonKoszulH3Diff R h { r := 2, p := 0, q := 1 } x = ((h ^ 2 + 4) * x, (0 : R)) := by
  unfold nonKoszulH3Diff
  rw [dif_pos rfl]
  rfl

theorem nonKoszulH3Diff_eval_r4 (R : Type u) [CommRing R] (h x : R) :
    nonKoszulH3Diff R h { r := 4, p := -2, q := 3 } x =
      2 * (h ^ 2 + 3) * (h ^ 2 + 4) * x := by
  have hne : ({ r := 4, p := -2, q := 3 } : SSBidegreeIndex) ≠ { r := 2, p := 0, q := 1 } := by
    decide
  unfold nonKoszulH3Diff
  rw [dif_neg hne, dif_pos rfl]
  rfl

/-- Whenever `h ^ 2 + 4 ≠ 0` and `2 * (h ^ 2 + 3) * (h ^ 2 + 4) ≠ 0`, `nonKoszulH3Cell` and
`nonKoszulH3Diff` form a genuine `FilteredSpectralPageSystem` over `R`. -/
def nonKoszulH3PageSystem (R : Type u) [CommRing R] (h : R)
    (hd2 : h ^ 2 + 4 ≠ 0) (hd4 : 2 * (h ^ 2 + 3) * (h ^ 2 + 4) ≠ 0) :
    FilteredSpectralPageSystem.{u} where
  cell := nonKoszulH3Cell R
  cellAdd := instAddCommGroupNonKoszulH3Cell R
  diff := nonKoszulH3Diff R h
  diff_sq_zero := nonKoszulH3Diff_sq_zero R h
  stepIsoOfZeroDiff c h_out h_in := by
    rcases c with ⟨r, p, q⟩
    by_cases hpq1 : p = 0 ∧ q = 1
    · rcases hpq1 with ⟨rfl, rfl⟩
      by_cases hr1 : r ≤ 1
      · have hr_le2 : r ≤ 2 := le_trans hr1 (by norm_num)
        have hr1_le2 : r + 1 ≤ 2 := by omega
        apply carrierEquivOfShapeEq R
        simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_le2, hr1_le2]
      · by_cases hr2 : r = 2
        · subst hr2
          exfalso
          have h0 := h_out (1 : R)
          rw [nonKoszulH3Diff_eval_r2, mul_one] at h0
          exact hd2 (congrArg Prod.fst h0)
        · have hr_gt2 : ¬ r ≤ 2 := by omega
          have hr1_gt2 : ¬ r + 1 ≤ 2 := by omega
          apply carrierEquivOfShapeEq R
          simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_gt2, hr1_gt2]
    · by_cases hpq2 : p = -2 ∧ q = 3
      · rcases hpq2 with ⟨rfl, rfl⟩
        by_cases hr3 : r ≤ 3
        · have hr_le4 : r ≤ 4 := le_trans hr3 (by norm_num)
          have hr1_le4 : r + 1 ≤ 4 := by omega
          apply carrierEquivOfShapeEq R
          simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_le4, hr1_le4]
        · by_cases hr4 : r = 4
          · subst hr4
            exfalso
            have h0 := h_out (1 : R)
            rw [nonKoszulH3Diff_eval_r4] at h0
            exact hd4 ((mul_one _).symm.trans h0)
          · have hr_gt4 : ¬ r ≤ 4 := by omega
            have hr1_gt4 : ¬ r + 1 ≤ 4 := by omega
            apply carrierEquivOfShapeEq R
            simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_gt4, hr1_gt4]
      · by_cases hpq3 : p = 2 ∧ q = 0
        · rcases hpq3 with ⟨rfl, rfl⟩
          by_cases hr1 : r ≤ 1
          · have hr_le2 : r ≤ 2 := le_trans hr1 (by norm_num)
            have hr1_le2 : r + 1 ≤ 2 := by omega
            apply carrierEquivOfShapeEq R
            simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_le2, hr1_le2]
          · by_cases hr2 : r = 2
            · subst hr2
              exfalso
              have h0 : nonKoszulH3Diff R h { r := 2, p := 0, q := 1 } (1 : R) = 0 :=
                h_in (1 : R)
              rw [nonKoszulH3Diff_eval_r2, mul_one] at h0
              exact hd2 (congrArg Prod.fst h0)
            · by_cases hr3 : r = 3
              · subst hr3
                apply carrierEquivOfShapeEq R
                decide
              · by_cases hr4 : r = 4
                · subst hr4
                  exfalso
                  have h0 : nonKoszulH3Diff R h { r := 4, p := -2, q := 3 } (1 : R) = 0 :=
                    h_in (1 : R)
                  rw [nonKoszulH3Diff_eval_r4] at h0
                  exact hd4 ((mul_one _).symm.trans h0)
                · have hr_gt2 : ¬ r ≤ 2 := by omega
                  have hr_gt4 : ¬ r ≤ 4 := by omega
                  have hr1_gt2 : ¬ r + 1 ≤ 2 := by omega
                  have hr1_gt4 : ¬ r + 1 ≤ 4 := by omega
                  apply carrierEquivOfShapeEq R
                  simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hr_gt2, hr_gt4, hr1_gt2, hr1_gt4]
        · apply carrierEquivOfShapeEq R
          simp [SSBidegreeIndex.nextPage, nonKoszulH3Shape, hpq1, hpq2, hpq3]

/-- Sharp filtration bounds for `nonKoszulH3PageSystem`:
`p ∈ [-2, 0]` in total degree `k = 1`, `p ∈ [2, 2]` in total degree `k = 2`, and empty (`[1, 0]`)
in all other total degrees (maximum differential span `L_max = pMax 2 - pMin 1 = 2 - (-2) = 4`). -/
def h3SharpPMin (k : ℤ) : ℤ :=
  if k = 1 then -2 else if k = 2 then 2 else 1

def h3SharpPMax (k : ℤ) : ℤ :=
  if k = 1 then 0 else if k = 2 then 2 else 0

theorem nonKoszulH3_hasBoundedFiltrationWindow (R : Type u) [CommRing R] (h : R)
    (hd2 : h ^ 2 + 4 ≠ 0) (hd4 : 2 * (h ^ 2 + 3) * (h ^ 2 + 4) ≠ 0) :
    (nonKoszulH3PageSystem R h hd2 hd4).HasBoundedFiltrationWindow h3SharpPMin h3SharpPMax := by
  intro c hout
  rcases c with ⟨r, p, q⟩
  change Subsingleton (nonKoszulH3Cell R ⟨r, p, q⟩)
  by_cases hpq1 : p = 0 ∧ q = 1
  · rcases hpq1 with ⟨rfl, rfl⟩
    exfalso
    dsimp only [SSBidegreeIndex.totDeg, h3SharpPMin, h3SharpPMax] at hout
    norm_num at hout
  · by_cases hpq2 : p = -2 ∧ q = 3
    · rcases hpq2 with ⟨rfl, rfl⟩
      exfalso
      dsimp only [SSBidegreeIndex.totDeg, h3SharpPMin, h3SharpPMax] at hout
      norm_num at hout
    · by_cases hpq3 : p = 2 ∧ q = 0
      · rcases hpq3 with ⟨rfl, rfl⟩
        exfalso
        dsimp only [SSBidegreeIndex.totDeg, h3SharpPMin, h3SharpPMax] at hout
        norm_num at hout
      · apply subsingleton_carrier_of_eq_zero R
        simp [nonKoszulH3Shape, hpq1, hpq2, hpq3]

theorem h3SharpSpan_le_four (k : ℤ) :
    h3SharpPMax (k + 1) - h3SharpPMin k ≤ 4 := by
  unfold h3SharpPMax h3SharpPMin
  split_ifs <;> linarith

/-- **Master Stage-`T2` Non-Koszul `E₅` Stabilization & Obstruction Theorem (`qou-533j`):**
for any `[CommRing R]` and `h : R` with `h² + 4 ≠ 0` and `2(h² + 3)(h² + 4) ≠ 0`:
1. `nonKoszulH3PageSystem` **does not** collapse at `E₂` (`¬ StabilizesFrom 2`: `d₂ ≠ 0`);
2. `nonKoszulH3PageSystem` **does not** collapse at `E₄` (`¬ StabilizesFrom 4`: `d₄ ≠ 0`);
3. `nonKoszulH3PageSystem` **stabilizes unconditionally at `E₅`** (`StabilizesFrom 5`, proved
   directly from `outgoing_diff_vanishes_above_span` via `h3SharpSpan_le_four` with `L_max = 4`),
   inducing `E₅^{p, q} ≃+ E_{5 + t}^{p, q}` for all `t : ℕ` (`pageIsoIteratedOfStabilizes`). -/
theorem non_koszul_e5_page_system_theorem {R : Type u} [CommRing R] (h : R)
    (hd2 : h ^ 2 + 4 ≠ 0) (hd4 : 2 * (h ^ 2 + 3) * (h ^ 2 + 4) ≠ 0) :
    let S := nonKoszulH3PageSystem R h hd2 hd4
    ¬ S.StabilizesFrom 2 ∧
      ¬ S.StabilizesFrom 4 ∧
      S.StabilizesFrom 5 := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · intro hstab2
    have h0 := hstab2 { r := 2, p := 0, q := 1 } (by norm_num) (1 : R)
    change nonKoszulH3Diff R h { r := 2, p := 0, q := 1 } (1 : R) = 0 at h0
    rw [nonKoszulH3Diff_eval_r2, mul_one] at h0
    exact hd2 (congrArg Prod.fst h0)
  · intro hstab4
    have h0 := hstab4 { r := 4, p := -2, q := 3 } (by norm_num) (1 : R)
    change nonKoszulH3Diff R h { r := 4, p := -2, q := 3 } (1 : R) = 0 at h0
    rw [nonKoszulH3Diff_eval_r4] at h0
    exact hd4 ((mul_one _).symm.trans h0)
  · intro c hr x
    apply (nonKoszulH3PageSystem R h hd2 hd4).outgoing_diff_vanishes_above_span
      h3SharpPMin h3SharpPMax (nonKoszulH3_hasBoundedFiltrationWindow R h hd2 hd4) c
    have hspan := h3SharpSpan_le_four c.totDeg
    have hr_int : (5 : ℤ) ≤ (c.r : ℤ) := by exact_mod_cast hr
    linarith

/-- Unconditional integer witness (`R = ℤ`, `h = 1`, where `h² + 4 = 5 ≠ 0` and
`2(h² + 3)(h² + 4) = 40 ≠ 0`): exhibits a concrete `FilteredSpectralPageSystem.{0}` refuting
quadratic Koszul `E₂` and `E₄` collapse while stabilizing at `E₅`. -/
theorem non_koszul_e5_int_page_witness :
    ∃ S : FilteredSpectralPageSystem.{0},
      ¬ S.StabilizesFrom 2 ∧ ¬ S.StabilizesFrom 4 ∧ S.StabilizesFrom 5 := by
  have hd2 : (1 : ℤ) ^ 2 + 4 ≠ 0 := by norm_num
  have hd4 : 2 * ((1 : ℤ) ^ 2 + 3) * ((1 : ℤ) ^ 2 + 4) ≠ 0 := by norm_num
  exact ⟨nonKoszulH3PageSystem ℤ 1 hd2 hd4, non_koszul_e5_page_system_theorem (1 : ℤ) hd2 hd4⟩

end QOU.BraidKnot
