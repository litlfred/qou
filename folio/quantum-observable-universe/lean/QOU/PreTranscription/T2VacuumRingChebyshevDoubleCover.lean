import Mathlib.RingTheory.Polynomial.Chebyshev
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5

/-!
# Stage `T2`: Chebyshev identities over the vacuum ring, and the aether ring as a double cover

Everything here is over a commutative ring `K` with a loop value `δ : K` (stratum `V1`), or in the
quadratic aether extension `AetherExt K δ = K[x]/(x² − δx + 1)` (stratum `V2`) with its deck
involution `ι : q ↦ q⁻¹`. No field, no order, no fibre functor.

With `u_n = chebU δ n` (`u_0 = 0`, `u_1 = 1`; `[n]_q = u_n` when `δ = q + q⁻¹`) and
`s_n = chebS δ n` (`s_0 = 2`, `s_1 = δ`; `qⁿ + q⁻ⁿ = s_n`):

* `chebU_add_succ`: the addition formula `u_{n+m+1} = u_{m+1} u_{n+1} − u_m u_n`.
* `chebU_turan`: `u_{n+k}² − u_n u_{n+2k} = u_k²`. At `k = 1` this is the Cassini identity
  `chebU_cassini` of the strata module, i.e. `[n+1]_q² − [n]_q [n+2]_q = 1`.
* `chebS_sq_sub_hSq_mul_chebU_sq`: `s_n² − (δ² − 4) u_n² = 4`, the norm-one statement for `qⁿ`.
* `chebS_eq_adamsChebyshevV`, `chebS_comp`: `s_m(s_n(δ)) = s_{mn}(δ)`, from the corpus's
  `adamsChebyshevV_comp`.
* `chebS_eq_eval_C`, `chebU_succ_eq_eval_S`: `s_n` and `u_{n+1}` are Mathlib's rescaled Chebyshev
  polynomials `Polynomial.Chebyshev.C` and `Polynomial.Chebyshev.S` evaluated at `δ`.
* `deck_parity_split`, `deck_fixed_iff`, `deck_odd_iff`, `hEl_sq_and_branch_points`,
  `classical_point_ramified`: the extension `K ⊂ AetherExt K δ` with the deck involution.
  With `h = q − q⁻¹`: `h² = (δ − 2)(δ + 2)`, `ι h = −h`, `u + ι u ∈ K` and `u − ι u ∈ h·K` for every
  `u`, so `u + u` splits into an `ι`-even part in `K` and an `ι`-odd part in `h·K`. When `2` is not a
  zero divisor the `ι`-fixed elements are exactly `K`. At `δ = 2` the element `q − 1` is `ι`-odd,
  squares to zero, and is not in `h·K` unless `2` is invertible: the cover is ramified there.

## References

* Mathlib, `Mathlib.RingTheory.Polynomial.Chebyshev` (`C`, `S`, `C_mul`).
* [kassel1995] C. Kassel, *Quantum Groups*, GTM 155, Springer 1995, Ch. VI (q-integers).
* T. J. Rivlin, *Chebyshev Polynomials*, 2nd ed., Wiley 1990, Ch. 1 (composition), Ch. 5.
* P. Turán, *On the zeros of the polynomials of Legendre*, Časopis Pěst. Mat. Fys. 75 (1950),
  113–122 (the inequality whose Chebyshev case is this identity).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2VacuumRingChebyshevDoubleCover

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata
open QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5 (adamsChebyshevV adamsChebyshevV_comp)

variable {K : Type*} [CommRing K]

/-! ## Section 1: addition formula, Turán identity, norm form (`V1`) -/

