import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality

set_option autoImplicit false

/-!
# QOU.Nuclear.DeformedLevelPairingShell — shell and pairing on the ΔN ≤ 2 deformed levels

Conjecture carrier for `conj:deformed-level-pairing-shell` (bean `qou-dn2m`, arm `c1bP`; Carl's
"wire in compute if lean", 2026-12-18). Producer `computations/nuclear/deformed_oscillator_dn2.py`
with the stage-4 and stage-8 probes; preregistrations
`computations/nuclear/PREREGISTRATION_dn2m_stage{1,4,8}_*.md`.

The arm replaces production's spherical shell and pairing terms by the same two terms evaluated
on the levels of a deformed oscillator, minimised over a finite deformation grid:

* the levels diagonalise `H = s·H_osc(f) − 2C l·s − D(l² − ⟨l²⟩_N)` with the hexadecapole part
  `r² Y₄₀` kept only between oscillator shells with `|ΔN| ≤ 2`;
* the shell energy is Strutinsky's, the pairing correction is Lipkin–Nogami's measured from a
  uniform ladder (`δP = −(E_corr − E_corr^ladder)`), and an odd particle number takes the mean of
  its two even neighbours;
* the binding is the production core minus `ħω` times the shell-plus-pairing at the chosen grid
  point minus the liquid-drop deformation energy there.

What is proved here, over an ordered commutative ring and with no measured value:

* **Band truncation** (`bandTrunc_*`, `isBand_mul`): truncating an operator to `|ΔN| ≤ k`
  keeps it symmetric, is idempotent, does nothing to an operator already in that band, and the
  product of operators of widths `a` and `b` has width `a + b`. So `r²` (width 2) is kept whole,
  while a product such as `r² · r² Y₄₀`-type couplings reaches `|ΔN| = 4`: the truncation is a
  statement about that tail, which is exactly what the stage-1 probe measured.
* **Ladder reference** (`pairCorr_ladder`): the pairing correction vanishes on the uniform ladder.
* **Grid minimum** (`edef_le`, `edef_nonpos`, `exists_minimiser`): the deformation energy is the
  minimum over the grid, it is attained, and it is never positive because the spherical point is
  in the grid with no liquid-drop cost.
* **Binding** (`binding_split`, `binding_ge_spherical`): the arm's binding is the core minus the
  spherical shell-plus-pairing minus the deformation energy; so deforming can only add binding.
* **Species symmetry** (`shellPair_swap`): with one level scheme for both species the shell-plus-
  pairing is symmetric under `Z ↔ N`.
* **Thomas strength** (`thomas_strength_in_chamber`): with `4q²D = q − 1` and `q` in
  `[11/10, 9/8]`, `D` lies in the magic-number window `(0.02014, 0.02556)`, by
  `NilssonThomasChamberAndIsotropicTotality.thomas_l2_wide_farey_window`.

* **Named pairing premises** (`LNPairingPremises`, `gap_unique`, `strength_unique`): the
  conjecture is Conditional on premise W (the ±10-doublet Lipkin–Nogami window `lnWindow`),
  premise G (the strength renormalised in that window) and premise Δ (the gap `3w/√A`), cleared
  of roots and fractions; given them, the gap and the strength are determined, and the integer
  model `premisesModel` shows the premises consistent.

The class `DeformedLevelPairingShell` (no instance) states what the arm assumes and nothing more;
`DeformedLevelPairingShellOnPremises` (no instance) adds the three named premises.
The levels, shell energies, pairing corrections, liquid-drop energies and `ħω` are parameters: an
instance is a claim about them, not a choice of them. Their numerical evaluation (floating-point
diagonalisation, certified to `< 1 keV` against `N_max = 25`) is a Reading in the producer.
-/

namespace QOU.Nuclear.DeformedLevelPairing

open Finset

/-! ## 1. Truncation to `|ΔN| ≤ k` -/

section Band

variable {ι R : Type*} [CommRing R]

