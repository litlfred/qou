import BraidKnotOctonion.HeckeMurnaghanNakayama
import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Schur polynomials are combinations of Ram's polynomials

`q̃_r(x)` are the polynomials of the Frobenius formula for Hecke characters. With `q` and the
`1 − q^m`, `m ≠ 0`, units of a commutative ring, every Schur polynomial `s_λ` in finitely many
variables is a linear combination of the products `∏_i q̃_{μ_i}` with `|μ| = |λ|` (`bsum_mem_span`).

* `eps_rec`: comparing coefficients in
  `∏(1 − q⁻¹ x_j T) = ∏(1 − q x_j T) · (1 + (q − q⁻¹) ∑_r q̃_r T^r)` gives
  `(q^{-r} − q^r) ε_r = (q − q⁻¹) ∑_{j ≥ 1} q^{r−j} ε_{r−j} q̃_j`, `ε_r = (−1)^r e_r`.
* `eps_mem`: so the elementary symmetric polynomials are polynomials in the `q̃_r`.
* `pow_reduce`, `alt_mem`: `∑_r ε_r x_i^{N−r} = 0` reduces the columns of an alternant to the
  exponents `0, …, N − 1`, so each alternant is the Vandermonde alternant times such a polynomial.

-- Ref: [ram1991-frobenius-formula] §2; [macdonald1995] III.2
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeFrobenius

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk
open QOU.BraidKnot.TableauContent
open QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter Hecke
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter Hecke
open QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.SchurWeyl.HeckeInclusion

section Eps

variable {S : Type*} [CommRing S] {N : ℕ}

/-- `ε_r = (−1)^r e_r`. -/
def eps (x : Fin N → S) (r : ℕ) : S := ∑ t ∈ powersetCard r univ, ∏ j ∈ t, -x j

theorem eps_zero (x : Fin N → S) : eps x 0 = 1 := by simp [eps]

theorem eps_of_lt (x : Fin N → S) {r : ℕ} (h : N < r) : eps x r = 0 := by
  rw [eps, powersetCard_eq_empty.2 (by simpa using h), sum_empty]

theorem prod_sub_mul (x : Fin N → S) (u v : S) :
    ∏ j, (u - x j * v) = ∑ r ∈ range (N + 1), eps x r * u ^ (N - r) * v ^ r := by
  have h : ∀ j, u - x j * v = -x j * v + u := fun j => by ring
  simp only [h]
  rw [prod_add, sum_powerset, card_univ, Fintype.card_fin]
  refine sum_congr rfl fun r _ => ?_
  rw [eps, sum_mul, sum_mul]
  refine sum_congr rfl fun t ht => ?_
  have hc := (mem_powersetCard.1 ht).2
  rw [prod_mul_distrib, prod_const, prod_const, hc, card_sdiff_of_subset (subset_univ t), hc,
    card_univ, Fintype.card_fin]
  ring