private theorem chebU_add_succ_aux (δ : K) (n : ℕ) : ∀ m : ℕ,
    (chebU δ (n + m + 1) = chebU δ (m + 1) * chebU δ (n + 1) - chebU δ m * chebU δ n) ∧
    (chebU δ (n + m + 2) = chebU δ (m + 2) * chebU δ (n + 1) - chebU δ (m + 1) * chebU δ n) := by
  intro m
  induction m with
  | zero =>
    refine ⟨?_, ?_⟩
    · show chebU δ (n + 1) = chebU δ 1 * chebU δ (n + 1) - chebU δ 0 * chebU δ n
      simp [chebU]
    · show chebU δ (n + 2) = chebU δ 2 * chebU δ (n + 1) - chebU δ 1 * chebU δ n
      simp only [chebU]
      ring
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨h1, ?_⟩
    show chebU δ (n + k + 3) = chebU δ (k + 3) * chebU δ (n + 1) - chebU δ (k + 2) * chebU δ n
    have e1 : chebU δ (n + k + 3) = δ * chebU δ (n + k + 2) - chebU δ (n + k + 1) := rfl
    have e2 : chebU δ (k + 3) = δ * chebU δ (k + 2) - chebU δ (k + 1) := rfl
    have e3 : chebU δ (k + 2) = δ * chebU δ (k + 1) - chebU δ k := rfl
    linear_combination e1 + δ * h1 - h0 - chebU δ (n + 1) * e2 + chebU δ n * e3

/-- **Addition formula.** `u_{n+m+1} = u_{m+1} u_{n+1} − u_m u_n` over any commutative ring; with
`δ = q + q⁻¹` it reads `[n+m+1]_q = [m+1]_q [n+1]_q − [m]_q [n]_q`. -/
theorem chebU_add_succ (δ : K) (m n : ℕ) :
    chebU δ (n + m + 1) = chebU δ (m + 1) * chebU δ (n + 1) - chebU δ m * chebU δ n :=
  (chebU_add_succ_aux δ n m).1

/-- **Turán identity in the vacuum ring.** `u_{n+k}² − u_n u_{n+2k} = u_k²` for all `n, k`; with
`δ = q + q⁻¹`, `[n+k]_q² − [n]_q [n+2k]_q = [k]_q²`. The case `k = 1` is `chebU_cassini`. -/
theorem chebU_turan (δ : K) (k n : ℕ) :
    chebU δ (n + k) ^ 2 - chebU δ n * chebU δ (n + 2 * k) = chebU δ k ^ 2 := by
  induction n with
  | zero => simp [chebU]
  | succ n ih =>
    have a := chebU_add_succ δ (n + k) (n + k)
    have b := chebU_add_succ δ n (n + 2 * k)
    have e : n + k + (n + k) + 1 = n + 2 * k + n + 1 := by omega
    rw [e] at a
    have g1 : n + 1 + k = n + k + 1 := by omega
    have g2 : n + 1 + 2 * k = n + 2 * k + 1 := by omega
    rw [g1, g2]
    linear_combination ih - a + b

/-- **Norm form.** `s_n² − (δ² − 4) u_n² = 4`: with `δ = q + q⁻¹` and `h = q − q⁻¹` this is
`(qⁿ + q⁻ⁿ)² − (qⁿ − q⁻ⁿ)² = 4`, the statement that `qⁿ` has norm one over the vacuum ring. -/
theorem chebS_sq_sub_hSq_mul_chebU_sq (δ : K) (n : ℕ) :
    chebS δ n ^ 2 - hSq δ * chebU δ n ^ 2 = 4 := by
  rcases n with _ | n
  · simp only [chebS, chebU]
    ring
  · have hs := chebS_succ_eq_chebU_sub δ n
    have hu : chebU δ (n + 2) = δ * chebU δ (n + 1) - chebU δ n := rfl
    have hc := chebU_cassini δ n
    rw [hu] at hc
    rw [hs, hu]
    unfold hSq
    linear_combination 4 * hc

/-! ## Section 2: composition and the Mathlib polynomials (`V1`) -/

private theorem chebS_eq_adamsChebyshevV_aux (δ : K) : ∀ n : ℕ,
    chebS δ n = adamsChebyshevV n δ ∧ chebS δ (n + 1) = adamsChebyshevV (n + 1) δ := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have a : chebS δ (k + 2) = δ * chebS δ (k + 1) - chebS δ k := rfl
    have b : adamsChebyshevV (k + 2) δ
        = δ * adamsChebyshevV (k + 1) δ - adamsChebyshevV k δ := rfl
    show chebS δ (k + 2) = adamsChebyshevV (k + 2) δ
    rw [a, b, ih.1, ih.2]

/-- The power-sum sequence `s_n` of the strata module is the corpus's Adams–Chebyshev evaluator. -/
theorem chebS_eq_adamsChebyshevV (δ : K) (n : ℕ) : chebS δ n = adamsChebyshevV n δ :=
  (chebS_eq_adamsChebyshevV_aux δ n).1

