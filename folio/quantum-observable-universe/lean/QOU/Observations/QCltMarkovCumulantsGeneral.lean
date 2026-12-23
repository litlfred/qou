import QOU.Observations.QCltMarkovCumulants
import Mathlib.Tactic.NoncommRing

/-!
# Fifth and sixth cumulants of the centred generator sum under a Markov trace

This file continues `QCltMarkovCumulants` (which treats `κ₄`). Let `T : MarkovTower δ ε` be
a Markov trace on the Temperley–Lieb tower over a commutative ring `K`. Write `X_i = e_i − ε` and
`S_n = Σ_{i<n} X_i`, and let `mom T n k = τ_n(S_n^k)`.

## Main results

* `eps_mul_delta_eps_sub_one`: every Markov tower satisfies `ε (δ ε − 1) = 0`. The element
  `e₁e₀e₁ = e₁` has trace `ε`, and by cyclicity it also equals `δ ε²`. So a Markov trace on
  the tower exists only for `ε = δ⁻¹` (the Jones trace) or `ε = 0`. The constraint is used
  in the slope computations below; without it, `κ₅` and `κ₆` are not affine.
* `mom5_succ` and `mom6_succ`: the moment recursions from level `n` to level `n + 1`. Each
  one expands `(ι S_n + X_last)^r` into cyclic necklace classes (`cyc5`, `cyc6`, valid for
  any linear functional `φ` with `φ(xy) = φ(yx)`). It then evaluates every class through
  the block lemmas `tau_block1`, `tau_block2` and `tau_XX_of_psi`/`tau_XXX_of_psi`.
* `kappa5_eq`: `κ₅(S_{m+1}) = (m+1)·slope5 δ ε + (κ₅(S_1) − slope5 δ ε)`. This is affine for
  `n ≥ 1`, with `slope5 = ε(δ−ε)(δ³ − 24δ²ε + 51δε² − 24ε³ + 5ε)`.
* `kappa6_eq`: `κ₆(S_{m+2}) = (m+2)·slope6 δ ε + (κ₆(S_2) − 2·slope6 δ ε)`. This is affine
  for `n ≥ 2`, with `slope6` as defined below.

## Not proved here

Affineness of `κ_r` for general `r`. The route would need three things this file does not
contain:
1. a shift endomorphism `TL_n → TL_{n+1}` (`e_i ↦ e_{i+1}`) with `τ ∘ shift = τ`;
2. factorisation of `τ` across index gaps `≥ 2`;
3. Möbius inversion of joint cumulants over set partitions, showing that a joint cumulant
   of `X_{i₁}, …, X_{i_r}` vanishes unless the indices form a connected cluster.

`τ ∘ shift = τ` should follow from uniqueness of the Markov trace (via
`TemperleyLiebMarkov.sup_eq_top`), but neither the shift nor that uniqueness statement
exists in the library.
-/


namespace QOU.Observations.QCltMarkovCumulantsGeneral

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

include T in
theorem eps_mul_delta_eps_sub_one : ε * (δ * ε - 1) = 0 := by
  have hadj := last_adj (K := K) δ 0
  have h1 : T.τ 2 (gen (δ := δ) (Fin.last 1) * gen (Fin.castSucc (Fin.last 0))
      * gen (Fin.last 1)) = ε := by
    rw [gen, gen, hadj]; exact tau_e T _
  have h2 : T.τ 2 (gen (δ := δ) (Fin.last 1) * gen (Fin.castSucc (Fin.last 0))
      * gen (Fin.last 1)) = δ * ε ^ 2 := by
    rw [T.tr_comm, ← mul_assoc, gen, e_sq', smul_mul_assoc, map_smul,
      tau_e_mul_e T _ _ (by decide), smul_eq_mul]
  linear_combination h1 - h2

/-- `X^k = p_k X + q_k`. -/
def pq (δ ε : K) : ℕ → K × K
  | 0 => (0, 1)
  | k + 1 => ((δ - 2 * ε) * (pq δ ε k).1 + (pq δ ε k).2, (δ * ε - ε ^ 2) * (pq δ ε k).1)

theorem X_pow {n : ℕ} (i : Fin n) (k : ℕ) :
    X (δ := δ) ε i ^ k = (pq δ ε k).1 • X ε i + algebraMap K _ (pq δ ε k).2 := by
  induction k with
  | zero => simp [pq]
  | succ k ih =>
    rw [pow_succ, ih, add_mul, smul_mul_assoc, X_sq, pq]
    simp only [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, smul_add, smul_smul]
    module


/-- A single top block: `τ(ι(x)·X^j) = q_j τ(x)`. -/
theorem tau_block1 (n : ℕ) (x : TLFin K δ n) (j : ℕ) :
    T.τ (n + 1) (incl δ n x * X ε (Fin.last n) ^ j) = (pq δ ε j).2 * T.τ n x := by
  rw [X_pow, mul_add, mul_smul_comm, map_add, map_smul, tau_incl_mul_top,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, map_smul, T.tr_incl,
    smul_eq_mul, smul_eq_mul, mul_zero, zero_add]

/-- Two top blocks reduce to one `X … X` word and a product. -/
theorem tau_block2 (n : ℕ) (x y : TLFin K δ n) (j k : ℕ) :
    T.τ (n + 1) (incl δ n x * X ε (Fin.last n) ^ j * incl δ n y * X ε (Fin.last n) ^ k)
      = (pq δ ε j).1 * (pq δ ε k).1
          * T.τ (n + 1) (incl δ n x * X ε (Fin.last n) * incl δ n y * X ε (Fin.last n))
        + (pq δ ε j).2 * (pq δ ε k).2 * T.τ n (x * y) := by
  have z1 : T.τ (n + 1) (incl δ n x * X ε (Fin.last n) * incl δ n y) = 0 := by
    rw [T.tr_comm, ← mul_assoc, ← map_mul]; exact tau_incl_mul_top T n _
  have z2 : T.τ (n + 1) (incl δ n x * incl δ n y * X ε (Fin.last n)) = 0 := by
    rw [← map_mul]; exact tau_incl_mul_top T n _
  have z3 : T.τ (n + 1) (incl δ n x * incl δ n y) = T.τ n (x * y) := by
    rw [← map_mul, T.tr_incl]
  rw [X_pow, X_pow]
  simp only [Algebra.algebraMap_eq_smul_one, add_mul, mul_add, smul_mul_assoc, mul_smul_comm,
    mul_one, map_add, map_smul, smul_eq_mul, z1, z2, z3]
  ring

