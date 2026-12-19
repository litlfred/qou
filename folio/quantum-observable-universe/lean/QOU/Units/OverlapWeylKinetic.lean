import Mathlib.Tactic
import Mathlib.Algebra.Quaternion
import Mathlib.Data.Matrix.Block

/-!
# A doubler-free Weyl kinetic operator: Wilson symbol, Ginsparg-Wilson overlap, chiral projectors

SM term ledger rows 5-10. `QOU.Units.NaiveLatticeContinuum` proves that the naive lattice Weyl
symbol has `2^d` zeros with signed chirality sum `0` (16 species in `d = 4`), the counting half of
Nielsen-Ninomiya. This file states, ring-first, the standard escape: the Ginsparg-Wilson relation
satisfied by the overlap operator (Neuberger, hep-lat/9707022), and the chiral projectors that
turn the one surviving Dirac species into one Weyl species (Luscher 1998). Preregistration:
`computations/probes/doubler_free_weyl/PREREGISTRATION.md` (tests W1-W6).

No measured value enters. The overlap is a **premise** (the held N66; see
`QOU.StandardModel.ReebDomainWallGinspargWilsonChiralN66N32`, which already proves W3-W4 for any two
involutions; this file adds W2, W5, all-d W1/W6 and H1-H2) (a named choice that replaces
`{D, γ5} = 0` by the Ginsparg-Wilson relation), not a consequence of the Hecke/Bring algebra; its
locality (exponential, Hernandez-Jansen-Luscher 1999) is cited, not proved here.

1. **W1, Wilson symbol.** The Wilson mass at a Brillouin corner with `n` coordinates `-1` is `2n`;
   over characteristic 0 with `r ≠ 0` only the origin is a zero.
2. **W2, zeros only at corners.** The hopping part `A = Σ γ_μ s_μ` squares to `(Σ s_μ^2) · 1`; over
   an ordered field with faithful scalars, `A = 0` iff every `s_μ = 0`.
3. **W3, Ginsparg-Wilson.** In any ring, `γ5^2 = 1`, `ε^2 = 1` give `D = 1 + γ5 ε` with
   `γ5 D + D γ5 = D γ5 D` (lattice spacing 1, `R = 1/2`, cleared).
4. **W4, chiral projectors.** `γ̂5 = γ5 (1 - D)` squares to 1, `γ5 D = - D γ̂5`, and
   `(1 + γ5) D = D (1 - γ̂5)`: the cleared form of `P₊ D = D P̂₋`, so `ψ̄ P₊ D P̂₋ ψ` is a Weyl action.
5. **W5, overlap zeros need `A = 0`.** If `ε` commutes with `H = γ5 (A + B)` (`A` odd, `B` even under
   `γ5`) and `1 + γ5 ε = 0`, then `A = 0` when `2` is not a zero divisor.
6. **W6, exactly one species.** At a corner `ε = γ5 · sgn(2nr - m)`, so `D = 1 + sgn(2nr - m)`; for
   `0 < m < 2r` it vanishes iff `n = 0`: one zero among `2^d` corners, in every `d`. No value of
   `(r, m)` in the open window is selected.
7. **G1, one cone has no room for γ5.** Three pairwise anticommuting involutions that are odd under
   an involution `γ5` give two anticommuting complex structures that are even under it
   (`even_complex_pair`, any ring). Over an ordered field, `K²` carries no such pair
   (`no_anticommuting_complex_pair`), so on one quaternion cone `K⁴ = K² ⊕ K²`, graded by the cone
   chirality (`chiralGamma` of `QOU.BringCone` is `diag(-1,-1,1,1)`), no three hopping directions
   can be odd (`one_cone_no_three_odd`). Scope (b): the invariant is the 2-dimensionality of the
   graded halves.
8. **G2, two cones do carry it.** On `ℍ ⊕ ℍ`, `γ(e) = [[0, e], [ē, 0]]` and `γ5 = diag(1, -1)` give
   `γ5² = 1`, `γ5 γ(e) = -γ(e) γ5` and `γ(e)² = |e|²` (generic commutative ring). This is the
   standard Weyl-basis Clifford module (Lawson-Michelsohn I.4). That the fermion field is a pair of
   cones, and which quaternion each lattice direction hops along, are not established in the corpus.
