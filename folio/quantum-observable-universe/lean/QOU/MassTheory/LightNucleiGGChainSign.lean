import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Light nuclei on the ruled γγ bond: the chain unbinds at every `q > 1`

Issue #9039. Owner ruling 2026-11-22 (reading A, right-hand closure): a γγ bond
`V³ = (σ_{3j−1}σ_{3j}⁻¹)³` enters the newer nucleon. By the chain law
`towerTr_ggChain` (`mass-endomorphism/markov-trace-hecke-functional.lean`, proved)

  `tr W_chain = tr N₀ · ∏_{j ≥ 1} b(N_j)`,   `tr W_free = tr N₀ · ∏_{j ≥ 1} tr N_j`,

with `b(N) = tr(V³ · N↑¹)` the bond factor of the nucleon a bond enters.

What this file proves (no numerical value enters):

* `chain_ratio` — `tr W_chain / tr W_free = ∏ μ_j`, `μ_j = b(N_j)/tr N_j`: the ratio depends
  only on which nucleons the bonds enter, not on the first nucleon or the order;
* `chain_gt_free` — if every block trace is positive and every bond factor exceeds its
  block trace, then `tr W_chain > tr W_free` for any nonempty tail, so
  `B_diff = E₀(tr W_free − tr W_chain) < 0` for every `E₀ > 0`;
* `mu_p_sub_one_pos`, `mu_n_sub_one_pos` — the closed forms of `μ_p − 1`, `μ_n − 1` for the
  production proton and neutron blocks are positive at every `q > 1` in any linearly ordered field. Each is
  `(q² − 1)^k` (`k = 4` for p, `5` for n) times a ratio of polynomials in `y = q² − 1` with
  nonnegative coefficients and positive constant term.
* `trace_closed_forms_positive` — the closed forms of `tr p`, `tr n` are positive for `q > 1`.
* `single_crossing` — a polynomial whose coefficients are negative up to some degree and
  nonnegative after, with a negative constant term, crosses zero at most once on `y > 0`,
  from below. This is the step behind "all-pairs bonds at A = 3 unbind on `(1, q*)` and bind
  above `q*`", with the coefficients taken from the exact computation.

**What is not proved here.** That these rational functions *are* the Ocneanu traces at
`z_D = q³/(q² + 1)` of the production blocks is an exact ℚ(q) computation
(`computations/probes/light_nuclei_a2_a3/light_nuclei_a2_a3_probe.py`, sympy over
`QQ(q)`), not a Lean theorem. Combined with it: under the ruling, the γγ chain of
production blocks unbinds for every A ≥ 2, every nucleon order and every `q > 1`.
-/

namespace QOU.Mass.LightNucleiGGChainSign

open List

section Chain

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Products over a list of pairs `(t, b) : Kˣ × K`: block traces (`t : Kˣ`) and bond factors (`b : K`). -/
def trProdUnit (l : List (Kˣ × K)) : Kˣ := (l.map Prod.fst).prod
def trProd (l : List (Kˣ × K)) : K := (l.map (fun p => (p.1 : K))).prod
def bondProd (l : List (Kˣ × K)) : K := (l.map Prod.snd).prod
def muProd (l : List (Kˣ × K)) : K := (l.map (fun p => p.2 * ((p.1⁻¹ : Kˣ) : K))).prod

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem trProdUnit_val (l : List (Kˣ × K)) : ((trProdUnit l : Kˣ) : K) = trProd l := by
  induction l with
  | nil => simp [trProdUnit, trProd]
  | cons p l ih =>
    unfold trProdUnit trProd at ih ⊢
    simp only [List.map_cons, List.prod_cons, Units.val_mul, ih]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem bondProd_eq (l : List (Kˣ × K)) :
    bondProd l = trProd l * muProd l := by
  induction l with
  | nil => simp [bondProd, trProd, muProd]
  | cons p l ih =>
    have htr : trProd (p :: l) = (p.1 : K) * trProd l := by simp [trProd]
    have hbd : bondProd (p :: l) = p.2 * bondProd l := by simp [bondProd]
    have hmu : muProd (p :: l) = (p.2 * ((p.1⁻¹ : Kˣ) : K)) * muProd l := by simp [muProd]
    rw [hbd, htr, hmu, ih]
    calc p.2 * (trProd l * muProd l)
        = (p.2 * ((p.1 : K) * ((p.1⁻¹ : Kˣ) : K))) * (trProd l * muProd l) := by
            rw [p.1.mul_inv, mul_one]
      _ = (p.1 : K) * trProd l * (p.2 * ((p.1⁻¹ : Kˣ) : K) * muProd l) := by ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- **Ratio law.** `(t₀ · tr W_chain) · (t₀ · tr W_free)⁻¹ = ∏ μ_j`; the first nucleon cancels. -/