/-- The `X … X` word through a conditional expectation `e ι(y) e = ι(ψ) e`. -/
theorem tau_XX_of_psi (n : ℕ) (x y ψ : TLFin K δ n)
    (h : gen (δ := δ) (Fin.last n) * incl δ n y * gen (Fin.last n)
      = incl δ n ψ * gen (Fin.last n)) :
    T.τ (n + 1) (incl δ n x * X ε (Fin.last n) * incl δ n y * X ε (Fin.last n))
      = ε * T.τ n (x * ψ) - ε ^ 2 * T.τ n (x * y) := by
  have a1 : T.τ (n + 1) (incl δ n x * gen (Fin.last n) * incl δ n y * gen (Fin.last n))
      = ε * T.τ n (x * ψ) := by
    rw [mul_assoc (incl δ n x * _), mul_assoc, ← mul_assoc (gen _), h, ← mul_assoc, ← map_mul,
      T.tr_markov]
  have a2 : T.τ (n + 1) (incl δ n x * gen (Fin.last n) * incl δ n y)
      = ε * T.τ n (x * y) := by
    rw [T.tr_comm, ← mul_assoc, ← map_mul, T.tr_markov, T.tr_comm]
  have a3 : T.τ (n + 1) (incl δ n x * incl δ n y * gen (Fin.last n))
      = ε * T.τ n (x * y) := by
    rw [← map_mul, T.tr_markov]
  have a4 : T.τ (n + 1) (incl δ n x * incl δ n y) = T.τ n (x * y) := by
    rw [← map_mul, T.tr_incl]
  simp only [X, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
    mul_smul_comm, mul_one, map_sub, map_smul, smul_eq_mul, a1, a2, a3, a4]
  ring

/-- Moments. -/
noncomputable def mom (n k : ℕ) : K := T.τ n (S (δ := δ) ε n ^ k)

theorem mom_one (n : ℕ) : mom T n 1 = 0 := by rw [mom, pow_one, tau_S]

theorem mom_zero (n : ℕ) : mom T n 0 = 1 := by rw [mom, pow_zero, tau_one]

theorem mom_two (n : ℕ) : mom T n 2 = n * (δ * ε - ε ^ 2) := by rw [mom, sq, tau_S_sq]

theorem mom_three (n : ℕ) : mom T n 3 = n * ((δ - 2 * ε) * (δ * ε - ε ^ 2)) := by
  rw [mom, pow_succ, sq, tau_S_cube]

theorem mom_four (m : ℕ) : mom T (m + 1) 4
    = ((m + 1 : ℕ) : K) * ((δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2))
            - 2 * (δ * ε) * (δ * ε - ε ^ 2) - 3 * (δ * ε - ε ^ 2) ^ 2)
        + 2 * (δ * ε) * (δ * ε - ε ^ 2) + 3 * (((m + 1 : ℕ) : K) * (δ * ε - ε ^ 2)) ^ 2 := by
  have h := kappa4_eq T (δ := δ) (ε := ε) m
  rw [tau_S_sq] at h
  rw [mom, show S (δ := δ) ε (m + 1) ^ 4 = S ε (m + 1) * S ε (m + 1) * S ε (m + 1) * S ε (m + 1)
    by simp only [pow_succ, pow_zero, one_mul]]
  linear_combination h

/-! ## Joint moments with the lower sum -/