/-- Each variable is a root of the polynomial with coefficients `ε_r`. -/
theorem pow_card (x : Fin N → S) (i : Fin N) :
    x i ^ N = -∑ r ∈ range N, eps x (r + 1) * x i ^ (N - (r + 1)) := by
  have h := prod_sub_mul x (x i) 1
  rw [prod_eq_zero (mem_univ i) (by ring), sum_range_succ'] at h
  simp only [one_pow, mul_one, eps_zero, one_mul, Nat.sub_zero] at h
  linear_combination -h

open PowerSeries in
theorem coeff_prod_one_sub (x : Fin N → S) (a : S) (r : ℕ) :
    coeff r (∏ j, (1 - C (x j) * (C a * (X : S⟦X⟧)))) = a ^ r * eps x r := by
  have h1 := prod_sub_mul (fun j => C (x j)) (1 : S⟦X⟧) (C a * X)
  have h2 : ∀ s, eps (fun j => (C (x j) : S⟦X⟧)) s = C (eps x s) := fun s => by
    simp only [eps, map_sum, map_prod, map_neg]
  have h3 : ∀ s, eps (fun j => (C (x j) : S⟦X⟧)) s * 1 ^ (N - s) * (C a * X) ^ s =
      C (a ^ s * eps x s) * X ^ s := fun s => by
    rw [h2, mul_pow, one_pow, mul_one, map_mul, map_pow]; ring
  simp only [h3] at h1
  rw [h1, map_sum]
  simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
  rw [sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [eps_of_lt x (by simpa using h), mul_zero]

/-- The generating function of one variable. -/
theorem one_variable {a b : S} (hab : a * b = 1) (x : S) :
    (1 - PowerSeries.C x * (PowerSeries.C b * PowerSeries.X) : PowerSeries S) =
      (1 - PowerSeries.C x * (PowerSeries.C a * PowerSeries.X)) *
        PowerSeries.mk fun m => stepG a b 0 m * x ^ m := by
  have e : ∀ c : S, (PowerSeries.C x * (PowerSeries.C c * PowerSeries.X) : PowerSeries S) =
      PowerSeries.C (x * c) * PowerSeries.X := fun c => by rw [map_mul]; ring
  rw [e, e]
  refine PowerSeries.ext fun m => ?_
  rw [sub_mul, one_mul, mul_assoc, map_sub, map_sub, PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul]
  rcases m with _ | _ | m
  · simp [stepG]
  · simp only [zero_add, PowerSeries.coeff_one, PowerSeries.coeff_one_X, PowerSeries.coeff_mk]
    rw [show (1 : ℕ) = 0 + 1 from rfl, PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk]
    simp [stepG]
    linear_combination (b * x) * hab
  · rw [PowerSeries.coeff_succ_X_mul, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
      PowerSeries.coeff_one, PowerSeries.coeff_X]
    simp [stepG]
    ring

theorem coeff_prod_mk {a b : S} (hab : a * b = 1) (x : Fin N → S) (r : ℕ) :
    PowerSeries.coeff r (∏ j, PowerSeries.mk fun m => stepG a b 0 m * x j ^ m) =
      if r = 0 then 1 else (a - b) * ramPoly a b r x := by
  have h : PowerSeries.coeff r (∏ j, PowerSeries.mk fun m => stepG a b 0 m * x j ^ m) =
      ∑ κ ∈ piAntidiag univ r, (∏ j, stepG a b 0 (κ j)) * ∏ j, x j ^ κ j := by
    rw [PowerSeries.coeff_prod]
    refine sum_bij' (fun l _ => ⇑l) (fun κ _ => Finsupp.equivFunOnFinite.symm κ) ?_ ?_ ?_ ?_ ?_
    · intro l hl
      exact mem_piAntidiag.2 ⟨(mem_finsuppAntidiag.1 hl).1, fun _ _ => mem_univ _⟩
    · intro κ hκ
      exact mem_finsuppAntidiag.2 ⟨(mem_piAntidiag.1 hκ).1, subset_univ _⟩
    · intro l _; exact Finsupp.equivFunOnFinite.symm_apply_apply l
    · intro κ _; rfl
    · intro l _
      simp only [PowerSeries.coeff_mk, prod_mul_distrib]
  rw [h]
  cases r with
  | zero => simp [stepG]
  | succ k => rw [if_neg (Nat.succ_ne_zero k), mul_ramPoly hab]

/-- **The recursion for the elementary symmetric polynomials.** -/
theorem eps_rec {a b : S} (hab : a * b = 1) (x : Fin N → S) (r : ℕ) :
    (b ^ (r + 1) - a ^ (r + 1)) * eps x (r + 1) =
      ∑ p ∈ antidiagonal r, a ^ p.1 * eps x p.1 * ((a - b) * ramPoly a b (p.2 + 1) x) := by
  have h := congrArg (PowerSeries.coeff (r + 1))
    (prod_congr rfl fun (j : Fin N) (_ : j ∈ univ) => one_variable hab (x j))
  rw [prod_mul_distrib, coeff_prod_one_sub, PowerSeries.coeff_mul, Nat.sum_antidiagonal_succ'] at h
  simp only [coeff_prod_one_sub, coeff_prod_mk hab, if_true, Nat.succ_ne_zero, if_false, mul_one] at h
  linear_combination h

end Eps

section Span

variable {K : Type*} [CommRing K] (q qi : K) (N : ℕ)

/-- `q̃_{m+1}` as a polynomial. -/
noncomputable def ramX (m : ℕ) : MvPolynomial (Fin N) K :=
  ramPoly (MvPolynomial.C q) (MvPolynomial.C qi) (m + 1) MvPolynomial.X

/-- The span of the products `∏_i q̃_{μ_i}` with `|μ| = d`. -/
noncomputable def ramSpan (d : ℤ) : Submodule K (MvPolynomial (Fin N) K) :=
  Submodule.span K {p | ∃ l : List ℕ, (size l : ℤ) = d ∧ p = (l.map (ramX q qi N)).prod}

variable {q qi N}

theorem one_mem_ramSpan : (1 : MvPolynomial (Fin N) K) ∈ ramSpan q qi N 0 :=
  Submodule.subset_span ⟨[], rfl, rfl⟩

theorem ramX_mem (m : ℕ) : ramX q qi N m ∈ ramSpan q qi N ((m : ℤ) + 1) :=
  Submodule.subset_span ⟨[m], by simp [size], by simp⟩

theorem mul_mem_ramSpan {d e : ℤ} {p r : MvPolynomial (Fin N) K} (hp : p ∈ ramSpan q qi N d)
    (hr : r ∈ ramSpan q qi N e) : p * r ∈ ramSpan q qi N (d + e) := by
  have h := Submodule.mul_mem_mul hp hr
  rw [ramSpan, ramSpan, Submodule.span_mul_span] at h
  refine Submodule.span_mono ?_ h
  rintro _ ⟨_, ⟨l, hl, rfl⟩, _, ⟨l', hl', rfl⟩, rfl⟩
  exact ⟨l ++ l', by rw [← hl, ← hl']; simp [size], by simp⟩

theorem prod_mem_ramSpan {ι : Type*} (s : Finset ι) (d : ι → ℤ) (f : ι → MvPolynomial (Fin N) K)
    (h : ∀ i ∈ s, f i ∈ ramSpan q qi N (d i)) : ∏ i ∈ s, f i ∈ ramSpan q qi N (∑ i ∈ s, d i) := by
  induction s using Finset.cons_induction with
  | empty => exact one_mem_ramSpan
  | cons i s hi ih =>
    rw [prod_cons, sum_cons]
    exact mul_mem_ramSpan (h i (mem_cons_self i s)) (ih fun j hj => h j (mem_cons_of_mem hj))

theorem C_mul_mem {d : ℤ} (c : K) {p : MvPolynomial (Fin N) K} (hp : p ∈ ramSpan q qi N d) :
    MvPolynomial.C c * p ∈ ramSpan q qi N d := by
  rw [← MvPolynomial.smul_eq_C_mul]; exact Submodule.smul_mem _ c hp

theorem isUnit_pow_sub_pow (hqi : q * qi = 1) (hq : GenericUnits q) (r : ℕ) :
    IsUnit (qi ^ (r + 1) - q ^ (r + 1)) := by
  have h1 : IsUnit (1 - q ^ (2 * (r + 1))) := by
    have := hq ((2 * (r + 1) : ℕ) : ℤ) (by omega)
    rwa [rzpow_natCast] at this
  have h2 : IsUnit qi := IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm, hqi])
  have h3 : qi ^ (r + 1) - q ^ (r + 1) = qi ^ (r + 1) * (1 - q ^ (2 * (r + 1))) := by
    have : q ^ (r + 1) * qi ^ (r + 1) = 1 := by rw [← mul_pow, hqi, one_pow]
    rw [two_mul, pow_add]
    linear_combination (q ^ (r + 1)) * this
  rw [h3]
  exact (h2.pow _).mul h1