/-- `A` couples only states whose oscillator shells `N` differ by at most `k`. -/
def IsBand (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) : Prop :=
  ∀ i j, k < |N i - N j| → A i j = 0

/-- Keep the matrix elements of `A` between shells with `|ΔN| ≤ k`, drop the rest. -/
def bandTrunc (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) : ι → ι → R :=
  fun i j => if |N i - N j| ≤ k then A i j else 0

/-- Truncation keeps a symmetric operator symmetric (`|ΔN|` is symmetric). -/
theorem bandTrunc_symm (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) (hA : ∀ i j, A i j = A j i)
    (i j : ι) : bandTrunc N k A i j = bandTrunc N k A j i := by
  unfold bandTrunc
  rw [abs_sub_comm (N i) (N j), hA i j]

/-- The truncated operator lies in the band. -/
theorem bandTrunc_isBand (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) : IsBand N k (bandTrunc N k A) := by
  intro i j h
  unfold bandTrunc
  rw [if_neg (not_le.mpr h)]

/-- An operator already in the band is left unchanged. -/
theorem bandTrunc_of_isBand (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) (hA : IsBand N k A) :
    bandTrunc N k A = A := by
  funext i j
  unfold bandTrunc
  by_cases h : |N i - N j| ≤ k
  · rw [if_pos h]
  · rw [if_neg h, hA i j (not_le.mp h)]

/-- Truncating twice is truncating once. -/
theorem bandTrunc_idem (N : ι → ℤ) (k : ℤ) (A : ι → ι → R) :
    bandTrunc N k (bandTrunc N k A) = bandTrunc N k A :=
  bandTrunc_of_isBand N k _ (bandTrunc_isBand N k A)

/-- Widths add under products: if `A` has width `a` and `B` width `b`, then `A·B` (on a finite
basis) has width `a + b`. With `r²` of width 2, products of two width-2 pieces reach `|ΔN| = 4`. -/
theorem isBand_mul [Fintype ι] (N : ι → ℤ) {a b : ℤ} (A B : ι → ι → R)
    (hA : IsBand N a A) (hB : IsBand N b B) :
    IsBand N (a + b) (fun i j => ∑ l, A i l * B l j) := by
  intro i j h
  refine Finset.sum_eq_zero (fun l _ => ?_)
  by_cases hil : a < |N i - N l|
  · rw [hA i l hil, zero_mul]
  · by_cases hlj : b < |N l - N j|
    · rw [hB l j hlj, mul_zero]
    · exfalso
      have h1 : |N i - N l| ≤ a := not_lt.mp hil
      have h2 : |N l - N j| ≤ b := not_lt.mp hlj
      have h3 : |N i - N j| ≤ |N i - N l| + |N l - N j| := abs_sub_le (N i) (N l) (N j)
      linarith

end Band

/-! ## 2. Pairing measured from the uniform ladder -/

section Pairing

variable {L F : Type*} [CommRing F]

/-- Lipkin–Nogami correction on a level scheme `lv`, measured from the uniform ladder `lad`. -/
def pairCorr (eCorr : L → F) (lad lv : L) : F := -(eCorr lv - eCorr lad)

/-- On the uniform ladder itself the correction is zero: the ladder is the smooth reference. -/
theorem pairCorr_ladder (eCorr : L → F) (lad : L) : pairCorr eCorr lad lad = 0 := by
  unfold pairCorr; ring

end Pairing

/-! ## 3. The arm: grid minimum and binding -/

section Arm

