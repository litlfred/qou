import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata

/-!
# Elimination of wall sites over the vacuum ring, and its failure in four dimensions

`K` is any commutative ring with a loop value `δ`; `s_n = chebS δ n` (`qⁿ + q⁻ⁿ`) and
`u_n = chebU δ n` (`[n]_q`); `AetherExt K δ = K[x]/(x² − δx + 1)`. The chain operator is
`(T_δ g)_m = δ g_m − g_{m+1} − g_{m−1}`.

* `eliminate_odd`, `eliminate_odd_iff`: eliminating the odd sites of `T_δ` gives `T_{δ²−2}`, and
  the sources on the even sites are multiplied by `δ`. Nothing is lost when `δ` is a unit.
* `block_identity`, `eliminate_block`: keeping one site in `n` gives `T_{s_n}`, sources times `u_n`.
* `chebU_comp`: the source factors compose, `u_m(s_n) u_n = u_{mn}`.
* `dirichlet_iff_isUnit`: the eliminated sites are determined by the kept ones for all boundary
  values exactly when `u_n` is a unit. `powMap_injective_iff`, `powMap_surjective_iff`: this is the
  condition for `q ↦ qⁿ` to be onto `AetherExt K δ`.
* `block_mass_ge`: the mass `s_n − 2` stays `0` at `δ = 2` and is at least `n² (δ − 2)` for `δ ≥ 2`.
* `a4_wall_identity`: the same elimination for the ten steps of `A₄*` has the couplings `1, 2, 1`
  to three different sites two walls away. `a4_no_elimination`: over `AetherExt K δ` the kept walls
  do not determine the operator, so no effective operator acting on all kept fields exists.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2WallElimination

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata Finset

variable {K : Type*} [CommRing K]

/-! ## The chain -/

/-- The chain operator `(T_δ g)_m = δ g_m − g_{m+1} − g_{m−1}`. -/
def chainOp (δ : K) (g : ℤ → K) (m : ℤ) : K := δ * g m - g (m + 1) - g (m - 1)

/-- **Elimination of the odd sites, with all sources.** No hypothesis on `δ`. -/
theorem eliminate_odd (δ : K) (g : ℤ → K) (n : ℤ) :
    chainOp (δ ^ 2 - 2) (fun m => g (2 * m)) n =
      δ * chainOp δ g (2 * n) + chainOp δ g (2 * n + 1) + chainOp δ g (2 * n - 1) := by
  simp only [chainOp]
  rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, show 2 * (n - 1) = 2 * n - 1 - 1 by ring,
    show 2 * n + 1 - 1 = 2 * n by ring, show 2 * n - 1 + 1 = 2 * n by ring]
  ring

