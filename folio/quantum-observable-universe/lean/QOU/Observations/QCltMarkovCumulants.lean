import QOU.Observations.QCltMarkovSecondMoment
import Mathlib.Tactic.Module

/-!
# The third and fourth cumulants of the centred generator sum are linear in `n`

Bean `qou-e1uf`, second step of the classical CLT for `tr_M` (the cumulant route), and
the algebraic input to an error-controlled averaging theorem: once every cumulant of
`S_n` is affine in `n`, the method of cumulants (Féray–Méliot–Nikeghbali) turns a bound
on the slopes into a Berry–Esseen bound. Those analytic steps are not here.

Fix a Markov trace `T` on the Temperley–Lieb tower (`MarkovTower δ ε`). On level `n`
let `X_i = e_i − ε` and `S_n = Σ_i X_i` (`n` generators, `n + 1` strands), as in
`QCltMarkovSecondMoment`. Write `v = δε − ε²`.

* `X_sq`: `X_i² = (δ − 2ε) X_i + v`.
* `tau_S`: `τ_n(S_n) = 0`.
* `tau_S_cube`: **`τ_n(S_n³) = n·(δ − 2ε)·v` exactly.** The third cumulant is
  `κ₃(S_n) = n·(δ − 2ε)·v`: linear, with zero intercept.
* `tau_S_four_succ`: the recursion
  `τ_{n+2}(S⁴) = τ_{n+1}(S⁴) + 4(n+1)v² + 2(δε·n·v − ε²(n+1)v) + μ₄`,
  `μ₄ = v((δ − 2ε)² + v)`.
* `kappa4_eq`: **`κ₄(S_n) = τ_n(S_n⁴) − 3 τ_n(S_n²)² = n·(μ₄ − 2δε·v − 3v²) + 2δε·v`**
  for every `n ≥ 1`. Affine in `n`; the intercept `2δε·v` is the one boundary term,
  produced by the single adjacent pair `e_n e_{n−1} e_n = e_n` at the top.

Where the Markov property does the work: a word in which the top centred generator
`X_n` appears once has trace `0` (`tau_incl_mul_top`), so every cross term with one top
letter vanishes, and two top letters next to each other reduce through `X_n² = (δ − 2ε)X_n
+ v`. The one term that needs the Temperley–Lieb relation itself is `τ(s X s X)`
(`tau_stst`), with `s` the lower sum.

Cross-check (not used in any proof): at `δ = q + q⁻¹ = 5/2`, `ε = δ⁻¹`, these give
`κ₃ = (357/250)·n` and `κ₄ = −(1659/2500)·n + 42/25`. The exact-rational probe on the
`U_q(sl₂)` spin chain at `q = 2` (`σ_i` in place of `e_i`, which flips the sign of the odd
cumulants) gives `κ₃ = −(357/250)·k`, `κ₄ = −(1659/2500)·k + 42/25`.

The commutative ring `K` is arbitrary. No empirical input.
-/