-/

namespace QOU.Units.OverlapWeylKinetic

/-! ## W1: Wilson mass at the corners -/

section Wilson

variable {R : Type*} [CommRing R]

/-- One-direction Wilson mass symbol `2 - z - z⁻¹` (`= 2(1 - cos k)`), `zi` standing for `z⁻¹`. -/
def wilsonMass (z zi : R) : R := 2 - z - zi

/-- At `z = zi = 1` the Wilson mass is `0`; at `z = zi = -1` it is `4`. -/
theorem wilsonMass_one : wilsonMass (1 : R) 1 = 0 := by unfold wilsonMass; ring

theorem wilsonMass_neg_one : wilsonMass (-1 : R) (-1) = 4 := by unfold wilsonMass; ring

/-- Corner value of one direction: `0` at `+1`, `4` at `-1` (Wilson mass `2 r` per doubler after
the conventional `1/2`). -/
def cornerMass (b : Bool) : R := if b then 0 else 4

theorem wilsonMass_corner (b : Bool) :
    wilsonMass (if b then (1 : R) else -1) (if b then 1 else -1) = cornerMass b := by
  cases b <;> simp [wilsonMass, cornerMass] <;> ring

/-- Total Wilson mass at a corner `c : Fin d → Bool` is `4 · #{μ : c μ = false}`. -/
theorem total_cornerMass (d : ℕ) (c : Fin d → Bool) :
    ∑ i, (cornerMass (c i) : R) = 4 * ((Finset.univ.filter (fun i => c i = false)).card : R) := by
  rw [Finset.card_filter, Nat.cast_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  cases c i <;> simp [cornerMass]

/-- **W1.** Over characteristic 0 with `r ≠ 0` (and no zero divisors), the Wilson term
`r · Σ_μ (2 - z_μ - z_μ⁻¹)` vanishes at a corner iff the corner is the origin. -/
theorem wilson_corner_zero_iff [IsDomain R] [CharZero R] (d : ℕ) (r : R) (hr : r ≠ 0)
    (c : Fin d → Bool) :
    r * ∑ i, (cornerMass (c i) : R) = 0 ↔ c = fun _ => true := by
  rw [total_cornerMass, mul_eq_zero, mul_eq_zero, Nat.cast_eq_zero, Finset.card_eq_zero,
    Finset.filter_eq_empty_iff]
  have h4 : (4 : R) ≠ 0 := by exact_mod_cast (show (4 : ℕ) ≠ 0 by norm_num)
  simp only [hr, h4, false_or]
  constructor
  · intro h; funext i
    have := h (Finset.mem_univ i)
    cases hc : c i <;> simp_all
  · intro h i _; simp [h]

/-- Exactly one of the `2^d` corners carries a zero of the Wilson term. -/
theorem wilson_corner_zero_card [IsDomain R] [CharZero R] [DecidableEq R] (d : ℕ) (r : R) (hr : r ≠ 0) :
    (Finset.univ.filter (fun c : Fin d → Bool => r * ∑ i, (cornerMass (c i) : R) = 0)).card
      = 1 := by
  rw [Finset.card_eq_one]
  refine ⟨fun _ => true, ?_⟩
  ext c
  rw [Finset.mem_filter, Finset.mem_singleton, wilson_corner_zero_iff d r hr c]
  simp

end Wilson

/-! ## W2: the hopping part squares to a scalar -/

section Clifford

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {A : Type*} [Ring A] [Algebra K A]

/-- Euclidean Clifford relations `γ_μ γ_ν + γ_ν γ_μ = 2 δ_{μν}`. -/
def IsClifford {d : ℕ} (γ : Fin d → A) : Prop :=
  ∀ i j, γ i * γ j + γ j * γ i = if i = j then 2 else 0

/-- `(Σ s_μ γ_μ)^2 = (Σ s_μ^2) · 1`. -/
theorem hop_sq {d : ℕ} (γ : Fin d → A) (hγ : IsClifford γ) (s : Fin d → K) :
    (∑ i, s i • γ i) * (∑ i, s i • γ i) = algebraMap K A (∑ i, s i ^ 2) := by
  classical
  have key : ∀ i j, s i • γ i * (s j • γ j) + s j • γ j * (s i • γ i)
      = if i = j then algebraMap K A (2 * s i ^ 2) else 0 := by
    intro i j
    rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm (s j) (s i), ← smul_add, hγ i j]
    split_ifs with h
    · subst h
      rw [Algebra.smul_def, ← map_ofNat (algebraMap K A) 2, ← map_mul]
      congr 1; ring
    · simp
  have h2 : (2 : A) * ((∑ i, s i • γ i) * (∑ i, s i • γ i))
      = 2 * algebraMap K A (∑ i, s i ^ 2) := by
    rw [Finset.sum_mul_sum, two_mul]
    conv_lhs => rw [show (∑ i, ∑ j, s i • γ i * (s j • γ j))
      = ∑ j, ∑ i, s i • γ i * (s j • γ j) from Finset.sum_comm]
    conv_lhs => arg 2; rw [Finset.sum_comm]
    rw [← Finset.sum_add_distrib]
    simp_rw [← Finset.sum_add_distrib]
    rw [show (∑ x, ∑ y, (s y • γ y * (s x • γ x) + s x • γ x * (s y • γ y)))
      = ∑ x, ∑ y, (if y = x then algebraMap K A (2 * s y ^ 2) else 0) from
        Finset.sum_congr rfl (fun x _ => Finset.sum_congr rfl (fun y _ => key y x))]
    simp [map_sum, Finset.mul_sum, map_mul, map_ofNat]
  have h2inv : IsUnit (2 : A) := by
    have : (2 : A) = algebraMap K A 2 := by simp [map_ofNat]
    rw [this]; exact (IsUnit.mk0 (2 : K) two_ne_zero).map _
  exact h2inv.mul_left_cancel h2

