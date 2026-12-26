import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# Backing for `rem:reidemeister-action-table`: how each braid move acts on the Markov trace

The trace column of the move table, for the Ocneanu Markov trace on the tower of Hecke algebras
`H_n(q)`, over any commutative ring with `q * qi = 1` and at any Markov parameter `z`. The braid
context `x ⋯ y` around a move is an arbitrary pair of algebra elements, so it covers the images of
all braid words.

* R2, R3 and far commutation: the two sides are the same algebra element.
* Hecke relation: `tr(x σᵢ² y) = (q - qi) tr(x σᵢ y) + tr(x y)`.
* Crossing change: `tr(x σᵢ y) - tr(x σᵢ⁻¹ y) = (q - qi) tr(x y)`.
* Markov I: `tr(g x g⁻¹) = tr(x)` for every unit `g`.
* Markov II, and R1 on a closed braid: `tr(x σₙ) = z tr(x)` and `tr(x σₙ⁻¹) = (z - (q - qi)) tr(x)`.
* Such a trace exists, and it is the only one with parameter `z`.

The sector columns and the volume column of the table are not formalised here.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] quantum-observable-universe/predicted-spectra/reidemeister-action-table.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.BraidMoveTraces

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [CommRing K] {q qi z : K}

/-- The inverse crossing `σᵢ - (q - qi)`. -/
def σInv (K : Type*) [CommRing K] (q qi : K) (n : ℕ) (i : Fin n) : Hecke K q qi n :=
  σ K q qi n i - (q - qi) • 1

theorem σ_mul_σInv (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    σ K q qi n i * σInv K q qi n i = 1 := by
  rw [σInv, mul_sub, σ_quadratic, hqi, one_smul, mul_smul_comm, mul_one, add_sub_cancel_left]

theorem σInv_mul_σ (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    σInv K q qi n i * σ K q qi n i = 1 := by
  rw [σInv, sub_mul, σ_quadratic, hqi, one_smul, smul_mul_assoc, one_mul, add_sub_cancel_left]

/-- **`rem:reidemeister-action-table`, trace column**: a Markov trace with parameter `z` exists and
is unique, and every row of the table holds for it. -/
theorem reidemeister_trace_column (hqi : q * qi = 1) :
    (∃ T : MarkovTraceFamily K q qi z, ∀ (S : MarkovTraceFamily K q qi z) (n : ℕ)
      (x : Hecke K q qi n), S.tr n x = T.tr n x) ∧
    ∀ (T : MarkovTraceFamily K q qi z) (n : ℕ),
    (∀ (x y : Hecke K q qi n) (i : Fin n),
      T.tr n (x * (σ K q qi n i * σInv K q qi n i) * y) = T.tr n (x * y) ∧
      T.tr n (x * (σInv K q qi n i * σ K q qi n i) * y) = T.tr n (x * y)) ∧
    (∀ (x y : Hecke K q qi n) (i : Fin n) (hi : (i : ℕ) + 1 < n),
      T.tr n (x * (σ K q qi n i * σ K q qi n ⟨i + 1, hi⟩ * σ K q qi n i) * y)
        = T.tr n (x * (σ K q qi n ⟨i + 1, hi⟩ * σ K q qi n i * σ K q qi n ⟨i + 1, hi⟩) * y)) ∧
    (∀ (x y : Hecke K q qi n) (i j : Fin n), (j : ℕ) + 2 ≤ i →
      T.tr n (x * (σ K q qi n i * σ K q qi n j) * y)
        = T.tr n (x * (σ K q qi n j * σ K q qi n i) * y)) ∧
    (∀ (x y : Hecke K q qi n) (i : Fin n),
      T.tr n (x * (σ K q qi n i * σ K q qi n i) * y)
        = (q - qi) * T.tr n (x * σ K q qi n i * y) + T.tr n (x * y) ∧
      T.tr n (x * σ K q qi n i * y) - T.tr n (x * σInv K q qi n i * y)
        = (q - qi) * T.tr n (x * y)) ∧
    (∀ (g : (Hecke K q qi n)ˣ) (x : Hecke K q qi n),
      T.tr n (g * x * (g⁻¹ : (Hecke K q qi n)ˣ)) = T.tr n x) ∧
    (∀ x : Hecke K q qi n,
      T.tr (n + 1) (heckeIncl K q qi n x * σ K q qi (n + 1) (Fin.last n)) = z * T.tr n x ∧
      T.tr (n + 1) (heckeIncl K q qi n x * σInv K q qi (n + 1) (Fin.last n))
        = (z - (q - qi)) * T.tr n x) := by
  refine ⟨⟨OcneanuTraceAnyRing.ocneanuTraceFamily q qi z, fun S => markovTrace_unique S _⟩,
    fun T n => ⟨fun x y i => ⟨?_, ?_⟩, fun x y i hi => ?_, fun x y i j h => ?_,
    fun x y i => ⟨?_, ?_⟩, fun g x => ?_, fun x => ⟨T.tr_markov n x, ?_⟩⟩⟩
  · rw [σ_mul_σInv hqi, mul_one]
  · rw [σInv_mul_σ hqi, mul_one]
  · rw [σ_braid]
  · rw [σ_commute K q qi n i j h]
  · rw [σ_quadratic, hqi, one_smul, mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc,
      map_add, map_smul, smul_eq_mul]
  · rw [σInv, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_sub, map_smul,
      smul_eq_mul, sub_sub_cancel]
  · rw [mul_assoc, T.tr_cyclic, mul_assoc, Units.inv_mul, mul_one]
  · rw [σInv, mul_sub, mul_smul_comm, mul_one, map_sub, map_smul, T.tr_markov, T.tr_incl,
      smul_eq_mul]
    ring

end QOU.MassTheory.Backing.BraidMoveTraces