/-- **The elementary symmetric polynomials are polynomials in the `q̃_r`.** -/
theorem eps_mem (hqi : q * qi = 1) (hq : GenericUnits q) (r : ℕ) :
    eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) r ∈ ramSpan q qi N r := by
  induction r using Nat.strong_induction_on with
  | _ r ih =>
    cases r with
    | zero => rw [eps_zero]; exact one_mem_ramSpan
    | succ r =>
      obtain ⟨u, hu⟩ := isUnit_pow_sub_pow hqi hq r
      have h := eps_rec (a := MvPolynomial.C q) (b := MvPolynomial.C qi)
        (by rw [← map_mul, hqi, map_one]) (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) r
      have h1 : eps (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) (r + 1) =
          MvPolynomial.C (↑u⁻¹ : K) * ∑ p ∈ antidiagonal r, MvPolynomial.C (q ^ p.1 * (q - qi)) *
            (eps MvPolynomial.X p.1 * ramX q qi N p.2) := by
        have h2 : (MvPolynomial.C (↑u⁻¹ : K) : MvPolynomial (Fin N) K) * MvPolynomial.C (u : K) = 1 := by
          rw [← map_mul, Units.inv_mul, map_one]
        rw [← map_pow, ← map_pow, ← map_sub, ← hu] at h
        have h3 := congrArg (fun p => MvPolynomial.C (↑u⁻¹ : K) * p) h
        simp only [← mul_assoc, h2, one_mul] at h3
        rw [h3]
        congr 1
        refine sum_congr rfl fun p _ => ?_
        rw [ramX]
        simp only [map_mul, map_pow, map_sub]
        ring
      rw [h1]
      refine C_mul_mem _ (Submodule.sum_mem _ fun p hp => C_mul_mem _ ?_)
      have hp' := mem_antidiagonal.1 hp
      have := mul_mem_ramSpan (ih p.1 (by omega)) (ramX_mem (q := q) (qi := qi) (N := N) p.2)
      rwa [show ((p.1 : ℕ) : ℤ) + ((p.2 : ℤ) + 1) = ((r + 1 : ℕ) : ℤ) by omega] at this

