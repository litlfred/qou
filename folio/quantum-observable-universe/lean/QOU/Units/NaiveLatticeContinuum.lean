import Mathlib.Tactic

/-!
# Naive lattice kinetic symbols: long-wavelength limit and fermion doubling

SM term ledger rows 2, 3, 5-10, 33 (bean `qou-0qdl`, issue #14077). Ring-first, no measured value,
no fractions: every `1/2` is cleared.

1. **Laplacian symbol.** For `z * zi = 1`, the nearest-neighbour lattice Laplacian symbol
   `2 - z - zi` equals `-(z - 1)^2 * zi`. With `z = 1 + w` it is `-w^2` up to the unit `1 + w`
   (the continuum `k^2` at leading order, `w = e^{ik} - 1`). At `z = q` it is `-(q + q⁻¹ - 2)`,
   i.e. minus the bulk quantum pressure `|Q| = (q - 1)^2 / q` of row 34.
2. **Doubling (Nielsen-Ninomiya counting, naive symbol).** The naive Weyl symbol
   `z_μ - zi_μ` (cleared `(z - z⁻¹)/2`) vanishes iff `z_μ^2 = 1`, so over a domain iff
   `z_μ = ±1`: `2^d` zeros. At a zero the cleared Jacobian weight `z_μ + zi_μ` is `2 z_μ`, so the
   chirality of a corner is the product of its signs, and the signed count over all corners is
   `0` for every `d ≥ 1`. In `d = 4`: 16 species, 8 of each chirality.

Consequence (not a theorem here): a naive lattice discretisation cannot carry a single SM Weyl
field; one chiral species needs a premise that breaks a hypothesis of the Nielsen-Ninomiya
theorem (Wilson term, Ginsparg-Wilson / overlap, domain wall, non-locality). That premise is
recorded as an N-table entry, not discharged here.
-/

namespace QOU.Units.NaiveLatticeContinuum

section Laplacian

variable {R : Type*} [CommRing R]

/-- Nearest-neighbour lattice Laplacian symbol `2 - z - z⁻¹`, with `zi` standing for `z⁻¹`. -/
def laplacianSymbol (z zi : R) : R := 2 - z - zi

/-- `2 - z - z⁻¹ = -(z - 1)^2 z⁻¹`. -/
theorem laplacianSymbol_eq (z zi : R) (h : z * zi = 1) :
    laplacianSymbol z zi = -((z - 1) ^ 2 * zi) := by
  unfold laplacianSymbol
  linear_combination (z - 2) * h

/-- Long-wavelength form: with `z = 1 + w`, `(1 + w) · (2 - z - z⁻¹) = -w^2`. The symbol is
`-w^2` times a unit, so it is the continuum `k^2` at leading order. -/
theorem laplacianSymbol_long_wavelength (w zi : R) (h : (1 + w) * zi = 1) :
    (1 + w) * laplacianSymbol (1 + w) zi = -w ^ 2 := by
  unfold laplacianSymbol
  linear_combination (-1 : R) * h

/-- At `z = q`, the symbol is minus the bulk quantum pressure: `q · (2 - q - q⁻¹) = -(q - 1)^2`. -/
theorem laplacianSymbol_at_q (q qi : R) (h : q * qi = 1) :
    q * laplacianSymbol q qi = -(q - 1) ^ 2 := by
  unfold laplacianSymbol
  linear_combination (-1 : R) * h

end Laplacian

section Doubling

variable {R : Type*} [CommRing R]

/-- Cleared naive Weyl symbol of one direction: `z - z⁻¹` (`= 2 i sin k`). -/
def naiveSymbol (z zi : R) : R := z - zi

/-- Cleared chirality (Jacobian) weight of one direction: `z + z⁻¹` (`= 2 cos k`). -/
def chiralWeight (z zi : R) : R := z + zi

/-- The naive symbol vanishes iff `z^2 = 1`. -/
theorem naiveSymbol_eq_zero_iff (z zi : R) (h : z * zi = 1) :
    naiveSymbol z zi = 0 ↔ z ^ 2 = 1 := by
  unfold naiveSymbol
  constructor
  · intro h0
    have hz : zi = z := (sub_eq_zero.mp h0).symm
    rw [hz] at h
    linear_combination h
  · intro h2
    have hz : zi = z := by
      calc zi = zi * z ^ 2 := by rw [h2, mul_one]
        _ = z * (z * zi) := by ring
        _ = z := by rw [h, mul_one]
    rw [hz, sub_self]

/-- Over a domain the zeros are exactly `z = 1` and `z = -1`: two per direction. -/
theorem naiveSymbol_eq_zero_iff_corner [NoZeroDivisors R] (z zi : R) (h : z * zi = 1) :
    naiveSymbol z zi = 0 ↔ z = 1 ∨ z = -1 := by
  rw [naiveSymbol_eq_zero_iff z zi h, sq, mul_self_eq_one_iff]

/-- At a zero, the chirality weight is `2 z`: `+2` at `z = 1`, `-2` at `z = -1`. -/
theorem chiralWeight_at_zero (z zi : R) (h0 : naiveSymbol z zi = 0) :
    chiralWeight z zi = 2 * z := by
  unfold naiveSymbol at h0
  unfold chiralWeight
  have hz : zi = z := (sub_eq_zero.mp h0).symm
  rw [hz]; ring

/-- In `d` directions, at a common zero the Jacobian `∏ (z_μ + z_μ⁻¹)` is `2^d ∏ z_μ`: the
chirality of a corner is the product of its signs. -/
theorem jacobian_at_corner (d : ℕ) (z zi : Fin d → R)
    (h0 : ∀ i, naiveSymbol (z i) (zi i) = 0) :
    ∏ i, chiralWeight (z i) (zi i) = 2 ^ d * ∏ i, z i := by
  rw [Finset.prod_congr rfl (fun i _ => chiralWeight_at_zero (z i) (zi i) (h0 i)),
    Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]

end Doubling

section Counting

/-- Sign of a corner coordinate: `true ↦ +1` (`z = 1`), `false ↦ -1` (`z = -1`). -/
def cornerSign (b : Bool) : ℤ := if b then 1 else -1

/-- There are `2^d` corners of the Brillouin torus. -/
theorem corner_count (d : ℕ) : Fintype.card (Fin d → Bool) = 2 ^ d := by
  simp

/-- The signed count of corner chiralities vanishes in every dimension `d ≥ 1`. -/
theorem corner_chirality_sum_zero (d : ℕ) :
    ∑ c : Fin (d + 1) → Bool, ∏ i, cornerSign (c i) = 0 := by
  rw [← Fintype.prod_sum (fun (_ : Fin (d + 1)) (b : Bool) => cornerSign b)]
  apply Finset.prod_eq_zero (Finset.mem_univ 0)
  simp [cornerSign]

/-- In `d = 4`: of the 16 corners, 8 have chirality `+1`. -/
theorem corners_d4_positive :
    (Finset.univ.filter (fun c : Fin 4 → Bool => ∏ i, cornerSign (c i) = 1)).card = 8 := by
  decide

end Counting

end QOU.Units.NaiveLatticeContinuum