namespace QOU.Observations.QCltMarkovCumulants

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- `X_i² = (δ − 2ε) X_i + (δε − ε²)`. -/
theorem X_sq {n : ℕ} (i : Fin n) :
    X (δ := δ) ε i * X ε i
      = (δ - 2 * ε) • X (δ := δ) ε i + algebraMap K _ (δ * ε - ε ^ 2) := by
  simp only [X, gen, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
    mul_smul_comm, one_mul, mul_one, e_sq', smul_sub]
  module

theorem tau_X {n : ℕ} (i : Fin n) : T.τ n (X (δ := δ) ε i) = 0 := by
  rw [X, map_sub, tau_e, Algebra.algebraMap_eq_smul_one, map_smul, tau_one, smul_eq_mul,
    mul_one, sub_self]

theorem tau_S (n : ℕ) : T.τ n (S (δ := δ) ε n) = 0 := by
  simp only [S, map_sum, tau_X T, Finset.sum_const_zero]

theorem tau_X_sq {n : ℕ} (i : Fin n) :
    T.τ n (X (δ := δ) ε i * X ε i) = δ * ε - ε ^ 2 := by
  rw [tau_X_mul_X T, if_pos rfl]

/-- `S_{n+1} = ι(S_n) + X_n`. -/
theorem S_succ (n : ℕ) :
    S (δ := δ) ε (n + 1) = incl δ n (S ε n) + X ε (Fin.last n) := by
  rw [S, Fin.sum_univ_castSucc, S, map_sum]
  congr 1
  refine Finset.sum_congr rfl (fun i _ => ?_)
  rw [X, X, map_sub, AlgHom.commutes, gen, gen, incl_e]

/-- A word with the top centred generator once, at the end, has trace `0`. -/
theorem tau_incl_mul_top (n : ℕ) (x : TLFin K δ n) :
    T.τ (n + 1) (incl δ n x * X ε (Fin.last n)) = 0 := by
  rw [X, mul_sub, map_sub, gen, T.tr_markov, Algebra.algebraMap_eq_smul_one, mul_smul_comm,
    mul_one, map_smul, T.tr_incl, smul_eq_mul, sub_self]

theorem tau_top_mul_incl (n : ℕ) (x : TLFin K δ n) :
    T.τ (n + 1) (X ε (Fin.last n) * incl δ n x) = 0 := by
  rw [T.tr_comm]; exact tau_incl_mul_top T n x

/-- Two adjacent top letters reduce: `τ(ι(x) X_n²) = v·τ(x)`. -/
theorem tau_incl_mul_top_sq (n : ℕ) (x : TLFin K δ n) :
    T.τ (n + 1) (incl δ n x * (X ε (Fin.last n) * X ε (Fin.last n)))
      = (δ * ε - ε ^ 2) * T.τ n x := by
  rw [X_sq, mul_add, mul_smul_comm, map_add, map_smul, tau_incl_mul_top,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, map_smul, T.tr_incl,
    smul_eq_mul, smul_eq_mul, mul_zero, zero_add]

/-- Trace cyclicity on a four-letter word. -/
theorem tau_rot {n : ℕ} (a b c d : TLFin K δ n) :
    T.τ n (a * b * c * d) = T.τ n (b * c * d * a) := by
  rw [show a * b * c * d = a * (b * c * d) by simp only [mul_assoc], T.tr_comm]

/-- Trace cyclicity on a three-letter word. -/
theorem tau_rot3 {n : ℕ} (a b c : TLFin K δ n) :
    T.τ n (a * b * c) = T.τ n (b * c * a) := by
  rw [mul_assoc, T.tr_comm]

/-! ## The third moment -/

theorem tau_S_cube_succ (n : ℕ) :
    T.τ (n + 1) (S (δ := δ) ε (n + 1) * S ε (n + 1) * S ε (n + 1))
      = T.τ n (S (δ := δ) ε n * S ε n * S ε n) + (δ - 2 * ε) * (δ * ε - ε ^ 2) := by
  rw [S_succ]
  set s := incl δ n (S (δ := δ) ε n)
  set t := X (δ := δ) ε (Fin.last n)
  have hS := tau_S T (δ := δ) (ε := ε) n
  have h1 : ∀ x, T.τ (n + 1) (incl δ n x * t) = 0 := tau_incl_mul_top T n
  have h2 : ∀ x, T.τ (n + 1) (incl δ n x * (t * t)) = (δ * ε - ε ^ 2) * T.τ n x :=
    tau_incl_mul_top_sq T n
  have sss : T.τ (n + 1) (s * s * s) = T.τ n (S (δ := δ) ε n * S ε n * S ε n) := by
    simp only [s, ← map_mul, T.tr_incl]
  have sst : T.τ (n + 1) (s * s * t) = 0 := by simp only [s, ← map_mul]; exact h1 _
  have sts : T.τ (n + 1) (s * t * s) = 0 := by
    rw [tau_rot3, tau_rot3]; simp only [s, ← map_mul]; exact h1 _
  have stt : T.τ (n + 1) (s * t * t) = 0 := by
    rw [mul_assoc, h2, hS, mul_zero]
  have tss : T.τ (n + 1) (t * s * s) = 0 := by
    rw [tau_rot3]; simp only [s, ← map_mul]; exact h1 _
  have tst : T.τ (n + 1) (t * s * t) = 0 := by
    rw [tau_rot3, mul_assoc, h2, hS, mul_zero]
  have tts : T.τ (n + 1) (t * t * s) = 0 := by
    rw [tau_rot3, tau_rot3, mul_assoc, h2, hS, mul_zero]
  have ttt : T.τ (n + 1) (t * t * t) = (δ - 2 * ε) * (δ * ε - ε ^ 2) := by
    rw [X_sq, add_mul, smul_mul_assoc, map_add, map_smul, tau_X_sq,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, map_smul, tau_X,
      smul_eq_mul, smul_eq_mul, mul_zero, add_zero]
  simp only [add_mul, mul_add, map_add, sss, sst, sts, stt, tss, tst, tts, ttt]
  ring

/-- **Exact third moment:** `τ_n(S_n³) = n·(δ − 2ε)·(δε − ε²)`. Since `τ_n(S_n) = 0`
this is also the third cumulant `κ₃(S_n)`. -/
theorem tau_S_cube (n : ℕ) :
    T.τ n (S (δ := δ) ε n * S ε n * S ε n) = n * ((δ - 2 * ε) * (δ * ε - ε ^ 2)) := by
  induction n with
  | zero => simp [S]
  | succ n ih => rw [tau_S_cube_succ, ih]; push_cast; ring

/-! ## The fourth moment -/

/-- The one genuinely Temperley–Lieb term: with `s = ι(S_{m+1})` and `t = X_{m+1}` on
level `m + 2`, `τ(s t s t) = δε·m·v − ε²(m+1)·v`. It uses `e_{m+1} e_m e_{m+1} = e_{m+1}`
and that everything below `e_m` commutes with `e_{m+1}`. -/
theorem tau_stst (m : ℕ) :
    T.τ (m + 2) (incl δ (m + 1) (S (δ := δ) ε (m + 1)) * X ε (Fin.last (m + 1))
        * incl δ (m + 1) (S (δ := δ) ε (m + 1)) * X ε (Fin.last (m + 1)))
      = δ * ε * m * (δ * ε - ε ^ 2) - ε ^ 2 * (m + 1) * (δ * ε - ε ^ 2) := by
  set s := incl δ (m + 1) (S (δ := δ) ε (m + 1)) with hs
  set e := gen (δ := δ) (Fin.last (m + 1)) with he
  set a := incl δ (m + 1) (incl δ m (S (δ := δ) ε m)) with ha
  set e' := gen (δ := δ) (Fin.castSucc (Fin.last m)) with he'
  have hsplit : s = a + (e' - algebraMap K _ ε) := by
    rw [hs, S_succ, map_add, X, map_sub, AlgHom.commutes, gen, incl_e]
  have hcomm : a * e = e * a := (incl_incl_commute δ m (S ε m)).eq
  have hadj : e * e' * e = e := last_adj δ m
  -- `e s e = δ a e + (1 − εδ) e`
  have hese : e * s * e = δ • (a * e) + (1 - ε * δ) • e := by
    rw [hsplit, mul_add, add_mul, ← hcomm, mul_assoc, e_sq', mul_smul_comm, mul_sub,
      sub_mul, hadj, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one,
      smul_mul_assoc, e_sq', smul_smul]
    module
  have hS1 := tau_S T (δ := δ) (ε := ε) (m + 1)
  have hSS1 := tau_S_sq T (δ := δ) (ε := ε) (m + 1)
  have hmk : ∀ x, T.τ (m + 2) (incl δ (m + 1) x * e) = ε * T.τ (m + 1) x :=
    T.tr_markov (m + 1)
  -- `τ_{m+1}(S_{m+1} ι(S_m)) = m v`
  have hcross : T.τ (m + 1) (S (δ := δ) ε (m + 1) * incl δ m (S ε m))
      = m * (δ * ε - ε ^ 2) := by
    rw [S_succ, add_mul, map_add, ← map_mul, T.tr_incl, tau_S_sq, tau_top_mul_incl, add_zero]
  have hsese : T.τ (m + 2) (s * e * s * e) = δ * ε * (m * (δ * ε - ε ^ 2)) := by
    rw [show s * e * s * e = s * (e * s * e) by simp only [mul_assoc], hese, mul_add, mul_smul_comm,
      mul_smul_comm, map_add, map_smul, map_smul, ← mul_assoc, ha, hs, ← map_mul, hmk, hmk,
      hcross, hS1, smul_eq_mul, smul_eq_mul]
    ring
  have hses : T.τ (m + 2) (s * e * s) = ε * ((m + 1 : ℕ) * (δ * ε - ε ^ 2)) := by
    rw [tau_rot3, tau_rot3, hs, ← map_mul, hmk, hSS1]
  have hsse : T.τ (m + 2) (s * s * e) = ε * ((m + 1 : ℕ) * (δ * ε - ε ^ 2)) := by
    rw [hs, ← map_mul, hmk, hSS1]
  have hss : T.τ (m + 2) (s * s) = (m + 1 : ℕ) * (δ * ε - ε ^ 2) := by
    rw [hs, ← map_mul, T.tr_incl, hSS1]
  have hexp : s * X ε (Fin.last (m + 1)) * s * X ε (Fin.last (m + 1))
      = s * e * s * e - ε • (s * e * s) - ε • (s * s * e) + (ε * ε) • (s * s) := by
    simp only [X, ← he, Algebra.algebraMap_eq_smul_one, mul_sub, sub_mul, mul_smul_comm,
      smul_mul_assoc, mul_one, smul_sub, smul_smul]
    module
  rw [hexp, map_add, map_sub, map_sub, map_smul, map_smul, map_smul, hsese, hses, hsse, hss]
  simp only [smul_eq_mul]
  push_cast; ring

/-- `μ₄ = τ(X_i⁴) = v((δ − 2ε)² + v)`. -/
theorem tau_X_four {n : ℕ} (i : Fin n) :
    T.τ n (X (δ := δ) ε i * X ε i * X ε i * X ε i)
      = (δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2)) := by
  have h3 : X (δ := δ) ε i * X ε i * X ε i * X ε i
      = (X (δ := δ) ε i * X ε i) * (X ε i * X ε i) := by simp only [mul_assoc]
  rw [h3, X_sq]
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, Algebra.algebraMap_eq_smul_one,
    one_mul, mul_one, map_add, map_smul, tau_X_sq, tau_X, tau_one, smul_eq_mul]
  ring

/-- **The fourth-moment recursion**, from level `m + 1` to `m + 2`. -/
theorem tau_S_four_succ (m : ℕ) :
    T.τ (m + 2) (S (δ := δ) ε (m + 2) * S ε (m + 2) * S ε (m + 2) * S ε (m + 2))
      = T.τ (m + 1) (S (δ := δ) ε (m + 1) * S ε (m + 1) * S ε (m + 1) * S ε (m + 1))
        + 4 * (m + 1) * (δ * ε - ε ^ 2) ^ 2
        + 2 * (δ * ε * m * (δ * ε - ε ^ 2) - ε ^ 2 * (m + 1) * (δ * ε - ε ^ 2))
        + (δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2)) := by
  have hst := tau_stst T (δ := δ) (ε := ε) m
  rw [S_succ (m + 1)]
  set s := incl δ (m + 1) (S (δ := δ) ε (m + 1)) with hs
  set t := X (δ := δ) ε (Fin.last (m + 1)) with ht
  have hS := tau_S T (δ := δ) (ε := ε) (m + 1)
  have hSS := tau_S_sq T (δ := δ) (ε := ε) (m + 1)
  have h1 : ∀ x, T.τ (m + 2) (incl δ (m + 1) x * t) = 0 := tau_incl_mul_top T (m + 1)
  have h2 : ∀ x, T.τ (m + 2) (incl δ (m + 1) x * (t * t))
      = (δ * ε - ε ^ 2) * T.τ (m + 1) x := tau_incl_mul_top_sq T (m + 1)
  -- one top letter
  have w1 : T.τ (m + 2) (s * s * s * t) = 0 := by simp only [hs, ← map_mul]; exact h1 _
  -- two adjacent top letters
  have w2 : T.τ (m + 2) (s * s * t * t) = (δ * ε - ε ^ 2) * ((m + 1 : ℕ) * (δ * ε - ε ^ 2)) := by
    rw [mul_assoc, hs, ← map_mul, h2, hSS]
  -- three top letters: `t³ = (δ − 2ε) t² + v t`
  have htt : t * t = (δ - 2 * ε) • t + algebraMap K _ (δ * ε - ε ^ 2) := X_sq _
  have w3 : T.τ (m + 2) (s * t * t * t) = 0 := by
    have : s * t * t * t = (δ - 2 * ε) • (s * (t * t)) + (δ * ε - ε ^ 2) • (s * t) := by
      calc s * t * t * t = s * ((t * t) * t) := by simp only [mul_assoc]
        _ = s * (((δ - 2 * ε) • t + algebraMap K _ (δ * ε - ε ^ 2)) * t) := by rw [htt]
        _ = (δ - 2 * ε) • (s * (t * t)) + (δ * ε - ε ^ 2) • (s * t) := by
          rw [add_mul, smul_mul_assoc, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
            mul_add, mul_smul_comm, mul_smul_comm]
    rw [this, map_add, map_smul, map_smul, h2, hS, h1, smul_eq_mul, smul_eq_mul]
    ring
  have w4 : T.τ (m + 2) (t * t * t * t) =
      (δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2)) := tau_X_four T _
  have w0 : T.τ (m + 2) (s * s * s * s)
      = T.τ (m + 1) (S (δ := δ) ε (m + 1) * S ε (m + 1) * S ε (m + 1) * S ε (m + 1)) := by
    simp only [hs, ← map_mul, T.tr_incl]
  -- every other word is a cyclic rotation of one of `sssT, ssTT, sTsT, sTTT`
  have r1 : T.τ (m + 2) (t * s * s * s) = 0 := by rw [tau_rot T]; exact w1
  have r2 : T.τ (m + 2) (s * t * s * s) = 0 := by rw [tau_rot T, tau_rot T]; exact w1
  have r3 : T.τ (m + 2) (s * s * t * s) = 0 := by
    rw [tau_rot T, tau_rot T, tau_rot T]; exact w1
  have r4 : T.τ (m + 2) (t * s * s * t) = T.τ (m + 2) (s * s * t * t) := by rw [tau_rot T]
  have r5 : T.τ (m + 2) (t * t * s * s) = T.τ (m + 2) (s * s * t * t) := by
    rw [tau_rot T, tau_rot T]
  have r6 : T.τ (m + 2) (s * t * t * s) = T.τ (m + 2) (s * s * t * t) := by
    rw [tau_rot T, tau_rot T, tau_rot T]
  have r7 : T.τ (m + 2) (t * s * t * s) = T.τ (m + 2) (s * t * s * t) := by rw [tau_rot T]
  have r8 : T.τ (m + 2) (t * s * t * t) = 0 := by rw [tau_rot T]; exact w3
  have r9 : T.τ (m + 2) (t * t * s * t) = 0 := by rw [tau_rot T, tau_rot T]; exact w3
  have r10 : T.τ (m + 2) (t * t * t * s) = 0 := by
    rw [tau_rot T, tau_rot T, tau_rot T]; exact w3
  have expand : T.τ (m + 2) ((s + t) * (s + t) * (s + t) * (s + t))
      = T.τ (m + 2) (s * s * s * s) + T.τ (m + 2) (s * s * s * t) + T.τ (m + 2) (s * s * t * s)
        + T.τ (m + 2) (s * s * t * t) + T.τ (m + 2) (s * t * s * s)
        + T.τ (m + 2) (s * t * s * t) + T.τ (m + 2) (s * t * t * s)
        + T.τ (m + 2) (s * t * t * t) + T.τ (m + 2) (t * s * s * s)
        + T.τ (m + 2) (t * s * s * t) + T.τ (m + 2) (t * s * t * s)
        + T.τ (m + 2) (t * s * t * t) + T.τ (m + 2) (t * t * s * s)
        + T.τ (m + 2) (t * t * s * t) + T.τ (m + 2) (t * t * t * s)
        + T.τ (m + 2) (t * t * t * t) := by
    simp only [add_mul, mul_add, map_add]; abel
  rw [expand, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, w0, w1, w2, w3, w4, hst]
  push_cast; ring

