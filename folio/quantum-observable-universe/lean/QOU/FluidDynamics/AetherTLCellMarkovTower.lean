import QOU.FluidDynamics.AetherTLCellMarkovJW
import Mathlib.Algebra.Field.ZMod

/-!
# Jones's cell-character trace is a corpus `MarkovTower`

`QOU.FluidDynamics.AetherTLCellMarkov` builds Jones's trace on `TLFin K δ n` (`n` generators,
`n + 1` strands) from the cell characters,

  `Tr_n(x) = Σ_{j ≤ n+1} [j+1]_q · χ_{n+1, j}(x)`   (`markovTr δ q t n x`),

and proves it is a trace (`markovTr_comm`), multiplies by `[2] = q + t` under the inclusion
(`markovTr_incl`, i.e. `tl_trace_incl`), takes the value `[2]` on `1 ∈ TL_1` (`markovTr_zero_one`)
and has the Markov property `Tr_{n+1}(ι x · e_n) = Tr_n(x)` (`tl_markov`).

The corpus structure `QOU.MathlibExt.TemperleyLiebMarkov.MarkovTower δ ε`
(`HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate`) asks for a *normalised* trace:
`τ_0(1) = 1`, `τ_{n+1}(ι x) = τ_n(x)`, `τ_n(xy) = τ_n(yx)`, `τ_{n+1}(ι x · e_n) = ε τ_n(x)`, with
each `τ_n` `K`-linear. Here we put

  `τ_n = u^{n+1} · Tr_n`   with `u · (q + t) = 1`,

and prove every field (`aetherMarkovTower`, with `ε = u`). The structure itself is over a
commutative ring; the one extra hypothesis is `hu : u * (q + t) = 1`, i.e. `[2]` is a unit with
named inverse `u`. It is needed by exactly two fields: `tr_one` (`τ_0(1) = u · [2]`) and
`tr_incl` (`τ_{n+1}(ι x) = u^{n+2} [2] Tr_n(x)`). It is also what makes the corpus's `δ ε = 1`
hold with `ε = u`, since `δ = q + t`.

## Corollaries, from the corpus lemmas applied to this instance

* **`τ(p_n)` by two routes.** The corpus `tau_jw_of_isUnit` (the ring form of `tau_jw`) gives
  `τ_n(p_n) = [n+2] u^{n+1}` with `[k]` the corpus Chebyshev numbers `qint`. The cell characters
  give `Tr_n(p_n) = [n+2]_q` directly (`jw_cellChar`: the character of `p_n` is the indicator of
  `n + 1` through strands). `markovTr_jw_corpus` and `markovTr_jw_cells` prove these, and
  `tau_jw_two_routes` records that they agree. The hypothesis is that `[1], …, [n+1]` are units:
  the Wenzl recursion defining `p_n` divides by them (corpus `jw_spec_of_isUnit`).
* **Nondegeneracy.** The corpus `nondegenerate_iff` is stated over a `Field`. A generic field
  binder is a new base-ring crossing (`scripts/base-ring-audit.py`), so we do not restate it for
  an arbitrary field. Instead:
  - `nondegenerate_of_isUnit` / `not_nondegenerate_of_isUnit` are the two directions of the
    corpus argument over a commutative ring, for any `MarkovTower δ ε` with `δ ε = 1`, with
    "nonzero" replaced by "unit" (sufficiency) and "least `k` with `[k] = 0`" replaced by an
    explicit `r` with `[1], …, [r+1]` units (necessity, so no `Nat.find` and no `classical`);
  - `aether_nondegenerate`, `aether_not_nondegenerate` specialise them to this instance in
    terms of the quantum dimensions `qd`;
  - `aether_nondegenerate_iff_zmod` applies the corpus `nondegenerate_iff` verbatim over the
    concrete fields `ZMod p`, where the criterion can fail (`zmod3_not_nondegenerate`).

No empirical input; no inverse is taken anywhere (`u` is a named element with `u (q + t) = 1`).

-- Ref: [jones1983]; [wenzl1988]
-/

namespace QOU.FluidDynamics.AetherTLCell

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.FluidDynamics.AetherFusionCited (qd qd_zero qd_one)

/-! ## The instance -/

section Instance