/-- **W2.** With faithful scalars, the hopping part vanishes iff every `s_μ` does: a kinetic
operator whose zero needs `A = 0` can vanish only at the corners `sin k_μ = 0`. -/
theorem hop_eq_zero_iff [Nontrivial A] {d : ℕ} (γ : Fin d → A) (hγ : IsClifford γ)
    (s : Fin d → K) : ∑ i, s i • γ i = 0 ↔ ∀ i, s i = 0 := by
  constructor
  · intro h
    have hsq := hop_sq γ hγ s
    rw [h, zero_mul, eq_comm, map_eq_zero_iff (algebraMap K A) (algebraMap K A).injective] at hsq
    intro i
    have hall := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg (s j))).mp hsq i
      (Finset.mem_univ i)
    exact pow_eq_zero_iff (two_ne_zero) |>.mp hall
  · intro h; simp [h]

end Clifford

/-! ## W3, W4: Ginsparg-Wilson relation and chiral projectors (any ring) -/

section GinspargWilson

variable {A : Type*} [Ring A]

/-- Overlap operator `D = 1 + γ5 ε` (lattice spacing and `ρ` set to 1). -/
def overlap (g5 ε : A) : A := 1 + g5 * ε

/-- Modified chirality `γ̂5 = γ5 (1 - D)`. -/
def g5hat (g5 ε : A) : A := g5 * (1 - overlap g5 ε)

/-- **W3.** The overlap satisfies the Ginsparg-Wilson relation `γ5 D + D γ5 = D γ5 D`. -/
theorem ginsparg_wilson (g5 ε : A) (h5 : g5 * g5 = 1) (hε : ε * ε = 1) :
    g5 * overlap g5 ε + overlap g5 ε * g5 = overlap g5 ε * g5 * overlap g5 ε := by
  unfold overlap
  have e1 : g5 * (g5 * ε) = ε := by rw [← mul_assoc, h5, one_mul]
  have e2 : g5 * ε * g5 * (g5 * ε) = g5 := by
    rw [mul_assoc (g5 * ε) g5, ← mul_assoc g5 g5, h5, one_mul, mul_assoc, hε, mul_one]
  simp only [mul_add, add_mul, mul_one, one_mul, e1, e2]
  abel

