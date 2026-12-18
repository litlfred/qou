import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading

set_option autoImplicit false

/-!
# Wilson-loop area law from orthogonal central idempotents (S6, epic `qou-f2xg`)

The earlier plaquette area law (`qou-1jqd`,
`QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading`) *assumes* the sewing rule:
it sets the cross-channel overlap to `0` by hand (`sewTwoPlaquettes uPlaq 0`). The strong-CP
file (`QOU.Core.StrongCPWritheCancellationAndStringTension.markovAreaDecay`) proves decay only
for the Markov weight `z ^ A`, which is not the expectation of a Wilson loop.

This file **derives** the Wilson-loop area law for a surface state sum. The input is the
structure that any semisimple plaquette algebra has on its centre (class functions): a complete
family of orthogonal idempotents `e λ`, one per irreducible channel `λ`. Gluing two plaquettes
along an internal link is the product in the centre (Migdal 1975; Witten 1991 §2;
Buffenoir–Roche 1995 for the quantum-group lattice version). We prove:

1. `plaquetteWeight_pow`: the `A`-plaquette disc amplitude of the weight `w = Σ c λ • e λ`
   is `Σ (c λ)^A • e λ`. The vanishing of cross channels is a theorem here, not an input.
2. `wilson_area_law`: for a Wilson functional that picks the dual channel `σ` with dimension `d`,
   `⟨W⟩(A) = d * (c σ)^A`. There is no perimeter factor.
3. `wilson_agrees_with_plaquette_tiling`: this is exactly the `qou-1jqd` tiling
   `d * wilsonRectAreaExpectation (c σ) Rt Rx`, so that file's sewing assumption is now derived.
4. `wilson_creutz_ratio`: the cleared Creutz ratio equals `c σ` exactly (string tension
   `-log (c σ)`, a label only; no logarithm is taken in this file).
5. `wilson_strict_area_decay`: in an ordered ring with `0 < s < 1` (`s = q⁻¹`, `q > 1`) and the
   twist weight `c λ = s ^ k λ`, any channel with `k σ ≠ 0` has strictly decreasing `⟨W⟩(A)`.