variable {K : Type*} [CommRing K] (δ : K)

/-- The normalised trace `tr_n = u^{n+1} · Tr_n` as a `K`-linear map on `TLFin K δ n`. -/
noncomputable def normTr (q t u : K) (n : ℕ) : TLFin K δ n →ₗ[K] K where
  toFun x := u ^ (n + 1) * markovTr δ q t n x
  map_add' x y := by rw [markovTr_add, mul_add]
  map_smul' r x := by rw [markovTr_smul, RingHom.id_apply, smul_eq_mul]; ring

theorem normTr_apply (q t u : K) (n : ℕ) (x : TLFin K δ n) :
    normTr δ q t u n x = u ^ (n + 1) * markovTr δ q t n x := rfl

/-- **Jones's cell-character trace is a corpus Markov tower.** With `δ = q + t`, `q t = 1` and
`u (q + t) = 1`, the traces `τ_n = u^{n+1} Tr_n` form a `MarkovTower δ u`:
`tr_one` from `markovTr_zero_one`, `tr_incl` from `markovTr_incl` (`tl_trace_incl`), `tr_comm`
from `markovTr_comm`, `tr_markov` from `tl_markov` (via `tl_markov_normalised`). -/
noncomputable def aetherMarkovTower {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) : MarkovTower δ u where
  τ := normTr δ q t u
  tr_one := by
    rw [normTr_apply, markovTr_zero_one, zero_add, pow_one, hu]
  tr_incl n x := by
    rw [normTr_apply, normTr_apply]
    rw [show incl δ n x = ι δ n x from rfl, markovTr_incl δ hqt n x]
    linear_combination (u ^ (n + 1) * markovTr δ q t n x) * hu
  tr_comm n x y := by
    rw [normTr_apply, normTr_apply, markovTr_comm]
  tr_markov n x := by
    rw [normTr_apply, normTr_apply]
    exact tl_markov_normalised δ hqt hδ n x

theorem aetherMarkovTower_τ {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) (n : ℕ) (x : TLFin K δ n) :
    (aetherMarkovTower δ hqt hδ hu).τ n x = u ^ (n + 1) * markovTr δ q t n x := rfl

/-- The corpus normalisation `δ ε = 1` holds for this instance (`ε = u`). -/
theorem aether_delta_mul_u {q t u : K} (hδ : δ = q + t) (hu : u * (q + t) = 1) : δ * u = 1 := by
  rw [hδ, mul_comm]; exact hu

end Instance

/-! ## The trace of the Jones–Wenzl projector, by two routes -/

section JW

variable {K : Type*} [CommRing K] (δ : K)

/-- **Cell-character route.** `Tr_n(p_n) = [n+2]_q = qd q t (n+1)`, from `jw_cellChar`. -/
theorem markovTr_jw_cells {q t : K} (hqt : q * t = 1) (hδ : δ = q + t) (n : ℕ)
    (hunit : ∀ i ≤ n, IsUnit (qd q t i)) :
    markovTr δ q t n (jw δ n) = qd q t (n + 1) := by
  unfold markovTr
  rw [jw_cellChar δ hqt hδ n hunit, Finset.sum_eq_single (n + 1)]
  · rw [Pi.single_eq_same, mul_one]
  · intro j _ hj
    rw [Pi.single_eq_of_ne hj, mul_zero]
  · intro h
    exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self (n + 1))) h

/-- **Corpus route, on the instance.** `τ_n(p_n) = [n+2] u^{n+1}`, from the corpus
`tau_jw_of_isUnit` (the ring form of `tau_jw`). -/
theorem aether_tau_jw {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t) (hu : u * (q + t) = 1)
    (n : ℕ) (hunit : ∀ i ≤ n, IsUnit (qd q t i)) :
    (aetherMarkovTower δ hqt hδ hu).τ n (jw δ n) = qint δ (n + 2) * u ^ (n + 1) := by
  have hg : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k hk => by
    rw [qint_succ_eq_qd hqt hδ]; exact hunit k hk
  exact tau_jw_of_isUnit _ (aether_delta_mul_u δ hδ hu) n hg
    (fun m hm => jw_spec_of_isUnit δ m fun k hk => hg k (by omega))

