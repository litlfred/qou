import HeckeTemperleyLieb.QJucysMurphyEigen
import Mathlib.LinearAlgebra.Matrix.Charpoly.Eigs
import Mathlib.RingTheory.Valuation.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.IsAlgClosed.Spectrum
import Mathlib.RingTheory.Valuation.Integers
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic

/-!
# The full-twist valuation bound behind `prop:alpha-shift-torus-knot`

The torus braid `β_{p,k} = (σ₁⋯σ_{p−1})^k` is the `k`-th power of the ascending run `γ`, and
`γ^p = Δ²` is the full twist.  This file proves the bound the proposition rests on, with no
hypothesis on the representation beyond the seminormal construction already in the corpus:

* `jmProd_eq_delta_pow` (braid relations only): `L₀L₁⋯L_{p−1} = γ^p`.  Ported from
  `HeckeFullTwistProduct` to a bare `BraidFamily`, so that it applies to `H_p(q)` itself, whose
  generators are extended by `0` past the last one (`heckeBraidFamily`).
* `seminormalRep_gamma_pow`: on the seminormal module `V_λ` the full twist is the scalar
  `q^{2c(λ)}`, `c(λ) = Σ_{cells} content`.  Each `L_k` is diagonal with entry `q^{2·content}`
  (Ram 1997, Thm 3.22, proved as `seminormalRep_qJM`) and the product sweeps every cell once.
* `valuation_trace_pow_le`: if `B^p = c·1` over a valued field then `v(tr B)^p ≤ v(c)`.  Over an
  algebraic closure each eigenvalue `μ` has `μ^p = c`; with `γ₀^p = c` each `μ/γ₀` is a root of
  unity, so `tr B/γ₀` is integral over the valuation integers and `(tr B)^p/c ∈ K` has
  valuation `≤ 1`.
* `valuation_character_torus_le`: hence `v(χ_λ(β_{p,k}))^p ≤ v(q)^{2k·c(λ)}`.  Read with
  `v(x) = v(q)^{−ord⁻(x)}` and `v(q) < 1`, this is `p·ord⁻ χ_λ ≤ −2k·c(λ)`, the hypothesis `hFT`
  of `alpha_shift_torus_knot`.

Everything is over an arbitrary field `K` with `q ≠ 0` not a root of unity, and an arbitrary
valuation `v` on `K`: no Puiseux series and no measured input.

Refs: [ram1997] (3.20), Theorem 3.22; [wenzl1988].
-/

namespace QOU.BraidKnot.TorusFullTwist

open Polynomial