/-- **The elimination loses nothing when `δ` is a unit.** A kept field `G` solves the `δ² − 2`
chain with source `δ F` exactly when it is the restriction of a field `g` that solves the `δ` chain
with source `F` on the even sites and no source on the odd sites; and `g` is unique. -/
theorem eliminate_odd_iff {δ : K} (hδ : IsUnit δ) (F G : ℤ → K) :
    (∀ n, chainOp (δ ^ 2 - 2) G n = δ * F n) ↔
      ∃! g : ℤ → K, (∀ n, g (2 * n) = G n) ∧ (∀ n, chainOp δ g (2 * n + 1) = 0) ∧
        ∀ n, chainOp δ g (2 * n) = F n := by
  obtain ⟨d, hd⟩ := hδ.exists_left_inv
  constructor
  · intro h
    let g : ℤ → K := fun m => if m % 2 = 0 then G (m / 2) else d * (G (m / 2) + G (m / 2 + 1))
    have he : ∀ n, g (2 * n) = G n := fun n => by
      have h1 : 2 * n % 2 = 0 := by omega
      have h2 : 2 * n / 2 = n := by omega
      simp only [g, h1, h2, if_true]
    have ho : ∀ n, g (2 * n + 1) = d * (G n + G (n + 1)) := fun n => by
      have h1 : ¬ (2 * n + 1) % 2 = 0 := by omega
      have h2 : (2 * n + 1) / 2 = n := by omega
      simp only [g, h1, h2, if_false]
    refine ⟨g, ⟨he, fun n => ?_, fun n => ?_⟩, ?_⟩
    · simp only [chainOp]
      rw [ho, show 2 * n + 1 + 1 = 2 * (n + 1) by ring, show 2 * n + 1 - 1 = 2 * n by ring, he, he]
      linear_combination (G n + G (n + 1)) * hd
    · have hn := h n
      simp only [chainOp] at hn ⊢
      rw [ho, show 2 * n - 1 = 2 * (n - 1) + 1 by ring, ho, he, sub_add_cancel]
      linear_combination d * hn + (F n - δ * G n) * hd
    · rintro g' ⟨he', ho', -⟩
      funext m
      rcases Int.even_or_odd' m with ⟨n, rfl | rfl⟩
      · rw [he, he']
      · have := ho' n
        simp only [chainOp] at this
        rw [show 2 * n + 1 + 1 = 2 * (n + 1) by ring, show 2 * n + 1 - 1 = 2 * n by ring, he',
          he'] at this
        rw [ho]
        linear_combination d * this - g' (2 * n + 1) * hd
  · rintro ⟨g, ⟨he, ho, hF⟩, -⟩ n
    have := eliminate_odd δ g n
    rw [ho, show 2 * n - 1 = 2 * (n - 1) + 1 by ring, ho, hF] at this
    simp only [he] at this
    linear_combination this

/-- **Block identity.** For every field, with `f = T_δ g`:
`s_n g(x) − g(x+n) − g(x−n) = ∑_{j<n} u_{n−j} (f(x+j) + f(x−j)) − u_n f(x)`. -/
theorem block_identity (δ : K) (g : ℤ → K) (x : ℤ) (n : ℕ) :
    chebS δ n * g x - g (x + n) - g (x - n) =
      ∑ j ∈ range n, chebU δ (n - j) * (chainOp δ g (x + j) + chainOp δ g (x - j))
        - chebU δ n * chainOp δ g x := by
  suffices h : ∀ n : ℕ, (chebS δ n * g x - g (x + n) - g (x - n) =
      ∑ j ∈ range n, chebU δ (n - j) * (chainOp δ g (x + j) + chainOp δ g (x - j))
        - chebU δ n * chainOp δ g x) ∧
      (chebS δ (n + 1) * g x - g (x + (n + 1 : ℕ)) - g (x - (n + 1 : ℕ)) =
      ∑ j ∈ range (n + 1), chebU δ (n + 1 - j) * (chainOp δ g (x + j) + chainOp δ g (x - j))
        - chebU δ (n + 1) * chainOp δ g x) from (h n).1
  intro n
  induction n with
  | zero => constructor <;> simp [chebS, chebU, chainOp] <;> ring
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨h1, ?_⟩
    have hS : chebS δ (n + 1 + 1) = δ * chebS δ (n + 1) - chebS δ n := rfl
    have hU : chebU δ (n + 1 + 1) = δ * chebU δ (n + 1) - chebU δ n := rfl
    have hsum : ∑ j ∈ range (n + 1 + 1), chebU δ (n + 1 + 1 - j)
          * (chainOp δ g (x + j) + chainOp δ g (x - j))
        = δ * ∑ j ∈ range (n + 1), chebU δ (n + 1 - j)
            * (chainOp δ g (x + j) + chainOp δ g (x - j))
          - ∑ j ∈ range n, chebU δ (n - j) * (chainOp δ g (x + j) + chainOp δ g (x - j))
          + (chainOp δ g (x + (n + 1 : ℕ)) + chainOp δ g (x - (n + 1 : ℕ))) := by
      rw [sum_range_succ, sum_range_succ, sum_range_succ (n := n)]
      have hc : ∑ j ∈ range n, chebU δ (n + 1 + 1 - j)
            * (chainOp δ g (x + j) + chainOp δ g (x - j))
          = δ * ∑ j ∈ range n, chebU δ (n + 1 - j)
              * (chainOp δ g (x + j) + chainOp δ g (x - j))
            - ∑ j ∈ range n, chebU δ (n - j)
              * (chainOp δ g (x + j) + chainOp δ g (x - j)) := by
        rw [mul_sum, ← sum_sub_distrib]
        refine sum_congr rfl fun j hj => ?_
        have hj' : j < n := mem_range.1 hj
        rw [show n + 1 + 1 - j = (n - j) + 2 by omega, show n + 1 - j = (n - j) + 1 by omega]
        have : chebU δ (n - j + 2) = δ * chebU δ (n - j + 1) - chebU δ (n - j) := rfl
        rw [this]; ring
      rw [hc, show n + 1 + 1 - n = 2 by omega, show n + 1 + 1 - (n + 1) = 1 by omega,
        show n + 1 - n = 1 by omega]
      simp only [chebU]
      ring
    have e1 : chainOp δ g (x + (n + 1 : ℕ))
        = δ * g (x + (n + 1 : ℕ)) - g (x + (n + 1 + 1 : ℕ)) - g (x + n) := by
      unfold chainOp
      rw [show x + ((n + 1 : ℕ) : ℤ) + 1 = x + (n + 1 + 1 : ℕ) by push_cast; ring,
        show x + ((n + 1 : ℕ) : ℤ) - 1 = x + n by push_cast; ring]
    have e2 : chainOp δ g (x - (n + 1 : ℕ))
        = δ * g (x - (n + 1 : ℕ)) - g (x - n) - g (x - (n + 1 + 1 : ℕ)) := by
      unfold chainOp
      rw [show x - ((n + 1 : ℕ) : ℤ) + 1 = x - n by push_cast; ring,
        show x - ((n + 1 : ℕ) : ℤ) - 1 = x - (n + 1 + 1 : ℕ) by push_cast; ring]
    rw [hsum, hS, hU, e1, e2]
    linear_combination δ * h1 - h0

/-- **Keeping one site in `n`.** If there is no source strictly between kept sites, the kept field
solves the chain with loop value `s_n`, with sources multiplied by `u_n`. -/
theorem eliminate_block (δ : K) (g : ℤ → K) (n : ℕ)
    (h0 : ∀ m : ℤ, ∀ j : ℕ, 0 < j → j < n → chainOp δ g (n * m + j) = 0) (m : ℤ) :
    chainOp (chebS δ n) (fun i => g (n * i)) m = chebU δ n * chainOp δ g (n * m) := by
  have h := block_identity δ g (n * m) n
  rcases n with _ | n
  · simp [chainOp, chebS, chebU]; ring
  rw [sum_range_succ', sum_eq_zero] at h
  · simp only [chainOp] at h ⊢
    simp only [Nat.sub_zero, Nat.cast_zero, add_zero, sub_zero, zero_add] at h
    rw [show ((n + 1 : ℕ) : ℤ) * (m + 1) = (n + 1 : ℕ) * m + (n + 1 : ℕ) by ring,
      show ((n + 1 : ℕ) : ℤ) * (m - 1) = (n + 1 : ℕ) * m - (n + 1 : ℕ) by ring]
    linear_combination h
  · intro j hj
    have hj' : j < n := mem_range.1 hj
    have a := h0 m (j + 1) (by omega) (by omega)
    have b := h0 (m - 1) (n + 1 - (j + 1)) (by omega) (by omega)
    rw [show ((n + 1 : ℕ) : ℤ) * (m - 1) + ((n + 1 - (j + 1) : ℕ) : ℤ)
      = (n + 1 : ℕ) * m - (j + 1 : ℕ) by
        rw [show ((n + 1 - (j + 1) : ℕ) : ℤ) = n - j by omega]; push_cast; ring] at b
    rw [a, b]; ring

/-! ## Composition, and `q ↦ qⁿ` -/

private theorem addU (δ : K) (n : ℕ) : ∀ m : ℕ,
    (chebU δ (n + m + 1) = chebU δ (m + 1) * chebU δ (n + 1) - chebU δ m * chebU δ n) ∧
    (chebU δ (n + m + 2) = chebU δ (m + 2) * chebU δ (n + 1) - chebU δ (m + 1) * chebU δ n) := by
  intro m
  induction m with
  | zero => constructor <;> simp [chebU]
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have e1 : chebU δ (n + (k + 1) + 2) = δ * chebU δ (n + k + 2) - chebU δ (n + k + 1) := rfl
    have e2 : chebU δ (k + 1 + 2) = δ * chebU δ (k + 2) - chebU δ (k + 1) := rfl
    have e3 : chebU δ (k + 1 + 1) = δ * chebU δ (k + 1) - chebU δ k := rfl

    rw [e1, ih.1, ih.2, e2, e3]; ring

/-- Three-term relation at spacing `n`: `s_n u_{k+n} = u_{k+2n} + u_k`. -/
theorem chebS_mul_chebU (δ : K) (k n : ℕ) :
    chebS δ n * chebU δ (k + n) = chebU δ (k + 2 * n) + chebU δ k := by
  rcases n with _ | p
  · simp [chebS]; ring
  · have a := (addU δ k p).1
    have b := (addU δ k p).2
    have c := (addU δ (k + p + 1) p).1
    have cas := chebU_cassini δ p
    rw [chebS_succ_eq_chebU_sub, show k + 2 * (p + 1) = k + p + 1 + p + 1 by ring, c,
      show k + (p + 1) = k + p + 1 by ring, show k + p + 1 + 1 = k + p + 2 by ring, b, a]
    linear_combination chebU δ k * cas

/-- **The source factors compose**: `u_m(s_n(δ)) · u_n(δ) = u_{mn}(δ)`. With `s_m(s_n) = s_{mn}`
(`T2VacuumRingChebyshevDoubleCover.chebS_comp`), eliminating to spacing `n` and then to spacing `m`
is eliminating to spacing `mn`. -/
theorem chebU_comp (δ : K) (m n : ℕ) :
    chebU (chebS δ n) m * chebU δ n = chebU δ (m * n) := by
  suffices h : ∀ m : ℕ, chebU (chebS δ n) m * chebU δ n = chebU δ (m * n) ∧
      chebU (chebS δ n) (m + 1) * chebU δ n = chebU δ ((m + 1) * n) from (h m).1
  intro m
  induction m with
  | zero => simp [chebU]
  | succ m ih =>
    refine ⟨ih.2, ?_⟩
    have e : chebU (chebS δ n) (m + 1 + 1)
        = chebS δ n * chebU (chebS δ n) (m + 1) - chebU (chebS δ n) m := rfl
    have t := chebS_mul_chebU δ (m * n) n
    rw [e, show (m + 1 + 1) * n = m * n + 2 * n by ring]
    have i2 := ih.2
    rw [show (m + 1) * n = m * n + n by ring] at i2
    linear_combination chebS δ n * i2 - ih.1 + t

/-- The iterate: at spacing `2^{r+1}` the loop value is the square of the one at `2^r`, minus `2`,
and the source factor is multiplied by the loop value at `2^r`. -/
theorem doubling_step (δ : K) (r : ℕ) :
    chebS δ (2 ^ (r + 1)) = chebS δ (2 ^ r) ^ 2 - 2 ∧
      chebU δ (2 ^ (r + 1)) = chebS δ (2 ^ r) * chebU δ (2 ^ r) := by
  obtain ⟨p, hp⟩ : ∃ p, 2 ^ r = p + 1 := ⟨2 ^ r - 1, by have := Nat.one_le_two_pow (n := r); omega⟩
  rw [pow_succ, hp]
  have a := chebS_mul_chebU δ 0 (p + 1)
  have b := chebS_mul_chebU δ 1 (p + 1)
  have cas := chebU_cassini δ p
  have s1 := chebS_succ_eq_chebU_sub δ p
  have s2 := chebS_succ_eq_chebU_sub δ (2 * p + 1)
  have c := (addU δ p p).1
  have rec1 : chebU δ (p + 2) = δ * chebU δ (p + 1) - chebU δ p := rfl
  rw [show 0 + 2 * (p + 1) = (p + 1) * 2 by ring, show 0 + (p + 1) = p + 1 by ring] at a
  rw [show 1 + (p + 1) = p + 2 by ring, show 1 + 2 * (p + 1) = 2 * p + 1 + 2 by ring] at b
  rw [show p + p + 1 = 2 * p + 1 by ring] at c
  have u0 : chebU δ 0 = 0 := rfl
  have u1 : chebU δ 1 = 1 := rfl
  rw [u0] at a
  rw [u1] at b
  refine ⟨?_, by linear_combination -a⟩
  rw [show (p + 1) * 2 = 2 * p + 1 + 1 by ring, s2]
  linear_combination -b - c + (-chebS δ (p + 1) + chebU δ p) * s1 - cas

theorem qRoot_pow (δ : K) (n : ℕ) :
    AetherExt.qRoot δ ^ (n + 1) = (⟨-chebU δ n, chebU δ (n + 1)⟩ : AetherExt K δ) := by
  induction n with
  | zero => ext <;> simp [AetherExt.qRoot, chebU]
  | succ n ih =>
    have e : chebU δ (n + 1 + 1) = δ * chebU δ (n + 1) - chebU δ n := rfl
    rw [pow_succ, ih, e]
    ext <;> simp [AetherExt.qRoot] <;> ring

theorem qiRoot_pow (δ : K) (n : ℕ) :
    AetherExt.qiRoot δ ^ (n + 1)
      = (⟨chebU δ (n + 2), -chebU δ (n + 1)⟩ : AetherExt K δ) := by
  induction n with
  | zero => ext <;> simp [AetherExt.qiRoot, chebU]
  | succ n ih =>
    have e : chebU δ (n + 1 + 2) = δ * chebU δ (n + 2) - chebU δ (n + 1) := rfl
    have e' : chebU δ (n + 1 + 1) = chebU δ (n + 2) := rfl
    rw [pow_succ, ih, e, e']
    ext <;> simp [AetherExt.qiRoot] <;> ring

/-- `q ↦ q^{n+1}`: the ring map from the aether ring of the loop value `s_{n+1}` to that of `δ`. -/
def powMap (δ : K) (n : ℕ) : AetherExt K (chebS δ (n + 1)) →+* AetherExt K δ :=
  AetherExt.liftAetherExt (AetherExt.ofBase K δ) (q := AetherExt.qRoot δ ^ (n + 1))
    (qi := AetherExt.qiRoot δ ^ (n + 1))
    (by rw [← mul_pow, (AetherExt.aetherExt_defining_relations_and_deck δ 0 0).2.1, one_pow])
    (by
      rw [qRoot_pow, qiRoot_pow, chebS_succ_eq_chebU_sub]
      ext <;> simp [AetherExt.ofBase] <;> ring)

theorem powMap_apply (δ : K) (n : ℕ) (v : AetherExt K (chebS δ (n + 1))) :
    powMap δ n v = ⟨v.fst - v.snd * chebU δ n, v.snd * chebU δ (n + 1)⟩ := by
  change AetherExt.ofBase K δ v.fst + AetherExt.ofBase K δ v.snd * AetherExt.qRoot δ ^ (n + 1) = _
  rw [qRoot_pow]
  ext <;> simp [AetherExt.ofBase] <;> ring

/-- `q ↦ q^{n+1}` is injective exactly when `u_{n+1}` is not a zero divisor. -/
theorem powMap_injective_iff (δ : K) (n : ℕ) :
    Function.Injective (powMap δ n) ↔ ∀ c : K, c * chebU δ (n + 1) = 0 → c = 0 := by
  rw [injective_iff_map_eq_zero]
  constructor
  · intro h c hc
    have := h ⟨c * chebU δ n, c⟩ (by rw [powMap_apply]; ext <;> simp [hc])
    simpa using congrArg AetherExt.snd this
  · intro h v hv
    rw [powMap_apply] at hv
    have h2 : v.snd = 0 := h _ (by simpa using congrArg AetherExt.snd hv)
    have h1 := congrArg AetherExt.fst hv
    ext
    · simpa [h2] using h1
    · simpa using h2

/-- `q ↦ q^{n+1}` is surjective exactly when `u_{n+1}` is a unit. -/
theorem powMap_surjective_iff (δ : K) (n : ℕ) :
    Function.Surjective (powMap δ n) ↔ IsUnit (chebU δ (n + 1)) := by
  constructor
  · intro h
    obtain ⟨v, hv⟩ := h (AetherExt.qRoot δ)
    rw [powMap_apply] at hv
    exact isUnit_iff_exists_inv.2 ⟨v.snd,
      (by rw [mul_comm]; simpa [AetherExt.qRoot] using congrArg AetherExt.snd hv)⟩
  · intro h w
    obtain ⟨d, hd⟩ := h.exists_left_inv
    refine ⟨⟨w.fst + w.snd * d * chebU δ n, w.snd * d⟩, ?_⟩
    rw [powMap_apply]
    ext
    · simp
    · change w.snd * d * chebU δ (n + 1) = w.snd
      linear_combination w.snd * hd

/-- **The Dirichlet problem on `n` eliminated sites** has a solution for all boundary values
exactly when `u_{n+1}` is a unit. -/
theorem dirichlet_iff_isUnit (δ : K) (n : ℕ) :
    (∀ a b : K, ∃ g : ℤ → K, g 0 = a ∧ g ((n + 1 : ℕ) : ℤ) = b ∧
        ∀ j : ℕ, j < n → chainOp δ g ((j + 1 : ℕ) : ℤ) = 0) ↔ IsUnit (chebU δ (n + 1)) := by
  constructor
  · intro h
    obtain ⟨g, g0, g1, hg⟩ := h 0 1
    have key : ∀ j : ℕ, j ≤ n → g (j : ℤ) = chebU δ j * g 1 ∧
        g ((j + 1 : ℕ) : ℤ) = chebU δ (j + 1) * g 1 := by
      intro j
      induction j with
      | zero => intro _; simp [g0, chebU]
      | succ j ih =>
        intro hj
        obtain ⟨i0, i1⟩ := ih (by omega)
        refine ⟨i1, ?_⟩
        have hs := hg j (by omega)
        unfold chainOp at hs
        rw [show ((j + 1 : ℕ) : ℤ) + 1 = (j + 1 + 1 : ℕ) by push_cast; ring,
          show ((j + 1 : ℕ) : ℤ) - 1 = j by push_cast; ring, i0, i1] at hs
        have e : chebU δ (j + 1 + 1) = δ * chebU δ (j + 1) - chebU δ j := rfl
        rw [e]; linear_combination -hs
    exact isUnit_iff_exists_inv.2 ⟨g 1, by rw [← (key n le_rfl).2, g1]⟩
  · intro h a b
    obtain ⟨d, hd⟩ := h.exists_left_inv
    let c : K := d * (b + chebU δ n * a)
    refine ⟨fun z => if z = 0 then a else chebU δ z.toNat * c - chebU δ (z.toNat - 1) * a,
      by simp, ?_, ?_⟩
    · have : ((n + 1 : ℕ) : ℤ) ≠ 0 := by omega
      simp only [this, if_false, Int.toNat_natCast, Nat.add_sub_cancel, c]
      linear_combination (b + chebU δ n * a) * hd
    · intro j _
      have h1 : ((j + 1 : ℕ) : ℤ) ≠ 0 := by omega
      have h2 : ((j + 1 : ℕ) : ℤ) + 1 ≠ 0 := by omega
      have t1 : ((j + 1 : ℕ) : ℤ).toNat = j + 1 := by omega
      have t2 : (((j + 1 : ℕ) : ℤ) + 1).toNat = j + 2 := by omega
      have t3 : (((j + 1 : ℕ) : ℤ) - 1).toNat = j := by omega
      simp only [chainOp, h1, h2, t1, t2, t3, if_false]
      rcases j with _ | i
      · simp [chebU]
      · have h3 : ((i + 1 + 1 : ℕ) : ℤ) - 1 ≠ 0 := by omega
        rw [if_neg h3]
        have e1 : chebU δ (i + 1 + 2) = δ * chebU δ (i + 1 + 1) - chebU δ (i + 1) := rfl
        have e2 : chebU δ (i + 1 + 1) = δ * chebU δ (i + 1) - chebU δ i := rfl
        rw [show i + 1 + 2 - 1 = i + 1 + 1 by omega, show i + 1 + 1 - 1 = i + 1 by omega,
          show i + 1 - 1 = i by omega, e1, e2]
        ring

/-! ## Massless and massive -/

/-- At `δ = 2` every elimination returns the same massless chain, with source factor `n`. -/
theorem massless_fixed (n : ℕ) : chebS (2 : K) n = 2 ∧ chebU (2 : K) n = n := by
  suffices h : ∀ n : ℕ, (chebS (2 : K) n = 2 ∧ chebS (2 : K) (n + 1) = 2) ∧
      (chebU (2 : K) n = n ∧ chebU (2 : K) (n + 1) = (n + 1 : ℕ)) from ⟨(h n).1.1, (h n).2.1⟩
  intro n
  induction n with
  | zero => simp [chebS, chebU]
  | succ n ih =>
    obtain ⟨⟨a, b⟩, c, d⟩ := ih
    refine ⟨⟨b, ?_⟩, d, ?_⟩
    · have : chebS (2 : K) (n + 1 + 1) = 2 * chebS 2 (n + 1) - chebS 2 n := rfl
      rw [this, a, b]; ring
    · have : chebU (2 : K) (n + 1 + 1) = 2 * chebU 2 (n + 1) - chebU 2 n := rfl
      rw [this, c, d]; push_cast; ring

/-- **The mass grows at least as the square of the block length.** In an ordered commutative ring
with `δ ≥ 2`, the operator `T_{s_n}` has mass term `s_n − 2 ≥ n² (δ − 2)` against unit coupling. -/
theorem block_mass_ge [LinearOrder K] [IsStrictOrderedRing K] {δ : K} (hδ : 2 ≤ δ) (n : ℕ) :
    (n : K) ^ 2 * (δ - 2) ≤ chebS δ n - 2 := by
  suffices h : ∀ n : ℕ, (n : K) ^ 2 * (δ - 2) ≤ chebS δ n - 2 ∧
      (2 * (n : K) + 1) * (δ - 2) ≤ chebS δ (n + 1) - chebS δ n from (h n).1
  intro n
  have h0 : 0 ≤ δ - 2 := by linarith
  induction n with
  | zero => simp [chebS]
  | succ n ih =>
    obtain ⟨a, b⟩ := ih
    have c : ((n + 1 : ℕ) : K) ^ 2 * (δ - 2) ≤ chebS δ (n + 1) - 2 := by push_cast; linarith
    refine ⟨c, ?_⟩
    have e : chebS δ (n + 1 + 1) = δ * chebS δ (n + 1) - chebS δ n := rfl
    have p : 0 ≤ (δ - 2) * (chebS δ (n + 1) - 2) :=
      mul_nonneg h0 (le_trans (mul_nonneg (sq_nonneg _) h0) c)
    rw [e]; push_cast; linarith

/-! ## Four dimensions: the ten steps of `A₄*`

Coordinates: `(n, x, y, z)` stands for `n p₀ + x p₂ + y p₃ + z p₄`, so `p₁ = (−1, −1, −1, −1)`, and `n`
is the wall index for the root `e₀ − e₁`. -/

/-- The part of the operator inside a wall: `δ` minus the six steps `±p₂, ±p₃, ±p₄`. -/
def inWall (δ : K) (h : ℤ → ℤ → ℤ → K) (x y z : ℤ) : K :=
  δ * h x y z - h (x + 1) y z - h (x - 1) y z - h x (y + 1) z - h x (y - 1) z
    - h x y (z + 1) - h x y (z - 1)

/-- The two steps `p₀, −p₁` to the next wall. -/
def up (h : ℤ → ℤ → ℤ → K) (x y z : ℤ) : K := h x y z + h (x + 1) (y + 1) (z + 1)

/-- The two steps `−p₀, p₁` to the previous wall. -/
def down (h : ℤ → ℤ → ℤ → K) (x y z : ℤ) : K := h x y z + h (x - 1) (y - 1) (z - 1)

/-- The `A₄*` operator `δ g − ∑ g(· ± pᵢ)`; the massless value of `δ` is `10`. -/
def a4Op (δ : K) (g : ℤ → ℤ → ℤ → ℤ → K) (n x y z : ℤ) : K :=
  inWall δ (g n) x y z - up (g (n + 1)) x y z - down (g (n - 1)) x y z

/-- **Elimination identity for the odd walls of `A₄*`, cleared.** The kept walls are coupled by
`inWall² − 2 up down` and by `up²`, `down²`; the source on a kept wall is hit by the operator
`inWall`, not by a scalar. -/
theorem a4_wall_identity (δ : K) (g : ℤ → ℤ → ℤ → ℤ → K) (n x y z : ℤ) :
    inWall δ (a4Op δ g n) x y z + up (a4Op δ g (n + 1)) x y z + down (a4Op δ g (n - 1)) x y z =
      inWall δ (inWall δ (g n)) x y z - 2 * up (down (g n)) x y z
        - up (up (g (n + 2))) x y z - down (down (g (n - 2))) x y z := by
  simp only [a4Op, inWall, up, down]
  ring_nf

/-- **The longer couplings.** `up²` reaches the three sites `2p₀`, `p₀ − p₁`, `−2p₁` with weights
`1, 2, 1`. -/
theorem up_up (h : ℤ → ℤ → ℤ → K) (x y z : ℤ) :
    up (up h) x y z = h x y z + 2 * h (x + 1) (y + 1) (z + 1) + h (x + 2) (y + 2) (z + 2) := by
  simp only [up]
  ring_nf

/-- `q` as a unit of the aether ring. -/
def qUnit (δ : K) : (AetherExt K δ)ˣ :=
  ⟨AetherExt.qRoot δ, AetherExt.qiRoot δ,
    (AetherExt.aetherExt_defining_relations_and_deck δ 0 0).2.1,
    by rw [mul_comm]; exact (AetherExt.aetherExt_defining_relations_and_deck δ 0 0).2.1⟩

/-- The field `q^x (−1)^z` on the wall `n = 1`, and `0` on every other wall. -/
def hidden (δ : K) (n x _y z : ℤ) : AetherExt K δ :=
  if n = 1 then ((qUnit δ ^ x * (-1) ^ z : (AetherExt K δ)ˣ) : AetherExt K δ) else 0

/-- **A hidden field.** It vanishes on all kept walls, has no source on any eliminated wall, and
has source `q − 1` at the origin of the kept wall `0`. -/
theorem hidden_spec (δ : K) :
    (∀ n x y z, hidden δ (2 * n) x y z = 0) ∧
      (∀ n x y z, a4Op (AetherExt.ofBase K δ δ) (hidden δ) (2 * n + 1) x y z = 0) ∧
      a4Op (AetherExt.ofBase K δ δ) (hidden δ) 0 0 0 0 = AetherExt.qRoot δ - 1 := by
  have hq := (AetherExt.aetherExt_defining_relations_and_deck δ 0 0).2.2.1
  refine ⟨fun n x y z => ?_, fun n x y z => ?_, ?_⟩
  · have : ¬ 2 * n = 1 := by omega
    simp [hidden, this]
  · have h2 : ¬ 2 * n + 1 - 1 = 1 := by omega
    have h1 : ¬ 2 * n + 1 + 1 = 1 := by omega
    simp only [a4Op, up, down, inWall, hidden, h1, h2, if_false]
    by_cases hn : 2 * n + 1 = 1
    · simp only [hn, if_true]
      have ex : ((qUnit δ : (AetherExt K δ)ˣ) : AetherExt K δ) = AetherExt.qRoot δ := rfl
      have ei : (((qUnit δ)⁻¹ : (AetherExt K δ)ˣ) : AetherExt K δ) = AetherExt.qiRoot δ := rfl
      simp only [zpow_add_one, zpow_sub_one, Units.val_mul, ex, ei, inv_neg, inv_one,
        Units.val_neg, Units.val_one]
      linear_combination -((qUnit δ ^ x : (AetherExt K δ)ˣ) : AetherExt K δ)
        * (((-1) ^ z : (AetherExt K δ)ˣ) : AetherExt K δ) * hq
    · simp [hn]
  · have ex : ((qUnit δ : (AetherExt K δ)ˣ) : AetherExt K δ) = AetherExt.qRoot δ := rfl
    simp [a4Op, up, down, inWall, hidden, ex]
    ring

/-- **No elimination in four dimensions.** Over a nontrivial `K`, no function `E` of the field on
the kept walls gives the operator at a kept site for every field without source on the eliminated
walls. In the chain such an `E` exists when `δ` is a unit (`eliminate_odd_iff`). -/
theorem a4_no_elimination [Nontrivial K] (δ : K) :
    ¬ ∃ E : (ℤ → ℤ → ℤ → ℤ → AetherExt K δ) → AetherExt K δ,
      ∀ g : ℤ → ℤ → ℤ → ℤ → AetherExt K δ,
        (∀ n x y z, a4Op (AetherExt.ofBase K δ δ) g (2 * n + 1) x y z = 0) →
          a4Op (AetherExt.ofBase K δ δ) g 0 0 0 0 = E (fun n => g (2 * n)) := by
  rintro ⟨E, hE⟩
  obtain ⟨a, b, c⟩ := hidden_spec δ
  have h1 := hE _ b
  have h2 := hE (fun _ _ _ _ => 0) (fun n x y z => by simp [a4Op, up, down, inWall])
  have h3 : (fun n => hidden δ (2 * n)) = fun _ _ _ _ => 0 := by
    funext n x y z; exact a n x y z
  rw [h3, ← h2, c] at h1
  have := congrArg AetherExt.snd h1
  simp [a4Op, up, down, inWall, AetherExt.qRoot, sub_eq_add_neg] at this

end QOU.PreTranscription.T2WallElimination

