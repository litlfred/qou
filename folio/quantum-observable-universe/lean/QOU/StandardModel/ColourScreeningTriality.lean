import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import QOU.StandardModel.ColourWilsonLoopAreaLaw

set_option autoImplicit false

/-!
# Screening and triality: which Wilson loops gluons can break (S6, epic `qou-f2xg`)

Follow-on to `QOU.StandardModel.ColourWilsonLoopAreaLaw`. A Wilson loop in channel `ρ` that
can absorb dynamical gluons along its boundary no longer pairs with one channel only. It pairs
with every channel `ν` in `ρ ⊗ adj^{⊗n}` with some non-negative multiplicity `m ν`. We prove the
classical *N-ality* (here: triality) screening dichotomy in the ring-first surface state sum:

1. **Triality is a fusion invariant.** Every highest weight `ν` of `V_λ ⊗ V_μ` has the form
   `λ + μ − n α₁ − m α₂` (`IsFusionChannel`; a necessary condition, so every true channel
   satisfies it). Triality `t(a, b) = a + 2b mod 3` kills both simple roots, so
   `t ν = t λ + t μ` (`triality_fusion`). The adjoint has triality `0`, so dressing with any number
   of gluons preserves triality (`triality_gluonDressed`).
2. **The fundamental string cannot break.** `t(1,0) = 1`, so no gluon-dressed channel of the
   fundamental is the singlet (`fundamental_never_screened`).
3. **The adjoint string breaks.** `(0,0)` is a fusion channel of `adj ⊗ adj` (`n = m = 2`,
   `adjoint_screened_channel`).
4. **Twist gap.** Every non-singlet SU(3) channel has twist exponent at least `8`, the
   fundamental's (`eight_le_twistExp3`).
5. **Mixed Wilson functionals.** For multiplicities `m ≥ 0`:
   `⟨W⟩(A) = Σ m ν (c ν)^A` (`channel_expansion`). If a singlet channel occurs with `m > 0`, then
   `⟨W⟩(A) ≥ m_singlet` for every area (`screened_no_area_law`). If every occurring channel has twist
   at least `k₀`, then `⟨W⟩(A) ≤ (Σ m) · (s^{k₀})^A` (`area_law_upper_bound`).
6. **Strong coupling in any dimension** (`strongCoupling_leading_term`): if the Wilson loop is a sum
   over surfaces `S` bounded by the loop, each weighted `d · u^{|S|}`, then `u^{A_min}` divides it in
   `R[u]` and the coefficient of `u^{A_min}` is `d` times the number of minimal surfaces. This is the
   leading strong-coupling area law in 3D and 4D; the 2D disc law is its one-surface case. The
   higher-order terms (roughening, the continuum limit) are not addressed.
7. **Main corollary** (`fundamental_string_tension_survives_gluons`): a fundamental loop dressed by
   any number of gluons still obeys `⟨W⟩(A) ≤ (Σ m) · (s⁸)^A`: its string tension is at least the
   bare fundamental's.

## Tier and hypotheses

Tier *standard*: this is the textbook N-ality screening picture (’t Hooft 1978; Greensite,
*An Introduction to the Confinement Problem*, Lecture Notes in Physics 821 (2011), §§ 3–4),
here proved in the exactly solvable 2D surface state sum with the twist plaquette weight. The colour
category (colour `W`, `Λ³W ≅ 𝟙`) remains a named hypothesis (Carl, 2026-12-04); the weight
lattice used here is that of `SU(3)`, which is what the hypothesis supplies. `IsFusionChannel` is
only the root-lattice condition, a necessary condition for a channel; no Littlewood–Richardson
multiplicities are claimed. No measured values. Ring-first: `ℤ`, `ℕ`, `ZMod 3` and an ordered
commutative ring; no field, no division, no `Matrix`, no `LinearMap`.
-/

namespace QOU.StandardModel.ColourScreeningTriality

open Finset
open QOU.StandardModel.ColourWilsonLoopAreaLaw

/-! ## Triality -/

