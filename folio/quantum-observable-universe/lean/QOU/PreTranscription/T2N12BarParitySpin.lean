import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# N12 bar parity versus spin on the two-strand Hecke carriers `σ^{2n}`

Ring-first (`CommRing`, no division, no `Field`, no `Matrix`, no `ℝ`).

* Section 1: on the pair model of `k_q = k[x]/(x² − δx + 1)` with deck `(a,b) ↦ (a+δb, −b)`,
  deck-fixed means `2b = 0 ∧ δb = 0` (descends to the vacuum ring when `2` is regular), and
  deck-anti-fixed means `2a + δb = 0`, i.e. a `k`-multiple of `h = (−δ, 2)` when `2` is a unit.
* Section 2: in a commutative ring with `q qi = 1`, `s² = h s + 1`, `si = s − h`,
  `eps = 2s − h`, the cleared channel elements `pp = s + qi` (eigenvalue `q`) and
  `pm = q − s` (cup–cap, eigenvalue `−qi`), for every `n`:
  `s^{2n} + si^{2n} = q^{2n} + qi^{2n}` (identity component, bar-even) and
  `s^{2n} − si^{2n} = h · W_n(δ) · eps` (channel-sign component, odd multiple of `h`);
  for odd carriers the roles swap.
* Section 3: under any bar ring endomorphism (`q ↔ qi`, `s ↦ si`) both channel elements
  `pp` (triplet) and `pm` (singlet cup–cap) are bar-fixed, so bar parity is the deck parity of
  the channel coefficients and is independent of the channel (spin) label; the singlet
  projection of the bar-odd carrier part is nonzero-in-form `(qi^{2n} − q^{2n}) pm`.
* Section 4: deck split of the cleared Ocneanu trace `M_{2n}`.
-/

namespace QOU.PreTranscription.T2N12BarParitySpin

/-! ## Section 1: deck parity on scalars, pair model of `k_q` -/

section Pair
variable {K : Type*} [CommRing K]

/-- Deck on the pair model `(a, b) = a + b x` of `K[x]/(x² − δx + 1)`. -/
def deckP (δ : K) (u : K × K) : K × K := (u.1 + δ * u.2, -u.2)

/-- `h = x − x⁻¹ = (0,1) − (δ,−1) = (−δ, 2)`. -/
def hP (δ : K) : K × K := (-δ, 2)

theorem deckP_involutive (δ : K) (u : K × K) : deckP δ (deckP δ u) = u := by
  obtain ⟨a, b⟩ := u; simp only [deckP, Prod.mk.injEq]; constructor <;> ring