/-- `γ̂5 = -ε`. -/
theorem g5hat_eq (g5 ε : A) (h5 : g5 * g5 = 1) : g5hat g5 ε = -ε := by
  unfold g5hat overlap
  rw [sub_add_cancel_left, mul_neg, ← mul_assoc, h5, one_mul]

/-- **W4a.** `γ̂5^2 = 1`. -/
theorem g5hat_sq (g5 ε : A) (h5 : g5 * g5 = 1) (hε : ε * ε = 1) :
    g5hat g5 ε * g5hat g5 ε = 1 := by
  rw [g5hat_eq g5 ε h5, neg_mul_neg, hε]

/-- **W4b.** `γ5 D = - D γ̂5`. -/
theorem g5_overlap_eq (g5 ε : A) (h5 : g5 * g5 = 1) (hε : ε * ε = 1) :
    g5 * overlap g5 ε = -(overlap g5 ε * g5hat g5 ε) := by
  rw [g5hat_eq g5 ε h5]
  unfold overlap
  rw [mul_neg, neg_neg, mul_add, add_mul, mul_one, one_mul, ← mul_assoc, h5, one_mul,
    mul_assoc, hε, mul_one, add_comm]

/-- **W4c.** `(1 + γ5) D = D (1 - γ̂5)`: the cleared `P₊ D = D P̂₋`, so the action
`ψ̄ P₊ D P̂₋ ψ` couples one chirality of `ψ̄` to one modified chirality of `ψ` (a Weyl field). -/
theorem chiral_projection (g5 ε : A) (h5 : g5 * g5 = 1) (hε : ε * ε = 1) :
    (1 + g5) * overlap g5 ε = overlap g5 ε * (1 - g5hat g5 ε) := by
  rw [add_mul, one_mul, g5_overlap_eq g5 ε h5 hε, mul_sub, mul_one, sub_eq_add_neg]

end GinspargWilson

/-! ## W5: an overlap zero forces the hopping part to vanish -/

section OverlapZero

variable {A : Type*} [Ring A] [IsAddTorsionFree A]