theorem jm1 (m j : ℕ) :
    T.τ (m + 1) (S (δ := δ) ε (m + 1) * incl δ m (S ε m) ^ j) = mom T m (j + 1) := by
  rw [S_succ, add_mul, map_add, ← map_pow, ← map_mul, T.tr_incl, tau_top_mul_incl, add_zero,
    mom, pow_succ']

theorem jm2 (m j : ℕ) :
    T.τ (m + 1) (S (δ := δ) ε (m + 1) ^ 2 * incl δ m (S ε m) ^ j)
      = mom T m (j + 2) + (δ * ε - ε ^ 2) * mom T m j := by
  rw [S_succ, ← map_pow]
  set a := incl δ m (S (δ := δ) ε m ^ j)
  set A := incl δ m (S (δ := δ) ε m)
  set t := X (δ := δ) ε (Fin.last m)
  have e1 : T.τ (m + 1) (A * A * a) = mom T m (j + 2) := by
    rw [← map_mul, ← map_mul, T.tr_incl, mom, add_comm, pow_add, sq]
  have e2 : T.τ (m + 1) (A * t * a) = 0 := by
    rw [mul_assoc, T.tr_comm, mul_assoc, ← map_mul]; exact tau_top_mul_incl T m _
  have e3 : T.τ (m + 1) (t * A * a) = 0 := by
    rw [mul_assoc, ← map_mul]; exact tau_top_mul_incl T m _
  have e4 : T.τ (m + 1) (t * t * a) = (δ * ε - ε ^ 2) * mom T m j := by
    rw [T.tr_comm, tau_incl_mul_top_sq, mom]
  simp only [sq, add_mul, mul_add, map_add, e1, e2, e3, e4]
  ring


/-! ## Cyclic expansions -/

section Cyclic
variable {A : Type*} [Ring A] [Algebra K A] (φ : A →ₗ[K] K)
  (hφ : ∀ x y : A, φ (x * y) = φ (y * x)) (s t : A)
include hφ
theorem cyc5 : φ ((s + t) ^ 5) =
    1 * φ (s * s * s * s * s) + 5 * φ (s * s * s * s * t) + 5 * φ (s * s * s * t * t) + 5 * φ (s * s * t * s * t) + 5 * φ (s * s * t * t * t) + 5 * φ (s * t * s * t * t) + 5 * φ (s * t * t * t * t) + 1 * φ (t * t * t * t * t) := by
  have h2 : φ (s * s * s * t * s) = φ (s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h4 : φ (s * s * t * s * s) = φ (s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h6 : φ (s * s * t * t * s) = φ (s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h8 : φ (s * t * s * s * s) = φ (s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h9 : φ (s * t * s * s * t) = φ (s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h10 : φ (s * t * s * t * s) = φ (s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h12 : φ (s * t * t * s * s) = φ (s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h13 : φ (s * t * t * s * t) = φ (s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h14 : φ (s * t * t * t * s) = φ (s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h16 : φ (t * s * s * s * s) = φ (s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h17 : φ (t * s * s * s * t) = φ (s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h18 : φ (t * s * s * t * s) = φ (s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h19 : φ (t * s * s * t * t) = φ (s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h20 : φ (t * s * t * s * s) = φ (s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h21 : φ (t * s * t * s * t) = φ (s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h22 : φ (t * s * t * t * s) = φ (s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h23 : φ (t * s * t * t * t) = φ (s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h24 : φ (t * t * s * s * s) = φ (s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h25 : φ (t * t * s * s * t) = φ (s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h26 : φ (t * t * s * t * s) = φ (s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h27 : φ (t * t * s * t * t) = φ (s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h28 : φ (t * t * t * s * s) = φ (s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h29 : φ (t * t * t * s * t) = φ (s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h30 : φ (t * t * t * t * s) = φ (s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  simp only [pow_succ, pow_zero, one_mul, add_mul, mul_add, map_add, h2, h4, h6, h8, h9, h10, h12, h13, h14, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30]
  ring

theorem cyc6 : φ ((s + t) ^ 6) =
    1 * φ (s * s * s * s * s * s) + 6 * φ (s * s * s * s * s * t) + 6 * φ (s * s * s * s * t * t) + 6 * φ (s * s * s * t * s * t) + 6 * φ (s * s * s * t * t * t) + 3 * φ (s * s * t * s * s * t) + 6 * φ (s * s * t * s * t * t) + 6 * φ (s * s * t * t * s * t) + 6 * φ (s * s * t * t * t * t) + 2 * φ (s * t * s * t * s * t) + 6 * φ (s * t * s * t * t * t) + 3 * φ (s * t * t * s * t * t) + 6 * φ (s * t * t * t * t * t) + 1 * φ (t * t * t * t * t * t) := by
  have h2 : φ (s * s * s * s * t * s) = φ (s * s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h4 : φ (s * s * s * t * s * s) = φ (s * s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h6 : φ (s * s * s * t * t * s) = φ (s * s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h8 : φ (s * s * t * s * s * s) = φ (s * s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h10 : φ (s * s * t * s * t * s) = φ (s * s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h12 : φ (s * s * t * t * s * s) = φ (s * s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h14 : φ (s * s * t * t * t * s) = φ (s * s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h16 : φ (s * t * s * s * s * s) = φ (s * s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h17 : φ (s * t * s * s * s * t) = φ (s * s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h18 : φ (s * t * s * s * t * s) = φ (s * s * t * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h19 : φ (s * t * s * s * t * t) = φ (s * s * t * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h20 : φ (s * t * s * t * s * s) = φ (s * s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h22 : φ (s * t * s * t * t * s) = φ (s * s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h24 : φ (s * t * t * s * s * s) = φ (s * s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h25 : φ (s * t * t * s * s * t) = φ (s * s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h26 : φ (s * t * t * s * t * s) = φ (s * s * t * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h28 : φ (s * t * t * t * s * s) = φ (s * s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h29 : φ (s * t * t * t * s * t) = φ (s * t * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h30 : φ (s * t * t * t * t * s) = φ (s * s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h32 : φ (t * s * s * s * s * s) = φ (s * s * s * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h33 : φ (t * s * s * s * s * t) = φ (s * s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h34 : φ (t * s * s * s * t * s) = φ (s * s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h35 : φ (t * s * s * s * t * t) = φ (s * s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h36 : φ (t * s * s * t * s * s) = φ (s * s * t * s * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h37 : φ (t * s * s * t * s * t) = φ (s * s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h38 : φ (t * s * s * t * t * s) = φ (s * s * t * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h39 : φ (t * s * s * t * t * t) = φ (s * s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h40 : φ (t * s * t * s * s * s) = φ (s * s * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h41 : φ (t * s * t * s * s * t) = φ (s * s * t * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h42 : φ (t * s * t * s * t * s) = φ (s * t * s * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h43 : φ (t * s * t * s * t * t) = φ (s * t * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h44 : φ (t * s * t * t * s * s) = φ (s * s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h45 : φ (t * s * t * t * s * t) = φ (s * t * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h46 : φ (t * s * t * t * t * s) = φ (s * t * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h47 : φ (t * s * t * t * t * t) = φ (s * t * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h48 : φ (t * t * s * s * s * s) = φ (s * s * s * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h49 : φ (t * t * s * s * s * t) = φ (s * s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h50 : φ (t * t * s * s * t * s) = φ (s * s * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h51 : φ (t * t * s * s * t * t) = φ (s * s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h52 : φ (t * t * s * t * s * s) = φ (s * s * t * t * s * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h53 : φ (t * t * s * t * s * t) = φ (s * t * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h54 : φ (t * t * s * t * t * s) = φ (s * t * t * s * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h55 : φ (t * t * s * t * t * t) = φ (s * t * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h56 : φ (t * t * t * s * s * s) = φ (s * s * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h57 : φ (t * t * t * s * s * t) = φ (s * s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h58 : φ (t * t * t * s * t * s) = φ (s * t * s * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h59 : φ (t * t * t * s * t * t) = φ (s * t * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h60 : φ (t * t * t * t * s * s) = φ (s * s * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h61 : φ (t * t * t * t * s * t) = φ (s * t * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  have h62 : φ (t * t * t * t * t * s) = φ (s * t * t * t * t * t) := by
    refine (hφ _ _).trans ?_; simp only [← mul_assoc]
  simp only [pow_succ, pow_zero, one_mul, add_mul, mul_add, map_add, h2, h4, h6, h8, h10, h12, h14, h16, h17, h18, h19, h20, h22, h24, h25, h26, h28, h29, h30, h32, h33, h34, h35, h36, h37, h38, h39, h40, h41, h42, h43, h44, h45, h46, h47, h48, h49, h50, h51, h52, h53, h54, h55, h56, h57, h58, h59, h60, h61, h62]
  ring
end Cyclic


/-! ## Conditional expectations `e ι(S^b) e` -/

/-- `e · ι(X_m) · e = (1 − εδ) e` on level `m + 2`. -/
theorem e_X_e (m : ℕ) :
    gen (δ := δ) (Fin.last (m + 1)) * incl δ (m + 1) (X ε (Fin.last m)) * gen (Fin.last (m + 1))
      = (1 - ε * δ) • gen (δ := δ) (Fin.last (m + 1)) := by
  rw [X, map_sub, AlgHom.commutes, gen, gen, incl_e, mul_sub, sub_mul, last_adj,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_mul_assoc, e_sq', smul_smul,
    sub_smul, one_smul]

theorem psi1 (m : ℕ) :
    gen (δ := δ) (Fin.last (m + 1)) * incl δ (m + 1) (S ε (m + 1)) * gen (Fin.last (m + 1))
      = incl δ (m + 1) (δ • incl δ m (S ε m) + algebraMap K _ (1 - ε * δ))
          * gen (Fin.last (m + 1)) := by
  set e := gen (δ := δ) (Fin.last (m + 1))
  set u := incl δ (m + 1) (incl δ m (S (δ := δ) ε m))
  have hc : u * e = e * u := (incl_incl_commute δ m (S ε m)).eq
  have hwe := e_X_e (δ := δ) (ε := ε) m
  rw [S_succ, map_add, mul_add, add_mul, hwe, map_add, map_smul, AlgHom.commutes,
    Algebra.algebraMap_eq_smul_one, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul,
    ← hc, mul_assoc, gen, e_sq', mul_smul_comm]

theorem psi2 (m : ℕ) :
    gen (δ := δ) (Fin.last (m + 1)) * incl δ (m + 1) (S ε (m + 1) ^ 2) * gen (Fin.last (m + 1))
      = incl δ (m + 1) (δ • incl δ m (S ε m) ^ 2 + (2 * (1 - ε * δ)) • incl δ m (S ε m)
          + algebraMap K _ ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ))
          * gen (Fin.last (m + 1)) := by
  rw [map_pow, S_succ, map_add]
  set e := gen (δ := δ) (Fin.last (m + 1)) with he
  set u := incl δ (m + 1) (incl δ m (S (δ := δ) ε m))
  set w := incl δ (m + 1) (X (δ := δ) ε (Fin.last m))
  have hcu : Commute u e := incl_incl_commute δ m (S ε m)
  have hc : u * e = e * u := hcu.eq
  have hwe : e * w * e = (1 - ε * δ) • e := e_X_e m
  have hee : e * e = δ • e := by rw [he, gen, e_sq']
  have hww : w * w = (δ - 2 * ε) • w + algebraMap K _ (δ * ε - ε ^ 2) := by
    rw [← map_mul, X_sq, map_add, map_smul, AlgHom.commutes]
  have k1 : e * u * u * e = δ • (u * u * e) := by
    rw [mul_assoc e u u, ← (hcu.mul_left hcu).eq, mul_assoc, hee, mul_smul_comm]
  have k2 : e * u * w * e = (1 - ε * δ) • (u * e) := by
    rw [← hc, mul_assoc u e w, mul_assoc u, hwe, mul_smul_comm]
  have k3 : e * w * u * e = (1 - ε * δ) • (u * e) := by
    rw [mul_assoc (e * w) u e, hc, ← mul_assoc, hwe, smul_mul_assoc, ← hc]
  have k4 : e * w * w * e = ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ) • e := by
    rw [mul_assoc e w w, hww, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, hwe,
      Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_mul_assoc, hee, smul_smul,
      smul_smul]
    module
  simp only [sq, add_mul, mul_add, ← mul_assoc, k1, k2, k3, k4]
  simp only [map_add, map_smul, map_mul, AlgHom.commutes]
  simp only [Algebra.algebraMap_eq_smul_one, add_mul, smul_mul_assoc, one_mul,
    show incl δ (m + 1) (incl δ m (S (δ := δ) ε m)) = u from rfl]
  module

/-- `τ(S_{m+2}³ · ι S_{m+1}) = m₄ + 2v·m₂ + τ(s X s X)`. -/
theorem jm3 (m : ℕ) :
    T.τ (m + 2) (S (δ := δ) ε (m + 2) ^ 3 * incl δ (m + 1) (S ε (m + 1)))
      = mom T (m + 1) 4 + 2 * (δ * ε - ε ^ 2) * mom T (m + 1) 2
        + (δ * ε * m * (δ * ε - ε ^ 2) - ε ^ 2 * (m + 1) * (δ * ε - ε ^ 2)) := by
  have hst := tau_stst T (δ := δ) (ε := ε) m
  rw [S_succ (m + 1)]
  set A := incl δ (m + 1) (S (δ := δ) ε (m + 1)) with hA
  set t := X (δ := δ) ε (Fin.last (m + 1))
  have b1 : ∀ x, T.τ (m + 2) (incl δ (m + 1) x * t) = 0 := tau_incl_mul_top T (m + 1)
  have b2 : ∀ x, T.τ (m + 2) (incl δ (m + 1) x * (t * t))
      = (δ * ε - ε ^ 2) * T.τ (m + 1) x := tau_incl_mul_top_sq T (m + 1)
  have w1 : T.τ (m + 2) (A * A * A * A) = mom T (m + 1) 4 := by
    simp only [hA, ← map_mul, T.tr_incl, mom]; congr 1; simp only [pow_succ, pow_zero, one_mul]
  have w2 : T.τ (m + 2) (A * A * t * A) = 0 := by
    rw [T.tr_comm]; simp only [← mul_assoc]; simp only [hA, ← map_mul]; exact b1 _
  have w3 : T.τ (m + 2) (A * t * A * A) = 0 := by
    rw [T.tr_comm]; simp only [← mul_assoc]; rw [T.tr_comm]; simp only [← mul_assoc]
    simp only [hA, ← map_mul]; exact b1 _
  have w4 : T.τ (m + 2) (t * A * A * A) = 0 := by
    rw [mul_assoc, mul_assoc, T.tr_comm]; simp only [hA, ← map_mul]; exact b1 _
  have w5 : T.τ (m + 2) (A * t * t * A) = (δ * ε - ε ^ 2) * mom T (m + 1) 2 := by
    rw [T.tr_comm]; simp only [← mul_assoc]; rw [mul_assoc]; simp only [hA, ← map_mul]
    rw [b2, mom, sq (S (δ := δ) ε (m + 1))]
  have w6 : T.τ (m + 2) (t * A * t * A) = δ * ε * m * (δ * ε - ε ^ 2)
      - ε ^ 2 * (m + 1) * (δ * ε - ε ^ 2) := by
    rw [T.tr_comm]; simp only [← mul_assoc]; exact hst
  have w7 : T.τ (m + 2) (t * t * A * A) = (δ * ε - ε ^ 2) * mom T (m + 1) 2 := by
    rw [mul_assoc, T.tr_comm]; simp only [hA, ← map_mul]; rw [b2, mom, sq (S (δ := δ) ε (m + 1))]
  have w8 : T.τ (m + 2) (t * t * t * A) = 0 := by
    rw [T.tr_comm]; simp only [← mul_assoc]
    rw [show incl δ (m + 1) (S (δ := δ) ε (m + 1)) * t * t * t
      = incl δ (m + 1) (S ε (m + 1)) * t ^ 3 by simp only [pow_succ, pow_zero, one_mul, mul_assoc]]
    rw [tau_block1, tau_S, mul_zero]
  simp only [pow_succ, pow_zero, one_mul, add_mul, mul_add, map_add, w1, w2, w3, w4, w5, w6, w7,
    w8]
  ring

/-- The three-block word `τ(ιx X ιx X ιx X)` through `e ι(x) e = ι(ψ) e`,
`e ι(x²) e = ι(ψ') e`. -/
theorem tau_XXX_of_psi (n : ℕ) (x ψ ψ' : TLFin K δ n)
    (h : gen (δ := δ) (Fin.last n) * incl δ n x * gen (Fin.last n)
      = incl δ n ψ * gen (Fin.last n))
    (h' : gen (δ := δ) (Fin.last n) * incl δ n (x * x) * gen (Fin.last n)
      = incl δ n ψ' * gen (Fin.last n)) :
    T.τ (n + 1) (incl δ n x * X ε (Fin.last n) * incl δ n x * X ε (Fin.last n)
        * incl δ n x * X ε (Fin.last n))
      = ε * T.τ n (x * ψ * ψ) - ε ^ 2 * (2 * T.τ n (x * x * ψ) + T.τ n (x * ψ'))
        + 2 * ε ^ 3 * T.τ n (x * x * x) := by
  set e := gen (δ := δ) (Fin.last n)
  set y := incl δ n x with hy
  have hxx : incl δ n (x * x) = y * y := map_mul _ _ _
  rw [hxx] at h'
  have mk : ∀ z, T.τ (n + 1) (incl δ n z * e) = ε * T.τ n z := T.tr_markov n
  have t1 : T.τ (n + 1) (y * e * y * e * y * e) = ε * T.τ n (x * ψ * ψ) := by
    rw [show y * e * y * e * y * e = y * (e * y * e) * y * e by simp only [mul_assoc], h,
      show y * (incl δ n ψ * e) * y * e = y * incl δ n ψ * (e * y * e) by simp only [mul_assoc],
      h, show y * incl δ n ψ * (incl δ n ψ * e) = incl δ n (x * ψ * ψ) * e by
        simp only [hy, map_mul, mul_assoc], mk]
  have t2 : T.τ (n + 1) (y * e * y * e * y) = ε * T.τ n (x * x * ψ) := by
    rw [T.tr_comm, show y * (y * e * y * e) = y * y * (e * y * e) by simp only [mul_assoc], h, ← mul_assoc,
      hy, ← map_mul, ← map_mul, mk]
  have t3 : T.τ (n + 1) (y * e * y * y * e) = ε * T.τ n (x * ψ') := by
    rw [show y * e * y * y * e = y * (e * (y * y) * e) by simp only [mul_assoc], h', ← mul_assoc, hy,
      ← map_mul, mk]
  have t4 : T.τ (n + 1) (y * y * e * y * e) = ε * T.τ n (x * x * ψ) := by
    rw [show y * y * e * y * e = y * y * (e * y * e) by simp only [mul_assoc], h, ← mul_assoc, hy,
      ← map_mul, ← map_mul, mk]
  have t5 : T.τ (n + 1) (y * y * y * e) = ε * T.τ n (x * x * x) := by
    rw [hy, ← map_mul, ← map_mul, mk]
  have t6 : T.τ (n + 1) (y * y * e * y) = ε * T.τ n (x * x * x) := by
    rw [T.tr_comm, ← mul_assoc, ← mul_assoc, t5]
  have t7 : T.τ (n + 1) (y * e * y * y) = ε * T.τ n (x * x * x) := by
    rw [mul_assoc, T.tr_comm, ← mul_assoc, t5]
  have t8 : T.τ (n + 1) (y * y * y) = T.τ n (x * x * x) := by
    rw [hy, ← map_mul, ← map_mul, T.tr_incl]
  simp only [X, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
    mul_smul_comm, mul_one, map_sub, map_smul, smul_eq_mul, smul_sub, smul_smul]
  simp only [show gen (δ := δ) (Fin.last n) = e from rfl, t1, t2, t3, t4, t5, t6, t7, t8]
  ring


/-! ## The two-letter `X … X` words on level `m + 2` -/

theorem F1 (m a : ℕ) :
    T.τ (m + 2) (incl δ (m + 1) (S (δ := δ) ε (m + 1) ^ a) * X ε (Fin.last (m + 1))
        * incl δ (m + 1) (S ε (m + 1)) * X ε (Fin.last (m + 1)))
      = ε * (δ * T.τ (m + 1) (S (δ := δ) ε (m + 1) ^ a * incl δ m (S ε m))
          + (1 - ε * δ) * mom T (m + 1) a) - ε ^ 2 * mom T (m + 1) (a + 1) := by
  rw [tau_XX_of_psi T (m + 1) _ _ _ (psi1 m), mul_add, mul_smul_comm, map_add, map_smul,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, map_smul, smul_eq_mul, smul_eq_mul,
    mom, mom, ← pow_succ]

theorem F22 (m : ℕ) :
    T.τ (m + 2) (incl δ (m + 1) (S (δ := δ) ε (m + 1) ^ 2) * X ε (Fin.last (m + 1))
        * incl δ (m + 1) (S ε (m + 1) ^ 2) * X ε (Fin.last (m + 1)))
      = ε * (δ * (mom T m 4 + (δ * ε - ε ^ 2) * mom T m 2)
          + 2 * (1 - ε * δ) * (mom T m 3 + (δ * ε - ε ^ 2) * mom T m 1)
          + ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ) * mom T (m + 1) 2)
        - ε ^ 2 * mom T (m + 1) 4 := by
  rw [tau_XX_of_psi T (m + 1) _ _ _ (psi2 m)]
  have j2 := jm2 T (δ := δ) (ε := ε) m 2
  have j1 := jm2 T (δ := δ) (ε := ε) m 1
  rw [pow_one] at j1
  simp only [mul_add, mul_smul_comm, map_add, map_smul, Algebra.algebraMap_eq_smul_one, mul_one,
    smul_eq_mul, j1, j2, mom, ← pow_add]
  ring


theorem G3 (m : ℕ) :
    T.τ (m + 2) (incl δ (m + 1) (S (δ := δ) ε (m + 1)) * X ε (Fin.last (m + 1))
        * incl δ (m + 1) (S ε (m + 1)) * X ε (Fin.last (m + 1))
        * incl δ (m + 1) (S ε (m + 1)) * X ε (Fin.last (m + 1)))
      = ε * (δ ^ 2 * mom T m 3 + 2 * δ * (1 - ε * δ) * mom T m 2)
        - ε ^ 2 * (2 * (δ * (mom T m 3 + (δ * ε - ε ^ 2) * mom T m 1)
            + (1 - ε * δ) * mom T (m + 1) 2) + (δ * mom T m 3 + 2 * (1 - ε * δ) * mom T m 2))
        + 2 * ε ^ 3 * mom T (m + 1) 3 := by
  have h' := psi2 (δ := δ) (ε := ε) m
  rw [sq] at h'
  rw [tau_XXX_of_psi T (m + 1) _ _ _ (psi1 m) h']
  set A := incl δ m (S (δ := δ) ε m)
  set S1 := S (δ := δ) ε (m + 1)
  have g1 : T.τ (m + 1) (S1 * A * A) = mom T m 3 := by rw [mul_assoc, ← sq, jm1]
  have g2 : T.τ (m + 1) (S1 * A) = mom T m 2 := by simpa using jm1 T (δ := δ) (ε := ε) m 1
  have g3 : T.τ (m + 1) (S1 * S1 * A) = mom T m 3 + (δ * ε - ε ^ 2) * mom T m 1 := by
    simpa [sq] using jm2 T (δ := δ) (ε := ε) m 1
  have g4 : T.τ (m + 1) (S1 * A ^ 2) = mom T m 3 := jm1 T m 2
  have g5 : T.τ (m + 1) S1 = 0 := tau_S T _
  have g6 : T.τ (m + 1) (S1 * S1) = mom T (m + 1) 2 := by rw [mom, sq]
  have g7 : T.τ (m + 1) (S1 * S1 * S1) = mom T (m + 1) 3 := by
    rw [mom]; simp only [pow_succ, pow_zero, one_mul]; rfl
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add, map_smul,
    Algebra.algebraMap_eq_smul_one, mul_one, smul_eq_mul, g1, g2, g3, g4, g5, g6, g7]
  ring



/-! ## The fifth moment -/

theorem mom5_succ (m : ℕ) :
    mom T (m + 2) 5 = mom T (m + 1) 5 + 5 * ((pq δ ε 2).2 * mom T (m + 1) 3)
      + 5 * (ε * (δ * (mom T m 3 + (δ * ε - ε ^ 2) * mom T m 1) + (1 - ε * δ) * mom T (m + 1) 2)
          - ε ^ 2 * mom T (m + 1) 3)
      + 5 * ((pq δ ε 3).2 * mom T (m + 1) 2)
      + 5 * ((pq δ ε 1).1 * (pq δ ε 2).1
          * (ε * (δ * mom T m 2 + (1 - ε * δ) * mom T (m + 1) 1) - ε ^ 2 * mom T (m + 1) 2)
        + (pq δ ε 1).2 * (pq δ ε 2).2 * mom T (m + 1) 2)
      + (pq δ ε 5).2 := by
  have f2 := F1 T (δ := δ) (ε := ε) m 2
  have f1 := F1 T (δ := δ) (ε := ε) m 1
  have j21 := jm2 T (δ := δ) (ε := ε) m 1
  have j11 := jm1 T (δ := δ) (ε := ε) m 1
  simp only [pow_one, Nat.reduceAdd] at f1 f2 j21 j11
  rw [j21] at f2
  rw [j11] at f1
  rw [mom, S_succ (m + 1)]
  set s := incl δ (m + 1) (S (δ := δ) ε (m + 1)) with hs
  set t := X (δ := δ) ε (Fin.last (m + 1)) with ht
  rw [cyc5 (T.τ (m + 2)) (T.tr_comm (m + 2)) s t]
  have r1 : T.τ (m + 2) (s * s * s * s * s) = mom T (m + 1) 5 := by
    simp only [hs, ← map_mul, T.tr_incl, mom]; congr 1; simp only [pow_succ, pow_zero, one_mul]
  have r2 : T.τ (m + 2) (s * s * s * s * t) = 0 := by
    simp only [hs, ← map_mul]; exact tau_incl_mul_top T _ _
  have r3 : T.τ (m + 2) (s * s * s * t * t) = (pq δ ε 2).2 * mom T (m + 1) 3 := by
    rw [show s * s * s * t * t = incl δ (m + 1) (S ε (m + 1) ^ 3) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r4 : T.τ (m + 2) (s * s * t * s * t) = ε * (δ * (mom T m 3
      + (δ * ε - ε ^ 2) * mom T m 1) + (1 - ε * δ) * mom T (m + 1) 2)
      - ε ^ 2 * mom T (m + 1) 3 := by
    rw [show s * s * t * s * t = incl δ (m + 1) (S ε (m + 1) ^ 2) * t * s * t by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul], f2]
  have r5 : T.τ (m + 2) (s * s * t * t * t) = (pq δ ε 3).2 * mom T (m + 1) 2 := by
    rw [show s * s * t * t * t = incl δ (m + 1) (S ε (m + 1) ^ 2) * t ^ 3 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r6 : T.τ (m + 2) (s * t * s * t * t) = (pq δ ε 1).1 * (pq δ ε 2).1
          * (ε * (δ * mom T m 2 + (1 - ε * δ) * mom T (m + 1) 1) - ε ^ 2 * mom T (m + 1) 2)
        + (pq δ ε 1).2 * (pq δ ε 2).2 * mom T (m + 1) 2 := by
    rw [show s * t * s * t * t = s * t ^ 1 * s * t ^ 2 by
      simp only [pow_succ, pow_zero, one_mul, mul_assoc], hs, tau_block2,
      show T.τ (m + 1) (S (δ := δ) ε (m + 1) * S ε (m + 1)) = mom T (m + 1) 2 by rw [mom, sq]]
    rw [← hs, f1]
  have r7 : T.τ (m + 2) (s * t * t * t * t) = 0 := by
    rw [show s * t * t * t * t = s * t ^ 4 by simp only [pow_succ, pow_zero, one_mul, mul_assoc],
      hs, tau_block1, tau_S, mul_zero]
  have r8 : T.τ (m + 2) (t * t * t * t * t) = (pq δ ε 5).2 := by
    rw [show t * t * t * t * t = incl δ (m + 1) 1 * t ^ 5 by
      simp only [map_one, pow_succ, pow_zero, one_mul], tau_block1, tau_one, mul_one]
  rw [r1, r2, r3, r4, r5, r6, r7, r8]
  ring


/-! ## Cumulants -/

/-- The fifth classical cumulant of `S_n` (moment–cumulant formula). -/
noncomputable def kappa5 (n : ℕ) : K :=
  mom T n 5 - 5 * mom T n 4 * mom T n 1 - 10 * mom T n 3 * mom T n 2
    + 20 * mom T n 3 * mom T n 1 ^ 2 + 30 * mom T n 2 ^ 2 * mom T n 1
    - 60 * mom T n 2 * mom T n 1 ^ 3 + 24 * mom T n 1 ^ 5

/-- The slope of `κ₅`. -/
def slope5 (δ ε : K) : K :=
  ε * (δ - ε) * (δ ^ 3 - 24 * δ ^ 2 * ε + 51 * δ * ε ^ 2 - 24 * ε ^ 3 + 5 * ε)

theorem kappa5_succ (m : ℕ) : kappa5 T (m + 2) - kappa5 T (m + 1) = slope5 δ ε := by
  have hε := eps_mul_delta_eps_sub_one T
  simp only [kappa5, slope5, mom_one, mom5_succ, mom_two, mom_three]
  simp only [pq]
  push_cast
  linear_combination (-5 * ε * (δ - ε) * (m : K)) * hε

theorem mom_level_one (k : ℕ) : mom T 1 k = (pq δ ε k).2 := by
  have h1 : S (δ := δ) ε 1 = X ε (0 : Fin 1) := by simp [S]
  rw [mom, h1, X_pow, map_add, map_smul, tau_X, Algebra.algebraMap_eq_smul_one, map_smul,
    tau_one, smul_eq_mul, smul_eq_mul, mul_zero, mul_one, zero_add]

/-- **`κ₅(S_n)` is affine in `n` for `n ≥ 1`.** -/
theorem kappa5_eq (m : ℕ) :
    kappa5 T (m + 1) = ((m + 1 : ℕ) : K) * slope5 δ ε + (kappa5 T 1 - slope5 δ ε) := by
  induction m with
  | zero => push_cast; ring
  | succ m ih =>
    have := kappa5_succ T m
    rw [show m + 1 + 1 = m + 2 from rfl]
    push_cast at ih ⊢
    linear_combination this + ih

theorem kappa5_one : kappa5 T 1
    = (pq δ ε 5).2 - 10 * ((δ - 2 * ε) * (δ * ε - ε ^ 2)) * (δ * ε - ε ^ 2) := by
  simp only [kappa5, mom_one, mom_level_one, mom_two, mom_three]
  push_cast; ring


/-! ## The sixth moment -/

theorem mom6_succ (k : ℕ) :
    mom T (k + 3) 6 = mom T (k + 2) 6 + 6 * ((pq δ ε 2).2 * mom T (k + 2) 4) + 6 * (ε * (δ * (mom T (k + 1) 4 + 2 * (δ * ε - ε ^ 2) * mom T (k + 1) 2 + (δ * ε * (k : ℕ) * (δ * ε - ε ^ 2) - ε ^ 2 * ((k : ℕ) + 1) * (δ * ε - ε ^ 2))) + (1 - ε * δ) * mom T (k + 2) 3) - ε ^ 2 * mom T (k + 2) 4) + 6 * ((pq δ ε 3).2 * mom T (k + 2) 3) + 3 * (ε * (δ * (mom T (k + 1) 4 + (δ * ε - ε ^ 2) * mom T (k + 1) 2) + 2 * (1 - ε * δ) * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 4) + 6 * ((pq δ ε 1).1 * (pq δ ε 2).1 * (ε * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 3) + (pq δ ε 1).2 * (pq δ ε 2).2 * mom T (k + 2) 3) + 6 * ((pq δ ε 2).1 * (pq δ ε 1).1 * (ε * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 3) + (pq δ ε 2).2 * (pq δ ε 1).2 * mom T (k + 2) 3) + 6 * ((pq δ ε 4).2 * mom T (k + 2) 2) + 2 * (ε * (δ ^ 2 * mom T (k + 1) 3 + 2 * δ * (1 - ε * δ) * mom T (k + 1) 2) - ε ^ 2 * (2 * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) + (δ * mom T (k + 1) 3 + 2 * (1 - ε * δ) * mom T (k + 1) 2)) + 2 * ε ^ 3 * mom T (k + 2) 3) + 6 * ((pq δ ε 1).1 * (pq δ ε 3).1 * (ε * (δ * mom T (k + 1) 2 + (1 - ε * δ) * mom T (k + 2) 1) - ε ^ 2 * mom T (k + 2) 2) + (pq δ ε 1).2 * (pq δ ε 3).2 * mom T (k + 2) 2) + 3 * ((pq δ ε 2).1 * (pq δ ε 2).1 * (ε * (δ * mom T (k + 1) 2 + (1 - ε * δ) * mom T (k + 2) 1) - ε ^ 2 * mom T (k + 2) 2) + (pq δ ε 2).2 * (pq δ ε 2).2 * mom T (k + 2) 2) + (pq δ ε 6).2 := by
  have f1 := F1 T (δ := δ) (ε := ε) (k + 1) 1
  have f2 := F1 T (δ := δ) (ε := ε) (k + 1) 2
  have f3 := F1 T (δ := δ) (ε := ε) (k + 1) 3
  have f22 := F22 T (δ := δ) (ε := ε) (k + 1)
  have g := G3 T (δ := δ) (ε := ε) (k + 1)
  have j11 := jm1 T (δ := δ) (ε := ε) (k + 1) 1
  have j21 := jm2 T (δ := δ) (ε := ε) (k + 1) 1
  have j3 := jm3 T (δ := δ) (ε := ε) k
  simp only [pow_one, Nat.reduceAdd] at f1 f2 f3 f22 g j11 j21 j3
  rw [j11] at f1
  rw [j21] at f2
  rw [j3] at f3
  rw [mom, S_succ (k + 2)]
  set s := incl δ (k + 2) (S (δ := δ) ε (k + 2)) with hs
  set t := X (δ := δ) ε (Fin.last (k + 2)) with ht
  rw [cyc6 (T.τ (k + 3)) (T.tr_comm (k + 3)) s t]
  have hm : ∀ a b, T.τ (k + 2) (S (δ := δ) ε (k + 2) ^ a * S (δ := δ) ε (k + 2) ^ b) = mom T (k + 2) (a + b) := by
    intro a b; rw [mom, pow_add]
  have r1 : T.τ (k + 3) (s * s * s * s * s * s) = mom T (k + 2) 6 := by
    simp only [hs, ← map_mul, T.tr_incl, mom]; congr 1; simp only [pow_succ, pow_zero, one_mul]
  have r2 : T.τ (k + 3) (s * s * s * s * s * t) = 0 := by
    simp only [hs, ← map_mul]; exact tau_incl_mul_top T _ _
  have r3 : T.τ (k + 3) (s * s * s * s * t * t) = (pq δ ε 2).2 * mom T (k + 2) 4 := by
    rw [show s * s * s * s * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 4) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r4 : T.τ (k + 3) (s * s * s * t * s * t) = (ε * (δ * (mom T (k + 1) 4 + 2 * (δ * ε - ε ^ 2) * mom T (k + 1) 2 + (δ * ε * (k : ℕ) * (δ * ε - ε ^ 2) - ε ^ 2 * ((k : ℕ) + 1) * (δ * ε - ε ^ 2))) + (1 - ε * δ) * mom T (k + 2) 3) - ε ^ 2 * mom T (k + 2) 4) := by
    rw [show s * s * s * t * s * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 3) * t * s * t by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], f3]
  have r5 : T.τ (k + 3) (s * s * s * t * t * t) = (pq δ ε 3).2 * mom T (k + 2) 3 := by
    rw [show s * s * s * t * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 3) * t ^ 3 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r6 : T.τ (k + 3) (s * s * t * s * s * t) = (ε * (δ * (mom T (k + 1) 4 + (δ * ε - ε ^ 2) * mom T (k + 1) 2) + 2 * (1 - ε * δ) * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + ((δ - 2 * ε) * (1 - ε * δ) + (δ * ε - ε ^ 2) * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 4) := by
    rw [show s * s * t * s * s * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 2) * t * incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 2) * t by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], f22]
  have r7 : T.τ (k + 3) (s * s * t * s * t * t) = (pq δ ε 1).1 * (pq δ ε 2).1 * (ε * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 3) + (pq δ ε 1).2 * (pq δ ε 2).2 * mom T (k + 2) 3 := by
    rw [show s * s * t * s * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 2) * t ^ 1 * incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f2]
  have r8 : T.τ (k + 3) (s * s * t * t * s * t) = (pq δ ε 2).1 * (pq δ ε 1).1 * (ε * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) - ε ^ 2 * mom T (k + 2) 3) + (pq δ ε 2).2 * (pq δ ε 1).2 * mom T (k + 2) 3 := by
    rw [show s * s * t * t * s * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 2) * t ^ 2 * incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 1 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f2]
  have r9 : T.τ (k + 3) (s * s * t * t * t * t) = (pq δ ε 4).2 * mom T (k + 2) 2 := by
    rw [show s * s * t * t * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 2) * t ^ 4 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, mom]
  have r10 : T.τ (k + 3) (s * t * s * t * s * t) = (ε * (δ ^ 2 * mom T (k + 1) 3 + 2 * δ * (1 - ε * δ) * mom T (k + 1) 2) - ε ^ 2 * (2 * (δ * (mom T (k + 1) 3 + (δ * ε - ε ^ 2) * mom T (k + 1) 1) + (1 - ε * δ) * mom T (k + 2) 2) + (δ * mom T (k + 1) 3 + 2 * (1 - ε * δ) * mom T (k + 1) 2)) + 2 * ε ^ 3 * mom T (k + 2) 3) := g
  have r11 : T.τ (k + 3) (s * t * s * t * t * t) = (pq δ ε 1).1 * (pq δ ε 3).1 * (ε * (δ * mom T (k + 1) 2 + (1 - ε * δ) * mom T (k + 2) 1) - ε ^ 2 * mom T (k + 2) 2) + (pq δ ε 1).2 * (pq δ ε 3).2 * mom T (k + 2) 2 := by
    rw [show s * t * s * t * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 1 * incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 3 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f1]
  have r12 : T.τ (k + 3) (s * t * t * s * t * t) = (pq δ ε 2).1 * (pq δ ε 2).1 * (ε * (δ * mom T (k + 1) 2 + (1 - ε * δ) * mom T (k + 2) 1) - ε ^ 2 * mom T (k + 2) 2) + (pq δ ε 2).2 * (pq δ ε 2).2 * mom T (k + 2) 2 := by
    rw [show s * t * t * s * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 2 * incl δ (k + 2) (S (δ := δ) ε (k + 2) ^ 1) * t ^ 2 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc],
      tau_block2, hm, pow_one, f1]
  have r13 : T.τ (k + 3) (s * t * t * t * t * t) = 0 := by
    rw [show s * t * t * t * t * t = incl δ (k + 2) (S (δ := δ) ε (k + 2)) * t ^ 5 by
      simp only [hs, map_mul, pow_succ, pow_zero, one_mul, mul_assoc], tau_block1, tau_S, mul_zero]
  have r14 : T.τ (k + 3) (t * t * t * t * t * t) = (pq δ ε 6).2 := by
    rw [show t * t * t * t * t * t = incl δ (k + 2) 1 * t ^ 6 by
      simp only [map_one, pow_succ, pow_zero, one_mul], tau_block1, tau_one, mul_one]
  rw [r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14]
  ring

/-- The sixth cumulant of `S_n`, by the moment-cumulant formula. -/
noncomputable def kappa6 (n : ℕ) : K :=
  mom T n 6 - 6 * mom T n 1 * mom T n 5 - 15 * mom T n 2 * mom T n 4
    + 30 * mom T n 1 ^ 2 * mom T n 4 - 10 * mom T n 3 ^ 2
    + 120 * mom T n 1 * mom T n 2 * mom T n 3 - 120 * mom T n 1 ^ 3 * mom T n 3
    + 30 * mom T n 2 ^ 3 - 270 * mom T n 1 ^ 2 * mom T n 2 ^ 2
    + 360 * mom T n 1 ^ 4 * mom T n 2 - 120 * mom T n 1 ^ 6

/-- The slope of `κ₆`. At `ε = δ⁻¹` it is
`(δ² − 1)(δ⁸ − 62δ⁶ + 340δ⁴ − 420δ² + 120)/δ⁶`. -/
def slope6 (δ ε : K) : K :=
  ε * (δ - ε) * (δ ^ 4 - 62 * δ ^ 3 * ε + 288 * δ ^ 2 * ε ^ 2 - 312 * δ * ε ^ 3
    + 52 * δ * ε + 120 * ε ^ 4 - 108 * ε ^ 2)

theorem kappa6_succ (k : ℕ) : kappa6 T (k + 3) - kappa6 T (k + 2) = slope6 δ ε := by
  have hε := eps_mul_delta_eps_sub_one T
  have a4 := mom_four T (δ := δ) (ε := ε) k
  have b4 := mom_four T (δ := δ) (ε := ε) (k + 1)
  have c4 := mom_four T (δ := δ) (ε := ε) (k + 2)
  rw [show k + 1 + 1 = k + 2 from rfl] at b4
  rw [show k + 2 + 1 = k + 3 from rfl] at c4
  simp only [kappa6, slope6, mom_one, mom6_succ, mom_two, mom_three, a4, b4, c4]
  simp only [pq]
  push_cast
  linear_combination (-31 * ε * (δ - 2 * ε) * (δ - ε) * (k : K)) * hε

/-- **`κ₆(S_n)` is affine in `n` for `n ≥ 2`.** -/
theorem kappa6_eq (m : ℕ) :
    kappa6 T (m + 2) = ((m + 2 : ℕ) : K) * slope6 δ ε + (kappa6 T 2 - 2 * slope6 δ ε) := by
  induction m with
  | zero => push_cast; ring
  | succ m ih =>
    have := kappa6_succ T m
    rw [show m + 1 + 2 = m + 3 from rfl]
    push_cast at ih ⊢
    linear_combination this + ih

end QOU.Observations.QCltMarkovCumulantsGeneral
