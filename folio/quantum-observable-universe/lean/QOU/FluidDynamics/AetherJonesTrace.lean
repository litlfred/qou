import QOU.FluidDynamics.AetherFusionCited

/-!
# Jones's trace formula on the Temperley–Lieb Bratteli diagram

`prop:aether-shunt-forced` cites Jones's formula: for `x ∈ TL_M` with loop value
`δ = [2]_q = q + t`,

  `[2]^M · tr_M(x) = Σ_j [j+1]_q · χ_j(x)`,

where `χ_j` is the character of the cell module of `TL_M` with `j` through strands (basis:
walks of `M` steps on the half-line from `0` to `j`). The case `x = 1` is `markov_paths` in
`QOU.FluidDynamics.AetherFusionCited`. This file proves the formula in its Bratteli form, for
every `x`, and proves that the weights `[j+1]` are forced.

Everything is over an arbitrary commutative ring `K`. The inverse of `q` is written `t`, with
the hypothesis `q * t = 1`. There is no division. The only inverse used is `u` with
`u * (q + t) = 1` in `trN`, and only for the normalised trace `tr_M = [2]^{-M} Tr_M`. It is
unavoidable there, because the normalised trace is defined by dividing by `[2]^M`. Every other
statement is about the unnormalised `Tr_M = [2]^M tr_M` and needs no inverse.

## What the corpus had (searched 2026-12-07)

* `HeckeTemperleyLieb/TemperleyLiebAlgebra.lean`: the presented algebra
  `QOU.MathlibExt.TemperleyLieb.TemperleyLiebAlgebra` / `TLFin`. Its docstring says it has no
  diagram basis, no Jones–Wenzl projectors and no Markov trace.
* `HeckeTemperleyLieb/TemperleyLiebMarkovNondegenerate.lean`
  (namespace `QOU.MathlibExt.TemperleyLiebMarkov`): `MarkovTower` (a Markov trace on the `TLFin` tower,
  taken as a hypothesis structure), Jones–Wenzl projectors `jw` with `tau_jw`, and
  `nondegenerate_iff`. This is over a field, with division.
* Decompositions of the Markov trace into characters do exist, over a field and with units:
  `QOU/Information/AdjointTraceSpinOne.lean` (`trM_eq_sum_spinTrace`),
  `QOU/MassTheory/TwoRowBratteliWeights.lean` (`y_bratteli`, `twoRow_weight_eq_y`) and
  `HeckeTemperleyLieb/MarkovTraceUnique.lean`. What is new here is the ring-first form, with only
  `q * t = 1`. There are no TL cell modules with a path basis in the corpus.

So the formula cannot yet be stated as a corollary about elements of `TLFin`. It is proved here
on the Bratteli diagram, the half-line `ℕ`. The one property of the cell modules it uses, the
branching rule, is a field of the structure `CellBranchingTower`.

## What is proved

* `markov_weights_unique`: if `c 1 = (q+t)·c 0` and `c (j+2) = (q+t)·c (j+1) − c j`, then
  `c j = c 0 · [j+1]`.
* `qd_markov_weights`: the converse, so `[j+1]` really is a solution.
* `halfLineStep_eigen_iff`: the two recursions above say exactly that `c` is a
  `(q+t)`-eigenvector of the half-line adjacency. This is the Markov condition on the Bratteli
  diagram.
* `markov_compatible`: for any finitely supported character vector `χ` and any weights `c`
  that satisfy the Markov condition, restricting along the Bratteli diagram multiplies the
  `c`-trace by `q + t`. With `c = [j+1]` this is `pairing_step`, which is reused.
* `markov_compatible_iff`: the converse. If the `c`-trace is compatible on the indicator
  vectors alone (the characters of the Jones–Wenzl projectors), then `c = c 0 · [j+1]`. The
  weights are unique up to a scalar, and this uniqueness is the content of Jones's formula.
* `markov_compatible_iterate`: compatibility for `k` inclusions at once, with factor `(q+t)^k`.
* For a `CellBranchingTower` `T` (algebras `A M`, inclusions `ι`, characters `χ_M` that are
  supported on `j ≤ M` and satisfy the branching rule `χ_{M+1}(ι x) = step(χ_M x)`):
  - `CellBranchingTower.trace_incl`: `Tr_{M+1}(ι x) = [2] · Tr_M(x)`, where
    `Tr_M(x) = Σ_{j ≤ M} [j+1] χ_j(x)`;
  - `CellBranchingTower.trace_inclIter`: `Tr_{M+k}(ι^k x) = [2]^k · Tr_M(x)`;
  - `CellBranchingTower.trN_incl`: the normalised `tr_M = u^M Tr_M` is inclusion-invariant;
  - `CellBranchingTower.weights_unique`: on a tower in which the indicator vectors are
    characters, every inclusion-compatible weighted trace has weights `c 0 · [j+1]`.