/-- **W5.** Write the Wilson kernel `X = a + b` with `γ5 a = -a γ5` (hopping part) and
`γ5 b = b γ5` (Wilson mass and `-m`), and `H = γ5 X`. If `ε` commutes with `H` (true of any
function of `H`, in particular of `sgn H`) and `1 + γ5 ε = 0`, then `a = 0`. -/
theorem overlap_zero_forces_hop (g5 ε a b : A) (h5 : g5 * g5 = 1)
    (ha : g5 * a = -(a * g5)) (hb : g5 * b = b * g5)
    (hcomm : ε * (g5 * (a + b)) = g5 * (a + b) * ε) (hD : overlap g5 ε = 0) : a = 0 := by
  unfold overlap at hD
  have hε : ε = -g5 := by
    have : g5 * (1 + g5 * ε) = 0 := by rw [hD, mul_zero]
    rw [mul_add, mul_one, ← mul_assoc, h5, one_mul] at this
    exact eq_neg_of_add_eq_zero_right this
  rw [hε, neg_mul, mul_neg, neg_inj] at hcomm
  -- hcomm : g5 * (g5 * (a + b)) = g5 * (a + b) * g5
  rw [← mul_assoc, h5, one_mul, mul_add, add_mul, ha, hb, mul_assoc, h5, mul_one,
    neg_mul, mul_assoc, h5, mul_one] at hcomm
  -- hcomm : a + b = -a + b
  have h' : a = -a := add_right_cancel hcomm
  have h2 : (2 : ℕ) • a = 0 := by
    rw [two_nsmul]
    conv_lhs => arg 2; rw [h']
    exact add_neg_cancel a
  exact (nsmul_right_injective (by norm_num : (2 : ℕ) ≠ 0)) (h2.trans (nsmul_zero 2).symm)

end OverlapZero

/-! ## W6: exactly one species at the corners -/

section Corners

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Sign of a nonzero element, as `±1`. -/
def sgn (x : K) : K := if 0 < x then 1 else -1

/-- At a corner `γ5 a = 0` and `H = γ5 · (w - m)` with `w` the Wilson mass, so `ε = sgn H` is
`γ5 · sgn(w - m)` and `D = 1 + γ5 ε = 1 + sgn(w - m)` (using `γ5^2 = 1`). -/
def cornerOverlap (w m : K) : K := 1 + sgn (w - m)

theorem cornerOverlap_eq_zero_iff (w m : K) : cornerOverlap w m = 0 ↔ ¬ 0 < w - m := by
  unfold cornerOverlap sgn
  split_ifs with h
  · simp only [h, not_true_eq_false, iff_false]; norm_num
  · simp [h]

/-- **W6.** With `0 < m < 2r` and Wilson mass `2 r n` at a corner with `n` doubled directions,
the overlap vanishes iff `n = 0`. -/
theorem cornerOverlap_wilson_eq_zero_iff (r m : K) (hm : 0 < m) (hmr : m < 2 * r) (n : ℕ) :
    cornerOverlap (2 * r * n) m = 0 ↔ n = 0 := by
  rw [cornerOverlap_eq_zero_iff, not_lt, sub_nonpos]
  constructor
  · intro h
    by_contra hn
    have hn1 : (1 : K) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hn
    have hr : 0 < r := by linarith
    nlinarith
  · intro h; subst h; simp; exact hm.le

/-- Doubled directions of a corner `c` (coordinates `-1`). -/
def doubled {d : ℕ} (c : Fin d → Bool) : ℕ := (Finset.univ.filter (fun i => c i = false)).card

theorem doubled_eq_zero_iff {d : ℕ} (c : Fin d → Bool) : doubled c = 0 ↔ c = fun _ => true := by
  unfold doubled
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  constructor
  · intro h; funext i
    have := h (Finset.mem_univ i)
    cases hc : c i <;> simp_all
  · intro h i _; simp [h]

/-- **W6, count.** Exactly one of the `2^d` corners is a zero of the overlap, in every `d`. -/
theorem overlap_corner_zero_card (d : ℕ) (r m : K) (hm : 0 < m) (hmr : m < 2 * r) :
    (Finset.univ.filter
      (fun c : Fin d → Bool => cornerOverlap (2 * r * doubled c) m = 0)).card = 1 := by
  rw [Finset.card_eq_one]
  refine ⟨fun _ => true, ?_⟩
  ext c
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton,
    cornerOverlap_wilson_eq_zero_iff r m hm hmr, doubled_eq_zero_iff]

/-- The other `2^d - 1` corners carry `D = 2`: the doublers are lifted to the cutoff. -/
theorem cornerOverlap_doubler (r m : K) (hm : 0 < m) (hmr : m < 2 * r) (n : ℕ) (hn : n ≠ 0) :
    cornerOverlap (2 * r * n) m = 2 := by
  have hn1 : (1 : K) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hn
  have hr : 0 < r := by linarith
  have : 0 < 2 * r * n - m := by nlinarith
  unfold cornerOverlap sgn; rw [if_pos this]; norm_num

end Corners

/-! ## H1, H2: the Hecke channel sign is the overlap sign of the Wilson kernel on one generator

Addendum to the preregistration. `σ^2 = hσ + 1` with `h = q - q⁻¹`, `c = q + q⁻¹`, and the channel
sign `E = 2σ - h` (`E^2 = c^2`, held in `ElectroweakCarrierBarParts`). The eigenvalues of `σ` are
`q` and `-q⁻¹`, real, so this is the transfer (extra) direction, not the Brillouin torus. -/

section HeckeSign

variable {R : Type*} [CommRing R]

/-- **H1a.** The Wilson symbol on `σ` (`σ⁻¹ = σ - h`) is `2 - E`. -/
theorem hecke_wilson_symbol (σ q qi : R) :
    2 - σ - (σ - (q - qi)) = 2 - (2 * σ - (q - qi)) := by ring

