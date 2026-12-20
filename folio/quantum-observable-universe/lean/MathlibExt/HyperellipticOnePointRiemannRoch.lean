import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Tactic.Ring

/-!
# One-point Riemann–Roch and Weierstrass gaps on a hyperelliptic curve

Bean `qou-mq3p` (step 2: Riemann–Roch beyond `ℙ¹`). Over any commutative ring `K` (nontrivial for
the dimension count), with no `ℝ` or `ℂ`.

Over a field `K`, let `C : y² = f(x)` with `deg f = 2g + 1`, and `∞` its point at infinity.
The functions with poles only at `∞` form the coordinate ring `K[x] ⊕ K[x]·y`, where `x` has
a pole of order `2` and `y` one of order `2g + 1`, so `L(n∞)` is spanned by the `xⁱ` with
`2i ≤ n` and the `xʲy` with `2j + 2g + 1 ≤ n` ([farkas-kra1992] §III.7). This file takes that
description of `L(n∞)` as its definition (`rrSpace g n`, a `K`-submodule of `K[x] × K[x]`) and
proves, from it:

* `finrank_rrSpace`: `dim L(n∞) = ⌊n/2⌋ + 1 + (⌊(n+1)/2⌋ − g)` (`ellHyp g n`);
* `riemann_roch`: `ℓ(m∞) − ℓ((2g − 2 − m)∞) = m + 1 − g` for every integer `m`, the canonical
  class being `(2g − 2)∞` (the divisor of `dx/y`);
* `ellHyp_zero`, `ellHyp_mono`, `ellHyp_step`, `ellHyp_one`, `ellHyp_nonspecial`: the fields of
  `ell` in `QOU.BringsSurface.ReyesCaroccaWeierstrass.WeierstrassTheory`, so this is an explicit
  instance of them at `∞`;
* `gap_iff`, `weightOf_ellHyp`: the gaps at `∞` are `1, 3, …, 2g − 1` and its Weierstrass weight
  is `g(g − 1)/2` (same `weightOf` formula as `ReyesCaroccaWeierstrass`);
* `mulHyp_mem`: pole orders add under the product of `K[x, y]/(y² − f)`.

Not formalised here: that `K[x] ⊕ K[x]·y` is the ring of functions regular off `∞` and that the pole
order at `∞` is the weight above (this needs the function field and its places).

-- Ref: [farkas-kra1992] Farkas, Kra, Riemann Surfaces, §III.7.
-/

set_option autoImplicit false

namespace HyperellipticOnePoint

open Polynomial

variable {K : Type*} [CommRing K]

/-- `ℓ(n∞)` on a hyperelliptic curve of genus `g`. -/
def ellHyp (g n : ℕ) : ℕ := n / 2 + 1 + ((n + 1) / 2 - g)

/-- The space `L(n∞)` inside the coordinate ring `K[x] ⊕ K[x]·y`. -/
noncomputable def rrSpace (g n : ℕ) : Submodule K (K[X] × K[X]) :=
  (degreeLT K (n / 2 + 1)).prod (degreeLT K ((n + 1) / 2 - g))

theorem natDegree_lt_iff {p : K[X]} {m : ℕ} :
    p ∈ degreeLT K m ↔ p = 0 ∨ p.natDegree < m := by
  rw [mem_degreeLT]
  by_cases hp : p = 0
  · subst hp; simp only [degree_zero, true_or, iff_true]; exact WithBot.bot_lt_coe m
  · rw [← natDegree_lt_iff_degree_lt hp]; simp [hp]

/-- Membership in `L(n∞)` is the pole-order bound at `∞`: `x` has a pole of order `2`
and `y` one of order `2g + 1`. -/
theorem mem_rrSpace_iff (g n : ℕ) (u : K[X] × K[X]) :
    u ∈ rrSpace g n ↔ (u.1 = 0 ∨ 2 * u.1.natDegree ≤ n) ∧
      (u.2 = 0 ∨ 2 * u.2.natDegree + 2 * g + 1 ≤ n) := by
  simp only [rrSpace, Submodule.mem_prod, natDegree_lt_iff]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨h1.imp_right fun h => by omega, h2.imp_right fun h => by omega⟩
  · rintro ⟨h1, h2⟩
    refine ⟨h1.imp_right fun h => by omega, h2.imp_right fun h => by omega⟩