/-- **The fourth cumulant is affine in `n`:** for `n ≥ 1`,
`κ₄(S_n) = n·(μ₄ − 2δε·v − 3v²) + 2δε·v`. -/
theorem kappa4_eq (m : ℕ) :
    T.τ (m + 1) (S (δ := δ) ε (m + 1) * S ε (m + 1) * S ε (m + 1) * S ε (m + 1))
        - 3 * (T.τ (m + 1) (S (δ := δ) ε (m + 1) * S ε (m + 1))) ^ 2
      = ((m + 1 : ℕ) : K) * ((δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2))
            - 2 * (δ * ε) * (δ * ε - ε ^ 2) - 3 * (δ * ε - ε ^ 2) ^ 2)
        + 2 * (δ * ε) * (δ * ε - ε ^ 2) := by
  induction m with
  | zero =>
    have h1 : S (δ := δ) ε 1 = X ε (0 : Fin 1) := by simp [S]
    rw [h1, tau_X_four, tau_X_sq]
    push_cast; ring
  | succ m ih =>
    rw [tau_S_sq] at ih ⊢
    rw [show m + 1 + 1 = m + 2 from rfl, tau_S_four_succ]
    push_cast at ih ⊢
    linear_combination ih

end QOU.Observations.QCltMarkovCumulants