/-- Triality of an `SU(3)` weight `(a, b)` in the fundamental-weight basis: `a + 2b mod 3`. -/
def triality (w : ℤ × ℤ) : ZMod 3 :=
  (w.1 : ZMod 3) + 2 * (w.2 : ZMod 3)

/-- Simple root `α₁ = (2, −1)`. -/
def alpha1 : ℤ × ℤ := (2, -1)

/-- Simple root `α₂ = (−1, 2)`. -/
def alpha2 : ℤ × ℤ := (-1, 2)

/-- The adjoint highest weight `(1, 1) = α₁ + α₂`. -/
def adjW : ℤ × ℤ := (1, 1)

/-- The fundamental highest weight `(1, 0)`. -/
def fundW : ℤ × ℤ := (1, 0)

/-- The singlet `(0, 0)`. -/
def singletW : ℤ × ℤ := (0, 0)

theorem triality_add (v w : ℤ × ℤ) : triality (v + w) = triality v + triality w := by
  simp only [triality, Prod.fst_add, Prod.snd_add, Int.cast_add]; ring

theorem triality_nsmul (n : ℕ) (v : ℤ × ℤ) : triality (n • v) = n * triality v := by
  induction n with
  | zero => simp [triality]
  | succ k ih => rw [succ_nsmul, triality_add, ih]; push_cast; ring

theorem triality_sub (v w : ℤ × ℤ) : triality (v - w) = triality v - triality w := by
  have h := triality_add (v - w) w
  rw [sub_add_cancel] at h
  rw [h]; ring

theorem triality_alpha1 : triality alpha1 = 0 := by decide

theorem triality_alpha2 : triality alpha2 = 0 := by decide

theorem triality_adjW : triality adjW = 0 := by decide

theorem triality_fundW : triality fundW = 1 := by decide

theorem triality_singletW : triality singletW = 0 := by decide

/-- Root-lattice condition for `ν` to be a highest weight in `V_λ ⊗ V_μ`. -/
def IsFusionChannel (l m ν : ℤ × ℤ) : Prop :=
  ∃ n₁ n₂ : ℕ, ν = l + m - n₁ • alpha1 - n₂ • alpha2

/-- **Triality is additive under fusion.** -/
theorem triality_fusion {l m ν : ℤ × ℤ} (h : IsFusionChannel l m ν) :
    triality ν = triality l + triality m := by
  obtain ⟨n₁, n₂, rfl⟩ := h
  rw [triality_sub, triality_sub, triality_add, triality_nsmul, triality_nsmul,
    triality_alpha1, triality_alpha2]
  ring