/-- Coordinates of `L(n∞)`. -/
noncomputable def rrSpaceEquiv (g n : ℕ) :
    rrSpace (K := K) g n ≃ₗ[K] (Fin (n / 2 + 1) → K) × (Fin ((n + 1) / 2 - g) → K) where
  toFun u := (degreeLTEquiv K _ ⟨u.1.1, u.2.1⟩,
    degreeLTEquiv K _ ⟨u.1.2, u.2.2⟩)
  map_add' u v := by
    simp only [Submodule.coe_add, Prod.fst_add, Prod.snd_add]
    rw [Prod.mk_add_mk, ← map_add, ← map_add]; rfl
  map_smul' c u := by
    simp only [Submodule.coe_smul, Prod.smul_fst, Prod.smul_snd, RingHom.id_apply]
    rw [Prod.smul_mk, ← map_smul, ← map_smul]; rfl
  invFun v := ⟨(((degreeLTEquiv K _).symm v.1).1,
      ((degreeLTEquiv K _).symm v.2).1),
    ⟨((degreeLTEquiv K _).symm v.1).2,
      ((degreeLTEquiv K _).symm v.2).2⟩⟩
  left_inv u := by
    ext1
    simp only [LinearEquiv.symm_apply_apply]
  right_inv v := by
    simp only [Subtype.coe_eta, LinearEquiv.apply_symm_apply]

theorem finrank_rrSpace [Nontrivial K] (g n : ℕ) :
    Module.finrank K (rrSpace (K := K) g n) = ellHyp g n := by
  rw [LinearEquiv.finrank_eq (rrSpaceEquiv g n), Module.finrank_prod,
    Module.finrank_fin_fun, Module.finrank_fin_fun]
  rfl

/-! ## Riemann–Roch for one-point divisors -/

/-- `ℓ(m∞)` for an integer `m`, `0` when `m < 0`. -/
def ellHypZ (g : ℕ) (m : ℤ) : ℤ := if m < 0 then 0 else (ellHyp g m.toNat : ℤ)

/-- **Riemann–Roch** for the divisors `m∞`, with canonical class `(2g − 2)∞`:
`ℓ(m∞) − ℓ((2g − 2 − m)∞) = m + 1 − g` for every integer `m`. -/
theorem riemann_roch (g : ℕ) (m : ℤ) :
    ellHypZ g m - ellHypZ g (2 * g - 2 - m) = m + 1 - g := by
  unfold ellHypZ ellHyp
  split_ifs with h1 h2 h2 <;> push_cast <;> omega

/-- Riemann–Roch in the non-special range, `n ≥ 2g − 1`. -/
theorem ellHyp_nonspecial (g n : ℕ) (h : 2 * g - 1 ≤ n) : ellHyp g n = n + 1 - g := by
  unfold ellHyp; omega

theorem ellHyp_zero (g : ℕ) : ellHyp g 0 = 1 := by unfold ellHyp; omega

theorem ellHyp_mono (g n : ℕ) : ellHyp g n ≤ ellHyp g (n + 1) := by unfold ellHyp; omega

theorem ellHyp_step (g n : ℕ) : ellHyp g (n + 1) ≤ ellHyp g n + 1 := by unfold ellHyp; omega

/-- In genus `≥ 1` there is no function with a single simple pole at `∞`. -/
theorem ellHyp_one (g : ℕ) (hg : 1 ≤ g) : ellHyp g 1 = 1 := by unfold ellHyp; omega

/-- `ℓ((2g − 2)∞) = g`: the canonical space has dimension the genus. -/
theorem ellHyp_canonical (g : ℕ) (hg : 1 ≤ g) : ellHyp g (2 * g - 2) = g := by
  unfold ellHyp; omega

/-- **Weierstrass gaps at `∞`**: for `1 ≤ n ≤ 2g − 1`, `n` is a gap iff `n` is odd. -/
theorem gap_iff (g n : ℕ) (h1 : 1 ≤ n) (h2 : n ≤ 2 * g - 1) :
    ellHyp g n = ellHyp g (n - 1) ↔ n % 2 = 1 := by
  unfold ellHyp; omega

/-- No gaps past `2g − 1`. -/
theorem not_gap_of_lt (g n : ℕ) (h : 2 * g - 1 < n) : ellHyp g n = ellHyp g (n - 1) + 1 := by
  unfold ellHyp; omega

/-- The Weierstrass weight `Σ gaps − g(g + 1)/2`, as in `ReyesCaroccaWeierstrass.weightOf`. -/
def weightOf (g : ℕ) (e : ℕ → ℕ) : ℕ :=
  (∑ n ∈ Finset.Icc 1 (2 * g - 1), if e n = e (n - 1) then n else 0) - g * (g + 1) / 2

/-- Sum of the odd numbers in `[1, 2k]`. -/
theorem sum_odd_Icc (k : ℕ) :
    (∑ n ∈ Finset.Icc 1 (2 * k), if n % 2 = 1 then n else 0) = k ^ 2 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, Finset.sum_Icc_succ_top (by omega),
      Finset.sum_Icc_succ_top (by omega), ih]
    rw [if_pos (by omega), if_neg (by omega)]
    ring