/-- **H1b.** `(W - m)(-E) = (c + m - 2)(σ + q⁻¹) + (c - m + 2)(q - σ)` on the Hecke quadratic: the
kernel times the channel sign is a positive combination of the two (scaled) eigenprojections
exactly when `2 - c < m < 2 + c`. -/
theorem hecke_wilson_times_sign (σ q qi m : R) (hq : q * qi = 1)
    (hσ : σ ^ 2 = (q - qi) * σ + 1) :
    (2 - (2 * σ - (q - qi)) - m) * (-(2 * σ - (q - qi)))
      = ((q + qi) + m - 2) * (σ + qi) + ((q + qi) - m + 2) * (q - σ) := by
  linear_combination (4 : R) * hσ + (-(4 : R)) * hq

/-- The scaled eigenprojections: `(σ + q⁻¹)(q - σ) = 0`, `(σ + q⁻¹)^2 = c(σ + q⁻¹)`,
`(q - σ)^2 = c(q - σ)`, and they sum to `c`. -/
theorem hecke_projections (σ q qi : R) (hq : q * qi = 1) (hσ : σ ^ 2 = (q - qi) * σ + 1) :
    (σ + qi) * (q - σ) = 0 ∧ (σ + qi) ^ 2 = (q + qi) * (σ + qi) ∧
      (q - σ) ^ 2 = (q + qi) * (q - σ) ∧ (σ + qi) + (q - σ) = q + qi := by
  refine ⟨?_, ?_, ?_, by ring⟩
  · linear_combination (-1 : R) * hσ + hq
  · linear_combination hσ + (-1 : R) * hq
  · linear_combination hσ + (-1 : R) * hq

/-- **H2.** The one-generator Hecke overlap with scalar chirality, `D = c - E = 2(q - σ)`, kills
the `q` branch and is `2c` times the projector on the `-q⁻¹` branch: `D(σ + q⁻¹) = 0`,
`D^2 = 2c D`. -/
theorem hecke_overlap (σ q qi : R) (hq : q * qi = 1) (hσ : σ ^ 2 = (q - qi) * σ + 1) :
    (q + qi) - (2 * σ - (q - qi)) = 2 * (q - σ) ∧
      2 * (q - σ) * (σ + qi) = 0 ∧
      (2 * (q - σ)) ^ 2 = 2 * (q + qi) * (2 * (q - σ)) := by
  obtain ⟨h1, -, h3, -⟩ := hecke_projections σ q qi hq hσ
  refine ⟨by ring, ?_, ?_⟩
  · linear_combination (2 : R) * h1
  · linear_combination (4 : R) * h3

end HeckeSign

section GradedPair
variable {A : Type*} [Ring A]

/-- Three pairwise anticommuting involutions, each odd under `g5`, give two complex
structures `a*b`, `a*c` that are even under `g5` and anticommute with each other. -/
theorem even_complex_pair (g5 a b c : A) (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1)
    (hab : a * b = -(b * a)) (hac : a * c = -(c * a)) (hbc : b * c = -(c * b))
    (h5a : g5 * a = -(a * g5)) (h5b : g5 * b = -(b * g5)) (h5c : g5 * c = -(c * g5)) :
    (a * b) * (a * b) = -1 ∧ (a * c) * (a * c) = -1 ∧
      (a * b) * (a * c) = -((a * c) * (a * b)) ∧
      g5 * (a * b) = (a * b) * g5 ∧ g5 * (a * c) = (a * c) * g5 := by
  have e1 : (a * b) * (a * b) = -1 := by
    calc (a * b) * (a * b) = a * (b * a) * b := by noncomm_ring
      _ = a * (-(a * b)) * b := by rw [show b * a = -(a * b) by rw [hab, neg_neg]]
      _ = -((a * a) * (b * b)) := by noncomm_ring
      _ = -1 := by rw [ha, hb, one_mul]
  have e2 : (a * c) * (a * c) = -1 := by
    calc (a * c) * (a * c) = a * (c * a) * c := by noncomm_ring
      _ = a * (-(a * c)) * c := by rw [show c * a = -(a * c) by rw [hac, neg_neg]]
      _ = -((a * a) * (c * c)) := by noncomm_ring
      _ = -1 := by rw [ha, hc, one_mul]
  have l : (a * b) * (a * c) = -(b * c) := by
    calc (a * b) * (a * c) = a * (b * a) * c := by noncomm_ring
      _ = a * (-(a * b)) * c := by rw [show b * a = -(a * b) by rw [hab, neg_neg]]
      _ = -((a * a) * (b * c)) := by noncomm_ring
      _ = -(b * c) := by rw [ha, one_mul]
  have r : (a * c) * (a * b) = -(c * b) := by
    calc (a * c) * (a * b) = a * (c * a) * b := by noncomm_ring
      _ = a * (-(a * c)) * b := by rw [show c * a = -(a * c) by rw [hac, neg_neg]]
      _ = -((a * a) * (c * b)) := by noncomm_ring
      _ = -(c * b) := by rw [ha, one_mul]
  refine ⟨e1, e2, ?_, ?_, ?_⟩
  · rw [l, r, hbc]
  · calc g5 * (a * b) = (g5 * a) * b := by noncomm_ring
      _ = -(a * (g5 * b)) := by rw [h5a]; noncomm_ring
      _ = (a * b) * g5 := by rw [h5b]; noncomm_ring
  · calc g5 * (a * c) = (g5 * a) * c := by noncomm_ring
      _ = -(a * (g5 * c)) := by rw [h5a]; noncomm_ring
      _ = (a * c) * g5 := by rw [h5c]; noncomm_ring