/-- **Composition.** `s_m(s_n(δ)) = s_{mn}(δ)` over any commutative ring: with `δ = q + q⁻¹`,
substituting `qⁿ` for `q` in `q^m + q^{-m}`. -/
theorem chebS_comp (δ : K) (m n : ℕ) : chebS (chebS δ n) m = chebS δ (m * n) := by
  rw [chebS_eq_adamsChebyshevV (chebS δ n) m, chebS_eq_adamsChebyshevV δ n,
    adamsChebyshevV_comp, chebS_eq_adamsChebyshevV δ (m * n)]

private theorem chebS_eq_eval_C_aux (δ : K) : ∀ n : ℕ,
    chebS δ n = (Polynomial.Chebyshev.C K (n : ℤ)).eval δ ∧
      chebS δ (n + 1) = (Polynomial.Chebyshev.C K ((n + 1 : ℕ) : ℤ)).eval δ := by
  intro n
  induction n with
  | zero =>
    refine ⟨?_, ?_⟩
    · simp [chebS, Polynomial.Chebyshev.C_zero]
    · simp [chebS, Polynomial.Chebyshev.C_one]
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have hC : Polynomial.Chebyshev.C K ((k + 1 + 1 : ℕ) : ℤ)
        = Polynomial.X * Polynomial.Chebyshev.C K ((k + 1 : ℕ) : ℤ)
          - Polynomial.Chebyshev.C K (k : ℤ) := by
      push_cast
      have := Polynomial.Chebyshev.C_add_two K (k : ℤ)
      simpa [add_assoc] using this
    have a : chebS δ (k + 1 + 1) = δ * chebS δ (k + 1) - chebS δ k := rfl
    rw [hC, a, ih.1, ih.2]
    simp

/-- `s_n(δ)` is Mathlib's rescaled first-kind Chebyshev polynomial `C_n` (the Vieta–Lucas
polynomial, `C_n(x + x⁻¹) = xⁿ + x⁻ⁿ`) evaluated at `δ`. -/
theorem chebS_eq_eval_C (δ : K) (n : ℕ) :
    chebS δ n = (Polynomial.Chebyshev.C K (n : ℤ)).eval δ :=
  (chebS_eq_eval_C_aux δ n).1

private theorem chebU_succ_eq_eval_S_aux (δ : K) : ∀ n : ℕ,
    chebU δ (n + 1) = (Polynomial.Chebyshev.S K (n : ℤ)).eval δ ∧
      chebU δ (n + 2) = (Polynomial.Chebyshev.S K ((n + 1 : ℕ) : ℤ)).eval δ := by
  intro n
  induction n with
  | zero =>
    refine ⟨?_, ?_⟩
    · simp [chebU, Polynomial.Chebyshev.S_zero]
    · simp [chebU, Polynomial.Chebyshev.S_one]
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have hS : Polynomial.Chebyshev.S K ((k + 1 + 1 : ℕ) : ℤ)
        = Polynomial.X * Polynomial.Chebyshev.S K ((k + 1 : ℕ) : ℤ)
          - Polynomial.Chebyshev.S K (k : ℤ) := by
      push_cast
      have := Polynomial.Chebyshev.S_add_two K (k : ℤ)
      simpa [add_assoc] using this
    have a : chebU δ (k + 1 + 2) = δ * chebU δ (k + 2) - chebU δ (k + 1) := rfl
    rw [hS, a, ih.1, ih.2]
    simp

/-- `[n+1]_q = u_{n+1}(δ)` is Mathlib's rescaled second-kind Chebyshev polynomial `S_n` (the
Vieta–Fibonacci polynomial) evaluated at `δ`. -/
theorem chebU_succ_eq_eval_S (δ : K) (n : ℕ) :
    chebU δ (n + 1) = (Polynomial.Chebyshev.S K (n : ℤ)).eval δ :=
  (chebU_succ_eq_eval_S_aux δ n).1

/-! ## Section 3: the aether ring as a double cover of the vacuum ring (`V2` over `V1`) -/

/-- The skein element `h = q − q⁻¹` of the quadratic aether extension. -/
def hEl (δ : K) : AetherExt K δ :=
  AetherExt.qRoot δ - AetherExt.qiRoot δ