* Non-vacuity: `scalarTower` (`A M = K`, `χ_M(a) = a · paths M`) satisfies the branching rule,
  and its trace at `a = 1` recovers `markov_paths`
  (`scalarTower_trace_one`). `pathTower` (`A M` = vectors supported on `j ≤ M`, `ι` = one
  Bratteli step) realises every indicator, so the hypotheses of `weights_unique` hold together
  (`pathTower_indicator`).

## What is NOT proved here

* (Now proved elsewhere.) The cell modules of `TLFin K δ M` and their branching rule are built in
  `AetherTLCellModule.lean` / `AetherTLCellTower.lean`: `cellChar_incl` is the branching rule,
  `tlTower` is `TLFin` as a `CellBranchingTower`, and `tl_trace_incl` is the inclusion form of
  Jones's formula for the real tower. The basis there is link states graded by defects;
  `tlTower_chi_one` shows each cell has rank `paths M j`.
* That the Markov property `tr(x e_M) = δ⁻¹ tr(x)` of a trace on `TLFin` forces a weight vector
  of the form `λ^{-M} c_j`, independent of `M` up to the scalar. The uniqueness proved here
  holds within that ansatz. It does not connect to `MarkovTower` in
  `TemperleyLiebMarkovNondegenerate.lean`.
* That the indicator vector at level `j` is the character of the Jones–Wenzl projector `p_j`.
  This is cited in the docstring of `CellBranchingTower.weights_unique`. The theorem assumes
  only that some element has that character.

-- Ref: [jones1983]; [wenzl1988]; [goodman-delaharpe-jones1989]
-/

namespace QOU.FluidDynamics.AetherJonesTrace

open Finset QOU.FluidDynamics.AetherFusionCited

variable {K : Type*} [CommRing K]

/-! ## The Markov condition on the half-line: the weights are forced -/

/-- **The Markov weights are unique up to a scalar.** If `c 1 = (q+t)·c 0` and
`c (j+2) = (q+t)·c (j+1) − c j` for every `j`, then `c j = c 0 · [j+1]_q` for every `j`. -/
theorem markov_weights_unique {q t : K} (hqt : q * t = 1) (c : ℕ → K)
    (h1 : c 1 = (q + t) * c 0) (h2 : ∀ j, c (j + 2) = (q + t) * c (j + 1) - c j) :
    ∀ j, c j = c 0 * qd q t j := by
  have key : ∀ j, c j = c 0 * qd q t j ∧ c (j + 1) = c 0 * qd q t (j + 1) := by
    intro j
    induction j with
    | zero => exact ⟨by rw [qd_zero, mul_one], by rw [h1, qd_one]; ring⟩
    | succ j ih =>
      refine ⟨ih.2, ?_⟩
      rw [show j + 1 + 1 = j + 2 by ring, h2, ih.1, ih.2, qd_rec hqt]
      ring
  exact fun j => (key j).1

/-- **Existence.** The quantum dimensions satisfy the Markov recursions, so
`markov_weights_unique` has a solution for every `c 0`. -/
theorem qd_markov_weights {q t : K} (hqt : q * t = 1) (a : K) :
    a * qd q t 1 = (q + t) * (a * qd q t 0) ∧
      ∀ j, a * qd q t (j + 2) = (q + t) * (a * qd q t (j + 1)) - a * qd q t j := by
  refine ⟨by rw [qd_one, qd_zero]; ring, fun j => ?_⟩
  rw [qd_rec hqt]
  ring

/-- **The Markov condition is the eigenvector equation.** `c` is a `(q+t)`-eigenvector of the
half-line adjacency iff `c = c 0 · [j+1]`. -/
theorem halfLineStep_eigen_iff {q t : K} (hqt : q * t = 1) (c : ℕ → K) :
    (∀ j, halfLineStep c j = (q + t) * c j) ↔ ∀ j, c j = c 0 * qd q t j := by
  constructor
  · intro h
    refine markov_weights_unique hqt c (h 0) fun j => ?_
    have := h (j + 1)
    simp only [halfLineStep] at this
    linear_combination this
  · intro h
    generalize c 0 = a at h
    have hc : c = fun i => a * qd q t i := funext h
    subst hc
    intro j
    cases j with
    | zero =>
      simp only [halfLineStep]
      rw [qd_one, qd_zero]; ring
    | succ j =>
      simp only [halfLineStep]
      rw [qd_rec hqt]; ring