/-- **`∞` is a Weierstrass point of weight `g(g − 1)/2`** (for `g ≥ 2` it is a Weierstrass
point; the gaps are `1, 3, …, 2g − 1`). -/
theorem weightOf_ellHyp (g : ℕ) : weightOf g (ellHyp g) = g * (g - 1) / 2 := by
  unfold weightOf
  have hs : (∑ n ∈ Finset.Icc 1 (2 * g - 1), if ellHyp g n = ellHyp g (n - 1) then n else 0)
      = g ^ 2 := by
    rcases Nat.eq_zero_or_pos g with rfl | hg
    · simp
    · rw [← sum_odd_Icc g, show 2 * g = 2 * g - 1 + 1 by omega,
        Finset.sum_Icc_succ_top (by omega), if_neg (by omega), add_zero,
        show 2 * g - 1 + 1 - 1 = 2 * g - 1 by omega]
      refine Finset.sum_congr rfl fun n hn => ?_
      rw [Finset.mem_Icc] at hn
      by_cases ho : n % 2 = 1
      · rw [if_pos ((gap_iff g n hn.1 hn.2).2 ho), if_pos ho]
      · rw [if_neg (fun h => ho ((gap_iff g n hn.1 hn.2).1 h)), if_neg ho]
  rw [hs]
  obtain ⟨c, hc⟩ := Nat.even_mul_pred_self g
  rcases Nat.eq_zero_or_pos g with rfl | hg
  · simp
  have h1 : g ^ 2 = g * (g - 1) + g := by
    rw [sq, ← Nat.mul_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel hg]
  have h2 : g * (g + 1) = g * (g - 1) + 2 * g := by
    rw [mul_add, mul_one, ← sq, h1]; ring
  rw [h1, h2, hc]
  omega

/-! ## Products of functions with poles at `∞` -/

/-- Multiplication in the coordinate ring `K[x, y]/(y² − f)`, written on `K[x] ⊕ K[x]·y`. -/
noncomputable def mulHyp (f : K[X]) (u v : K[X] × K[X]) : K[X] × K[X] :=
  (u.1 * v.1 + u.2 * v.2 * f, u.1 * v.2 + u.2 * v.1)

/-- **Pole orders add**: when `deg f ≤ 2g + 1`, `L(m∞) · L(n∞) ⊆ L((m + n)∞)`. -/
theorem mulHyp_mem {g m n : ℕ} {f : K[X]} (hf : f.natDegree ≤ 2 * g + 1)
    {u v : K[X] × K[X]} (hu : u ∈ rrSpace g m) (hv : v ∈ rrSpace g n) :
    mulHyp f u v ∈ rrSpace g (m + n) := by
  rw [mem_rrSpace_iff] at hu hv ⊢
  obtain ⟨a, b⟩ := u
  obtain ⟨c, d⟩ := v
  obtain ⟨ha, hb⟩ := hu
  obtain ⟨hc, hd⟩ := hv
  simp only [mulHyp] at *
  have ha' : 2 * a.natDegree ≤ m := by rcases ha with rfl | h <;> simp_all
  have hc' : 2 * c.natDegree ≤ n := by rcases hc with rfl | h <;> simp_all
  have hac := natDegree_mul_le (p := a) (q := c)
  constructor
  · right
    refine le_trans (Nat.mul_le_mul_left 2 (natDegree_add_le _ _)) ?_
    rw [← Nat.mul_max_mul_left]
    refine max_le (by omega) ?_
    rcases hb with rfl | hb
    · simp
    rcases hd with rfl | hd
    · simp
    have := natDegree_mul_le (p := b * d) (q := f)
    have := natDegree_mul_le (p := b) (q := d)
    omega
  · rcases hb with rfl | hb <;> rcases hd with rfl | hd
    · left; simp
    · right
      have := natDegree_mul_le (p := a) (q := d)
      simp only [zero_mul, add_zero]; omega
    · right
      have := natDegree_mul_le (p := b) (q := c)
      simp only [mul_zero, zero_add]; omega
    · right
      have := natDegree_mul_le (p := a) (q := d)
      have := natDegree_mul_le (p := b) (q := c)
      have := natDegree_add_le (a * d) (b * c)
      have : (a * d + b * c).natDegree ≤ (a * d).natDegree ∨
          (a * d + b * c).natDegree ≤ (b * c).natDegree := by
        rcases le_total (a * d).natDegree (b * c).natDegree with h | h
        · exact Or.inr (by rw [max_eq_right h] at this; exact this)
        · exact Or.inl (by rw [max_eq_left h] at this; exact this)
      omega

end HyperellipticOnePoint
