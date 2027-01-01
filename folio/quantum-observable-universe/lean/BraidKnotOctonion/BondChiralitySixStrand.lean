import BraidKnotOctonion.BondChiralitySixStrand.CaseGLeft
import BraidKnotOctonion.BondChiralitySixStrand.CaseGRight
import BraidKnotOctonion.BondChiralitySixStrand.CaseGpLeft
import BraidKnotOctonion.BondChiralitySixStrand.CaseGpRight

/-!
# Bond chirality on six strands: the weight-space reduction and the four values

Level-2 Jimbo braiding on `(C²)^{⊗6}`, `h = q - q⁻¹`:
`Ř e₀₀ = q e₀₀`, `Ř e₀₁ = e₁₀`, `Ř e₁₀ = e₀₁ + h e₁₀`, `Ř e₁₁ = q e₁₁`; `σ⁻¹ = σ − h`.
A basis state is `s : Fin 64`; bit `j` of `s` is the spin on strand `j` (`false` = zero).
`gen64 q i` is `Ř` on strands `i, i + 1`; a word is the matrix product in list order.

**The functional (B1 of the six-strand arm of `mn_hydrogen_capture_chirality_probe`, draft PR
#8804 §43).** `F(O) = Σ_s T³(s) · W s s` over the states whose three proton strands carry two
zeros (`O₊`) or one zero (`O₋`), with `T³ = (#0 − #1)/2 = #0 − 3` over all six strands.
`S = F(O₊) + F(O₋)`. These are `Fp64`, `Fm64` below, defined on the full 64-dimensional space.

**Reduction.** `Ř` preserves `#0`, and `#0 = 3` has `T³ = 0`, so only the weight spaces
`#0 ∈ {1, 2, 4, 5}` (dimensions 6, 15, 15, 6) enter. `mul_Emb_eq` proves `M · E = E · M|_W` for
any `M` that maps the weight space `W` to itself; closure under each generator and injectivity
of the inclusion are checked by `decide`. So for every word, `F(O₊)` and `F(O₋)` on the full space
equal explicit sums of 15 weight-space diagonal entries each (`Fp_L_reduction`, `Fm_L_reduction`,
and the `R` versions for the proton on strands `3–5`).

**Values (any commutative ring, `q` a unit).** The identities are checked in the field of
fractions of `ℤ[T, T⁻¹]` (the `Case*` files) and carried to every ring by
`LaurentAtUnit.atUnit_eq_of_field`. The four words of §43:
* `G` proton left, `(σ₀σ₁⁻¹)³ · σ₃σ₄σ₃ · (σ₂σ₃⁻¹)³`: `S = −4q·h⁴`.
* `G` proton right, `σ₀σ₁σ₀ · (σ₃σ₄⁻¹)³ · (σ₂σ₃⁻¹)³`: `S = (3q² + 1)h⁴/q`.
* `G′` (non-ruled comparison arm) proton left, `(σ₀σ₁⁻¹)³ · σ₃σ₄σ₃ · (σ₂⁻¹σ₃)³`: `S = (q² + 1)(3q⁴ − 2q² + 1)h⁴/q`.
* `G′` (non-ruled comparison arm) proton right, `σ₀σ₁σ₀ · (σ₃σ₄⁻¹)³ · (σ₂⁻¹σ₃)³`: `S = −(3q² + 1)q³h⁴`.
At `q = 1`, all four have `F(O₊) = 6` and `F(O₋) = −6`. (The `±3` of §43 belongs to the
four-strand capture words, `HydrogenCaptureWeightSpace`, not to these.)

**Ruled form and comparison arm.** Owner ruling 2026-11-22 (reading A plus right-hand closure,
`docs/coordination/owner-rulings.md`): the photon vertex at strands `(i, i+1)` is `σ_iσ_{i+1}⁻¹`,
the larger letter inverted, so the bond `G = (σ₂σ₃⁻¹)³` is the ruled form. `G′ = (σ₂⁻¹σ₃)³` is
proved only as the non-ruled comparison arm; it is not an alternative convention.

**What the theorems assume about closure.** None. `F(O±)` is a weighted sum of diagonal entries
of the open six-strand braid matrix, so no closure (left or right) enters any statement here.
The placement of the proton (strands `0–2` or `3–5`) enters only through the projector `O±` and
the word as written; in every word the bond is the rightmost factor, i.e. it acts first. Whether
the right-hand-closure rule ("a bond enters the newer nucleon") selects one of the two placements
is not decided in this file. `(σ₀σ₁⁻¹)³` is the γγ product of the photon
`1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`. No numerical value enters.
-/

namespace QOU.BraidsAndKnots.BondChiralitySixStrand

open LaurentAtUnit LaurentPolynomial

/-- An identity `F(O₊) + F(O₋) = rhs` in the generic field gives it at every unit `q`. -/
theorem sum_eq_of_generic {R : Type*} [CommRing R] (js : List ℕ) (w : List Letter)
    (y : ℤ[T;T⁻¹])
    (h : Fp64 js (word64 genericQ w) + Fm64 js (word64 genericQ w) =
      algebraMap ℤ[T;T⁻¹] GenericField y) (u : Rˣ) :
    Fp64 js (word64 (u : R) w) + Fm64 js (word64 (u : R) w) = atUnit u y := by
  have e := atUnit_eq_of_field (x := Fp64 js (word64 (T 1) w) + Fm64 js (word64 (T 1) w)) (y := y)
    (by rw [map_add, Fp64_map _ isUnit_T_one, Fm64_map _ isUnit_T_one]; exact h) u
  rwa [map_add, Fp64_map _ isUnit_T_one, Fm64_map _ isUnit_T_one, atUnit_T] at e

/-- **The four values of §43, on the full space.** `S = F(O₊) + F(O₋)` for the bond `G`
(ruled form) and the bond `G′` (non-ruled comparison arm), proton on strands `0–2` and `3–5`. -/
theorem four_values {R : Type*} [CommRing R] (q : R) (hq : IsUnit q) :
    Fp64 [0, 1, 2] (word64 q wGL) + Fm64 [0, 1, 2] (word64 q wGL)
      = -(4 * q * (q - Ring.inverse q) ^ 4) ∧
    Fp64 [3, 4, 5] (word64 q wGR) + Fm64 [3, 4, 5] (word64 q wGR)
      = (3 * q ^ 2 + 1) * (q - Ring.inverse q) ^ 4 * Ring.inverse q ∧
    Fp64 [0, 1, 2] (word64 q wGpL) + Fm64 [0, 1, 2] (word64 q wGpL)
      = (q ^ 2 + 1) * (3 * q ^ 4 - 2 * q ^ 2 + 1) * (q - Ring.inverse q) ^ 4 * Ring.inverse q ∧
    Fp64 [3, 4, 5] (word64 q wGpR) + Fm64 [3, 4, 5] (word64 q wGpR)
      = -((3 * q ^ 2 + 1) * q ^ 3 * (q - Ring.inverse q) ^ 4) := by
  obtain ⟨u, rfl⟩ := hq
  have ha : algebraMap ℤ[T;T⁻¹] GenericField (Ring.inverse (T 1)) = genericQ⁻¹ := by
    rw [map_ringInverse_of_isUnit _ isUnit_T_one, Ring.inverse_eq_inv']; rfl
  have hq0 := genericQ_ne_zero
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine (sum_eq_of_generic _ _ (-(4 * T 1 * (T 1 - Ring.inverse (T 1)) ^ 4)) ?_ u).trans ?_
    · rw [S_GL _ hq0]
      simp only [map_neg, map_mul, map_pow, map_sub, map_ofNat, ha]; rfl
    · simp only [map_neg, map_mul, map_pow, map_sub, map_ofNat, map_ringInverse_of_isUnit _ isUnit_T_one,
        atUnit_T]
  · refine (sum_eq_of_generic _ _
      ((3 * T 1 ^ 2 + 1) * (T 1 - Ring.inverse (T 1)) ^ 4 * Ring.inverse (T 1)) ?_ u).trans ?_
    · rw [S_GR _ hq0]
      simp only [map_mul, map_pow, map_sub, map_add, map_one, map_ofNat, ha, div_eq_mul_inv]; rfl
    · simp only [map_mul, map_pow, map_sub, map_add, map_one, map_ofNat,
        map_ringInverse_of_isUnit _ isUnit_T_one, atUnit_T]
  · refine (sum_eq_of_generic _ _
      ((T 1 ^ 2 + 1) * (3 * T 1 ^ 4 - 2 * T 1 ^ 2 + 1) * (T 1 - Ring.inverse (T 1)) ^ 4 *
        Ring.inverse (T 1)) ?_ u).trans ?_
    · rw [S_GpL _ hq0]
      simp only [map_mul, map_pow, map_sub, map_add, map_one, map_ofNat, ha, div_eq_mul_inv]; rfl
    · simp only [map_mul, map_pow, map_sub, map_add, map_one, map_ofNat,
        map_ringInverse_of_isUnit _ isUnit_T_one, atUnit_T]
  · refine (sum_eq_of_generic _ _
      (-((3 * T 1 ^ 2 + 1) * T 1 ^ 3 * (T 1 - Ring.inverse (T 1)) ^ 4)) ?_ u).trans ?_
    · rw [S_GpR _ hq0]
      simp only [map_neg, map_mul, map_pow, map_sub, map_add, map_one, map_ofNat, ha]; rfl
    · simp only [map_neg, map_mul, map_pow, map_sub, map_add, map_one, map_ofNat,
        map_ringInverse_of_isUnit _ isUnit_T_one, atUnit_T]

/-- **`q = 1`:** in all four configurations `F(O₊) = 6` and `F(O₋) = −6`. The integers are
checked in `GenericField` and mapped to `R`. -/
theorem at_one {R : Type*} [CommRing R] :
    (Fp64 [0, 1, 2] (word64 (1 : R) wGL) = 6 ∧ Fm64 [0, 1, 2] (word64 (1 : R) wGL) = -6) ∧
    (Fp64 [3, 4, 5] (word64 (1 : R) wGR) = 6 ∧ Fm64 [3, 4, 5] (word64 (1 : R) wGR) = -6) ∧
    (Fp64 [0, 1, 2] (word64 (1 : R) wGpL) = 6 ∧ Fm64 [0, 1, 2] (word64 (1 : R) wGpL) = -6) ∧
    (Fp64 [3, 4, 5] (word64 (1 : R) wGpR) = 6 ∧ Fm64 [3, 4, 5] (word64 (1 : R) wGpR) = -6) := by
  have hinj : Function.Injective (Int.castRingHom GenericField) := by
    have hcomp : Int.castRingHom GenericField =
        (algebraMap ℤ[T;T⁻¹] GenericField).comp LaurentPolynomial.C := Subsingleton.elim _ _
    rw [hcomp]
    exact (IsFractionRing.injective ℤ[T;T⁻¹] GenericField).comp
      (fun a b hab => by
        have h0 := congrArg (atUnit (1 : ℤˣ)) hab
        simpa [LaurentPolynomial.C_eq_algebraMap] using h0)
  have hp : ∀ js w, Fp64 js (word64 (1 : GenericField) w) = 6 → Fp64 js (word64 (1 : R) w) = 6 :=
    fun js w h => by
      have e := Fp64_map (Int.castRingHom GenericField) (isUnit_one (M := ℤ)) js w
      rw [map_one, h] at e
      have z : Fp64 js (word64 (1 : ℤ) w) = 6 := by
        apply hinj; rw [e, map_ofNat]
      have e' := Fp64_map (Int.castRingHom R) (isUnit_one (M := ℤ)) js w
      rwa [map_one, z, map_ofNat, eq_comm] at e'
  have hm : ∀ js w, Fm64 js (word64 (1 : GenericField) w) = -6 → Fm64 js (word64 (1 : R) w) = -6 :=
    fun js w h => by
      have e := Fm64_map (Int.castRingHom GenericField) (isUnit_one (M := ℤ)) js w
      rw [map_one, h] at e
      have z : Fm64 js (word64 (1 : ℤ) w) = -6 := by
        apply hinj; rw [e, map_neg, map_ofNat]
      have e' := Fm64_map (Int.castRingHom R) (isUnit_one (M := ℤ)) js w
      rwa [map_one, z, map_neg, map_ofNat, eq_comm] at e'
  exact ⟨⟨hp _ _ Fp_GL_at_one, hm _ _ Fm_GL_at_one⟩, ⟨hp _ _ Fp_GR_at_one, hm _ _ Fm_GR_at_one⟩,
    ⟨hp _ _ Fp_GpL_at_one, hm _ _ Fm_GpL_at_one⟩, ⟨hp _ _ Fp_GpR_at_one, hm _ _ Fm_GpR_at_one⟩⟩

end QOU.BraidsAndKnots.BondChiralitySixStrand