variable {F G : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- Shell energy plus pairing correction of `Z` protons and `N` neutrons at grid point `g`, with
proton levels `shZ, pZ` and neutron levels `shN, pN` (pairing indexed by particle number and
`A = Z + N`). -/
def shellPair (shZ shN : G → ℕ → F) (pZ pN : G → ℕ → ℕ → F) (g : G) (Z N : ℕ) : F :=
  shZ g Z + pZ g Z (Z + N) + shN g N + pN g N (Z + N)

/-- Energy of grid point `g` relative to the spherical point `s`: liquid-drop cost plus `ħω`
times the change of shell-plus-pairing. -/
def gridEnergy (eLD : G → F) (hw : F) (sp : G → F) (s g : G) : F := eLD g + hw * (sp g - sp s)

/-- **Conjecture (no instance).** The binding of `(Z, N)` is the production core minus `ħω`
times the shell-plus-pairing on the ΔN ≤ 2 deformed levels at the grid minimum, minus the
liquid-drop deformation energy there; odd particle numbers take the mean of their even
neighbours (cleared of the `1/2`). All energies are parameters. -/
class DeformedLevelPairingShell (F G : Type*) [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (grid : Finset G) (sph : G)
    (shZ shN : G → ℕ → F) (pZ pN : G → ℕ → ℕ → F) (eLD : ℕ → ℕ → G → F) (hw : ℕ → F)
    (coreBinding binding : ℕ → ℕ → F) : Prop where
  sph_mem : sph ∈ grid
  eLD_sph : ∀ Z N : ℕ, eLD Z N sph = 0
  oddZ_mean : ∀ (g : G) (M A : ℕ), 2 * pZ g (2 * M + 1) A = pZ g (2 * M) A + pZ g (2 * M + 2) A
  oddN_mean : ∀ (g : G) (M A : ℕ), 2 * pN g (2 * M + 1) A = pN g (2 * M) A + pN g (2 * M + 2) A
  binding_eq : ∀ Z N : ℕ, binding Z N = coreBinding Z N
    - hw (Z + N) * shellPair shZ shN pZ pN sph Z N
    - grid.inf' ⟨sph, sph_mem⟩
        (gridEnergy (eLD Z N) (hw (Z + N)) (fun g => shellPair shZ shN pZ pN g Z N) sph)

variable {grid : Finset G} {sph : G} {shZ shN : G → ℕ → F} {pZ pN : G → ℕ → ℕ → F}
  {eLD : ℕ → ℕ → G → F} {hw : ℕ → F} {coreBinding binding : ℕ → ℕ → F}

/-- The deformation energy of `(Z, N)`: the grid minimum of `gridEnergy`. -/
def eDef [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) : F :=
  grid.inf' ⟨sph, h.sph_mem⟩
    (gridEnergy (eLD Z N) (hw (Z + N)) (fun g => shellPair shZ shN pZ pN g Z N) sph)

/-- The deformation energy is at most the energy of every grid point. -/
theorem edef_le [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) {g : G} (hg : g ∈ grid) :
    eDef (h := h) Z N ≤
      gridEnergy (eLD Z N) (hw (Z + N)) (fun g => shellPair shZ shN pZ pN g Z N) sph g :=
  Finset.inf'_le _ hg

/-- The deformation energy is never positive: the spherical point costs nothing. -/
theorem edef_nonpos [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) : eDef (h := h) Z N ≤ 0 := by
  have h0 := edef_le (h := h) Z N h.sph_mem
  unfold gridEnergy at h0
  rw [h.eLD_sph Z N, sub_self, mul_zero, add_zero] at h0
  exact h0

/-- The minimum is attained at some grid point (the producer's `best_i`). -/
theorem exists_minimiser
    [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) : ∃ g ∈ grid, eDef (h := h) Z N =
      gridEnergy (eLD Z N) (hw (Z + N)) (fun g => shellPair shZ shN pZ pN g Z N) sph g :=
  Finset.exists_mem_eq_inf' ⟨sph, h.sph_mem⟩ _

/-- The binding is the core minus the spherical shell-plus-pairing minus the deformation energy. -/
theorem binding_split
    [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) : binding Z N = coreBinding Z N
      - hw (Z + N) * shellPair shZ shN pZ pN sph Z N - eDef (h := h) Z N :=
  h.binding_eq Z N

/-- Deforming can only add binding: the arm binds at least as much as its spherical evaluation. -/
theorem binding_ge_spherical
    [h : DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding]
    (Z N : ℕ) : coreBinding Z N - hw (Z + N) * shellPair shZ shN pZ pN sph Z N ≤ binding Z N := by
  rw [binding_split (h := h)]
  have := edef_nonpos (h := h) Z N
  linarith

end Arm

/-- With one level scheme for both species, shell-plus-pairing is symmetric under `Z ↔ N`. -/
theorem shellPair_swap {F G : Type*} [CommRing F] (sh : G → ℕ → F) (p : G → ℕ → ℕ → F)
    (g : G) (Z N : ℕ) : shellPair sh sh p p g Z N = shellPair sh sh p p g N Z := by
  unfold shellPair
  rw [Nat.add_comm N Z]
  ring

/-- The Thomas strength `4q²D = q − 1` used by the arm on main (#15352) lies in the magic-number
window `0.02014 < D < 0.02556` for `q ∈ [11/10, 9/8]`. -/
theorem thomas_strength_in_chamber {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] {q D : F} (hq_lo : 11 ≤ 10 * q) (hq_hi : 8 * q ≤ 9)
    (hD : 4 * q ^ 2 * D = q - 1) : 2014 < 100000 * D ∧ 100000 * D < 2556 :=
  QOU.StandardModel.NilssonThomasChamberAndIsotropicTotality.thomas_l2_wide_farey_window
    hq_lo hq_hi hD

/-! ## 4. Non-vacuity

A constructive model over `ℤ` (a `def`, not an instance): one grid point, zero levels, zero
liquid drop, and the binding equal to the core. It shows the class is consistent. -/

/-- The one-point model satisfies the class. -/
theorem trivialModel :
    DeformedLevelPairingShell ℤ Unit {()} () (fun _ _ => 0) (fun _ _ => 0) (fun _ _ _ => 0)
      (fun _ _ _ => 0) (fun _ _ _ => 0) (fun _ => 1) (fun _ _ => 0) (fun _ _ => 0) where
  sph_mem := Finset.mem_singleton_self ()
  eLD_sph := fun _ _ => rfl
  oddZ_mean := fun _ _ _ => by ring
  oddN_mean := fun _ _ _ => by ring
  binding_eq := fun Z N => by
    simp [shellPair, gridEnergy]

/-! ## 5. The three named pairing premises (Conditional form)

The pairing correction on the deformed levels is Lipkin–Nogami's. Its inputs are not derived in
the corpus; the conjecture is stated conditional on three of them, each named here.

* **Premise W (window).** The Lipkin–Nogami sums run over `lnWindow = 10` doublets on each side
  of the Fermi level. Stages 21–24 of the producer found no window limit (the drift does not
  vanish as the window grows), so the window is a named constant, not a derived one.
* **Premise G (window-renormalised strength).** The pairing strength `G` of a nucleus is fixed
  by the gap `Δ̄` and the mean level spacing `d̃` inside that window:
  `1/G = Σ_{k < lnWindow} 1/√(((k+½)·d̃)² + Δ̄²)`. Cleared of fractions and roots, with
  `r k > 0` and `4·(r k)² = ((2k+1)·d̃)² + 4·Δ̄²`, it reads `G · Σ_k Π_{j ≠ k} r j = Π_j r j`.
* **Premise Δ (gap).** The gap is `Δ̄ = 3·w/√A` (`w = w_tet`), the bulk odd–even reading of the
  pairing; cleared, `Δ̄ ≥ 0` and `A·Δ̄² = 9·w²`. After the ruling that bonds are net it is not
  derivable from the bond energies.

Given the three premises, `G` and `Δ̄` are functions of `(A, w, d̃)` alone
(`gap_unique`, `strength_unique`): nothing else is chosen. -/

/-- Premise W: the Lipkin–Nogami window, in doublets on each side of the Fermi level. -/
def lnWindow : ℕ := 10

section Premises

variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- The three named premises for one nucleus of mass number `A`: the window `mw` (premise W is
`mw = lnWindow`), the window-renormalised strength `G` with the cleared roots `r k` (premise G),
and the gap `gap` (premise Δ), with `w = w_tet` and mean spacing `dt`. -/
class LNPairingPremises (F : Type*) [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (mw : ℕ) (w : F) (A : ℕ) (gap dt G : F) (r : ℕ → F) : Prop where
  /-- Premise Δ, sign: the gap is non-negative. -/
  gap_nonneg : 0 ≤ gap
  /-- Premise Δ: `gap = 3w/√A`, cleared. -/
  gap_sq : (A : F) * gap ^ 2 = 9 * w ^ 2
  /-- Premise G, roots: `r k = √(((k+½)·dt)² + gap²)`, cleared. -/
  root_pos : ∀ k, k < mw → 0 < r k
  root_sq : ∀ k, k < mw → 4 * r k ^ 2 = ((2 * k + 1 : F) * dt) ^ 2 + 4 * gap ^ 2
  /-- Premise G: `1/G = Σ_k 1/r k` over the window, cleared of fractions. -/
  strength_eq : G * ∑ k ∈ Finset.range mw, ∏ j ∈ (Finset.range mw).erase k, r j
    = ∏ j ∈ Finset.range mw, r j

/-- Cancel a positive factor in an ordered ring. -/
theorem cancel_pos {a b s : F} (hs : 0 < s) (h : a * s = b * s) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have := mul_lt_mul_of_pos_right hab hs; exact absurd h (ne_of_lt this)
  · exact hab
  · have := mul_lt_mul_of_pos_right hab hs; exact absurd h (ne_of_gt this)

/-- Two non-negative elements with equal squares are equal. -/
theorem eq_of_sq_eq_nonneg {x y : F} (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x ^ 2 = y ^ 2) : x = y := by
  rcases lt_trichotomy x y with hxy | hxy | hxy
  · have : x ^ 2 < y ^ 2 := by nlinarith
    exact absurd h (ne_of_lt this)
  · exact hxy
  · have : y ^ 2 < x ^ 2 := by nlinarith
    exact absurd h (ne_of_gt this)

/-- Premise Δ fixes the gap from `A > 0` and `w`. -/
theorem gap_unique {mw : ℕ} {w : F} {A : ℕ} {gap gap' dt dt' G G' : F} {r r' : ℕ → F}
    (hA : 0 < A) (h : LNPairingPremises F mw w A gap dt G r)
    (h' : LNPairingPremises F mw w A gap' dt' G' r') : gap = gap' := by
  have hA' : (0 : F) < A := by exact_mod_cast hA
  have hsq : gap ^ 2 * A = gap' ^ 2 * A := by
    linear_combination h.gap_sq - h'.gap_sq
  exact eq_of_sq_eq_nonneg h.gap_nonneg h'.gap_nonneg (cancel_pos hA' hsq)

/-- The roots of premise G are fixed by the gap and the spacing. -/
theorem root_unique {mw : ℕ} {w w' : F} {A A' : ℕ} {gap dt G G' : F} {r r' : ℕ → F}
    (h : LNPairingPremises F mw w A gap dt G r) (h' : LNPairingPremises F mw w' A' gap dt G' r')
    {k : ℕ} (hk : k < mw) : r k = r' k := by
  have e : r k ^ 2 * 4 = r' k ^ 2 * 4 := by
    linear_combination h.root_sq k hk - h'.root_sq k hk
  exact eq_of_sq_eq_nonneg (h.root_pos k hk).le (h'.root_pos k hk).le
    (cancel_pos (by norm_num) e)

/-- Premise G fixes the strength from the window, the gap and the spacing: `G = f(Δ̄, d̃, mw)`. -/
theorem strength_unique {mw : ℕ} {w w' : F} {A A' : ℕ} {gap dt G G' : F} {r r' : ℕ → F}
    (h : LNPairingPremises F mw w A gap dt G r) (h' : LNPairingPremises F mw w' A' gap dt G' r')
    (hmw : 0 < mw) : G = G' := by
  have hr : ∀ k ∈ Finset.range mw, r k = r' k := fun k hk =>
    root_unique h h' (Finset.mem_range.mp hk)
  have hS : ∑ k ∈ Finset.range mw, ∏ j ∈ (Finset.range mw).erase k, r j
      = ∑ k ∈ Finset.range mw, ∏ j ∈ (Finset.range mw).erase k, r' j :=
    Finset.sum_congr rfl fun k _ => Finset.prod_congr rfl fun j hj =>
      hr j (Finset.mem_of_mem_erase hj)
  have hP : ∏ j ∈ Finset.range mw, r j = ∏ j ∈ Finset.range mw, r' j :=
    Finset.prod_congr rfl hr
  have hpos : 0 < ∑ k ∈ Finset.range mw, ∏ j ∈ (Finset.range mw).erase k, r j := by
    apply Finset.sum_pos
    · intro k _
      exact Finset.prod_pos fun j hj =>
        h.root_pos j (Finset.mem_range.mp (Finset.mem_of_mem_erase hj))
    · exact ⟨0, Finset.mem_range.mpr hmw⟩
  have e2 : G' * ∑ k ∈ Finset.range mw, ∏ j ∈ (Finset.range mw).erase k, r j
      = ∏ j ∈ Finset.range mw, r j := by
    rw [hS, hP]; exact h'.strength_eq
  exact cancel_pos hpos (h.strength_eq.trans e2.symm)

end Premises

/-- **Conjecture, Conditional on premises W, G and Δ (no instance).** The shell-and-pairing
binding of `DeformedLevelPairingShell` holds with pairing corrections whose Lipkin–Nogami inputs
satisfy the three named premises for every nucleus: the window `lnWindow`, the
window-renormalised strength `G A`, and the gap `gap A = 3w/√A`. -/
class DeformedLevelPairingShellOnPremises (F G : Type*) [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (grid : Finset G) (sph : G)
    (shZ shN : G → ℕ → F) (pZ pN : G → ℕ → ℕ → F) (eLD : ℕ → ℕ → G → F) (hw : ℕ → F)
    (coreBinding binding : ℕ → ℕ → F) (w : F) (gap dt str : ℕ → F) (r : ℕ → ℕ → F) : Prop
    extends DeformedLevelPairingShell F G grid sph shZ shN pZ pN eLD hw coreBinding binding where
  premises : ∀ A : ℕ, LNPairingPremises F lnWindow w A (gap A) (dt A) (str A) (r A)

/-- Non-vacuity of the premises over `ℤ`: `A = 9`, `w = 10`, `Δ̄ = 10`, `d̃ = 0`, every root
`10`, and `G = 1` (ten equal roots `10` give `1/G = 10 · 1/10`). -/
theorem premisesModel :
    LNPairingPremises ℤ lnWindow 10 9 10 0 1 (fun _ => 10) where
  gap_nonneg := by norm_num
  gap_sq := by norm_num
  root_pos := fun _ _ => by norm_num
  root_sq := fun _ _ => by ring
  strength_eq := by
    have hc : ∀ x ∈ Finset.range 10, (∏ j ∈ (Finset.range 10).erase x, (10 : ℤ))
        = 10 ^ 9 := fun x hx => by
      rw [Finset.prod_const, Finset.card_erase_of_mem hx, Finset.card_range]
    simp only [lnWindow]
    rw [Finset.sum_congr rfl hc, Finset.sum_const, Finset.card_range, Finset.prod_const,
      Finset.card_range]
    norm_num

/-! ## q-sphere spin-orbit doublet splitting (stage 18)

With `a = q^{1/2}` a unit and `b = a⁻¹`, write `ν k = a^k − b^k` for the cleared numerator of the
balanced `q`-number of the half-integer `k/2`, so that `[k/2]_q = ν k / ν 2`. For the two spin
channels `j± = l ± ½` of an orbital `l ≥ 1` (set `m = 2l − 1`, so `2j₋ = m`, `2j₊ = m + 2`), the
difference of the `q`-Casimir eigenvalues `J_q²(j) = [j]_q[j+1]_q` is the quantum dimension
`[2l+1]_q`:
`[j₊][j₊+1] − [j₋][j₋+1] = [2l+1]_q`,
which, cleared of the common denominator `ν 2 ²`, reads
`ν(m+2)·ν(m+4) − ν m·ν(m+2) = ν(2m+4)·ν 2`.
Classically (`q → 1`) the left side is `j₊(j₊+1) − j₋(j₋+1) = 2l + 1`, the doublet splitting of
`l·s`. -/

/-- `a^(k+j) * b^k = a^j` when `a * b = 1`. -/
theorem pow_add_mul_pow_cancel {R : Type*} [CommRing R] (a b : R) (hab : a * b = 1)
    (k j : ℕ) : a ^ (k + j) * b ^ k = a ^ j := by
  rw [pow_add, mul_comm (a ^ k) (a ^ j), mul_assoc, ← mul_pow, hab, one_pow, mul_one]

/-- The `q`-Casimir doublet splitting is the quantum dimension `[2l+1]_q` (cleared form). -/
theorem qCasimir_doublet_splitting {R : Type*} [CommRing R] (a b : R) (hab : a * b = 1)
    (m : ℕ) :
    (a ^ (m + 2) - b ^ (m + 2)) * (a ^ (m + 4) - b ^ (m + 4))
        - (a ^ m - b ^ m) * (a ^ (m + 2) - b ^ (m + 2))
      = (a ^ (2 * m + 4) - b ^ (2 * m + 4)) * (a ^ 2 - b ^ 2) := by
  have hba : b * a = 1 := by rw [mul_comm]; exact hab
  have h1 : a ^ (m + 2) * b ^ (m + 4) = b ^ 2 := by
    have := pow_add_mul_pow_cancel b a hba (m + 2) 2
    rw [show m + 2 + 2 = m + 4 by ring] at this; rw [mul_comm]; exact this
  have h2 : b ^ (m + 2) * a ^ (m + 4) = a ^ 2 := by
    have := pow_add_mul_pow_cancel a b hab (m + 2) 2
    rw [show m + 2 + 2 = m + 4 by ring] at this; rw [mul_comm]; exact this
  have h3 : a ^ m * b ^ (m + 2) = b ^ 2 := by
    have := pow_add_mul_pow_cancel b a hba m 2
    rw [mul_comm]; exact this
  have h4 : b ^ m * a ^ (m + 2) = a ^ 2 := by
    have := pow_add_mul_pow_cancel a b hab m 2
    rw [mul_comm]; exact this
  have h5 : a ^ (2 * m + 4) * b ^ 2 = a ^ (2 * m + 2) := by
    have := pow_add_mul_pow_cancel a b hab 2 (2 * m + 2)
    rw [show 2 + (2 * m + 2) = 2 * m + 4 by ring] at this; exact this
  have h6 : b ^ (2 * m + 4) * a ^ 2 = b ^ (2 * m + 2) := by
    have := pow_add_mul_pow_cancel b a hba 2 (2 * m + 2)
    rw [show 2 + (2 * m + 2) = 2 * m + 4 by ring] at this; exact this
  have e1 : a ^ (m + 2) * a ^ (m + 4) = a ^ (2 * m + 6) := by rw [← pow_add]; ring_nf
  have e2 : b ^ (m + 2) * b ^ (m + 4) = b ^ (2 * m + 6) := by rw [← pow_add]; ring_nf
  have e3 : a ^ m * a ^ (m + 2) = a ^ (2 * m + 2) := by rw [← pow_add]; ring_nf
  have e4 : b ^ m * b ^ (m + 2) = b ^ (2 * m + 2) := by rw [← pow_add]; ring_nf
  have e5 : a ^ (2 * m + 4) * a ^ 2 = a ^ (2 * m + 6) := by rw [← pow_add]
  have e6 : b ^ (2 * m + 4) * b ^ 2 = b ^ (2 * m + 6) := by rw [← pow_add]
  linear_combination e1 + e2 - h1 - h2 + h3 + h4 - e3 - e4 - e5 - e6 + h5 + h6

end QOU.Nuclear.DeformedLevelPairing