end GradedPair

section OneCone
variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Over an ordered field, `K²` carries no two anticommuting complex structures. -/
theorem no_anticommuting_complex_pair (J L : Matrix (Fin 2) (Fin 2) K)
    (hJ : J * J = -1) (hL : L * L = -1) (hJL : J * L = -(L * J)) : False := by
  have eJ := fun i j => congrFun (congrFun hJ i) j
  have eL := fun i j => congrFun (congrFun hL i) j
  have eJL := fun i j => congrFun (congrFun hJL i) j
  simp [Matrix.mul_apply, Fin.sum_univ_two] at eJ eL eJL
  obtain ⟨⟨j00, j01⟩, j10, j11⟩ := eJ
  obtain ⟨⟨l00, l01⟩, l10, l11⟩ := eL
  obtain ⟨⟨m00, -⟩, -, -⟩ := eJL
  set a := J 0 0; set b := J 0 1; set c := J 1 0; set d := J 1 1
  set e := L 0 0; set f := L 0 1; set g := L 1 0; set h := L 1 1
  -- traces vanish
  have td : d = -a := by
    by_contra hne
    have hs : a + d ≠ 0 := fun h0 => hne (by linarith)
    have hb0 : b = 0 := by
      have : b * (a + d) = 0 := by linear_combination j01
      rcases mul_eq_zero.mp this with h1 | h1
      · exact h1
      · exact absurd h1 hs
    rw [hb0] at j00; nlinarith [sq_nonneg a]
  have th : h = -e := by
    by_contra hne
    have hs : e + h ≠ 0 := fun h0 => hne (by linarith)
    have hf0 : f = 0 := by
      have : f * (e + h) = 0 := by linear_combination l01
      rcases mul_eq_zero.mp this with h1 | h1
      · exact h1
      · exact absurd h1 hs
    rw [hf0] at l00; nlinarith [sq_nonneg e]
  have key : (b * g - c * f) ^ 2 = -4 * (1 + a ^ 2 + e ^ 2) := by
    have hbc : b * c = -1 - a ^ 2 := by linear_combination j00
    have hfg : f * g = -1 - e ^ 2 := by linear_combination l00
    have hs : b * g + c * f = -2 * a * e := by linear_combination m00
    have : (b * g - c * f) ^ 2 = (b * g + c * f) ^ 2 - 4 * (b * c) * (f * g) := by ring
    rw [this, hs, hbc, hfg]; ring
  nlinarith [sq_nonneg (b * g - c * f), sq_nonneg a, sq_nonneg e]

/-- The cone chirality grading in block form: `+1` on one plane, `−1` on the other. -/
def coneGrading : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) K :=
  Matrix.fromBlocks 1 0 0 (-1)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem coneGrading_sq : (coneGrading : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) K) *
    coneGrading = 1 := by
  simp [coneGrading, Matrix.fromBlocks_multiply, Matrix.fromBlocks_one]

