import QOU.StandardModel.CubicalMinimalSurface

set_option autoImplicit false

/-!
# The string tension survives the full character expansion (S6, epic `qou-f2xg`)

`QOU.StandardModel.ColourStringTensionValuation` weights every plaquette of a surface by the same
`u`. In the real strong-coupling (character) expansion, each plaquette of a surface carries its own
colour channel `λ`, with weight `c_λ = s^{k(λ)}`. Here `k = twistExp3` is the SU(3) twist exponent
and `s = q⁻¹`. A surface `S` with colouring `col` then contributes `w · s^{∑_{p ∈ S} k(col p)}`.

This file proves that the `s`-adic order of such a sum is exactly `8 · Rt · Rx`, whenever the
coloured surfaces span the rectangle, every plaquette carries a non-singlet channel, and the
leading coefficient is nonzero. Here `8` is the fundamental's exponent. The proof combines:
* `eight_le_twistExp3`: every non-singlet channel has exponent at least `8`;
* `flat_le_card` (`CubicalMinimalSurface`): a spanning surface has at least `Rt · Rx` plaquettes,
  over any coefficient ring;
* `twistExp3_eq_eight_iff`: exponent exactly `8` means the fundamental `(1,0)` or the
  antifundamental `(0,1)`.

So the leading term comes only from the flat disc with every plaquette in a fundamental or
antifundamental channel, and higher channels only add higher orders. The string tension in `s`-adic
units is `8` per plaquette to every order of the character expansion. With `s = q⁻¹` this is
`8 · Rt · Rx` orders of `q⁻¹`.

## Tier and hypotheses

Tier *standard* (strong-coupling character expansion, Drouffe–Zuber, Phys. Rep. 102 (1983) 1, § 3).
The twist plaquette weight is a modelling choice (q-deformed Yang–Mills, Aganagic–Ooguri–Saulina–Vafa
2005). The paper's own confinement level is read from Wedderburn block energies `E(λ, q)`
(`def:confinement-level`). Identifying `E(λ, q)` with the twist exponent is an open bridge,
recorded in the gap map. The nonzero leading coefficient is a hypothesis
(`hlead`); it fails exactly when the fundamental and antifundamental flat discs cancel.
-/

namespace QOU.StandardModel.ColourCharacterExpansionOrder

open Polynomial Finset
open QOU.StandardModel.ColourWilsonLoopAreaLaw (twistExp3)
open QOU.StandardModel.ColourScreeningTriality (eight_le_twistExp3)

/-- Exponent `8` exactly picks out the fundamental and the antifundamental. -/
theorem twistExp3_eq_eight_iff (a b : ℕ) :
    twistExp3 a b = 8 ↔ (a = 1 ∧ b = 0) ∨ (a = 0 ∧ b = 1) := by
  constructor
  · intro h
    unfold twistExp3 at h
    have ha : a ≤ 1 := by nlinarith [Nat.zero_le (a * b), Nat.zero_le (b ^ 2), Nat.zero_le b]
    have hb : b ≤ 1 := by nlinarith [Nat.zero_le (a * b), Nat.zero_le (a ^ 2), Nat.zero_le a]
    interval_cases a <;> interval_cases b <;> simp_all
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> rfl

/-- **Exact order of a weighted monomial sum.** If every exponent is at least `E`, and the
coefficients of the exponent-`E` terms add up to a nonzero number, then the order is `E`. -/
theorem natTrailingDegree_weighted_sum {K ι : Type*} [CommRing K] (F : Finset ι) (w : ι → K)
    (e : ι → ℕ) (E : ℕ) (hge : ∀ i ∈ F, E ≤ e i)
    (hlead : ∑ i ∈ F.filter (fun i => e i = E), w i ≠ 0) :
    (∑ i ∈ F, C (w i) * X ^ e i).natTrailingDegree = E := by
  have hcoeff : (∑ i ∈ F, C (w i) * X ^ e i).coeff E = ∑ i ∈ F.filter (fun i => e i = E), w i := by
    rw [finset_sum_coeff, Finset.sum_filter]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [coeff_C_mul_X_pow]
    by_cases h : e i = E
    · rw [if_pos h.symm, if_pos h]
    · rw [if_neg (Ne.symm h), if_neg h]
  have hne : (∑ i ∈ F, C (w i) * X ^ e i).coeff E ≠ 0 := by rw [hcoeff]; exact hlead
  have hp : (∑ i ∈ F, C (w i) * X ^ e i) ≠ 0 := fun h => hne (by rw [h, coeff_zero])
  refine le_antisymm (natTrailingDegree_le_of_ne_zero hne) (le_natTrailingDegree hp fun m hm => ?_)
  rw [finset_sum_coeff]
  refine Finset.sum_eq_zero fun i hi => ?_
  rw [coeff_C_mul_X_pow, if_neg]
  exact fun h => absurd (hge i hi) (by omega)

/-- The `s`-exponent of a coloured surface: the sum of the twist exponents of its plaquettes. -/
def colourExp {α : Type*} (supp : Finset α) (col : α → ℕ × ℕ) : ℕ :=
  ∑ p ∈ supp, twistExp3 (col p).1 (col p).2