/-! ## Compatibility of the weighted trace with the Bratteli inclusion -/

/-- One Bratteli step keeps finite support: if `χ` vanishes beyond `N`, then `step χ` vanishes
beyond `N + 1`. -/
theorem halfLineStep_support (χ : ℕ → K) (N : ℕ) (hχ : ∀ j, N < j → χ j = 0) :
    ∀ j, N + 1 < j → halfLineStep χ j = 0 := by
  intro j hj
  cases j with
  | zero => omega
  | succ j =>
    simp only [halfLineStep]
    rw [hχ j (by omega), hχ (j + 2) (by omega), add_zero]

/-- **Markov compatibility for general weights.** If `c` satisfies the Markov condition and `χ`
vanishes beyond `N`, then restricting along one Bratteli step multiplies the `c`-weighted trace
by `q + t`. -/
theorem markov_compatible {q t : K} (c : ℕ → K)
    (hc : ∀ j, halfLineStep c j = (q + t) * c j) (χ : ℕ → K) (N : ℕ)
    (hχ : ∀ j, N < j → χ j = 0) :
    ∑ j ∈ range (N + 2), halfLineStep χ j * c j
      = (q + t) * ∑ j ∈ range (N + 1), χ j * c j := by
  rw [halfLineStep_symm χ c N hχ, mul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [hc j]
  ring

/-- **Converse: compatibility on the indicators forces the weights.** If the `c`-weighted trace
is compatible with one Bratteli step for the indicator vector of each vertex `j` (supported at
level `N = j`), then `c j = c 0 · [j+1]`. Together with `markov_compatible` this is an `iff`. -/
theorem markov_compatible_iff {q t : K} (hqt : q * t = 1) (c : ℕ → K) :
    (∀ (χ : ℕ → K) (N : ℕ), (∀ j, N < j → χ j = 0) →
        ∑ j ∈ range (N + 2), halfLineStep χ j * c j
          = (q + t) * ∑ j ∈ range (N + 1), χ j * c j) ↔
      ∀ j, c j = c 0 * qd q t j := by
  constructor
  · intro h
    rw [← halfLineStep_eigen_iff hqt]
    intro j
    have hsupp : ∀ i, j < i → (Pi.single j (1 : K) : ℕ → K) i = 0 := fun i hi => by
      simp [Nat.ne_of_gt hi]
    have := h (Pi.single j 1) j hsupp
    rw [halfLineStep_symm _ c j hsupp] at this
    simpa [Pi.single_apply] using this
  · intro h χ N hχ
    exact markov_compatible c ((halfLineStep_eigen_iff hqt c).mpr h) χ N hχ

/-- **`k` Bratteli steps at once.** If `χ` vanishes beyond `N`, then
`Σ_{j ≤ N+k} (step^k χ)_j [j+1] = (q+t)^k Σ_{j ≤ N} χ_j [j+1]`. -/
theorem markov_compatible_iterate {q t : K} (hqt : q * t = 1) (k : ℕ) :
    ∀ (χ : ℕ → K) (N : ℕ), (∀ j, N < j → χ j = 0) →
      ∑ j ∈ range (N + k + 1), (halfLineStep^[k] χ) j * qd q t j
        = (q + t) ^ k * ∑ j ∈ range (N + 1), χ j * qd q t j := by
  induction k with
  | zero => intro χ N _; simp
  | succ k ih =>
    intro χ N hχ
    rw [Function.iterate_succ_apply']
    have hsupp : ∀ j, N + k < j → (halfLineStep^[k] χ) j = 0 := by
      clear ih
      induction k with
      | zero => simpa using hχ
      | succ k ihk =>
        intro j hj
        rw [Function.iterate_succ_apply']
        exact halfLineStep_support _ (N + k) ihk j (by omega)
    rw [show N + (k + 1) + 1 = N + k + 2 by ring,
      pairing_step hqt _ (N + k) hsupp, ih χ N hχ, pow_succ]
    ring

/-! ## Towers of cell characters -/

/-- **A tower with cell characters obeying the Bratteli branching rule.** Algebras `A M`,
inclusions `incl M : A M → A (M+1)`, and characters `χ M x : ℕ → K`, where `χ M x j` is the trace
of `x` on the cell module with `j` through strands. Two properties are assumed:

* `supp`: there is no cell module with more than `M` through strands;
* `branch`: the restriction rule `Res^{M+1}_M W_j = W_{j−1} ⊕ W_{j+1}` (with `W_{−1} = 0`), on
  characters: `χ_{M+1}(ι x) = step(χ_M x)`.

For the Temperley–Lieb tower these are theorems of representation theory. They are **not**
proved in this repository; see the module docstring. -/
structure CellBranchingTower (K : Type*) [CommRing K] where
  /-- The algebra at level `M`. -/
  A : ℕ → Type*
  /-- The inclusion `A M → A (M+1)`, adding one strand. -/
  incl : ∀ M, A M → A (M + 1)
  /-- `χ M x j`: the character of the cell module with `j` through strands, evaluated on `x`. -/
  χ : ∀ M, A M → ℕ → K
  /-- No cell module of `A M` has more than `M` through strands. -/
  supp : ∀ M x j, M < j → χ M x j = 0
  /-- The Bratteli branching rule, on characters. -/
  branch : ∀ M x j, χ (M + 1) (incl M x) j = halfLineStep (χ M x) j

namespace CellBranchingTower

variable (T : CellBranchingTower K)

/-- The unnormalised Jones trace `Tr_M(x) = Σ_{j ≤ M} [j+1]_q χ_j(x)` (`= [2]^M tr_M(x)`). -/
def trace (q t : K) (M : ℕ) (x : T.A M) : K :=
  ∑ j ∈ range (M + 1), T.χ M x j * qd q t j

/-- The weighted trace with arbitrary weights `c`. -/
def traceW (c : ℕ → K) (M : ℕ) (x : T.A M) : K :=
  ∑ j ∈ range (M + 1), T.χ M x j * c j

/-- **Jones's formula, inclusion form.** `Tr_{M+1}(ι x) = [2]_q · Tr_M(x)`. -/
theorem trace_incl {q t : K} (hqt : q * t = 1) (M : ℕ) (x : T.A M) :
    T.trace q t (M + 1) (T.incl M x) = (q + t) * T.trace q t M x := by
  unfold trace
  simp_rw [T.branch]
  exact pairing_step hqt _ M (T.supp M x)

/-- The `k`-fold inclusion `ι^k : A M → A (M + k)`. -/
def inclIter (M : ℕ) : ∀ k : ℕ, T.A M → T.A (M + k)
  | 0, x => x
  | k + 1, x => T.incl (M + k) (inclIter M k x)

/-- **`k` inclusions.** `Tr_{M+k}(ι^k x) = [2]^k · Tr_M(x)`. -/
theorem trace_inclIter {q t : K} (hqt : q * t = 1) (M : ℕ) (x : T.A M) (k : ℕ) :
    T.trace q t (M + k) (T.inclIter M k x) = (q + t) ^ k * T.trace q t M x := by
  induction k with
  | zero => simp [inclIter]
  | succ k ih =>
    show T.trace q t (M + k + 1) (T.incl (M + k) (T.inclIter M k x)) = _
    rw [T.trace_incl hqt, ih, pow_succ]
    ring

/-- **The normalised trace is inclusion-invariant.** With `u (q+t) = 1`, the trace
`tr_M = u^M Tr_M` satisfies `tr_{M+1}(ι x) = tr_M(x)`. The inverse `u` of `[2]` is unavoidable
here: the normalised trace is defined by dividing by `[2]^M`. -/
theorem trN_incl {q t u : K} (hqt : q * t = 1) (hu : u * (q + t) = 1) (M : ℕ) (x : T.A M) :
    u ^ (M + 1) * T.trace q t (M + 1) (T.incl M x) = u ^ M * T.trace q t M x := by
  rw [T.trace_incl hqt, pow_succ]
  linear_combination (u ^ M * T.trace q t M x) * hu

/-- **Uniqueness of the weights on a tower.** Suppose every vertex `j` is realised at level `j`
by an element whose character vector is the indicator of `j`. For `TL_j` this element is the
Jones–Wenzl projector `p_j`, which acts by `1` on the one-dimensional cell module `W_j` and kills
every `W_i` with `i < j`. If the `c`-weighted trace is inclusion-compatible with factor `q + t`,
then `c j = c 0 · [j+1]_q`. -/
theorem weights_unique {q t : K} (hqt : q * t = 1) (c : ℕ → K)
    (hind : ∀ j, ∃ x : T.A j, T.χ j x = Pi.single j 1)
    (hcompat : ∀ M (x : T.A M), T.traceW c (M + 1) (T.incl M x) = (q + t) * T.traceW c M x) :
    ∀ j, c j = c 0 * qd q t j := by
  rw [← halfLineStep_eigen_iff hqt]
  intro j
  obtain ⟨x, hx⟩ := hind j
  have h := hcompat j x
  unfold traceW at h
  simp_rw [T.branch] at h
  rw [hx] at h
  have hsupp : ∀ i, j < i → (Pi.single j (1 : K) : ℕ → K) i = 0 := fun i hi => by
    simp [Nat.ne_of_gt hi]
  rw [halfLineStep_symm _ c j hsupp] at h
  simpa [Pi.single_apply] using h

/-- **Jones's formula is the only compatible weighting.** On a tower in which every indicator is
a character, the weighted trace is inclusion-compatible with factor `q + t` iff
`c = c 0 · [j+1]_q`. -/
theorem compatible_iff {q t : K} (hqt : q * t = 1) (c : ℕ → K)
    (hind : ∀ j, ∃ x : T.A j, T.χ j x = Pi.single j 1) :
    (∀ M (x : T.A M), T.traceW c (M + 1) (T.incl M x) = (q + t) * T.traceW c M x) ↔
      ∀ j, c j = c 0 * qd q t j := by
  refine ⟨T.weights_unique hqt c hind, fun h M x => ?_⟩
  unfold traceW
  simp_rw [T.branch]
  exact markov_compatible c ((halfLineStep_eigen_iff hqt c).mpr h) _ M (T.supp M x)

end CellBranchingTower

/-! ## Non-vacuity -/

/-- **The scalar tower.** `A M = K`, `ι = id`, `χ_M(a) = a · paths M`. Here `paths M j` is the
dimension of the cell module `W_j` of `TL_M`, so this is the character of the scalar `a`. -/
def scalarTower : CellBranchingTower K where
  A _ := K
  incl _ a := a
  χ M a j := a * (paths M j : K)
  supp M a j hj := by rw [paths_eq_zero M j hj, Nat.cast_zero, mul_zero]
  branch M a j := by
    rw [paths_succ]
    cases j with
    | zero => simp only [halfLineStep]
    | succ j => simp only [halfLineStep]; ring

/-- On the scalar tower at `a = 1`, Jones's trace is `[2]^M`. This is `markov_paths`, the
`x = 1` case of the formula. -/
theorem scalarTower_trace_one {q t : K} (hqt : q * t = 1) (M : ℕ) :
    (scalarTower (K := K)).trace q t M (1 : K) = (q + t) ^ M := by
  unfold CellBranchingTower.trace
  simp only [scalarTower, one_mul]
  exact markov_paths hqt M

/-- **The path tower.** `A M` is the space of vectors on the half-line supported on `j ≤ M`, `ι` is
one Bratteli step, and `χ` is the vector itself. This is the centre of the path algebra of the
Bratteli diagram, written in its basis of minimal central idempotents. -/
def pathTower : CellBranchingTower K where
  A M := {v : ℕ → K // ∀ j, M < j → v j = 0}
  incl M v := ⟨halfLineStep v.1, halfLineStep_support v.1 M v.2⟩
  χ _ v := v.1
  supp _ v := v.2
  branch _ _ _ := rfl

/-- The path tower realises every indicator, so the hypotheses of
`CellBranchingTower.weights_unique` can all hold at once. -/
theorem pathTower_indicator (j : ℕ) :
    ∃ x : (pathTower (K := K)).A j, (pathTower (K := K)).χ j x = Pi.single j 1 :=
  ⟨⟨Pi.single j 1, fun i hi => by simp [Nat.ne_of_gt hi]⟩, rfl⟩

/-- On the path tower, Jones's weights are the unique compatible ones. -/
theorem pathTower_compatible_iff {q t : K} (hqt : q * t = 1) (c : ℕ → K) :
    (∀ M (x : (pathTower (K := K)).A M),
        (pathTower (K := K)).traceW c (M + 1) ((pathTower (K := K)).incl M x)
          = (q + t) * (pathTower (K := K)).traceW c M x) ↔
      ∀ j, c j = c 0 * qd q t j :=
  (pathTower (K := K)).compatible_iff hqt c pathTower_indicator

end QOU.FluidDynamics.AetherJonesTrace