/-- **Corpus route, unnormalised.** Cancelling the unit `u^{n+1}` in `aether_tau_jw`:
`Tr_n(p_n) = [n+2]` (corpus Chebyshev number). -/
theorem markovTr_jw_corpus {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) (n : ℕ) (hunit : ∀ i ≤ n, IsUnit (qd q t i)) :
    markovTr δ q t n (jw δ n) = qint δ (n + 2) := by
  have h := aether_tau_jw δ hqt hδ hu n hunit
  rw [aetherMarkovTower_τ, mul_comm (qint δ (n + 2))] at h
  have hU : IsUnit (u ^ (n + 1)) := (IsUnit.of_mul_eq_one (a := u) (q + t) hu).pow _
  exact hU.mul_left_cancel h

/-- **The two routes agree.** The corpus value of `τ_n(p_n)` (from `tau_jw_of_isUnit` on
`aetherMarkovTower`) equals the value read off the cell characters (`jw_cellChar`), and the
corpus Chebyshev number `[n+2]` is the quantum dimension `qd q t (n+1)`. -/
theorem tau_jw_two_routes {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) (n : ℕ) (hunit : ∀ i ≤ n, IsUnit (qd q t i)) :
    (aetherMarkovTower δ hqt hδ hu).τ n (jw δ n) = qint δ (n + 2) * u ^ (n + 1) ∧
      (aetherMarkovTower δ hqt hδ hu).τ n (jw δ n) = u ^ (n + 1) * qd q t (n + 1) ∧
      qint δ (n + 2) = qd q t (n + 1) := by
  refine ⟨aether_tau_jw δ hqt hδ hu n hunit, ?_, ?_⟩
  · rw [aetherMarkovTower_τ, markovTr_jw_cells δ hqt hδ n hunit]
  · rw [← markovTr_jw_corpus δ hqt hδ hu n hunit, markovTr_jw_cells δ hqt hδ n hunit]

end JW

/-! ## Nondegeneracy over a commutative ring

The corpus proof of `nondegenerate_iff`, with "nonzero in a field" replaced by "unit". -/

section NondegRing

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

theorem nondegenerate_zero_ring : Nondegenerate T 0 := by
  intro x hx
  have h := mul_eq_aug_smul (p := (1 : TLFin K δ 0)) (fun i => i.elim0) x
  rw [one_mul] at h
  have h1 := hx 1
  rw [mul_one, h, map_smul, T.tr_one, smul_eq_mul, mul_one] at h1
  rw [h, h1, zero_smul]