theorem chain_ratio (t₀ : Kˣ) (l : List (Kˣ × K)) :
    ((t₀ : K) * bondProd l) * (↑(t₀ * trProdUnit l)⁻¹ : K) = muProd l := by
  rw [bondProd_eq l, mul_inv_rev, Units.val_mul, ← trProdUnit_val]
  calc ((t₀ : K) * (((trProdUnit l : Kˣ) : K) * muProd l)) *
        ((↑(trProdUnit l)⁻¹ : K) * (↑t₀⁻¹ : K))
      = muProd l * ((t₀ : K) * (↑t₀⁻¹ : K)) *
          (((trProdUnit l : Kˣ) : K) * (↑(trProdUnit l)⁻¹ : K)) := by ring
    _ = muProd l := by rw [t₀.mul_inv, (trProdUnit l).mul_inv, mul_one, mul_one]

theorem trProd_pos (l : List (Kˣ × K)) (hl : ∀ p ∈ l, 0 < (p.1 : K)) : 0 < trProd l := by
  induction l with
  | nil => simp [trProd]
  | cons p l ih =>
    simp only [trProd, List.map_cons, List.prod_cons] at ih ⊢
    exact mul_pos (hl p (by simp)) (ih fun r hr => hl r (List.mem_cons_of_mem _ hr))

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem trProd_cons (p : Kˣ × K) (l : List (Kˣ × K)) : trProd (p :: l) = (p.1 : K) * trProd l := by
  simp [trProd]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem bondProd_cons (p : Kˣ × K) (l : List (Kˣ × K)) : bondProd (p :: l) = p.2 * bondProd l := by
  simp [bondProd]

theorem trProd_lt_bondProd (p : Kˣ × K) (l : List (Kˣ × K))
    (hl : ∀ r ∈ p :: l, 0 < (r.1 : K) ∧ (r.1 : K) < r.2) : trProd (p :: l) < bondProd (p :: l) := by
  induction l generalizing p with
  | nil => simpa [trProd, bondProd] using (hl p (by simp)).2
  | cons r l ih =>
    have hp := hl p (by simp)
    have hrest : ∀ s ∈ r :: l, 0 < (s.1 : K) ∧ (s.1 : K) < s.2 := fun s hs => hl s (List.mem_cons_of_mem _ hs)
    have hlt := ih r hrest
    have hT : 0 < trProd (r :: l) := trProd_pos _ fun s hs => (hrest s hs).1
    rw [trProd_cons p, bondProd_cons p]
    calc (p.1 : K) * trProd (r :: l) < p.2 * trProd (r :: l) := mul_lt_mul_of_pos_right hp.2 hT
      _ < p.2 * bondProd (r :: l) := mul_lt_mul_of_pos_left hlt (lt_trans hp.1 hp.2)

/-- **Every chain with at least one bond is heavier than its free word** when each bond
    factor exceeds its block trace. -/
theorem chain_gt_free (t₀ : K) (l : List (Kˣ × K)) (hne : l ≠ [])
    (h₀ : 0 < t₀) (hl : ∀ p ∈ l, 0 < (p.1 : K) ∧ (p.1 : K) < p.2) :
    t₀ * trProd l < t₀ * bondProd l := by
  apply mul_lt_mul_of_pos_left _ h₀
  cases l with
  | nil => exact absurd rfl hne
  | cons p l => exact trProd_lt_bondProd p l hl

/-- `B_diff = E₀ (tr W_free − tr W_chain) < 0`: the chain unbinds. -/
theorem chain_unbinds (E₀ t₀ : K) (l : List (Kˣ × K)) (hne : l ≠ []) (hE : 0 < E₀)
    (h₀ : 0 < t₀) (hl : ∀ p ∈ l, 0 < (p.1 : K) ∧ (p.1 : K) < p.2) :
    E₀ * (t₀ * trProd l - t₀ * bondProd l) < 0 :=
  mul_neg_of_pos_of_neg hE (sub_neg.mpr (chain_gt_free t₀ l hne h₀ hl))

end Chain

/-! ## The closed forms are positive for `q > 1` -/

section ClosedForms

variable {K : Type*} [CommRing K]