6. SU(3)_q twist exponents `twistExp3 a b = 3⟨λ, λ + 2ρ⟩ = 2(a² + ab + b² + 3a + 3b)` for the
   highest weight `(a, b)`: singlet `0`, fundamental `8`, adjoint `18`, decuplet `36`
   (S3's octet `q⁶`, decuplet `q¹²`, in units of `t = q^{1/3}`). Only the singlet has exponent `0`
   (`twistExp3_eq_zero_iff`), so every non-singlet loop confines; Casimir scaling
   `(c fund)^18 = (c adj)^8`; and `3 ∣ twistExp3 a b ↔ a ≡ b (mod 3)` (triality zero), so the
   `ℤ/3` twist ambiguity left by Kazhdan–Wenzl touches only triality-non-zero loops.

## Tier and hypotheses

* Items 1–4 are tier *standard*: true for any compact group or semisimple ribbon category
  (2D Yang–Mills is exactly solvable this way). They are not evidence for the framework.
* The colour category itself rests on Carl's Dec 4 ruling: the colour `W` with `Λ³W ≅ 𝟙` is a
  **named hypothesis** (S3, PR #11305). Nothing here constructs `W`; the idempotents are its
  centre data. The twist plaquette weight `c λ = θ_λ⁻¹` is the q-deformed 2D Yang–Mills weight
  (Aganagic–Ooguri–Saulina–Vafa 2005); it is a modelling choice, recorded as such.
* Vacuity trap (S3 lead iii): at a root of unity (convention D) quantum dimensions of colour
  singlets can vanish, and then `⟨W⟩ ≡ 0` says nothing. The ordered statements assume `0 < d`,
  which holds at generic `q > 1` (`[3]_q > 0`).
* This is a **two-dimensional** (surface) area law. In four dimensions it is only the leading
  strong-coupling term; the 4D statement stays open.

Ring-first: no field, no division, no `Matrix`, no `Classical`, no transcendental functions.
-/

namespace QOU.StandardModel.ColourWilsonLoopAreaLaw

open Finset
open QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading (wilsonRectAreaExpectation
  wilsonRectAreaExpectation_eq_pow_area rectArea)

section Centre

variable {R Z ι : Type*} [CommRing R] [CommRing Z] [Algebra R Z] [Fintype ι] [DecidableEq ι]

/-- Centre (class-function) data of a semisimple plaquette algebra: a complete family of
orthogonal idempotents, one per irreducible channel. -/
structure CentralIdempotents (Z ι : Type*) [CommRing Z] [Fintype ι] [DecidableEq ι] where
  /-- The central idempotent of channel `λ`. -/
  e : ι → Z
  /-- Orthogonality: `e λ * e μ = δ_{λμ} e λ`. -/
  orth : ∀ i j, e i * e j = if i = j then e i else 0
  /-- Completeness: the idempotents sum to `1`. -/
  complete : ∑ i, e i = 1

/-- The plaquette Boltzmann weight `w = Σ c λ • e λ` as a central element. -/
def plaquetteWeight (E : CentralIdempotents Z ι) (c : ι → R) : Z :=
  ∑ i, c i • E.e i

/-- Diagonal multiplication in the idempotent basis: cross channels cancel. -/
theorem diag_mul (E : CentralIdempotents Z ι) (a b : ι → R) :
    (∑ i, a i • E.e i) * (∑ j, b j • E.e j) = ∑ i, (a i * b i) • E.e i := by
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h : ∀ j, (a i • E.e i) * (b j • E.e j) = if i = j then (a i * b i) • E.e i else 0 := by
    intro j
    rw [smul_mul_smul_comm, E.orth i j]
    split_ifs with hij
    · subst hij; rfl
    · simp
  simp only [h, Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- **Disc amplitude.** Gluing `A` plaquettes gives `Σ (c λ)^A • e λ`. -/
theorem plaquetteWeight_pow (E : CentralIdempotents Z ι) (c : ι → R) (A : ℕ) :
    plaquetteWeight E c ^ A = ∑ i, (c i ^ A) • E.e i := by
  induction A with
  | zero =>
    simp only [pow_zero, one_smul, E.complete]
  | succ n ih =>
    rw [pow_succ, ih, plaquetteWeight, diag_mul]
    simp only [pow_succ]

/-- Gluing two discs along their common boundary is the product of their amplitudes. -/
theorem disc_gluing (E : CentralIdempotents Z ι) (c : ι → R) (A₁ A₂ : ℕ) :
    plaquetteWeight E c ^ (A₁ + A₂) = plaquetteWeight E c ^ A₁ * plaquetteWeight E c ^ A₂ :=
  pow_add _ _ _

/-- A Wilson functional for the loop in channel `ρ`: it pairs with the dual channel `σ = ρ̄`
with value `d` (the dimension of `ρ`) and kills every other channel. -/
def IsWilsonFunctional (E : CentralIdempotents Z ι) (ω : Z →+ R) (σ : ι) (d : R) : Prop :=
  (∀ (r : R) (z : Z), ω (r • z) = r * ω z) ∧ ∀ i, ω (E.e i) = if i = σ then d else 0

/-- **Wilson-loop area law.** `⟨W⟩(A) = d * (c σ)^A`, with no perimeter factor. -/
theorem wilson_area_law (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R) (σ : ι) (d : R)
    (hω : IsWilsonFunctional E ω σ d) (A : ℕ) :
    ω (plaquetteWeight E c ^ A) = d * c σ ^ A := by
  rw [plaquetteWeight_pow, map_sum, Finset.sum_eq_single σ]
  · rw [hω.1, hω.2, if_pos rfl, mul_comm]
  · intro b _ hb
    rw [hω.1, hω.2, if_neg hb, mul_zero]
  · intro h
    exact absurd (Finset.mem_univ σ) h

/-- The derived area law agrees with the `qou-1jqd` rectangular tiling, whose sewing rule
(`crossOverlap = 0`) is therefore a consequence of orthogonality rather than an assumption. -/
theorem wilson_agrees_with_plaquette_tiling (E : CentralIdempotents Z ι) (c : ι → R)
    (ω : Z →+ R) (σ : ι) (d : R) (hω : IsWilsonFunctional E ω σ d) (Rt Rx : ℕ) :
    ω (plaquetteWeight E c ^ (Rt * Rx)) = d * wilsonRectAreaExpectation (c σ) Rt Rx := by
  rw [wilson_area_law E c ω σ d hω, wilsonRectAreaExpectation_eq_pow_area, rectArea]

/-- Rectangular Wilson loop `W(Rt, Rx)`. -/
def wilsonRect (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R) (Rt Rx : ℕ) : R :=
  ω (plaquetteWeight E c ^ (Rt * Rx))

/-- **Creutz ratio.** `W(n+1,n+1) W(n,n) = c σ · W(n+1,n) W(n,n+1)`: the cleared Creutz ratio is
exactly the dual-channel weight. -/
theorem wilson_creutz_ratio (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R) (σ : ι)
    (d : R) (hω : IsWilsonFunctional E ω σ d) (n : ℕ) :
    wilsonRect E c ω (n + 1) (n + 1) * wilsonRect E c ω n n =
      c σ * (wilsonRect E c ω (n + 1) n * wilsonRect E c ω n (n + 1)) := by
  simp only [wilsonRect, wilson_area_law E c ω σ d hω]
  have h1 : (n + 1) * (n + 1) + n * n = 1 + ((n + 1) * n + n * (n + 1)) := by ring
  calc d * c σ ^ ((n + 1) * (n + 1)) * (d * c σ ^ (n * n))
      = d * d * c σ ^ ((n + 1) * (n + 1) + n * n) := by rw [pow_add]; ring
    _ = d * d * c σ ^ (1 + ((n + 1) * n + n * (n + 1))) := by rw [h1]
    _ = c σ * (d * c σ ^ ((n + 1) * n) * (d * c σ ^ (n * (n + 1)))) := by
        rw [pow_add, pow_add, pow_one]; ring

/-- The trivial channel (the singlet, twist `1`) has no area law: `⟨W⟩(A) = d`. -/
theorem singlet_no_area_law (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R) (σ : ι)
    (d : R) (hω : IsWilsonFunctional E ω σ d) (hc : c σ = 1) (A : ℕ) :
    ω (plaquetteWeight E c ^ A) = d := by
  rw [wilson_area_law E c ω σ d hω, hc, one_pow, mul_one]

/-- Vacuity trap made explicit: if the paired dimension vanishes (radical channel, e.g. a colour
singlet under convention D at a root of unity), the Wilson loop is identically `0`. -/
theorem wilson_vacuous_of_dim_zero (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R)
    (σ : ι) (hω : IsWilsonFunctional E ω σ 0) (A : ℕ) :
    ω (plaquetteWeight E c ^ A) = 0 := by
  rw [wilson_area_law E c ω σ 0 hω, zero_mul]

end Centre

/-! ## Twist weight and strict confinement in an ordered ring -/

section Ordered

variable {R Z ι : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [CommRing Z] [Algebra R Z] [Fintype ι] [DecidableEq ι]

/-- **Strict area decay.** With twist weight `c λ = s ^ k λ`, `0 < s < 1`, `0 < d` and
`k σ ≠ 0`, the Wilson loop strictly decreases with every added plaquette and stays positive. -/
theorem wilson_strict_area_decay (E : CentralIdempotents Z ι) (k : ι → ℕ) (s : R)
    (hs0 : 0 < s) (hs1 : s < 1) (ω : Z →+ R) (σ : ι) (d : R) (hd : 0 < d)
    (hω : IsWilsonFunctional E ω σ d) (hk : k σ ≠ 0) (A : ℕ) :
    0 < ω (plaquetteWeight E (fun i => s ^ k i) ^ (A + 1)) ∧
      ω (plaquetteWeight E (fun i => s ^ k i) ^ (A + 1)) <
        ω (plaquetteWeight E (fun i => s ^ k i) ^ A) := by
  rw [wilson_area_law E _ ω σ d hω, wilson_area_law E _ ω σ d hω]
  have hu0 : 0 < s ^ k σ := pow_pos hs0 _
  have hu1 : s ^ k σ < 1 := pow_lt_one₀ hs0.le hs1 hk
  have hpA : 0 < (s ^ k σ) ^ A := pow_pos hu0 _
  refine ⟨by positivity, ?_⟩
  rw [pow_succ]
  have : (s ^ k σ) ^ A * s ^ k σ < (s ^ k σ) ^ A := by
    calc (s ^ k σ) ^ A * s ^ k σ < (s ^ k σ) ^ A * 1 := mul_lt_mul_of_pos_left hu1 hpA
      _ = (s ^ k σ) ^ A := mul_one _
  calc d * ((s ^ k σ) ^ A * s ^ k σ) < d * (s ^ k σ) ^ A := mul_lt_mul_of_pos_left this hd

end Ordered

/-! ## SU(3)_q twist exponents -/

/-- `3⟨λ, λ + 2ρ⟩` for the SU(3) highest weight `λ = (a, b)`: the ribbon twist is
`θ_λ = t ^ twistExp3 a b` with `t = q^{1/3}`. -/
def twistExp3 (a b : ℕ) : ℕ :=
  2 * (a ^ 2 + a * b + b ^ 2 + 3 * a + 3 * b)

/-- Singlet `0`, fundamental and antifundamental `8`, adjoint (octet) `18`, decuplet `36`
(octet `q⁶` and decuplet `q¹²` as in S3). -/
theorem twistExp3_values :
    twistExp3 0 0 = 0 ∧ twistExp3 1 0 = 8 ∧ twistExp3 0 1 = 8 ∧ twistExp3 1 1 = 18 ∧
      twistExp3 3 0 = 36 ∧ twistExp3 0 3 = 36 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Only the singlet has trivial twist, so every non-singlet Wilson loop has an area law. -/
theorem twistExp3_eq_zero_iff (a b : ℕ) : twistExp3 a b = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    unfold twistExp3 at h
    constructor <;> nlinarith [Nat.zero_le (a * b), Nat.zero_le (a ^ 2), Nat.zero_le (b ^ 2)]
  · rintro ⟨rfl, rfl⟩; rfl

/-- **Casimir scaling.** With twist weight `c λ = s ^ twistExp3 λ`, the fundamental and adjoint
weights satisfy `(c fund)^18 = (c adj)^8`, i.e. `σ_adj / σ_fund = 18 / 8 = 9 / 4`. -/
theorem casimir_scaling_fund_adj {R : Type*} [CommRing R] (s : R) :
    (s ^ twistExp3 1 0) ^ 18 = (s ^ twistExp3 1 1) ^ 8 := by
  rw [← pow_mul, ← pow_mul]; rfl

/-- **Triality.** `3 ∣ twistExp3 a b ↔ a ≡ b (mod 3)`: the twist is an integral power of `q`
exactly on triality-zero channels, so the `ℤ/3` twist ambiguity (Kazhdan–Wenzl) only touches
triality-non-zero loops. -/
theorem three_dvd_twistExp3_iff (a b : ℕ) : 3 ∣ twistExp3 a b ↔ a % 3 = b % 3 := by
  rw [← ZMod.natCast_eq_zero_iff, ← ZMod.natCast_eq_natCast_iff']
  unfold twistExp3
  push_cast
  generalize (a : ZMod 3) = x
  generalize (b : ZMod 3) = y
  revert x y
  decide

/-! ## Non-vacuity: the Fourier-side instance -/

/-- On the Fourier side the centre is `ι → R` and the idempotents are the indicator functions.
By Peter–Weyl (or semisimplicity of the colour category under the named `W` hypothesis) every
centre is of this form, so the structure is inhabited. -/
def fourierIdempotents (R ι : Type*) [CommRing R] [Fintype ι] [DecidableEq ι] :
    CentralIdempotents (ι → R) ι where
  e i := Pi.single i 1
  orth i j := by
    funext x
    by_cases hij : i = j
    · subst hij
      simp only [if_true, Pi.mul_apply]
      by_cases hx : x = i
      · subst hx; simp
      · simp [hx]
    · simp only [hij, if_false, Pi.mul_apply, Pi.zero_apply, Pi.single_apply]
      by_cases hx : x = i
      · subst hx; simp [hij]
      · simp [hx]
  complete := by
    funext x
    simp [Finset.sum_apply]

/-- Evaluation at the dual channel is a Wilson functional (with `d = 1` after rescaling). -/
theorem eval_isWilsonFunctional {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (σ : ι) :
    IsWilsonFunctional (fourierIdempotents R ι) (Pi.evalAddMonoidHom (fun _ : ι => R) σ) σ
      (1 : R) := by
  refine ⟨fun r z => rfl, fun i => ?_⟩
  show (Pi.single i (1 : R) : ι → R) σ = if i = σ then 1 else 0
  by_cases h : i = σ
  · subst h; simp
  · simp [Ne.symm h, h]

end QOU.StandardModel.ColourWilsonLoopAreaLaw