/-- The inductive step of the corpus `nondegenerate_succ`, over a commutative ring. -/
theorem nondegenerate_succ_of_isUnit (hε : δ * ε = 1) (n : ℕ) (hn : Nondegenerate T n)
    (hg : ∀ k ≤ n + 2, IsUnit (qint δ (k + 1))) : Nondegenerate T (n + 1) := by
  have hεu : IsUnit ε := IsUnit.of_mul_eq_one_right (b := ε) δ hε
  set g := e K δ adjFin (Fin.last n)
  have R1 : ∀ x : TLFin K δ (n + 1), (∀ y, T.τ (n + 1) (x * y) = 0) → g * x = 0 := by
    intro x hx
    obtain ⟨z, hz⟩ := exists_last_mul_eq δ n x
    have hzrad : ∀ c, T.τ n (z * c) = 0 := by
      intro c
      have h : ε * T.τ n (z * c) = 0 := by
        rw [← T.tr_markov, map_mul (incl δ n), T.tr_comm, ← mul_assoc, ← hz, mul_assoc,
          T.tr_comm, mul_assoc]
        exact hx _
      exact hεu.mul_right_eq_zero.mp h
    rw [hz, hn z hzrad, map_zero, mul_zero]
  have R2 : ∀ d, ∀ i : Fin (n + 1), i.val + d = n → ∀ x : TLFin K δ (n + 1),
      (∀ y, T.τ (n + 1) (x * y) = 0) → e K δ adjFin i * x = 0 := by
    intro d
    induction d with
    | zero =>
      intro i hi x hx
      have : i = Fin.last n := Fin.ext (by simp; omega)
      subst this; exact R1 x hx
    | succ d ih =>
      intro i hi x hx
      let j : Fin (n + 1) := ⟨i.val + 1, by omega⟩
      have hadj : e K δ adjFin i * e K δ adjFin j * e K δ adjFin i = e K δ adjFin i :=
        e_adjacent_fin (Or.inl rfl)
      rw [← hadj, mul_assoc, mul_assoc,
        ih j (by simp [j]; omega) _ (rad_mul_left T hx _), mul_zero]
  have R2' : ∀ i : Fin (n + 1), ∀ x : TLFin K δ (n + 1),
      (∀ y, T.τ (n + 1) (x * y) = 0) → e K δ adjFin i * x = 0 :=
    fun i => R2 (n - i.val) i (by omega)
  have hS := jw_spec_of_isUnit δ (n + 1) (fun k hk => hg k (by omega))
  obtain ⟨hr, -, -, hJ, -⟩ := hS
  have htau : IsUnit (T.τ (n + 1) (jw δ (n + 1))) := by
    rw [tau_jw_of_isUnit T hε (n + 1) (fun k hk => hg k (by omega))
      (fun m hm => jw_spec_of_isUnit δ m (fun k hk => hg k (by omega)))]
    exact (hg (n + 2) le_rfl).mul (hεu.pow _)
  intro x hx
  have R3 : ∀ u ∈ genIdeal K δ adjFin, u * x = 0 := by
    intro u hu
    induction hu using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨a, b, i, rfl⟩ := hz
      rw [mul_assoc, mul_assoc, R2' i _ (rad_mul_left T hx b), mul_zero]
    | zero => rw [zero_mul]
    | add a b _ _ ha hb => rw [add_mul, ha, hb, add_zero]
    | smul r a _ ha => rw [smul_mul_assoc, ha, smul_zero]
  have R4 : jw δ (n + 1) * x = 0 := by
    have hpx := mul_eq_aug_smul hr x
    have h0 : T.τ (n + 1) (jw δ (n + 1) * x) = 0 := by rw [T.tr_comm]; exact hx _
    rw [hpx, map_smul, smul_eq_mul] at h0
    rw [hpx, htau.mul_left_eq_zero.mp h0, zero_smul]
  calc x = (1 - jw δ (n + 1)) * x + jw δ (n + 1) * x := by rw [sub_mul, one_mul, sub_add_cancel]
    _ = 0 := by rw [R3 _ hJ, R4, add_zero]

/-- **Sufficiency over a ring.** If `[1], …, [n+2]` are units, the trace form on level `n` is
nondegenerate. -/
theorem nondegenerate_of_isUnit (hε : δ * ε = 1) (n : ℕ)
    (hg : ∀ k ≤ n + 1, IsUnit (qint δ (k + 1))) : Nondegenerate T n := by
  induction n with
  | zero => exact nondegenerate_zero_ring T
  | succ n ih =>
    exact nondegenerate_succ_of_isUnit T hε n (ih fun k hk => hg k (by omega)) hg

/-- **Necessity over a ring.** If `[1], …, [r+1]` are units, `[r+2] = 0` and `r ≤ n`, the trace
form on level `n` is degenerate: the included Jones–Wenzl projector `p_r` lies in its radical. -/
theorem not_nondegenerate_of_isUnit [Nontrivial K] (hε : δ * ε = 1) (n r : ℕ) (hrn : r ≤ n)
    (hg : ∀ k ≤ r, IsUnit (qint δ (k + 1))) (h0 : qint δ (r + 2) = 0) : ¬ Nondegenerate T n := by
  obtain ⟨hr0, -, -, hJ, -⟩ := jw_spec_of_isUnit δ r hg
  have hτ : T.τ r (jw δ r) = 0 := by
    rw [tau_jw_of_isUnit T hε r hg (fun m hm => jw_spec_of_isUnit δ m fun k hk => hg k (by omega)),
      h0, zero_mul]
  obtain ⟨m, rfl⟩ : ∃ m, n = r + m := ⟨n - r, by omega⟩
  intro hnd
  have hX := hnd _ (tau_inclIter_mul T hr0 hτ m)
  have haug := congrArg (augmentation K δ adjFin) hX
  rw [aug_inclIter, map_zero] at haug
  have h1 := aug_eq_zero_of_mem_genIdeal hJ
  rw [map_sub, map_one, haug, sub_zero] at h1
  exact one_ne_zero h1

end NondegRing

/-! ## Nondegeneracy of the cell-character tower -/

section NondegAether

variable {K : Type*} [CommRing K] (δ : K)

/-- **The cell-character trace form is nondegenerate when `[1], …, [n+2]` are units.** -/
theorem aether_nondegenerate {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) (n : ℕ) (hunit : ∀ i ≤ n + 1, IsUnit (qd q t i)) :
    Nondegenerate (aetherMarkovTower δ hqt hδ hu) n :=
  nondegenerate_of_isUnit _ (aether_delta_mul_u δ hδ hu) n fun k hk => by
    rw [qint_succ_eq_qd hqt hδ]; exact hunit k hk

/-- **…and degenerate at the first vanishing quantum integer.** If `[1], …, [r+1]` are units,
`[r+2]_q = 0` and `r ≤ n`, the trace form on level `n` is degenerate. -/
theorem aether_not_nondegenerate [Nontrivial K] {q t u : K} (hqt : q * t = 1) (hδ : δ = q + t)
    (hu : u * (q + t) = 1) (n r : ℕ) (hrn : r ≤ n) (hunit : ∀ i ≤ r, IsUnit (qd q t i))
    (h0 : qd q t (r + 1) = 0) : ¬ Nondegenerate (aetherMarkovTower δ hqt hδ hu) n :=
  not_nondegenerate_of_isUnit _ (aether_delta_mul_u δ hδ hu) n r hrn
    (fun k hk => by rw [qint_succ_eq_qd hqt hδ]; exact hunit k hk)
    (by rw [qint_succ_eq_qd hqt hδ]; exact h0)

end NondegAether

/-! ## The corpus criterion verbatim, over the fields `ZMod p` -/

/-- **The corpus `nondegenerate_iff` applied to the cell-character tower** over `ZMod p`:
the trace form on level `n` is nondegenerate iff `[j+1]_q ≠ 0` for `2 ≤ j ≤ n + 1`. -/
theorem aether_nondegenerate_iff_zmod {p : ℕ} [Fact p.Prime] {q t u : ZMod p} (hqt : q * t = 1)
    (hu : u * (q + t) = 1) (n : ℕ) :
    Nondegenerate (aetherMarkovTower (q + t) hqt rfl hu) n ↔
      ∀ j, 2 ≤ j → j ≤ n + 1 → qd q t j ≠ 0 := by
  refine (nondegenerate_iff (K := ZMod p) (aetherMarkovTower (q + t) hqt rfl hu)
    (aether_delta_mul_u (q + t) rfl hu) n).trans ?_
  constructor
  · intro h j h2 hj
    have := h (j + 1) (by omega) (by omega)
    rwa [qint_succ_eq_qd hqt rfl] at this
  · intro h k h3 hk
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rw [qint_succ_eq_qd hqt rfl]
    exact h j (by omega) (by omega)

/-! ## Non-vacuity -/

/-- In `ZMod 3` with `q = t = 1` (`δ = 2`, `u = 2`, since `2 · 2 = 1`), `[3]_q = 3 = 0`, so the
form on level `1` (two generators, three strands) is degenerate, while level `0` is not. Both
directions of the criterion are realised by the instance. -/
theorem zmod3_not_nondegenerate :
    Nondegenerate (aetherMarkovTower (K := ZMod 3) (1 + 1) (q := 1) (t := 1) (u := 2)
        (by decide) rfl (by decide)) 0 ∧
      ¬ Nondegenerate (aetherMarkovTower (K := ZMod 3) (1 + 1) (q := 1) (t := 1) (u := 2)
        (by decide) rfl (by decide)) 1 := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  refine ⟨aether_nondegenerate _ _ rfl _ 0 fun i hi => ?_, ?_⟩
  · interval_cases i
    · rw [qd_zero]; exact isUnit_one
    · rw [qd_one]; exact IsUnit.of_mul_eq_one 2 rfl
  · rw [aether_nondegenerate_iff_zmod]
    intro h
    exact h 2 le_rfl le_rfl (by decide)

end QOU.FluidDynamics.AetherTLCell