/-- Denominator polynomial of `tr p` (in `q`). -/
def Dp (q : K) : K := q^18 - 3*q^16 + 7*q^14 - 8*q^12 + 10*q^10 - 9*q^8 + 10*q^6 - 6*q^4 + 3*q^2 - 1
/-- Numerator polynomial of `μ_p − 1` after the factor `(q² − 1)⁴ (q⁴ + q² + 1)`. -/
def Pp (q : K) : K := q^10 - q^8 + 4*q^6 - 4*q^4 + 2*q^2 - 1
/-- Denominator polynomial of `tr n`. -/
def Dn (q : K) : K := q^14 - 3*q^12 + 4*q^10 - 4*q^8 + 5*q^6 - 4*q^4 + 3*q^2 - 1

theorem Dp_y (q : K) : Dp q = let y := q^2 - 1;
    4 + 21*y + 49*y^2 + 75*y^3 + 82*y^4 + 67*y^5 + 41*y^6 + 19*y^7 + 6*y^8 + y^9 := by
  simp only [Dp]; ring

theorem Pp_y (q : K) : Pp q = let y := q^2 - 1;
    1 + 7*y + 12*y^2 + 10*y^3 + 4*y^4 + y^5 := by
  simp only [Pp]; ring

theorem Dn_y (q : K) : Dn q = let y := q^2 - 1;
    1 + 3*y + 3*y^2 + 4*y^3 + 6*y^4 + 7*y^5 + 4*y^6 + y^7 := by
  simp only [Dn]; ring

variable [LinearOrder K] [IsStrictOrderedRing K]

private theorem unit_inv_pos_cf {u : Kˣ} (hu : 0 < (u : K)) : 0 < (↑u⁻¹ : K) := by
  by_contra hle
  push_neg at hle
  have h1 : (u : K) * (↑u⁻¹ : K) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hu.le hle
  rw [u.mul_inv] at h1
  linarith [zero_lt_one (α := K)]

variable {q : K} (hq : 1 < q)
include hq

theorem y_pos : 0 < q^2 - 1 := by nlinarith

theorem Dp_pos : 0 < Dp q := by
  rw [Dp_y]; have := y_pos hq; positivity
theorem Pp_pos : 0 < Pp q := by
  rw [Pp_y]; have := y_pos hq; positivity
theorem Dn_pos : 0 < Dn q := by
  rw [Dn_y]; have := y_pos hq; positivity

/-- `tr p` and `tr n` closed forms are positive for unit denominators `u₁ = 4 q⁹ (q²+1)²` and `u₂ = 4 q⁹`. -/
theorem trace_closed_forms_positive (u₁ u₂ : Kˣ)
    (hu₁ : (u₁ : K) = 4 * q^9 * (q^2 + 1)^2) (hu₂ : (u₂ : K) = 4 * q^9) :
    0 < (q^4 + 1) * Dp q * (↑u₁⁻¹ : K) ∧ 0 < (q^4 + 1) * Dn q * (↑u₂⁻¹ : K) := by
  have hq0 : 0 < q := by linarith
  have hDp := Dp_pos hq
  have hDn := Dn_pos hq
  have hu₁_pos : 0 < (↑u₁⁻¹ : K) := unit_inv_pos_cf (by rw [hu₁]; positivity)
  have hu₂_pos : 0 < (↑u₂⁻¹ : K) := unit_inv_pos_cf (by rw [hu₂]; positivity)
  exact ⟨mul_pos (by positivity) hu₁_pos, mul_pos (by positivity) hu₂_pos⟩

/-- `μ_p − 1 = (q²−1)⁴ (q⁴+q²+1) Pp · (q² (q²+1) Dp)⁻¹ > 0` for `q > 1`. -/
theorem mu_p_sub_one_pos (u : Kˣ) (hu : (u : K) = q^2 * (q^2 + 1) * Dp q) :
    0 < (q^2 - 1)^4 * (q^4 + q^2 + 1) * Pp q * (↑u⁻¹ : K) := by
  have hq0 : 0 < q := by linarith
  have := y_pos hq; have := Pp_pos hq; have := Dp_pos hq
  have hu_pos : 0 < (↑u⁻¹ : K) := unit_inv_pos_cf (by rw [hu]; positivity)
  exact mul_pos (by positivity) hu_pos

/-- `μ_n − 1 = (q²−1)⁵ (q⁴+q²+1)(q⁴−q²+1) · (q² (q²+1) Dn)⁻¹ > 0` for `q > 1`. -/
theorem mu_n_sub_one_pos (u : Kˣ) (hu : (u : K) = q^2 * (q^2 + 1) * Dn q) :
    0 < (q^2 - 1)^5 * (q^4 + q^2 + 1) * (q^4 - q^2 + 1) * (↑u⁻¹ : K) := by
  have hq0 : 0 < q := by linarith
  have hy := y_pos hq; have := Dn_pos hq
  have h4 : 0 < q^4 - q^2 + 1 := by nlinarith [sq_nonneg (q^2 - 1)]
  have hu_pos : 0 < (↑u⁻¹ : K) := unit_inv_pos_cf (by rw [hu]; positivity)
  exact mul_pos (by positivity) hu_pos