/-- Deck-fixed elements: `2b = 0` and `δb = 0`; with `2` regular they are the vacuum scalars. -/
theorem deckP_fixed_iff (δ : K) (a b : K) :
    deckP δ (a, b) = (a, b) ↔ (δ * b = 0 ∧ 2 * b = 0) := by
  simp only [deckP, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination h1, by linear_combination -h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination h1, by linear_combination -h2⟩

theorem deckP_fixed_descends (δ : K) (hreg : ∀ z : K, 2 * z = 0 → z = 0) (a b : K)
    (hfix : deckP δ (a, b) = (a, b)) : b = 0 :=
  hreg b ((deckP_fixed_iff δ a b).1 hfix).2

/-- Deck-anti-fixed elements: `2a + δb = 0`. -/
theorem deckP_antifixed_iff (δ : K) (a b : K) :
    deckP δ (a, b) = (-a, -b) ↔ 2 * a + δ * b = 0 := by
  simp only [deckP, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, -⟩; linear_combination h1
  · intro h; exact ⟨by linear_combination h, trivial⟩

/-- `c · h` is deck-anti-fixed for every vacuum scalar `c`. -/
theorem smul_hP_antifixed (δ c : K) :
    deckP δ (c * (hP δ).1, c * (hP δ).2) = (-(c * (hP δ).1), -(c * (hP δ).2)) := by
  rw [deckP_antifixed_iff]; simp only [hP]; ring

/-- With `2` a unit (`2t = 1`), every deck-anti-fixed element is `(t b) · h`. -/
theorem antifixed_eq_smul_hP (δ t : K) (ht : 2 * t = 1) (a b : K)
    (hanti : deckP δ (a, b) = (-a, -b)) :
    (a, b) = ((t * b) * (hP δ).1, (t * b) * (hP δ).2) := by
  have h := (deckP_antifixed_iff δ a b).1 hanti
  simp only [hP, Prod.mk.injEq]
  constructor
  · linear_combination t * h - a * ht
  · linear_combination -b * ht

end Pair

/-! ## Section 2: bar parts of the carriers `s^m` for all `m` -/

section Carrier
variable {R : Type*} [CommRing R]

/-- Two-step recurrence for power sums/differences of a pair with `a b = 1`. -/
theorem pow_add_two_sum (a b : R) (hab : a * b = 1) (n : ℕ) :
    a ^ (n + 2) + b ^ (n + 2) = (a + b) * (a ^ (n + 1) + b ^ (n + 1)) - (a ^ n + b ^ n) := by
  linear_combination (-(a ^ n) - b ^ n) * hab

theorem pow_add_two_diff (a b : R) (hab : a * b = 1) (n : ℕ) :
    a ^ (n + 2) - b ^ (n + 2) = (a + b) * (a ^ (n + 1) - b ^ (n + 1)) - (a ^ n - b ^ n) := by
  linear_combination (b ^ n - a ^ n) * hab

/-- `W_n(δ) = U_{2n}(δ)/δ = u_n(δ² − 2)`, with `u_n` the canonical `chebU`: `W₀ = 0, W₁ = 1,
W_{n+2} = (δ² − 2) W_{n+1} − W_n`, in `ℤ[δ]`. -/
def evenU (δ : R) (n : ℕ) : R := T2VacuumAetherHypothesisStrata.chebU (δ ^ 2 - 2) n

@[simp] theorem evenU_zero (δ : R) : evenU δ 0 = 0 := rfl
@[simp] theorem evenU_one (δ : R) : evenU δ 1 = 1 := rfl
theorem evenU_add_two (δ : R) (n : ℕ) :
    evenU δ (n + 2) = (δ ^ 2 - 2) * evenU δ (n + 1) - evenU δ n := rfl

variable {q qi s : R}

theorem s_mul_si (hs : s ^ 2 = (q - qi) * s + 1) : s * (s - (q - qi)) = 1 := by
  linear_combination hs

theorem sq_sum (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    s ^ 2 * (s - (q - qi)) ^ 2 = 1 ∧ (q ^ 2) * (qi ^ 2) = 1 ∧
    s ^ 2 + (s - (q - qi)) ^ 2 = q ^ 2 + qi ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · have := s_mul_si hs
    calc s ^ 2 * (s - (q - qi)) ^ 2 = (s * (s - (q - qi))) ^ 2 := by ring
      _ = 1 := by rw [this]; ring
  · calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; ring
  · linear_combination 2 * hs - 2 * hq

/-- `eps = 2s − h` squares to `δ²`. -/
theorem eps_sq (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    (2 * s - (q - qi)) ^ 2 = (q + qi) ^ 2 := by
  linear_combination 4 * hs - 4 * hq

/-- **Bar-even part of every even carrier is a vacuum scalar times `1`:**
`s^{2n} + si^{2n} = q^{2n} + qi^{2n}` for all `n`. -/
theorem even_carrier_bar_even_part (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    ∀ n : ℕ, s ^ (2 * n) + (s - (q - qi)) ^ (2 * n) = q ^ (2 * n) + qi ^ (2 * n) := by
  obtain ⟨h1, h2, h3⟩ := sq_sum hq hs
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => ring
    | 1, _ => simpa using h3
    | m + 2, ih =>
      have e1 := pow_add_two_sum (s ^ 2) ((s - (q - qi)) ^ 2) h1 m
      have e2 := pow_add_two_sum (q ^ 2) (qi ^ 2) h2 m
      simp only [← pow_mul] at e1 e2
      rw [show 2 * (m + 2) = 2 * (m + 2) from rfl, e1, e2, h3, ih m (by omega),
        ih (m + 1) (by omega)]

/-- **Bar-odd part of every even carrier is an odd multiple of `h` times the bar-fixed `eps`:**
`s^{2n} − si^{2n} = h · W_n(δ) · eps`, with `W_n ∈ ℤ[δ]`, and
`q^{2n} − qi^{2n} = h · δ · W_n(δ)`. -/
theorem even_carrier_bar_odd_part (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    ∀ n : ℕ,
      s ^ (2 * n) - (s - (q - qi)) ^ (2 * n) =
          (q - qi) * evenU (q + qi) n * (2 * s - (q - qi)) ∧
      q ^ (2 * n) - qi ^ (2 * n) = (q - qi) * (q + qi) * evenU (q + qi) n := by
  obtain ⟨h1, h2, h3⟩ := sq_sum hq hs
  have hX : q ^ 2 + qi ^ 2 = (q + qi) ^ 2 - 2 := by linear_combination -2 * hq
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp
    | 1, _ =>
      simp only [evenU_one, mul_one]
      exact ⟨by ring, by ring⟩
    | m + 2, ih =>
      have e1 := pow_add_two_diff (s ^ 2) ((s - (q - qi)) ^ 2) h1 m
      have e2 := pow_add_two_diff (q ^ 2) (qi ^ 2) h2 m
      simp only [← pow_mul] at e1 e2
      obtain ⟨a1, b1⟩ := ih (m + 1) (by omega)
      obtain ⟨a0, b0⟩ := ih m (by omega)
      refine ⟨?_, ?_⟩
      · rw [e1, h3, a1, a0, hX, evenU_add_two]; ring
      · rw [e2, b1, b0, hX, evenU_add_two]; ring

/-- **Odd carriers swap the roles:** for `s^{2n+1}` the bar-even part is a vacuum scalar times
`eps` and the bar-odd part is `h` times a vacuum scalar (times `1`). Cleared by `2`. -/
theorem odd_carrier_bar_parts (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) (n : ℕ) :
    2 * (s ^ (2 * n + 1) + (s - (q - qi)) ^ (2 * n + 1)) =
        (2 * s - (q - qi)) *
          ((q ^ (2 * n) + qi ^ (2 * n)) + (q - qi) ^ 2 * evenU (q + qi) n) ∧
    2 * (s ^ (2 * n + 1) - (s - (q - qi)) ^ (2 * n + 1)) =
        (q - qi) * ((q ^ (2 * n) + qi ^ (2 * n)) + (q + qi) ^ 2 * evenU (q + qi) n) := by
  have E := even_carrier_bar_even_part hq hs n
  have O := (even_carrier_bar_odd_part hq hs n).1
  have e2 := eps_sq hq hs
  constructor
  · linear_combination (s + (s - (q - qi))) * E + (s - (s - (q - qi))) * O
  · linear_combination (s - (s - (q - qi))) * E + (s + (s - (q - qi))) * O +
      (q - qi) * evenU (q + qi) n * e2

end Carrier

/-! ## Section 3: channels are bar-fixed; bar parity is independent of spin channel -/

section Channels
variable {R : Type*} [CommRing R] {q qi s : R}

/-- Cleared channel elements: `pp = s + qi` (`s`-eigenvalue `q`, symmetric/triplet),
`pm = q − s` (cup–cap, `s`-eigenvalue `−qi`, singlet). -/
theorem channel_algebra (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    (s + qi) + (q - s) = q + qi ∧
    (s + qi) - (q - s) = 2 * s - (q - qi) ∧
    (s + qi) * (q - s) = 0 ∧
    s * (s + qi) = q * (s + qi) ∧
    s * (q - s) = -qi * (q - s) ∧
    (q + qi) * s = q * (s + qi) - qi * (q - s) := by
  refine ⟨by ring, by ring, ?_, ?_, ?_, ?_⟩
  · linear_combination -hs + hq
  · linear_combination hs - hq
  · linear_combination -hs + hq
  · ring

/-- Channel decomposition of the even carrier: `δ s^{2n} = q^{2n} pp + qi^{2n} pm`. -/
theorem carrier_channels (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) (n : ℕ) :
    (q + qi) * s ^ n = q ^ n * (s + qi) + (-qi) ^ n * (q - s) := by
  obtain ⟨-, -, -, hp, hm, -⟩ := channel_algebra hq hs
  induction n with
  | zero => ring
  | succ k ih =>
    calc (q + qi) * s ^ (k + 1) = s * ((q + qi) * s ^ k) := by ring
      _ = s * (q ^ k * (s + qi) + (-qi) ^ k * (q - s)) := by rw [ih]
      _ = q ^ k * (s * (s + qi)) + (-qi) ^ k * (s * (q - s)) := by ring
      _ = _ := by rw [hp, hm]; ring

/-- **Both spin channels are bar-fixed** under any ring hom `bar` with `bar q = qi`,
`bar qi = q`, `bar s = s − (q − qi)`; so is `eps`. Hence `bar (c₊ pp + c₋ pm) =
bar c₊ · pp + bar c₋ · pm`: bar parity is the deck parity of channel coefficients. -/
theorem channels_bar_fixed (bar : R →+* R) (hbq : bar q = qi) (hbqi : bar qi = q)
    (hbs : bar s = s - (q - qi)) :
    bar (s + qi) = s + qi ∧ bar (q - s) = q - s ∧
    bar (2 * s - (q - qi)) = 2 * s - (q - qi) ∧
    ∀ cp cm : R, bar (cp * (s + qi) + cm * (q - s)) =
      bar cp * (s + qi) + bar cm * (q - s) := by
  have A : bar (s + qi) = s + qi := by rw [map_add, hbs, hbqi]; ring
  have B : bar (q - s) = q - s := by rw [map_sub, hbs, hbq]; ring
  refine ⟨A, B, ?_, ?_⟩
  · rw [map_sub, map_mul, hbs, map_sub, hbq, hbqi, map_ofNat]; ring
  · intro cp cm; rw [map_add, map_mul, map_mul, A, B]

/-- In each spin channel both bar parities occur: `h·pp`, `h·pm` are bar-odd while
`pp`, `pm` are bar-even. -/
theorem both_parities_in_each_channel (bar : R →+* R) (hbq : bar q = qi) (hbqi : bar qi = q)
    (hbs : bar s = s - (q - qi)) :
    bar ((q - qi) * (s + qi)) = -((q - qi) * (s + qi)) ∧
    bar ((q - qi) * (q - s)) = -((q - qi) * (q - s)) := by
  obtain ⟨A, B, -, -⟩ := channels_bar_fixed bar hbq hbqi hbs
  constructor
  · rw [map_mul, A, map_sub, hbq, hbqi]; ring
  · rw [map_mul, B, map_sub, hbq, hbqi]; ring

/-- **Singlet (cup–cap) projection of the carrier parts:** the bar-even part projects to
`(q^{2n} + qi^{2n}) pm` and the bar-odd part to `(qi^{2n} − q^{2n}) pm`; the triplet projection
gets `(q^{2n} ± qi^{2n}) pp`. Neither half of `σ^{2n}` lies in a single spin channel. -/
theorem channel_projections_of_bar_parts (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1)
    (n : ℕ) :
    (q - s) * (s ^ (2 * n) + (s - (q - qi)) ^ (2 * n)) =
        (q ^ (2 * n) + qi ^ (2 * n)) * (q - s) ∧
    (q - s) * (s ^ (2 * n) - (s - (q - qi)) ^ (2 * n)) =
        (qi ^ (2 * n) - q ^ (2 * n)) * (q - s) ∧
    (s + qi) * (s ^ (2 * n) - (s - (q - qi)) ^ (2 * n)) =
        (q ^ (2 * n) - qi ^ (2 * n)) * (s + qi) := by
  have E := even_carrier_bar_even_part hq hs n
  obtain ⟨O, Oq⟩ := even_carrier_bar_odd_part hq hs n
  obtain ⟨-, hdiff, hpm, -, -, -⟩ := channel_algebra hq hs
  refine ⟨by rw [E]; ring, ?_, ?_⟩
  · rw [O]
    have : (q - s) * (2 * s - (q - qi)) = -(q + qi) * (q - s) := by
      linear_combination (-2 : R) * hs + 2 * hq
    linear_combination (q - qi) * evenU (q + qi) n * this + (q - s) * Oq
  · rw [O]
    have : (s + qi) * (2 * s - (q - qi)) = (q + qi) * (s + qi) := by
      linear_combination (2 : R) * hs - 2 * hq
    linear_combination (q - qi) * evenU (q + qi) n * this - (s + qi) * Oq

end Channels

/-! ## Section 4: deck split of the cleared Ocneanu trace and the Plancherel step -/

section Traces
variable {R : Type*} [CommRing R]

/-- Corpus definition `ocneanuTwoRowCleared n q qi = (q² + 1 + qi²) q^{2n} + qi^{2n}`. -/
def ocn (n : ℕ) (q qi : R) : R := (q ^ 2 + 1 + qi ^ 2) * q ^ (2 * n) + qi ^ (2 * n)

/-- `M_{2n}` is not deck-invariant: its deck-even part is `δ² (q^{2n} + qi^{2n})` and its deck-odd
part `(δ² − 2)(q^{2n} − qi^{2n}) = (δ² − 2) h δ W_n` (both cleared by 2). -/
theorem ocn_deck_split (q qi : R) (hq : q * qi = 1) (n : ℕ) :
    ocn n q qi + ocn n qi q = (q + qi) ^ 2 * (q ^ (2 * n) + qi ^ (2 * n)) ∧
    ocn n q qi - ocn n qi q = ((q + qi) ^ 2 - 2) * (q ^ (2 * n) - qi ^ (2 * n)) := by
  simp only [ocn]
  constructor
  · linear_combination (-2 : R) * (q ^ (2 * n) + qi ^ (2 * n)) * hq
  · linear_combination (-2 : R) * (q ^ (2 * n) - qi ^ (2 * n)) * hq

end Traces

end QOU.PreTranscription.T2N12BarParitySpin

open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms even_carrier_bar_odd_part
open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms odd_carrier_bar_parts
open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms channel_projections_of_bar_parts
open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms channels_bar_fixed
open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms antifixed_eq_smul_hP
open QOU.PreTranscription.T2N12BarParitySpin in
#print axioms ocn_deck_split