/-- Every power of a variable reduces to the first `N`, with coefficients of the right degree. -/
theorem pow_reduce (hqi : q * qi = 1) (hq : GenericUnits q) (m : ℕ) :
    ∃ c : Fin N → MvPolynomial (Fin N) K, (∀ p : Fin N, c p ∈ ramSpan q qi N ((m : ℤ) - (p : ℕ))) ∧
      ∀ i, (MvPolynomial.X i : MvPolynomial (Fin N) K) ^ m = ∑ p, c p * MvPolynomial.X i ^ (p : ℕ) := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rcases lt_or_ge m N with hm | hm
    · refine ⟨Pi.single ⟨m, hm⟩ 1, fun p => ?_, fun i => ?_⟩
      · by_cases hp : p = ⟨m, hm⟩
        · subst hp; rw [Pi.single_eq_same, sub_self]; exact one_mem_ramSpan
        · rw [Pi.single_eq_of_ne hp]; exact Submodule.zero_mem _
      · rw [Fintype.sum_eq_single ⟨m, hm⟩ (fun p hp => by rw [Pi.single_eq_of_ne hp, zero_mul]),
          Pi.single_eq_same, one_mul]
    · have h : ∀ r : Fin N, ∃ c : Fin N → MvPolynomial (Fin N) K,
          (∀ p : Fin N, c p ∈ ramSpan q qi N (((m - (r + 1) : ℕ) : ℤ) - (p : ℕ))) ∧
          ∀ i, (MvPolynomial.X i : MvPolynomial (Fin N) K) ^ (m - (r + 1)) =
            ∑ p, c p * MvPolynomial.X i ^ (p : ℕ) := fun r => ih _ (by have := r.2; omega)
      choose c hc hx using h
      refine ⟨fun p => -∑ r : Fin N, eps MvPolynomial.X (r + 1) * c r p, fun p => ?_, fun i => ?_⟩
      · refine Submodule.neg_mem _ (Submodule.sum_mem _ fun r _ => ?_)
        have := mul_mem_ramSpan (eps_mem (N := N) hqi hq (r + 1)) (hc r p)
        have hr := r.2
        rwa [show ((r + 1 : ℕ) : ℤ) + (((m - (r + 1) : ℕ) : ℤ) - (p : ℕ)) = (m : ℤ) - (p : ℕ) by
          omega] at this
      · have h1 := pow_card (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) i
        rw [← Fin.sum_univ_eq_sum_range (fun r => eps MvPolynomial.X (r + 1) *
          (MvPolynomial.X i : MvPolynomial (Fin N) K) ^ (N - (r + 1))) N] at h1
        have h2 : (MvPolynomial.X i : MvPolynomial (Fin N) K) ^ m =
            -∑ r : Fin N, eps MvPolynomial.X (r + 1) * MvPolynomial.X i ^ (m - (r + 1)) := by
          rw [show m = (m - N) + N by omega, pow_add, h1, mul_neg, mul_sum]
          congr 1
          refine sum_congr rfl fun r _ => ?_
          have hr := r.2
          rw [show m - N + N - (r + 1) = (m - N) + (N - (r + 1)) by omega, pow_add]
          ring
        rw [h2]
        simp only [hx, mul_sum, neg_mul, sum_mul, sum_neg_distrib]
        rw [sum_comm]
        simp only [mul_assoc]