/-- **Trace, `h`-part, parity split and norm of the deck involution.** For every
`u = a + b q` of `AetherExt K δ`:
`u + ι u = 2a + δ b` and `u ι u = a² + δ a b + b²` lie in `K`, `u − ι u = b h`, and so
`u + u = (2a + δ b) + b h` is an `ι`-even element of `K` plus an `ι`-odd element of `h·K`. -/
theorem deck_parity_split (δ : K) (u : AetherExt K δ) :
    u + AetherExt.deck K δ u = AetherExt.ofBase K δ (2 * u.fst + δ * u.snd) ∧
      u - AetherExt.deck K δ u = AetherExt.ofBase K δ u.snd * hEl δ ∧
      u + u = AetherExt.ofBase K δ (2 * u.fst + δ * u.snd) + AetherExt.ofBase K δ u.snd * hEl δ ∧
      u * AetherExt.deck K δ u
        = AetherExt.ofBase K δ (u.fst ^ 2 + δ * u.fst * u.snd + u.snd ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp [AetherExt.deck, AetherExt.ofBase] <;> ring
  · ext <;> simp [AetherExt.deck, AetherExt.ofBase, hEl, AetherExt.qRoot, AetherExt.qiRoot] <;> ring
  · ext <;> simp [AetherExt.ofBase, hEl, AetherExt.qRoot, AetherExt.qiRoot] <;> ring
  · ext <;> simp [AetherExt.deck, AetherExt.ofBase] <;> ring

/-- **The discriminant and the two branch values.** `h² = δ² − 4 = (δ − 2)(δ + 2)`, `ι h = −h`,
`(q − 1)² = q (δ − 2)` and `(q + 1)² = q (δ + 2)`; a product of two `ι`-odd elements of `h·K` is
in `K`. If `δ² − 4` is a unit of `K` then `h` is a unit of the aether ring. -/
theorem hEl_sq_and_branch_points (δ : K) (a b : K) :
    hEl δ ^ 2 = AetherExt.ofBase K δ (hSq δ) ∧
      hSq δ = (δ - 2) * (δ + 2) ∧
      AetherExt.deck K δ (hEl δ) = -hEl δ ∧
      (AetherExt.qRoot δ - 1) ^ 2 = AetherExt.qRoot δ * AetherExt.ofBase K δ (δ - 2) ∧
      (AetherExt.qRoot δ + 1) ^ 2 = AetherExt.qRoot δ * AetherExt.ofBase K δ (δ + 2) ∧
      (AetherExt.ofBase K δ a * hEl δ) * (AetherExt.ofBase K δ b * hEl δ)
        = AetherExt.ofBase K δ (a * b * hSq δ) ∧
      (IsUnit (hSq δ) → IsUnit (hEl δ)) := by
  have hsq : hEl δ ^ 2 = AetherExt.ofBase K δ (hSq δ) := by
    ext <;> simp [hEl, AetherExt.qRoot, AetherExt.qiRoot, AetherExt.ofBase, hSq, sq] <;> ring
  refine ⟨hsq, by unfold hSq; ring, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [AetherExt.deck, hEl, AetherExt.qRoot, AetherExt.qiRoot] <;> ring
  · ext <;> simp [AetherExt.qRoot, AetherExt.ofBase, sq] <;> ring
  · ext <;> simp [AetherExt.qRoot, AetherExt.ofBase, sq] <;> ring
  · calc (AetherExt.ofBase K δ a * hEl δ) * (AetherExt.ofBase K δ b * hEl δ)
        = AetherExt.ofBase K δ a * AetherExt.ofBase K δ b * hEl δ ^ 2 := by ring
      _ = AetherExt.ofBase K δ (a * b * hSq δ) := by rw [hsq, map_mul, map_mul]
  · intro hu
    have hu' : IsUnit (hEl δ ^ 2) := by
      rw [hsq]; exact hu.map (AetherExt.ofBase K δ)
    exact (isUnit_pow_iff (by norm_num : (2 : ℕ) ≠ 0)).mp hu'

/-- **`ι`-fixed elements.** `ι u = u` exactly when the `q`-coefficient `b` of `u` satisfies
`2b = 0` and `δ b = 0`. In particular, when `2` is not a zero divisor of `K`, the `ι`-fixed
elements of the aether ring are exactly the vacuum ring `K`. -/
theorem deck_fixed_iff (δ : K) (u : AetherExt K δ) :
    (AetherExt.deck K δ u = u ↔ 2 * u.snd = 0 ∧ δ * u.snd = 0) ∧
      ((∀ b : K, 2 * b = 0 → b = 0) →
        (AetherExt.deck K δ u = u ↔ u = AetherExt.ofBase K δ u.fst)) := by
  have key : AetherExt.deck K δ u = u ↔ 2 * u.snd = 0 ∧ δ * u.snd = 0 := by
    constructor
    · intro h
      have h1 := congrArg AetherExt.fst h
      have h2 := congrArg AetherExt.snd h
      simp only [AetherExt.deck, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk] at h1 h2
      exact ⟨by linear_combination -h2, by linear_combination h1⟩
    · rintro ⟨h2, hδ⟩
      ext
      · simp only [AetherExt.deck, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
        linear_combination hδ
      · simp only [AetherExt.deck, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
        linear_combination -h2
  refine ⟨key, fun h2reg => ?_⟩
  rw [key]
  constructor
  · rintro ⟨h2, -⟩
    have hb : u.snd = 0 := h2reg _ h2
    ext
    · simp [AetherExt.ofBase]
    · simp [AetherExt.ofBase, hb]
  · intro hu
    have hb : u.snd = 0 := by
      have := congrArg AetherExt.snd hu
      simpa [AetherExt.ofBase] using this
    simp [hb]

/-- **`ι`-odd elements.** `ι u = −u` exactly when the trace `2a + δ b` of `u = a + b q` vanishes,
and then `u + u = b h` lies in `h·K`. Conversely every element of `h·K` is `ι`-odd. -/
theorem deck_odd_iff (δ : K) (u : AetherExt K δ) (c : K) :
    (AetherExt.deck K δ u = -u ↔ 2 * u.fst + δ * u.snd = 0) ∧
      (AetherExt.deck K δ u = -u → u + u = AetherExt.ofBase K δ u.snd * hEl δ) ∧
      AetherExt.deck K δ (AetherExt.ofBase K δ c * hEl δ) = -(AetherExt.ofBase K δ c * hEl δ) := by
  have key : AetherExt.deck K δ u = -u ↔ 2 * u.fst + δ * u.snd = 0 := by
    constructor
    · intro h
      have h1 := congrArg AetherExt.fst h
      simp only [AetherExt.deck, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
        AetherExt.neg_fst] at h1
      linear_combination h1
    · intro h
      ext
      · simp only [AetherExt.deck, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk,
          AetherExt.neg_fst]
        linear_combination h
      · simp [AetherExt.deck]
  refine ⟨key, fun h => ?_, ?_⟩
  · have ht := key.mp h
    rw [(deck_parity_split δ u).2.2.1, ht, map_zero, zero_add]
  · ext <;> simp [AetherExt.deck, AetherExt.ofBase, hEl, AetherExt.qRoot, AetherExt.qiRoot] <;> ring

/-- **Ramification at the classical point `δ = 2`.** In `AetherExt K 2` the element `q − 1` is
`ι`-odd and squares to zero, and it lies in `h·K` only if `2` is invertible in `K`. So over a ring
in which `2` is not a unit (for instance `ℤ`) the `ι`-odd elements are strictly more than `h·K` at
`δ = 2`: the double cover `q ↦ δ = q + q⁻¹` is ramified at `q = 1`. -/
theorem classical_point_ramified :
    AetherExt.deck K 2 (AetherExt.qRoot (2 : K) - 1) = -(AetherExt.qRoot (2 : K) - 1) ∧
      (AetherExt.qRoot (2 : K) - 1) ^ 2 = 0 ∧
      (∀ c : K, AetherExt.qRoot (2 : K) - 1 = AetherExt.ofBase K 2 c * hEl (2 : K) → 2 * c = 1) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [AetherExt.deck, AetherExt.qRoot] <;> ring
  · ext <;> simp [AetherExt.qRoot, sq] <;> ring
  · intro c hc
    have h2 := congrArg AetherExt.snd hc
    simp [AetherExt.qRoot, AetherExt.qiRoot, AetherExt.ofBase, hEl] at h2
    linear_combination -h2

end QOU.PreTranscription.T2VacuumRingChebyshevDoubleCover