end ClosedForms

section SingleCrossing

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Low-degree part `∑_{i<m} a i · y^i` (the negated coefficients). -/
def lowPart (a : ℕ → K) (m : ℕ) (y : K) : K := ∑ i ∈ Finset.range m, a i * y ^ i
/-- High-degree part `∑_{m ≤ j < d} b j · y^j`. -/
def highPart (b : ℕ → K) (m d : ℕ) (y : K) : K := ∑ j ∈ Finset.Ico m d, b j * y ^ j

theorem lowPart_scale (a : ℕ → K) (m : ℕ) (ha : ∀ i, 0 ≤ a i) (h0 : 0 < a 0) (hm : 0 < m)
    {y t : K} (hy : 0 < y) (ht : 1 < t) :
    lowPart a m (y * t) < t ^ m * lowPart a m y := by
  unfold lowPart
  rw [Finset.mul_sum]
  apply Finset.sum_lt_sum
  · intro i hi
    have hi' : i ≤ m := le_of_lt (Finset.mem_range.mp hi)
    have : t ^ i ≤ t ^ m := pow_le_pow_right₀ ht.le hi'
    rw [mul_pow]
    have hp : 0 ≤ a i * y ^ i := mul_nonneg (ha i) (pow_nonneg hy.le i)
    nlinarith
  · refine ⟨0, Finset.mem_range.mpr hm, ?_⟩
    have : 1 < t ^ m := one_lt_pow₀ ht hm.ne'
    simp only [pow_zero, mul_one]
    nlinarith

theorem highPart_scale (b : ℕ → K) (m d : ℕ) (hb : ∀ j, 0 ≤ b j)
    {y t : K} (hy : 0 < y) (ht : 1 < t) :
    t ^ m * highPart b m d y ≤ highPart b m d (y * t) := by
  unfold highPart
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  have hj' : m ≤ j := (Finset.mem_Ico.mp hj).1
  have : t ^ m ≤ t ^ j := pow_le_pow_right₀ ht.le hj'
  rw [mul_pow]
  have hp : 0 ≤ b j * y ^ j := mul_nonneg (hb j) (pow_nonneg hy.le j)
  nlinarith

/-- **Single crossing** over `[CommRing K]` when `y` is a positive unit `(uy : Kˣ)`. -/
theorem single_crossing (a b : ℕ → K) (m d : ℕ) (ha : ∀ i, 0 ≤ a i) (h0 : 0 < a 0) (hm : 0 < m)
    (hb : ∀ j, 0 ≤ b j) {y y' : K} {uy : Kˣ} (huy : (uy : K) = y)
    (hy : 0 < y) (hyy : y < y')
    (hP : lowPart a m y ≤ highPart b m d y) :
    lowPart a m y' < highPart b m d y' := by
  have huy_inv_pos : 0 < (↑uy⁻¹ : K) := by
    by_contra hle
    push_neg at hle
    have h1 : (uy : K) * (↑uy⁻¹ : K) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by rw [huy]; exact hy.le) hle
    rw [uy.mul_inv] at h1
    linarith [zero_lt_one (α := K)]
  set t : K := y' * (↑uy⁻¹ : K) with ht_def
  have ht : 1 < t := by
    calc (1 : K) = y * (↑uy⁻¹ : K) := by rw [← huy, uy.mul_inv]
      _ < y' * (↑uy⁻¹ : K) := mul_lt_mul_of_pos_right hyy huy_inv_pos
  have hy' : y' = y * t := by
    rw [ht_def, ← huy]
    calc y' = y' * ((uy : K) * (↑uy⁻¹ : K)) := by rw [uy.mul_inv, mul_one]
      _ = (uy : K) * (y' * (↑uy⁻¹ : K)) := by ring
  have htm : 0 < t ^ m := pow_pos (by linarith) m
  rw [hy']
  calc lowPart a m (y * t) < t ^ m * lowPart a m y := lowPart_scale a m ha h0 hm hy ht
    _ ≤ t ^ m * highPart b m d y := mul_le_mul_of_nonneg_left hP htm.le
    _ ≤ highPart b m d (y * t) := highPart_scale b m d hb hy ht

end SingleCrossing

end QOU.Mass.LightNucleiGGChainSign