/- The one field binder of the file.  The statements are field-bound in substance: a valuation
on a field, the algebraic closure of that field, and the seminormal modules of `H_n(q)`, which
are built over a field because the seminormal coefficients divide by `[d]_q`. -/
variable {K : Type*} [Field K] {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
variable {n : Type*} [Fintype n] [DecidableEq n]

theorem root_pow_of_pow_eq_smul (B : Matrix n n K) (p : ℕ) (c : K)
    (hB : B ^ p = c • (1 : Matrix n n K)) (μ : K) (hμ : B.charpoly.IsRoot μ) : μ ^ p = c := by
  rcases isEmpty_or_nonempty n with hn | hn
  · rw [Matrix.charpoly, Matrix.det_isEmpty] at hμ
    simp at hμ
  · have hs : μ ∈ spectrum K B := Matrix.mem_spectrum_of_isRoot_charpoly hμ
    have hp : μ ^ p ∈ spectrum K (B ^ p) := by
      have := spectrum.subset_polynomial_aeval B (X ^ p) ⟨μ, hs, rfl⟩
      simpa using this
    rw [hB, ← Algebra.algebraMap_eq_smul_one, spectrum.scalar_eq] at hp
    exact hp

/-- An element integral over the valuation integers has valuation `≤ 1`. -/
theorem v_le_one_of_isIntegral
    (v : Valuation K Γ₀) {x : K} (hx : IsIntegral v.integer x) : v x ≤ 1 := by
  obtain ⟨f, hm, hf⟩ := hx
  by_cases hn : f.natDegree = 0
  · rw [Polynomial.natDegree_eq_zero] at hn
    obtain ⟨c, rfl⟩ := hn
    have hc : c = 1 := by
      have := hm.leadingCoeff
      rwa [leadingCoeff_C] at this
    subst hc
    simp at hf
  simp only [Polynomial.eval₂_eq_sum_range, Finset.sum_range_succ, hm.coeff_natDegree, map_one,
    one_mul, add_eq_zero_iff_eq_neg] at hf
  apply_fun v at hf
  simp only [map_pow, Valuation.map_neg] at hf
  contrapose! hf
  refine ne_of_lt (v.map_sum_lt ?_ ?_)
  · simp [hn, (hf.trans' (zero_lt_one)).ne']
  · simp only [Finset.mem_range, map_mul, map_pow]
    intro i hi
    exact mul_lt_of_le_one_of_lt ((f.coeff i).2) <| pow_lt_pow_right₀ hf hi


/-- **Trace bound from a power that is a scalar.**  If `B ^ p = c • 1` over a valued field, then
`v (tr B) ^ p ≤ v c`.  Over an algebraic closure every eigenvalue `μ` of `B` has `μ ^ p = c`, so
with `γ ^ p = c` each `μ / γ` is a root of unity and hence integral over the valuation integers;
`tr B / γ` is their sum, so `(tr B) ^ p / c = (tr B / γ) ^ p` is integral, lies in `K`, and
therefore has valuation `≤ 1`. -/
theorem valuation_trace_pow_le
    (v : Valuation K Γ₀) (B : Matrix n n K) (p : ℕ) (hp : 0 < p) (c : K) (hc : c ≠ 0)
    (hB : B ^ p = c • (1 : Matrix n n K)) : v B.trace ^ p ≤ v c := by
  let L := AlgebraicClosure K
  let B' : Matrix n n L := B.map (algebraMap K L)
  have hB' : B' ^ p = (algebraMap K L c) • (1 : Matrix n n L) := by
    have h1 : B' ^ p = (B ^ p).map (algebraMap K L) := by
      simp only [B', ← RingHom.mapMatrix_apply, map_pow]
    rw [h1, hB]
    ext i j
    simp [Matrix.one_apply]
    split_ifs <;> simp
  obtain ⟨γ, hγ⟩ := IsAlgClosed.exists_pow_nat_eq (algebraMap K L c) hp
  have hγ0 : γ ≠ 0 := by
    rintro rfl
    rw [zero_pow hp.ne'] at hγ
    exact hc ((map_eq_zero_iff _ (algebraMap K L).injective).mp hγ.symm)
  haveI : IsScalarTower v.integer K L := inferInstance
  have hroot : ∀ μ ∈ B'.charpoly.roots, IsIntegral v.integer (μ * γ⁻¹) := by
    intro μ hμ
    have hμp := root_pow_of_pow_eq_smul B' p _ hB' μ (Polynomial.isRoot_of_mem_roots hμ)
    refine ⟨X ^ p - 1, monic_X_pow_sub_C 1 hp.ne', ?_⟩
    rw [eval₂_sub, eval₂_X_pow, eval₂_one, mul_pow, hμp, inv_pow, ← hγ,
      mul_inv_cancel₀ (pow_ne_zero _ hγ0), sub_self]
  have htr : B'.trace = algebraMap K L B.trace := by
    simp only [B', Matrix.trace, Matrix.diag, Matrix.map_apply, map_sum]
  have hsum : IsIntegral v.integer (B'.trace * γ⁻¹) := by
    rw [Matrix.trace_eq_sum_roots_charpoly,
      show B'.charpoly.roots.sum * γ⁻¹ = (B'.charpoly.roots.map (· * γ⁻¹)).sum from
        by rw [Multiset.sum_map_mul_right, Multiset.map_id']]
    refine (integralClosure v.integer L).multiset_sum_mem ?_
    intro x hx
    obtain ⟨μ, hμ, rfl⟩ := Multiset.mem_map.mp hx
    exact hroot μ hμ
  have hpow : IsIntegral v.integer (algebraMap K L (B.trace ^ p * c⁻¹)) := by
    have := hsum.pow p
    rwa [mul_pow, inv_pow, hγ, htr, ← map_pow, ← map_inv₀, ← map_mul] at this
  have hK : IsIntegral v.integer (B.trace ^ p * c⁻¹) :=
    (isIntegral_algHom_iff (IsScalarTower.toAlgHom v.integer K L)
      (algebraMap K L).injective).mp hpow
  have hle := v_le_one_of_isIntegral v hK
  have hvc : 0 < v c := (Valuation.pos_iff v).mpr hc
  rw [map_mul, map_pow, map_inv₀] at hle
  calc v B.trace ^ p = v B.trace ^ p * (v c)⁻¹ * v c := by
        rw [mul_assoc, inv_mul_cancel₀ hvc.ne', mul_one]
    _ ≤ 1 * v c := by gcongr
    _ = v c := one_mul _


/-- A family of elements satisfying the braid and far-commutation relations for **every** index.
No Hecke relation, no inverses: the twist identity below uses only these two. -/
structure BraidFamily (A : Type*) [Ring A] where
  σ : ℕ → A
  braid : ∀ i, σ i * σ (i + 1) * σ i = σ (i + 1) * σ i * σ (i + 1)
  far : ∀ i j, i + 1 < j → σ i * σ j = σ j * σ i

variable {A : Type*} [Ring A]

/-- The unnormalised Murphy recursion `L₀ = 1`, `L_{i+1} = σᵢ Lᵢ σᵢ`. -/
def jmRawF (H : BraidFamily A) : ℕ → A
  | 0 => 1
  | (i + 1) => H.σ i * jmRawF H i * H.σ i

@[simp] theorem jmRawF_zero (H : BraidFamily A) : jmRawF H 0 = 1 := rfl

theorem jmRawF_succ (H : BraidFamily A) (i : ℕ) :
    jmRawF H (i + 1) = H.σ i * jmRawF H i * H.σ i := rfl

/-- **Ascending run** `delta k = σ₀ σ₁ ⋯ σ_{k−1}`.  The full twist of `B_{n+1}` is
`(delta n)^{n+1}`. -/
def delta (H : BraidFamily A) : ℕ → A
  | 0 => 1
  | (k + 1) => delta H k * H.σ k

/-- **Descending run** `run b k = σ_{b+k−1} σ_{b+k−2} ⋯ σ_b`, peeled from the top so that the
bottom index `b` stays fixed under the recursion. -/
def run (H : BraidFamily A) (b : ℕ) : ℕ → A
  | 0 => 1
  | (k + 1) => H.σ (b + k) * run H b k

@[simp] theorem delta_zero (H : BraidFamily A) : delta H 0 = 1 := rfl

theorem delta_succ (H : BraidFamily A) (k : ℕ) :
    delta H (k + 1) = delta H k * H.σ k := rfl

@[simp] theorem run_zero (H : BraidFamily A) (b : ℕ) : run H b 0 = 1 := rfl

theorem run_succ (H : BraidFamily A) (b k : ℕ) :
    run H b (k + 1) = H.σ (b + k) * run H b k := rfl

/-- The same run peeled from the **bottom** instead: `run b (k+1) = run (b+1) k · σ_b`. -/
theorem run_peel_bot (H : BraidFamily A) (b : ℕ) :
    ∀ k : ℕ, run H b (k + 1) = run H (b + 1) k * H.σ b := by
  intro k
  induction k generalizing b with
  | zero => simp [run]
  | succ i ih =>
      rw [run_succ, ih, run_succ]
      have e : b + 1 + i = b + (i + 1) := by omega
      rw [e, mul_assoc]

/-- `σ_j` commutes with a whole descending run whose letters all sit at distance `≥ 2` below `j`. -/
theorem sigma_comm_run (H : BraidFamily A) (b j : ℕ) :
    ∀ k : ℕ, b + k < j → H.σ j * run H b k = run H b k * H.σ j := by
  intro k
  induction k with
  | zero => simp
  | succ i ih =>
      intro h
      have hfar : H.σ (b + i) * H.σ j = H.σ j * H.σ (b + i) := H.far (b + i) j (by omega)
      have hih := ih (by omega)
      rw [run_succ]
      calc H.σ j * (H.σ (b + i) * run H b i)
          = (H.σ j * H.σ (b + i)) * run H b i := by noncomm_ring
        _ = (H.σ (b + i) * H.σ j) * run H b i := by rw [hfar]
        _ = H.σ (b + i) * (H.σ j * run H b i) := by noncomm_ring
        _ = H.σ (b + i) * (run H b i * H.σ j) := by rw [hih]
        _ = _ := by noncomm_ring

/-- `σ_j` commutes with `delta m` whenever `m < j` — every letter of `delta m` has index `≤ m−1`. -/
theorem sigma_comm_delta (H : BraidFamily A) (j : ℕ) :
    ∀ m : ℕ, m < j → H.σ j * delta H m = delta H m * H.σ j := by
  intro m
  induction m with
  | zero => simp
  | succ i ih =>
      intro h
      have hfar : H.σ i * H.σ j = H.σ j * H.σ i := H.far i j (by omega)
      have hih := ih (by omega)
      rw [delta_succ]
      calc H.σ j * (delta H i * H.σ i)
          = (H.σ j * delta H i) * H.σ i := by noncomm_ring
        _ = (delta H i * H.σ j) * H.σ i := by rw [hih]
        _ = delta H i * (H.σ j * H.σ i) := by noncomm_ring
        _ = delta H i * (H.σ i * H.σ j) := by rw [← hfar]
        _ = _ := by noncomm_ring

/-- **The push law's core braid step**, isolated.

For any `r` commuting with `σ_{m+1}`, and any `b < m`:

    σ_{m+1} · (σ_m r) · σ_b · σ_{m+1}  =  σ_m · (σ_{m+1} · (σ_m r)) · σ_b

`σ_b` slides past `σ_{m+1}` (they are `≥ 2` apart because `b < m`), `σ_{m+1}` slides past `r` by
hypothesis, and what is left is the braid relation on `σ_m, σ_{m+1}`. -/
theorem core_braid_push (H : BraidFamily A) (b m : ℕ) (hbm : b < m) (r : A)
    (hr : H.σ (m + 1) * r = r * H.σ (m + 1)) :
    H.σ (m + 1) * (H.σ m * r) * H.σ b * H.σ (m + 1)
      = H.σ m * (H.σ (m + 1) * (H.σ m * r)) * H.σ b := by
  have hbf : H.σ b * H.σ (m + 1) = H.σ (m + 1) * H.σ b := H.far b (m + 1) (by omega)
  have hbr : H.σ m * H.σ (m + 1) * H.σ m = H.σ (m + 1) * H.σ m * H.σ (m + 1) := H.braid m
  calc H.σ (m + 1) * (H.σ m * r) * H.σ b * H.σ (m + 1)
      = H.σ (m + 1) * H.σ m * r * (H.σ b * H.σ (m + 1)) := by noncomm_ring
    _ = H.σ (m + 1) * H.σ m * r * (H.σ (m + 1) * H.σ b) := by rw [hbf]
    _ = H.σ (m + 1) * H.σ m * (r * H.σ (m + 1)) * H.σ b := by noncomm_ring
    _ = H.σ (m + 1) * H.σ m * (H.σ (m + 1) * r) * H.σ b := by rw [← hr]
    _ = (H.σ (m + 1) * H.σ m * H.σ (m + 1)) * r * H.σ b := by noncomm_ring
    _ = (H.σ m * H.σ (m + 1) * H.σ m) * r * H.σ b := by rw [← hbr]
    _ = _ := by noncomm_ring

/-- **The push law** — the only place a braid move happens in this file.

    run (b+1) j · delta m · σ_m  =  delta m · run (b+1) j · σ_b        (m = b + j)

A descending run can be carried through `delta`; the price is that the trailing generator drops from
`σ_m` all the way to `σ_b`.  That drop is exactly what turns the ascending-run power into a JM
element in `delta_pow_run`.

The index `m` is carried as a variable with `m = b + j` as a hypothesis rather than written as
`b + j` inline: the induction re-associates the sum at every step, and a syntactic `b + j` would
force a rewrite before each use. -/
theorem run_push (H : BraidFamily A) : ∀ (j b m : ℕ), m = b + j →
    run H (b + 1) j * delta H m * H.σ m
      = delta H m * run H (b + 1) j * H.σ b := by
  intro j
  induction j with
  | zero => intro b m hm; subst hm; simp
  | succ i ih =>
      intro b m hm
      obtain ⟨p, hp, hpb⟩ : ∃ p, m = p + 1 ∧ p = b + i := ⟨b + i, by omega, rfl⟩
      subst hp
      have hrun : run H (b + 1) (i + 1) = H.σ (p + 1) * run H (b + 1) i := by
        rw [run_succ]; congr 2; omega
      have hd : delta H (p + 1) = delta H p * H.σ p := delta_succ H p
      have hdc : H.σ (p + 1) * delta H p = delta H p * H.σ (p + 1) :=
        sigma_comm_delta H (p + 1) p (by omega)
      have hih : run H (b + 1) i * delta H p * H.σ p
          = delta H p * run H (b + 1) i * H.σ b := ih b p hpb
      have hcore : H.σ (p + 1) * run H (b + 1) i * H.σ b * H.σ (p + 1)
          = H.σ p * (H.σ (p + 1) * run H (b + 1) i) * H.σ b := by
        cases i with
        | zero =>
            have hbp : b = p := by omega
            subst hbp
            have hb : H.σ b * H.σ (b + 1) * H.σ b
                = H.σ (b + 1) * H.σ b * H.σ (b + 1) := H.braid b
            simp only [run_zero, mul_one]
            rw [← hb]
        | succ l =>
            have hp2 : run H (b + 1) (l + 1) = H.σ p * run H (b + 1) l := by
              rw [run_succ]; congr 2; omega
            have hr : H.σ (p + 1) * run H (b + 1) l = run H (b + 1) l * H.σ (p + 1) :=
              sigma_comm_run H (b + 1) (p + 1) l (by omega)
            rw [hp2]
            exact core_braid_push H b p (by omega) (run H (b + 1) l) hr
      rw [hrun, hd]
      calc H.σ (p + 1) * run H (b + 1) i * (delta H p * H.σ p) * H.σ (p + 1)
          = H.σ (p + 1) * (run H (b + 1) i * delta H p * H.σ p) * H.σ (p + 1) := by noncomm_ring
        _ = H.σ (p + 1) * (delta H p * run H (b + 1) i * H.σ b) * H.σ (p + 1) := by rw [hih]
        _ = (H.σ (p + 1) * delta H p) * (run H (b + 1) i * H.σ b * H.σ (p + 1)) := by noncomm_ring
        _ = (delta H p * H.σ (p + 1)) * (run H (b + 1) i * H.σ b * H.σ (p + 1)) := by rw [hdc]
        _ = delta H p
              * (H.σ (p + 1) * run H (b + 1) i * H.σ b * H.σ (p + 1)) := by noncomm_ring
        _ = delta H p
              * (H.σ p * (H.σ (p + 1) * run H (b + 1) i) * H.σ b) := by rw [hcore]
        _ = _ := by noncomm_ring

/-! ## The power identity, and the twist -/

/-- **The engine**: `(delta m · σ_m)^{k+1} = (delta m)^{k+1} · run b (k+1)` for `m = b + k`.

The free bottom index `b` is load-bearing — the inductive step consumes the hypothesis at `b+1`, so
a version stated only at `b = 0` does not close. -/
theorem delta_pow_run (H : BraidFamily A) : ∀ (k b m : ℕ), m = b + k →
    (delta H m * H.σ m) ^ (k + 1) = (delta H m) ^ (k + 1) * run H b (k + 1) := by
  intro k
  induction k with
  | zero => intro b m hm; subst hm; simp [run_succ]
  | succ l ih =>
      intro b m hm
      have hih := ih (b + 1) m (by omega)
      have hpush := run_push H (l + 1) b m hm
      have hpeel : run H b (l + 1 + 1) = run H (b + 1) (l + 1) * H.σ b := run_peel_bot H b (l + 1)
      calc (delta H m * H.σ m) ^ (l + 1 + 1)
          = (delta H m * H.σ m) ^ (l + 1) * (delta H m * H.σ m) := by rw [pow_succ]
        _ = delta H m ^ (l + 1) * run H (b + 1) (l + 1) * (delta H m * H.σ m) := by rw [hih]
        _ = delta H m ^ (l + 1) * (run H (b + 1) (l + 1) * delta H m * H.σ m) := by noncomm_ring
        _ = delta H m ^ (l + 1) * (delta H m * run H (b + 1) (l + 1) * H.σ b) := by rw [hpush]
        _ = (delta H m ^ (l + 1) * delta H m) * (run H (b + 1) (l + 1) * H.σ b) := by noncomm_ring
        _ = delta H m ^ (l + 1 + 1) * run H b (l + 1 + 1) := by rw [← pow_succ, ← hpeel]

/-- **The twist step**: `(delta (n+1))^{n+1} = (delta n)^{n+1} · run 0 (n+1)`. -/
theorem delta_twist_step (H : BraidFamily A) (n : ℕ) :
    delta H (n + 1) ^ (n + 1) = delta H n ^ (n + 1) * run H 0 (n + 1) := by
  have h := delta_pow_run H n 0 n (by omega)
  rw [← delta_succ] at h
  exact h

/-- **The JM element as a word**: `Lₖ = run 0 k · delta k`, i.e. `σ_{k−1}⋯σ₀ · σ₀⋯σ_{k−1}`.  This is
just its own recursion read as a word. -/
theorem jmRawF_eq_run_mul_delta (H : BraidFamily A) (k : ℕ) :
    jmRawF H k = run H 0 k * delta H k := by
  induction k with
  | zero => simp
  | succ i ih =>
      rw [jmRawF_succ, ih, run_succ, delta_succ]
      simp only [Nat.zero_add]
      noncomm_ring

/-- The ordered product `L₀ L₁ ⋯ L_{n−1}`.  A `Finset.prod` is unavailable here — `A` is not
commutative — so the product is defined by its own recursion. -/
def jmProd (H : BraidFamily A) : ℕ → A
  | 0 => 1
  | (n + 1) => jmProd H n * jmRawF H n

theorem jmProd_succ (H : BraidFamily A) (n : ℕ) :
    jmProd H (n + 1) = jmProd H n * jmRawF H n := rfl

/-- **`∏Lᵢ = Δ²`, for every `n`.**  `L₀L₁⋯Lₙ = (delta n)^{n+1}`, the full twist of `B_{n+1}`.

Proved from the braid relations alone — the Hecke relation is not used anywhere in this file, and
neither is `jmRaw_comm` (which makes the product order-independent, a different statement). -/
theorem jmProd_eq_delta_pow (H : BraidFamily A) (n : ℕ) :
    jmProd H (n + 1) = delta H n ^ (n + 1) := by
  induction n with
  | zero => simp [jmProd]
  | succ m ih =>
      rw [jmProd_succ, ih, jmRawF_eq_run_mul_delta]
      calc delta H m ^ (m + 1) * (run H 0 (m + 1) * delta H (m + 1))
          = (delta H m ^ (m + 1) * run H 0 (m + 1)) * delta H (m + 1) := by noncomm_ring
        _ = delta H (m + 1) ^ (m + 1) * delta H (m + 1) := by rw [← delta_twist_step]
        _ = delta H (m + 1) ^ (m + 1 + 1) := (pow_succ _ _).symm


/-! ## The universal Hecke algebra as a braid family -/

section Hecke

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep

variable (q : K) (m : ℕ)

/-- The generators of `H_{m+1}(q)`, extended by `0` past the last one.  The extension keeps the
braid and far-commutation relations for every index (a product with a `0` factor is `0`). -/
noncomputable def zσ (i : ℕ) : Hecke K q q⁻¹ m :=
  if h : i < m then Hecke.σ K q q⁻¹ m ⟨i, h⟩ else 0

/-- `H_{m+1}(q)` with its zero-extended generators is a braid family. -/
noncomputable def heckeBraidFamily : BraidFamily (Hecke K q q⁻¹ m) where
  σ := zσ q m
  braid i := by
    unfold zσ
    by_cases h : i + 1 < m
    · rw [dif_pos (by omega : i < m), dif_pos h]
      exact Hecke.σ_braid K q q⁻¹ m ⟨i, by omega⟩ h
    · rw [dif_neg h]; simp
  far i j hij := by
    unfold zσ
    by_cases h : j < m
    · rw [dif_pos (by omega : i < m), dif_pos h]
      exact (Hecke.σ_commute K q q⁻¹ m ⟨j, h⟩ ⟨i, by omega⟩ (by simp; omega)).symm
    · rw [dif_neg h]; simp

/-- On `H_{m+1}(q)` the braid-family Murphy recursion is the Murphy element `L_k`. -/
theorem jmRawF_heckeBraidFamily : ∀ k, k ≤ m →
    jmRawF (heckeBraidFamily q m) k = qJM K q q⁻¹ m k
  | 0, _ => rfl
  | (k + 1), hk => by
      rw [jmRawF_succ, jmRawF_heckeBraidFamily k (by omega), qJM_succ K q q⁻¹ m (by omega)]
      show zσ q m k * _ * zσ q m k = _
      rw [zσ, dif_pos (by omega : k < m)]

/-- The ascending run `γ = σ₀σ₁⋯σ_{m−1}` of `H_{m+1}(q)`; `γ^k` is the torus braid
`β_{m+1,k}`. -/
noncomputable def gamma : Hecke K q q⁻¹ m := delta (heckeBraidFamily q m) m

variable {μ : YoungDiagram}

/-- **The full twist on a seminormal module is the scalar `q^{2c(λ)}`.**  `γ^{m+1} = L₀L₁⋯L_m`
(`jmProd_eq_delta_pow`, braid relations only); each `L_k` is diagonal with entry `q^{2·content}`
at the cell holding `k+1` (`seminormalRep_qJM`); and the product over `k` sweeps every cell once
(`sum_cellOf_range`), so the diagonal is the constant `q^{2 Σ_{c∈λ} content c}`. -/
theorem seminormalRep_gamma_pow (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (hN : μ.cells.card = m + 1) :
    seminormalRep q hq0 hq2 m hN (gamma q m) ^ (m + 1)
      = (q ^ (∑ c ∈ μ.cells, 2 * cellContent c)) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
  have hprod : ∀ j, j ≤ m + 1 →
      seminormalRep q hq0 hq2 m hN (jmProd (heckeBraidFamily q m) j)
        = Matrix.diagonal (fun T : QOU.Mathlib.StandardYoungTableau μ =>
            q ^ (∑ k ∈ Finset.range j, 2 * cellContent (cellOf T (k + 1)))) := by
    intro j
    induction j with
    | zero => intro _; rw [show jmProd (heckeBraidFamily q m) 0 = 1 from rfl, map_one]; simp
    | succ j ih =>
        intro hj
        rw [jmProd_succ, map_mul, ih (by omega), jmRawF_heckeBraidFamily q m j (by omega),
          seminormalRep_qJM q hq0 hq2 m hN j (by omega), jmDiagVal, Matrix.diagonal_mul_diagonal]
        congr 1
        funext T
        rw [Finset.sum_range_succ, zpow_add₀ hq0]
  rw [show gamma q m = delta (heckeBraidFamily q m) m from rfl, ← map_pow, ← jmProd_eq_delta_pow, hprod (m + 1) le_rfl]
  ext T U
  by_cases h : T = U
  · subst h
    simp only [Matrix.diagonal_apply_eq, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
      mul_one]
    rw [sum_cellOf_range T hN (fun c => 2 * cellContent c)]
  · simp [Matrix.diagonal_apply_ne _ h, Matrix.one_apply_ne h]

/-- **The full-twist exponent is forced.**  If `Δ² = γ^{m+1}` acts on the seminormal module `V_λ`
by a scalar `q^a`, then `a = 2c(λ)`.  `seminormalRep_gamma_pow` gives the scalar `q^{2c(λ)}`;
`V_λ` is nonzero (every diagram has a standard tableau), so one diagonal entry gives `q^a = q^{2c(λ)}`,
and at a `q` that is not a root of unity integer powers are injective.  The `V_λ`, `λ ⊢ m+1`, are
the Wedderburn blocks of `H_{m+1}(q)` (`heckeWedderburn`), so this pins the twist eigenvalue on every
block; `QOU.Nuclear.UqSU4CasimirFromFullTwist` reads the Casimir off it. -/
theorem seminormalRep_gamma_pow_exponent_unique (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hN : μ.cells.card = m + 1) (a : ℤ)
    (h : seminormalRep q hq0 hq2 m hN (gamma q m) ^ (m + 1)
      = (q ^ a) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K)) :
    a = ∑ c ∈ μ.cells, 2 * cellContent c := by
  rw [seminormalRep_gamma_pow q m hq0 hq2 hN] at h
  obtain ⟨T⟩ := (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau μ))
  have hT := congrFun (congrFun h T) T
  simp only [Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at hT
  set b : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have h1 : q ^ (a - b) = 1 := by
    rw [zpow_sub₀ hq0, ← hT, div_self (zpow_ne_zero b hq0)]
  have hn : (a - b).natAbs = 0 := by
    cases hm : (a - b).natAbs with
    | zero => rfl
    | succ n =>
        exfalso
        apply hq2 (n + 1) (Nat.succ_pos n)
        rcases Int.natAbs_eq (a - b) with he | he
        · rw [← zpow_natCast, ← hm, ← he, h1]
        · have h2 : q ^ (-((a - b).natAbs : ℤ)) = 1 := by rw [← he, h1]
          rw [zpow_neg, inv_eq_one, hm] at h2
          rw [← zpow_natCast, h2]
  have := Int.natAbs_eq_zero.mp hn
  omega

end Hecke

/-! ## The character bound -/

section Character

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep


/-- **The full-twist valuation bound.**  For the seminormal module `V_λ` of `H_{m+1}(q)` and the
torus braid `β_{m+1,k} = γ^k`, `v(χ_λ(β))^{m+1} ≤ v(q)^{k · 2c(λ)}`. -/
theorem valuation_character_torus_le (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m k : ℕ) {μ : YoungDiagram}
    (hN : μ.cells.card = m + 1) :
    v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace ^ (m + 1)
      ≤ v q ^ ((k : ℤ) * ∑ c ∈ μ.cells, 2 * cellContent c) := by
  set N : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have hB : (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)) ^ (m + 1)
      = (q ^ ((k : ℤ) * N)) •
          (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
    rw [map_pow, ← pow_mul, mul_comm k, pow_mul, seminormalRep_gamma_pow q m hq0 hq2 hN, smul_pow,
      one_pow, ← zpow_natCast, ← zpow_mul, mul_comm N]
  have h := valuation_trace_pow_le v _ (m + 1) (Nat.succ_pos m) _ (zpow_ne_zero _ hq0) hB
  rwa [map_zpow₀] at h

/-! ## The single column `(1^p)` -/

/-- A Young diagram's cells are the cells of its list of row lengths. -/
theorem cells_eq_cellsOfRowLens (μ : YoungDiagram) :
    μ.cells = YoungDiagram.cellsOfRowLens μ.rowLens := by
  conv_lhs => rw [← YoungDiagram.ofRowLens_to_rowLens_eq_self (μ := μ)]
  rfl

/-- The cells of the column `(1^p)` are `(i, 0)` with `i < p`. -/
theorem mem_column {μ : YoungDiagram} {p : ℕ} (hcol : μ.rowLens = List.replicate p 1)
    {i j : ℕ} : (i, j) ∈ μ ↔ i < p ∧ j = 0 := by
  rw [← YoungDiagram.mem_cells, cells_eq_cellsOfRowLens, YoungDiagram.mem_cellsOfRowLens, hcol]
  simp

theorem card_column {μ : YoungDiagram} {p : ℕ} (hcol : μ.rowLens = List.replicate p 1) :
    μ.cells.card = p := by
  have h : μ.cells = Finset.range p ×ˢ {0} := by
    ext ⟨i, j⟩
    rw [YoungDiagram.mem_cells, mem_column hcol]
    simp [eq_comm]
  rw [h, Finset.card_product, Finset.card_range, Finset.card_singleton, mul_one]

/-- **The column carries exactly one standard tableau.**  Its entries down the column are
strictly increasing (`col_strict`) and fill `{1, …, p}`, so they are `1, 2, …, p`
(`Finset.orderEmbOfFin_unique`). -/
theorem syt_column_subsingleton {μ : YoungDiagram} {p : ℕ}
    (hcol : μ.rowLens = List.replicate p 1) :
    Subsingleton (QOU.Mathlib.StandardYoungTableau μ) := by
  have hcard := card_column hcol
  have hIcc : (Finset.Icc 1 μ.cells.card).card = p := by
    rw [Nat.card_Icc, hcard]; omega
  have key : ∀ T : QOU.Mathlib.StandardYoungTableau μ,
      (fun i : Fin p => T.entry i 0) = (Finset.Icc 1 μ.cells.card).orderEmbOfFin hIcc := by
    intro T
    apply Finset.orderEmbOfFin_unique
    · intro i
      have hc : ((i : ℕ), 0) ∈ (μ.cells : Set (ℕ × ℕ)) := by
        rw [Finset.mem_coe, YoungDiagram.mem_cells, mem_column hcol]
        exact ⟨i.2, rfl⟩
      have h := T.mapsTo_cells hc
      simpa using h
    · intro i i' h
      exact T.toSsyt.col_strict h ((mem_column hcol).mpr ⟨i'.2, rfl⟩)
  refine ⟨fun T1 T2 => QOU.Mathlib.StandardYoungTableau.encode_injective ?_⟩
  funext c
  obtain ⟨⟨i, j⟩, hc⟩ := c
  have hij := (mem_column hcol).mp ((YoungDiagram.mem_cells _).mp hc)
  obtain ⟨hi, rfl⟩ := hij
  apply Fin.ext
  have := congrFun ((key T1).trans (key T2).symm) ⟨i, hi⟩
  simpa [QOU.Mathlib.StandardYoungTableau.encode] using this

/-- **The column character, exactly.**  The column module is one-dimensional, so its trace is
its only entry and `B^{m+1} = c·1` gives `(tr B)^{m+1} = c` on the nose:
`v(χ_{(1^p)}(β))^{m+1} = v(q)^{k · 2c((1^p))}`. -/
theorem valuation_character_column (v : Valuation K Γ₀) (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m k : ℕ) {μ : YoungDiagram}
    (hN : μ.cells.card = m + 1) (hcol : μ.rowLens = List.replicate (m + 1) 1) :
    v (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)).trace ^ (m + 1)
      = v q ^ ((k : ℤ) * ∑ c ∈ μ.cells, 2 * cellContent c) := by
  haveI := syt_column_subsingleton hcol
  obtain ⟨T⟩ := (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau μ))
  set N : ℤ := ∑ c ∈ μ.cells, 2 * cellContent c
  have hB : (seminormalRep q hq0 hq2 m hN (gamma q m ^ k)) ^ (m + 1) = (q ^ ((k : ℤ) * N)) •
      (1 : Matrix (QOU.Mathlib.StandardYoungTableau μ) (QOU.Mathlib.StandardYoungTableau μ) K) := by
    rw [map_pow, ← pow_mul, mul_comm k, pow_mul, seminormalRep_gamma_pow q m hq0 hq2 hN, smul_pow,
      one_pow, ← zpow_natCast, ← zpow_mul, mul_comm N]
  set B := seminormalRep q hq0 hq2 m hN (gamma q m ^ k)
  have hpow : ∀ j : ℕ, (B ^ j) T T = B T T ^ j := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
        rw [pow_succ, Matrix.mul_apply, Fintype.sum_subsingleton _ T, ih, pow_succ]
  have htr : B.trace = B T T := by
    rw [Matrix.trace, Fintype.sum_subsingleton _ T, Matrix.diag_apply]
  have h := congrFun (congrFun hB T) T
  rw [hpow, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul, mul_one] at h
  rw [htr, ← map_pow, h, map_zpow₀]

end Character

end QOU.BraidKnot.TorusFullTwist