/-- A non-singlet colouring costs at least `8` per plaquette. -/
theorem eight_mul_card_le_colourExp {α : Type*} (supp : Finset α) (col : α → ℕ × ℕ)
    (hns : ∀ p ∈ supp, col p ≠ (0, 0)) : 8 * supp.card ≤ colourExp supp col := by
  rw [colourExp, mul_comm, ← smul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_le_sum fun p hp => eight_le_twistExp3 _ _ fun h => hns p hp ?_
  exact Prod.ext h.1 h.2

open QOU.StandardModel.CubicalMinimalSurface

variable {T D R : Type*} [AddCommGroup T] [DecidableEq T] [DecidableEq D] [CommRing R]
  [Nontrivial R] (ε : D → T)

omit [DecidableEq T] [DecidableEq D] in
/-- **The string tension survives the character expansion.** Take a finite family of coloured
spanning surfaces `(S i, col i)` over any coefficient ring `R` (oriented, any dimension), every
plaquette in a non-singlet SU(3) channel, with weights `w i`. If the flat-disc fundamental and
antifundamental terms do not cancel, the `s`-adic order of
`W = ∑ w i · s^{∑_p twistExp3 (col i p)}` is exactly `8 · Rt · Rx`. -/
theorem character_expansion_order {K ι : Type*} [CommRing K] {Rt Rx : ℕ} (F : Finset ι)
    (S : ι → Plaq T D →₀ R) (col : ι → Plaq T D → ℕ × ℕ) (w : ι → K)
    (hspan : ∀ i ∈ F, Spans ε Rt Rx (S i))
    (hns : ∀ i ∈ F, ∀ p ∈ (S i).support, col i p ≠ (0, 0))
    (hlead : ∑ i ∈ F.filter (fun i => colourExp (S i).support (col i) = 8 * (Rt * Rx)), w i ≠ 0) :
    (∑ i ∈ F, C (w i) * X ^ colourExp (S i).support (col i)).natTrailingDegree =
      8 * (Rt * Rx) := by
  refine natTrailingDegree_weighted_sum F w _ _ (fun i hi => ?_) hlead
  calc 8 * (Rt * Rx) ≤ 8 * (S i).support.card :=
        Nat.mul_le_mul_left 8 (flat_le_card ε (hspan i hi)).2
    _ ≤ colourExp (S i).support (col i) := eight_mul_card_le_colourExp _ _ (hns i hi)

/-- **Only the flat disc, coloured fundamental or antifundamental, reaches the leading order.** -/
theorem leading_terms_are_flat_fundamental {Rt Rx : ℕ} (S : Plaq T D →₀ R)
    (col : Plaq T D → ℕ × ℕ) (hspan : Spans ε Rt Rx S)
    (hns : ∀ p ∈ S.support, col p ≠ (0, 0))
    (hmin : colourExp S.support col = 8 * (Rt * Rx)) :
    S = flatSurface Rt Rx ∧ ∀ p ∈ S.support, col p = (1, 0) ∨ col p = (0, 1) := by
  have hcard := (flat_le_card ε hspan).2
  have hlow := eight_mul_card_le_colourExp S.support col hns
  have hc : S.support.card = Rt * Rx := by omega
  refine ⟨eq_flat_of_card ε hspan hc, fun p hp => ?_⟩
  -- every plaquette is at exactly 8, otherwise the sum would exceed 8 · #S
  have hall : ∀ q ∈ S.support, twistExp3 (col q).1 (col q).2 = 8 := by
    by_contra hne
    push_neg at hne
    obtain ⟨q, hq, hq8⟩ := hne
    have hgt : 8 < twistExp3 (col q).1 (col q).2 :=
      lt_of_le_of_ne (eight_le_twistExp3 _ _ fun h => hns q hq (Prod.ext h.1 h.2)) (Ne.symm hq8)
    have hlt : 8 * S.support.card < colourExp S.support col := by
      rw [colourExp, mul_comm, ← smul_eq_mul, ← Finset.sum_const]
      exact Finset.sum_lt_sum
        (fun r hr => eight_le_twistExp3 _ _ fun h => hns r hr (Prod.ext h.1 h.2)) ⟨q, hq, hgt⟩
    omega
  rcases (twistExp3_eq_eight_iff _ _).mp (hall p hp) with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact Or.inl (Prod.ext h1 h2)
  · exact Or.inr (Prod.ext h1 h2)

/-- **When the leading colourings cannot cancel.** If the `N` leading terms all carry the same
weight `w` and `N • w ≠ 0` in `K`, the leading coefficient is nonzero. Over `ℤ`, or any ring of
characteristic zero with no zero divisors, this needs only `w ≠ 0` and `N ≥ 1`. -/
theorem lead_ne_zero_of_uniform {K ι : Type*} [CommRing K] (F : Finset ι) (P : ι → Prop)
    [DecidablePred P] (w : ι → K) (w₀ : K) (hw : ∀ i ∈ F.filter P, w i = w₀)
    (hN : (F.filter P).card • w₀ ≠ 0) : ∑ i ∈ F.filter P, w i ≠ 0 := by
  rwa [Finset.sum_congr rfl hw, Finset.sum_const]

/-- In characteristic `2`, the `2 ^ A` fundamental/antifundamental colourings of the flat disc
(`A ≥ 1` plaquettes) with a common weight do cancel: `2 ^ A • w₀ = 0`. So `hlead` is a real
hypothesis over `ZMod 2`, and the order there can exceed `8 · Rt · Rx`. -/
theorem two_pow_smul_eq_zero_char_two {K : Type*} [CommRing K] [CharP K 2] (A : ℕ) (hA : 1 ≤ A)
    (w₀ : K) : (2 ^ A) • w₀ = 0 := by
  obtain ⟨B, rfl⟩ : ∃ B, A = B + 1 := ⟨A - 1, by omega⟩
  have h2 : (2 : K) = 0 := by exact_mod_cast CharP.cast_eq_zero K 2
  rw [nsmul_eq_mul, Nat.cast_pow, Nat.cast_ofNat, h2, zero_pow (by omega), zero_mul]

end QOU.StandardModel.ColourCharacterExpansionOrder