/-- An operator even under the grading is block diagonal. -/
theorem even_blockDiag (M : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) K)
    (h : coneGrading * M = M * coneGrading) :
    M = Matrix.fromBlocks M.toBlocks₁₁ 0 0 M.toBlocks₂₂ := by
  rw [← Matrix.fromBlocks_toBlocks M] at h
  simp only [coneGrading, Matrix.fromBlocks_multiply, Matrix.fromBlocks_inj] at h
  obtain ⟨-, h12, h21, -⟩ := h
  conv_lhs => rw [← Matrix.fromBlocks_toBlocks M]
  congr 1
  · ext i j; have := congrFun (congrFun h12 i) j; simp only [Matrix.zero_apply]; simp at this; linarith
  · ext i j; have := congrFun (congrFun h21 i) j; simp only [Matrix.zero_apply]; simp at this; linarith

/-- **One cone cannot carry three hopping directions.** On `K⁴ = K² ⊕ K²` graded by the
cone chirality, there are no three pairwise anticommuting involutions that are each odd
under the grading. -/
theorem one_cone_no_three_odd (a b c : Matrix (Fin 2 ⊕ Fin 2) (Fin 2 ⊕ Fin 2) K)
    (ha : a * a = 1) (hb : b * b = 1) (hc : c * c = 1)
    (hab : a * b = -(b * a)) (hac : a * c = -(c * a)) (hbc : b * c = -(c * b))
    (h5a : coneGrading * a = -(a * coneGrading)) (h5b : coneGrading * b = -(b * coneGrading))
    (h5c : coneGrading * c = -(c * coneGrading)) : False := by
  obtain ⟨e1, e2, e12, g1, g2⟩ :=
    even_complex_pair coneGrading a b c ha hb hc hab hac hbc h5a h5b h5c
  have B1 := even_blockDiag _ g1
  have B2 := even_blockDiag _ g2
  rw [B1] at e1 e12; rw [B2] at e2 e12
  simp only [Matrix.fromBlocks_multiply] at e1 e2 e12
  rw [← Matrix.fromBlocks_one] at e1 e2
  simp only [Matrix.fromBlocks_neg, Matrix.fromBlocks_inj, mul_zero, zero_mul, add_zero,
    zero_add, neg_zero] at e1 e2 e12
  exact no_anticommuting_complex_pair _ _ e1.1 e2.1 e12.1

end OneCone
section TwoCones
variable {R : Type*} [CommRing R]

/-- Hopping along a quaternion direction `e` on two cones `ℍ ⊕ ℍ`. -/
def coneHop (e : Quaternion R) : Matrix (Fin 2) (Fin 2) (Quaternion R) := !![0, e; star e, 0]

/-- The grading that tells the two cones apart. -/
def twoConeGamma5 : Matrix (Fin 2) (Fin 2) (Quaternion R) := !![1, 0; 0, -1]

theorem twoConeGamma5_sq : (twoConeGamma5 : Matrix (Fin 2) (Fin 2) (Quaternion R)) *
    twoConeGamma5 = 1 := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [twoConeGamma5, Matrix.mul_apply, Fin.sum_univ_two]

theorem twoConeGamma5_anticomm (e : Quaternion R) :
    twoConeGamma5 * coneHop e = -(coneHop e * twoConeGamma5) := by
  refine Matrix.ext fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [twoConeGamma5, coneHop, Matrix.mul_apply, Fin.sum_univ_two]

/-- **Clifford relation on two cones**: the hopping squares to the quaternion norm. -/
theorem coneHop_sq (e : Quaternion R) :
    coneHop e * coneHop e = !![algebraMap R (Quaternion R) (Quaternion.normSq e), 0; 0, algebraMap R (Quaternion R) (Quaternion.normSq e)] := by
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [coneHop, Matrix.mul_apply, Fin.sum_univ_two]
  all_goals (ext <;> simp [Quaternion.normSq_def', -Quaternion.coe_pow]); all_goals ring

end TwoCones

end QOU.Units.OverlapWeylKinetic