/-- Channels reachable from `ρ` by fusing with `n` gluons (adjoints). -/
inductive GluonDressed (ρ : ℤ × ℤ) : ℕ → ℤ × ℤ → Prop
  | bare : GluonDressed ρ 0 ρ
  | absorb {n : ℕ} {ν ν' : ℤ × ℤ} :
      GluonDressed ρ n ν → IsFusionChannel ν adjW ν' → GluonDressed ρ (n + 1) ν'

/-- Gluons carry no triality, so every gluon-dressed channel has the triality of the bare loop. -/
theorem triality_gluonDressed {ρ ν : ℤ × ℤ} {n : ℕ} (h : GluonDressed ρ n ν) :
    triality ν = triality ρ := by
  induction h with
  | bare => rfl
  | absorb _ hf ih => rw [triality_fusion hf, triality_adjW, add_zero, ih]

/-- **The fundamental string cannot be broken by gluons.** -/
theorem fundamental_never_screened {ν : ℤ × ℤ} {n : ℕ} (h : GluonDressed fundW n ν) :
    ν ≠ singletW := by
  rintro rfl
  have := triality_gluonDressed h
  rw [triality_singletW, triality_fundW] at this
  exact absurd this (by decide)

/-- **The adjoint string breaks**: the singlet passes the root-lattice test in `adj ⊗ adj`
(`(1,1) + (1,1) − 2α₁ − 2α₂ = (0,0)`). -/
theorem adjoint_screened_channel : IsFusionChannel adjW adjW singletW :=
  ⟨2, 2, by decide⟩

/-- One gluon suffices to reach the singlet from the adjoint loop. -/
theorem adjoint_screened_by_one_gluon : GluonDressed adjW 1 singletW :=
  GluonDressed.absorb GluonDressed.bare adjoint_screened_channel

/-! ## Twist gap -/

/-- Every non-singlet `SU(3)` channel has twist exponent at least the fundamental's (`8`). -/
theorem eight_le_twistExp3 (a b : ℕ) (h : ¬(a = 0 ∧ b = 0)) : 8 ≤ twistExp3 a b := by
  unfold twistExp3
  rcases Nat.eq_zero_or_pos a with ha | ha
  · have hb : 1 ≤ b := by
      rcases Nat.eq_zero_or_pos b with hb | hb
      · exact absurd ⟨ha, hb⟩ h
      · exact hb
    subst ha
    nlinarith
  · nlinarith [Nat.zero_le (a * b), Nat.zero_le (b ^ 2), Nat.zero_le b]

/-- A dominant weight `(a, b)` of non-zero triality is not the singlet, hence has twist `≥ 8`. -/
theorem eight_le_twistExp3_of_triality_ne_zero (a b : ℕ)
    (h : triality ((a : ℤ), (b : ℤ)) ≠ 0) : 8 ≤ twistExp3 a b := by
  apply eight_le_twistExp3
  rintro ⟨rfl, rfl⟩
  exact h (by decide)

/-! ## Mixed Wilson functionals -/

section Mixed

variable {R Z ι : Type*} [CommRing R] [CommRing Z] [Algebra R Z] [Fintype ι] [DecidableEq ι]

/-- A Wilson functional that pairs channel `ν` with multiplicity-weighted dimension `m ν`. -/
def IsChannelFunctional (E : CentralIdempotents Z ι) (ω : Z →+ R) (m : ι → R) : Prop :=
  (∀ (r : R) (z : Z), ω (r • z) = r * ω z) ∧ ∀ i, ω (E.e i) = m i

/-- **Channel expansion.** `⟨W⟩(A) = Σ m ν (c ν)^A`. -/
theorem channel_expansion (E : CentralIdempotents Z ι) (c : ι → R) (ω : Z →+ R) (m : ι → R)
    (hω : IsChannelFunctional E ω m) (A : ℕ) :
    ω (plaquetteWeight E c ^ A) = ∑ i, m i * c i ^ A := by
  rw [plaquetteWeight_pow, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hω.1, hω.2, mul_comm]

end Mixed

section MixedOrdered

variable {R Z ι : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  [CommRing Z] [Algebra R Z] [Fintype ι] [DecidableEq ι]

/-- **Screening: no area law.** If a trivial-twist channel `i₀` occurs with `m i₀ > 0`, the loop
stays above `m i₀` at every area. -/
theorem screened_no_area_law (E : CentralIdempotents Z ι) (k : ι → ℕ) (s : R) (hs0 : 0 < s)
    (ω : Z →+ R) (m : ι → R) (hω : IsChannelFunctional E ω m) (hm : ∀ i, 0 ≤ m i)
    (i₀ : ι) (hk : k i₀ = 0) (A : ℕ) :
    m i₀ ≤ ω (plaquetteWeight E (fun i => s ^ k i) ^ A) := by
  rw [channel_expansion E _ ω m hω]
  have hnn : ∀ i ∈ (Finset.univ : Finset ι), 0 ≤ m i * (s ^ k i) ^ A :=
    fun i _ => mul_nonneg (hm i) (pow_nonneg (pow_nonneg hs0.le _) _)
  have h := Finset.single_le_sum hnn (Finset.mem_univ i₀)
  simp only [hk, pow_zero, one_pow, mul_one] at h
  exact h

/-- **Area-law upper bound.** If every occurring channel has twist at least `k₀`, then
`⟨W⟩(A) ≤ (Σ m) · (s^{k₀})^A`. -/
theorem area_law_upper_bound (E : CentralIdempotents Z ι) (k : ι → ℕ) (s : R) (hs0 : 0 < s)
    (hs1 : s ≤ 1) (ω : Z →+ R) (m : ι → R) (hω : IsChannelFunctional E ω m)
    (hm : ∀ i, 0 ≤ m i) (k₀ : ℕ) (hk : ∀ i, m i ≠ 0 → k₀ ≤ k i) (A : ℕ) :
    ω (plaquetteWeight E (fun i => s ^ k i) ^ A) ≤ (∑ i, m i) * (s ^ k₀) ^ A := by
  rw [channel_expansion E _ ω m hω, Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  by_cases hmi : m i = 0
  · simp [hmi]
  · refine mul_le_mul_of_nonneg_left ?_ (hm i)
    exact pow_le_pow_left₀ (pow_nonneg hs0.le _) (pow_le_pow_of_le_one hs0.le hs1 (hk i hmi)) _

/-- **Main corollary: the fundamental string tension survives gluon dressing.** Index the
channels by dominant weights `wt i = (a i, b i)` with the twist weight `s ^ twistExp3 (a i) (b i)`.
If every occurring channel is gluon-dressed from the fundamental, the loop obeys the bare
fundamental's area law `⟨W⟩(A) ≤ (Σ m) · (s⁸)^A`. -/
theorem fundamental_string_tension_survives_gluons (E : CentralIdempotents Z ι)
    (a b : ι → ℕ) (s : R) (hs0 : 0 < s) (hs1 : s ≤ 1) (ω : Z →+ R) (m : ι → R)
    (hω : IsChannelFunctional E ω m) (hm : ∀ i, 0 ≤ m i)
    (hdress : ∀ i, m i ≠ 0 → ∃ n, GluonDressed fundW n ((a i : ℤ), (b i : ℤ))) (A : ℕ) :
    ω (plaquetteWeight E (fun i => s ^ twistExp3 (a i) (b i)) ^ A) ≤
      (∑ i, m i) * (s ^ 8) ^ A := by
  refine area_law_upper_bound E (fun i => twistExp3 (a i) (b i)) s hs0 hs1 ω m hω hm 8
    (fun i hi => ?_) A
  obtain ⟨n, hn⟩ := hdress i hi
  apply eight_le_twistExp3_of_triality_ne_zero
  rw [triality_gluonDressed hn, triality_fundW]
  decide

end MixedOrdered

/-! ## Strong coupling in any dimension -/

section StrongCoupling

open Polynomial

variable {R σ : Type*} [CommRing R]

/-- The strong-coupling sum over bounding surfaces `S ∈ surf`, each weighted `d · u^{area S}`. -/
noncomputable def strongCouplingSum (surf : Finset σ) (area : σ → ℕ) (d : R) : R[X] :=
  ∑ S ∈ surf, C d * X ^ area S

/-- **Leading strong-coupling area law.** If every bounding surface has area at least `Amin`, then
`u^{Amin}` divides the Wilson loop, and the coefficient of `u^{Amin}` is `d` times the number of
minimal surfaces. -/
theorem strongCoupling_leading_term (surf : Finset σ) (area : σ → ℕ) (d : R)
    (Amin : ℕ) (hmin : ∀ S ∈ surf, Amin ≤ area S) :
    X ^ Amin ∣ strongCouplingSum surf area d ∧
      (strongCouplingSum surf area d).coeff Amin = d * ((surf.filter fun S => area S = Amin).card) := by
  refine ⟨?_, ?_⟩
  · refine Finset.dvd_sum fun S hS => ?_
    exact Dvd.dvd.mul_left (pow_dvd_pow X (hmin S hS)) _
  · rw [strongCouplingSum, finset_sum_coeff]
    simp only [coeff_C_mul_X_pow]
    rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, nsmul_eq_mul,
      mul_comm]
    congr 3
    exact Finset.filter_congr fun S _ => eq_comm

end StrongCoupling

end QOU.StandardModel.ColourScreeningTriality