/-- Each alternant is the Vandermonde alternant times a polynomial in the `q̃_r`. -/
theorem alt_mem (hqi : q * qi = 1) (hq : GenericUnits q) (α : Fin N → ℕ) :
    ∃ g ∈ ramSpan q qi N (∑ j, (α j : ℤ) - ∑ j : Fin N, ((j : ℕ) : ℤ)),
      alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) α = alt MvPolynomial.X (stair N) * g := by
  choose c hc hx using fun m => pow_reduce (N := N) hqi hq m
  let D := (Pi.basisFun (MvPolynomial (Fin N) K) (Fin N)).det
  let v : Fin N → Fin N → MvPolynomial (Fin N) K := fun p i => MvPolynomial.X i ^ (p : ℕ)
  have h1 : alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) α =
      ∑ s : Fin N → Fin N, (∏ j, c (α j) (s j)) * alt MvPolynomial.X fun j => (s j : ℕ) := by
    have h2 : (fun j i => (MvPolynomial.X i : MvPolynomial (Fin N) K) ^ α j) =
        fun j => ∑ p, c (α j) p • v p := by
      funext j i
      rw [hx (α j) i, Finset.sum_apply]
      rfl
    rw [alt_eq_map, h2]
    refine (D.toMultilinearMap.map_sum fun j p => c (α j) p • v p).trans
      (sum_congr rfl fun s _ => ?_)
    rw [alt_eq_map]
    exact D.toMultilinearMap.map_smul_univ (fun j => c (α j) (s j)) fun j => v (s j)
  have h3 : ∀ s : Fin N → Fin N,
      ∃ g ∈ ramSpan q qi N (∑ j, (α j : ℤ) - ∑ j : Fin N, ((j : ℕ) : ℤ)),
        (∏ j, c (α j) (s j)) * alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K)
          (fun j => (s j : ℕ)) = alt MvPolynomial.X (stair N) * g := by
    intro s
    by_cases hs : Function.Injective s
    · let σ := Equiv.ofBijective s (Finite.injective_iff_bijective.1 hs)
      refine ⟨MvPolynomial.C ((Equiv.Perm.sign σ : ℤ) : K) * ∏ j, c (α j) (s j), C_mul_mem _ ?_, ?_⟩
      · have := prod_mem_ramSpan (q := q) (qi := qi) univ (fun j => (α j : ℤ) - ((s j : ℕ) : ℤ))
          (fun j => c (α j) (s j)) fun j _ => hc (α j) (s j)
        rw [sum_sub_distrib] at this
        have h4 : ∑ j, ((s j : ℕ) : ℤ) = ∑ j : Fin N, ((j : ℕ) : ℤ) :=
          Equiv.sum_comp σ fun j : Fin N => ((j : ℕ) : ℤ)
        rwa [h4] at this
      · have h5 := alt_perm (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) σ (stair N)
        have h6 : (fun j => (s j : ℕ)) = stair N ∘ σ := rfl
        rw [h6, h5, map_intCast]
        ring
    · simp only [Function.Injective, not_forall] at hs
      obtain ⟨i, j, h4, h5⟩ := hs
      exact ⟨0, Submodule.zero_mem _, by
        rw [alt_of_tie _ (fun j => (s j : ℕ)) h5 (congrArg Fin.val h4), mul_zero, mul_zero]⟩
  choose g hg hgs using h3
  exact ⟨∑ s, g s, Submodule.sum_mem _ fun s _ => hg s, by
    rw [h1, mul_sum]; exact sum_congr rfl fun s _ => hgs s⟩

/-- **Schur polynomials are combinations of the products `∏_i q̃_{μ_i}`, `|μ| = |λ|`.** -/
theorem bsum_mem_span (hqi : q * qi = 1) (hq : GenericUnits q) (ν : YoungDiagram) :
    bsum ν N (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) ∈ ramSpan q qi N ν.cells.card := by
  rw [bsum_eq_ite]
  split_ifs with hν
  · obtain ⟨g, hg, h⟩ := alt_mem (N := N) hqi hq (expo N ν)
    have h1 := altOf_eq (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) ν
    rw [altOf, if_pos hν, if_pos hν, h] at h1
    have h2 : g = schur N (seq N ν) MvPolynomial.X := isRegular_alt_stair.left h1
    have h3 : (∑ j, (expo N ν j : ℤ) - ∑ j : Fin N, ((j : ℕ) : ℤ)) = ν.cells.card := by
      have := sum_expo N ν hν
      have h4 := congrArg (Nat.cast : ℕ → ℤ) this
      push_cast at h4
      omega
    rw [← h2, ← h3]
    exact hg
  · exact Submodule.zero_mem _

end Span

end QOU.SchurWeyl.HeckeFrobenius
