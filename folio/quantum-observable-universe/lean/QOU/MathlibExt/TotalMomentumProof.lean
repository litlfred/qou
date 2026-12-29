/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.MathlibExt.MassShellPrime

/-!
# The total momenta are a regular sequence on the mass shell, for `n ≥ 3`

This proves `TotalMomentumRegular K n` for `n ≥ 3`, which was a named hypothesis citing
Hochster's theorem.

Solve for the momentum of particle `0`: with `y_μ = P_μ` the total momentum and `s_μ` the
total momentum of the other particles, particle `0` has momentum `y − s`, and its mass-shell
quadric becomes `F = (y₀ − s₀)(y₃ − s₃) − (y₁ − s₁)(y₂ − s₂)`.  The other quadrics generate the
mass shell `M` of `n − 1` particles, which is prime (`massShell_isPrime`), so the question
becomes: are `y₀, y₁, y₂, y₃` a regular sequence modulo `F` over the domain `T = A/M`?

Over any domain, a variable `x` is a nonzerodivisor modulo `F` and some earlier variables as
soon as `F` with `x` and those variables set to zero is nonzero (`mem_span_of_mul_X_mem`).  For
the four steps this asks that `s₀ ≠ 0` and `s₀s₃ − s₁s₂ ≠ 0` in `T`.  Both hold at the on-shell
point where two of the other particles carry the null momenta `(1,0,0,0)` and `(0,0,0,1)`.  The
second needs two other particles, which is why `n ≥ 3`.

Tier A (`MathlibExt`) staging file; no `QOU.*` physics import and no physical input.
-/

set_option autoImplicit false

namespace ConformalEOM

open MvPolynomial

section KillVars

variable {D σ : Type*} [CommRing D] [DecidableEq σ]

/-- Set the variables in `S` to zero. -/
noncomputable def killVars (S : Finset σ) : MvPolynomial σ D →ₐ[D] MvPolynomial σ D :=
  aeval fun i => if i ∈ S then 0 else X i

theorem killVars_X_of_mem {S : Finset σ} {i : σ} (hi : i ∈ S) :
    killVars (D := D) S (X i) = 0 := by
  simp [killVars, hi]

theorem killVars_X_of_not_mem {S : Finset σ} {i : σ} (hi : i ∉ S) :
    killVars (D := D) S (X i) = X i := by
  simp [killVars, hi]

theorem killVars_C (S : Finset σ) (a : D) : killVars S (C a : MvPolynomial σ D) = C a :=
  (killVars S).commutes a

theorem killVars_killVars (S T : Finset σ) (p : MvPolynomial σ D) :
    killVars T (killVars S p) = killVars (S ∪ T) p := by
  have : (killVars (D := D) T).comp (killVars S) = killVars (S ∪ T) := by
    ext i
    by_cases hS : i ∈ S
    · simp [killVars, hS]
    · by_cases hT : i ∈ T <;> simp [killVars, hS, hT]
  exact DFunLike.congr_fun this p

theorem sub_killVars_mem (S : Finset σ) (p : MvPolynomial σ D) :
    p - killVars S p ∈ Ideal.span (X '' (S : Set σ)) := by
  induction p using MvPolynomial.induction_on with
  | C a => rw [killVars_C, sub_self]; exact Ideal.zero_mem _
  | add p q hp hq =>
    rw [map_add, add_sub_add_comm]; exact Ideal.add_mem _ hp hq
  | mul_X p i hp =>
    by_cases hi : i ∈ S
    · rw [map_mul, killVars_X_of_mem hi, mul_zero, sub_zero]
      exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨i, hi, rfl⟩)
    · rw [map_mul, killVars_X_of_not_mem hi, ← sub_mul]
      exact Ideal.mul_mem_right _ _ hp

theorem killVars_eq_zero_of_mem {S : Finset σ} {p : MvPolynomial σ D}
    (hp : p ∈ Ideal.span (X '' (S : Set σ))) : killVars S p = 0 := by
  have hle : Ideal.span (X '' (S : Set σ)) ≤ RingHom.ker (killVars (D := D) S) := by
    rw [Ideal.span_le]
    rintro _ ⟨i, hi, rfl⟩
    exact killVars_X_of_mem hi
  exact hle hp

variable [IsDomain D]

/-- **A variable is a nonzerodivisor modulo `F` and earlier variables** as soon as `F` with
that variable and the earlier ones set to zero is nonzero. -/
theorem mem_span_of_mul_X_mem {S : Finset σ} {x : σ} (hx : x ∉ S) {F : MvPolynomial σ D}
    (hF : killVars (insert x S) F ≠ 0) {h : MvPolynomial σ D}
    (hh : h * X x ∈ Ideal.span (insert F (X '' (S : Set σ)))) :
    h ∈ Ideal.span (insert F (X '' (S : Set σ))) := by
  obtain ⟨a, z, hz, he⟩ := Ideal.mem_span_insert.1 hh
  set E := killVars (D := D) S
  have h1 : E h * X x = E a * E F := by
    have := congrArg E he
    rwa [map_mul, map_add, map_mul, killVars_X_of_not_mem hx, killVars_eq_zero_of_mem hz,
      add_zero] at this
  have h2 : killVars {x} (E a) * killVars (insert x S) F = 0 := by
    have := congrArg (killVars (D := D) {x}) h1
    rwa [map_mul, map_mul, killVars_X_of_mem (Finset.mem_singleton_self x), mul_zero,
      killVars_killVars S {x} F, Finset.union_comm, ← Finset.insert_eq, eq_comm] at this
  have h3 : killVars {x} (E a) = 0 := (mul_eq_zero.1 h2).resolve_right hF
  have h4 := sub_killVars_mem {x} (E a)
  rw [h3, sub_zero, Finset.coe_singleton, Set.image_singleton, Ideal.mem_span_singleton] at h4
  obtain ⟨c, hc⟩ := h4
  have h5 : E h = c * E F := by
    refine mul_right_cancel₀ (X_ne_zero x) ?_
    rw [h1, hc]; ring
  have hsub : ∀ p, p - E p ∈ Ideal.span (insert F (X '' (S : Set σ))) := fun p =>
    Ideal.span_mono (Set.subset_insert _ _) (sub_killVars_mem S p)
  have hF' : F ∈ Ideal.span (insert F (X '' (S : Set σ))) := Ideal.subset_span (Set.mem_insert _ _)
  have : h = (h - E h) + c * F - c * (F - E F) := by rw [h5]; ring
  rw [this]
  exact Ideal.sub_mem _ (Ideal.add_mem _ (hsub h) (Ideal.mul_mem_left _ _ hF'))
    (Ideal.mul_mem_left _ _ (hsub F))

end KillVars

section FourSteps

variable {T : Type*} [CommRing T]

/-- The mass-shell quadric of a particle whose momentum is `y − s`. -/
noncomputable def shiftedSq (s : Fin 4 → T) : MvPolynomial (Fin 4) T :=
  (X 0 - C (s 0)) * (X 3 - C (s 3)) - (X 1 - C (s 1)) * (X 2 - C (s 2))

theorem map_shiftedSq {T' : Type*} [CommRing T'] (f : T →+* T') (s : Fin 4 → T) :
    map f (shiftedSq s) = shiftedSq (f ∘ s) := by
  simp [shiftedSq]

/-- The four steps: with the variables `y₀, …, y_μ` set to zero, `shiftedSq s` is nonzero,
provided `s₀ ≠ 0` and `s₀s₃ − s₁s₂ ≠ 0`. -/
theorem killVars_shiftedSq_ne_zero [IsDomain T] (s : Fin 4 → T) (hs0 : s 0 ≠ 0)
    (hQ : s 0 * s 3 - s 1 * s 2 ≠ 0) (μ : Fin 4) :
    killVars (insert μ (Finset.Iio μ)) (shiftedSq s) ≠ 0 := by
  intro h
  fin_cases μ
  · have h1 := congrArg (eval ![0, s 1 + 1, s 2 + 1, s 3]) h
    simp [killVars, shiftedSq] at h1
  · have h1 := congrArg (eval ![0, 0, s 2, s 3 + 1]) h
    simp [killVars, shiftedSq] at h1
    exact hs0 h1
  · have h1 := congrArg (eval ![0, 0, 0, s 3]) h
    have h2 := congrArg (eval ![0, 0, 0, s 3 + 1]) h
    simp [killVars, shiftedSq] at h1 h2
    rcases h1 with h1 | h1 <;> simp [h1] at h2 <;> exact hs0 h2
  · have h1 := congrArg (eval ![0, 0, 0, 0]) h
    simp [killVars, shiftedSq] at h1
    exact hQ h1

end FourSteps

section Transport

variable {K : Type*} [CommRing K] {m : ℕ}

/-- Split the momentum variables into particle `0`'s and the rest. -/
def splitZeroIdx (m : ℕ) : Fin (m + 1) × Fin 4 ≃ Fin 4 ⊕ (Fin m × Fin 4) where
  toFun p := Fin.cases (Sum.inl p.2) (fun j => Sum.inr (j, p.2)) p.1
  invFun := Sum.elim (fun μ => (0, μ)) (fun q => (q.1.succ, q.2))
  left_inv := by
    rintro ⟨i, μ⟩
    cases i using Fin.cases <;> simp
  right_inv := by
    rintro (μ | ⟨j, μ⟩) <;> simp

/-- Polynomials in all momenta, as polynomials in particle `0`'s momenta over the others. -/
noncomputable def splitZero (m : ℕ) :
    MvPolynomial (Fin (m + 1) × Fin 4) K ≃ₐ[K]
      MvPolynomial (Fin 4) (MvPolynomial (Fin m × Fin 4) K) :=
  (renameEquiv K (splitZeroIdx m)).trans (sumAlgEquiv K (Fin 4) _)

theorem splitZero_X_zero (μ : Fin 4) :
    splitZero (K := K) m (X (0, μ)) = X μ := by
  simp [splitZero, splitZeroIdx, sumToIter_Xl]

theorem splitZero_X_succ (j : Fin m) (μ : Fin 4) :
    splitZero (K := K) m (X (j.succ, μ)) = C (X (j, μ)) := by
  simp [splitZero, splitZeroIdx, sumToIter_Xr]

theorem splitZero_ptot (μ : Fin 4) :
    splitZero (K := K) m (ptot (m + 1) μ) = X μ + C (ptot m μ) := by
  simp [ptot, Fin.sum_univ_succ, splitZero_X_zero, splitZero_X_succ, map_sum]

theorem splitZero_pSq_zero : splitZero (K := K) m (pSq (m + 1) 0) = transSq := by
  simp [pSq, transSq, splitZero_X_zero]

theorem splitZero_pSq_succ (j : Fin m) :
    splitZero (K := K) m (pSq (m + 1) j.succ) = C (pSq m j) := by
  simp [pSq, splitZero_X_succ]

/-- The change of variables `y_μ ↦ y_μ − t_μ`. -/
noncomputable def shiftEquiv {A : Type*} [CommRing A] (t : Fin 4 → A) :
    MvPolynomial (Fin 4) A ≃ₐ[A] MvPolynomial (Fin 4) A :=
  AlgEquiv.ofAlgHom (aeval fun μ => X μ - C (t μ)) (aeval fun μ => X μ + C (t μ))
    (by ext μ; simp [MvPolynomial.algebraMap_eq]) (by ext μ; simp [MvPolynomial.algebraMap_eq])

theorem shiftEquiv_X {A : Type*} [CommRing A] (t : Fin 4 → A) (μ : Fin 4) :
    shiftEquiv t (X μ) = X μ - C (t μ) := by
  simp [shiftEquiv]

theorem shiftEquiv_C {A : Type*} [CommRing A] (t : Fin 4 → A) (a : A) :
    shiftEquiv t (C a) = C a :=
  (shiftEquiv t).commutes a

/-- Solve particle `0`'s momentum for the total momentum. -/
noncomputable def solveZero (m : ℕ) :
    MvPolynomial (Fin (m + 1) × Fin 4) K ≃+*
      MvPolynomial (Fin 4) (MvPolynomial (Fin m × Fin 4) K) :=
  (splitZero m).toRingEquiv.trans (shiftEquiv fun μ => ptot (K := K) m μ).toRingEquiv

theorem solveZero_ptot (μ : Fin 4) : solveZero (K := K) m (ptot (m + 1) μ) = X μ := by
  simp [solveZero, splitZero_ptot, shiftEquiv_X, shiftEquiv_C]

theorem solveZero_pSq_zero :
    solveZero (K := K) m (pSq (m + 1) 0) = shiftedSq fun μ => ptot m μ := by
  simp [solveZero, splitZero_pSq_zero, transSq, shiftedSq, shiftEquiv_X]

theorem solveZero_pSq_succ (j : Fin m) :
    solveZero (K := K) m (pSq (m + 1) j.succ) = C (pSq m j) := by
  simp [solveZero, splitZero_pSq_succ, shiftEquiv_C]

/-- Two null momenta, `(1,0,0,0)` and `(0,0,0,1)`, on the first two of the `m` other particles
(particles `1` and `2` of the full system). -/
def twoNull (hm : 2 ≤ m) (p : Fin m × Fin 4) : K :=
  if p = (⟨0, by omega⟩, 0) ∨ p = (⟨1, by omega⟩, 3) then 1 else 0

theorem massShell_le_ker_twoNull (hm : 2 ≤ m) :
    massShell (K := K) m ≤ RingHom.ker (eval (twoNull hm)) := by
  rw [massShell_eq_span, Ideal.span_le]
  rintro _ ⟨j, rfl⟩
  simp [pSq, twoNull, Prod.ext_iff, Fin.ext_iff]
  omega

theorem eval_twoNull_ptot (hm : 2 ≤ m) (μ : Fin 4) :
    eval (twoNull (K := K) hm) (ptot m μ) = if μ = 0 ∨ μ = 3 then 1 else 0 := by
  fin_cases μ <;> simp [ptot, twoNull, Prod.ext_iff]

/-- The ideal generated by the mass shell and the total momenta `P_ν`, `ν < x`. -/
noncomputable def shellPtotIdeal (m : ℕ) (x : Fin 4) :
    Ideal (MvPolynomial (Fin (m + 1) × Fin 4) K) :=
  Ideal.span (Set.range (pSq (m + 1)) ∪ ptot (m + 1) '' (Finset.Iio x : Set (Fin 4)))

/-- **The total momentum `P_x` is a nonzerodivisor** modulo the mass shell and the earlier
total momenta, for at least three particles. -/
theorem mem_of_mul_ptot_mem [IsDomain K] (hm : 2 ≤ m) (x : Fin 4)
    {h : MvPolynomial (Fin (m + 1) × Fin 4) K}
    (hh : h * ptot (m + 1) x ∈ shellPtotIdeal m x) : h ∈ shellPtotIdeal m x := by
  haveI := massShell_isPrime (K := K) m
  set M := massShell (K := K) m
  set Ψ := solveZero (K := K) m
  set φ : MvPolynomial (Fin 4) (MvPolynomial (Fin m × Fin 4) K) →+*
      MvPolynomial (Fin 4) (MvPolynomial (Fin m × Fin 4) K ⧸ M) := map (Ideal.Quotient.mk M)
  set t : Fin 4 → MvPolynomial (Fin m × Fin 4) K := fun μ => ptot m μ
  set G : Ideal (MvPolynomial (Fin 4) (MvPolynomial (Fin m × Fin 4) K ⧸ M)) :=
    Ideal.span (insert (shiftedSq (Ideal.Quotient.mk M ∘ t)) (X '' (Finset.Iio x : Set (Fin 4))))
  have hφt : φ (shiftedSq t) = shiftedSq (Ideal.Quotient.mk M ∘ t) := map_shiftedSq _ _
  have hi : Ideal.map Ψ (shellPtotIdeal m x) ≤ G.comap φ := by
    rw [shellPtotIdeal, Ideal.map_span, Ideal.span_le]
    rintro _ ⟨g, hg | hg, rfl⟩
    · obtain ⟨i, rfl⟩ := hg
      cases i using Fin.cases with
      | zero =>
        rw [SetLike.mem_coe, Ideal.mem_comap, solveZero_pSq_zero, hφt]
        exact Ideal.subset_span (Set.mem_insert _ _)
      | succ j =>
        erw [SetLike.mem_coe, Ideal.mem_comap, solveZero_pSq_succ, map_C,
          Ideal.Quotient.eq_zero_iff_mem.2 (mem_seqIdeal (pSqSeq m) ⊥
            (p := (pSq m j, (2, (0, 0)))) (List.mem_map.2 ⟨j, List.mem_finRange j, rfl⟩)),
          map_zero]
        exact Ideal.zero_mem _
    · obtain ⟨ν, hν, rfl⟩ := hg
      rw [SetLike.mem_coe, Ideal.mem_comap, solveZero_ptot, map_X]
      exact Ideal.subset_span (Set.mem_insert_of_mem _ ⟨ν, hν, rfl⟩)
  have hii : G.comap φ ≤ Ideal.map Ψ (shellPtotIdeal m x) := by
    have hsurj : Function.Surjective φ := map_surjective _ Ideal.Quotient.mk_surjective
    have hG : G = Ideal.map φ
        (Ideal.span (insert (shiftedSq t) (X '' (Finset.Iio x : Set (Fin 4))))) := by
      rw [Ideal.map_span, Set.image_insert_eq, hφt, Set.image_image]
      simp only [φ, map_X]
      rfl
    rw [hG, Ideal.comap_map_of_surjective _ hsurj, ← RingHom.ker_eq_comap_bot, ker_map,
      Ideal.mk_ker]
    refine sup_le ?_ ?_
    · rw [Ideal.span_le]
      rintro _ (rfl | ⟨ν, hν, rfl⟩)
      · rw [SetLike.mem_coe, ← solveZero_pSq_zero]
        exact Ideal.mem_map_of_mem _ (Ideal.subset_span (Or.inl ⟨0, rfl⟩))
      · rw [SetLike.mem_coe, ← solveZero_ptot]
        exact Ideal.mem_map_of_mem _ (Ideal.subset_span (Or.inr ⟨ν, hν, rfl⟩))
    · rw [Ideal.map_le_iff_le_comap, show M = _ from massShell_eq_span (K := K) m,
        Ideal.span_le]
      rintro _ ⟨j, rfl⟩
      rw [SetLike.mem_coe, Ideal.mem_comap, ← solveZero_pSq_succ]
      exact Ideal.mem_map_of_mem _ (Ideal.subset_span (Or.inl ⟨j.succ, rfl⟩))
  have hs0 : (Ideal.Quotient.mk M ∘ t) 0 ≠ 0 := by
    intro h0
    have := massShell_le_ker_twoNull (K := K) hm (Ideal.Quotient.eq_zero_iff_mem.1 h0)
    rw [RingHom.mem_ker, eval_twoNull_ptot] at this
    simp at this
  have hQ : (Ideal.Quotient.mk M ∘ t) 0 * (Ideal.Quotient.mk M ∘ t) 3 -
      (Ideal.Quotient.mk M ∘ t) 1 * (Ideal.Quotient.mk M ∘ t) 2 ≠ 0 := by
    intro h0
    simp only [Function.comp_apply, ← map_mul, ← map_sub] at h0
    have := massShell_le_ker_twoNull (K := K) hm (Ideal.Quotient.eq_zero_iff_mem.1 h0)
    rw [RingHom.mem_ker, map_sub, map_mul, map_mul] at this
    simp [t, eval_twoNull_ptot] at this
  have h1 : φ (Ψ h) * X x ∈ G := by
    have := hi (Ideal.mem_map_of_mem Ψ hh)
    rwa [Ideal.mem_comap, map_mul, map_mul, solveZero_ptot, map_X] at this
  have h2 := mem_span_of_mul_X_mem Finset.notMem_Iio_self
    (killVars_shiftedSq_ne_zero _ hs0 hQ x) h1
  have h3 : Ψ h ∈ Ideal.map Ψ (shellPtotIdeal m x) := hii h2
  rw [Ideal.mem_map_of_equiv] at h3
  obtain ⟨y, hy, hye⟩ := h3
  rwa [← Ψ.injective hye]

theorem shellPtotIdeal_zero : shellPtotIdeal (K := K) m 0 = massShell (m + 1) := by
  rw [shellPtotIdeal, show Finset.Iio (0 : Fin 4) = ∅ by decide, Finset.coe_empty,
    Set.image_empty, Set.union_empty, massShell_eq_span]

theorem shellPtotIdeal_of_insert {x y : Fin 4} (hxy : Finset.Iio y = insert x (Finset.Iio x)) :
    shellPtotIdeal (K := K) m y = shellPtotIdeal m x ⊔ Ideal.span {ptot (m + 1) x} := by
  rw [shellPtotIdeal, shellPtotIdeal, hxy, Finset.coe_insert, Set.image_insert_eq,
    Set.union_insert, Ideal.span_insert, sup_comm]

theorem ptot_ne_zero [Nontrivial K] (n : ℕ) (i : Fin n) (μ : Fin 4) :
    ptot (K := K) n μ ≠ 0 := by
  intro h
  have := congrArg (eval fun p : Fin n × Fin 4 => if p.1 = i then (1 : K) else 0) h
  simp [ptot] at this

/-- **The total momenta are a regular sequence on the mass shell, for `n ≥ 3`.** This was the
named hypothesis `TotalMomentumRegular`, citing Hochster's theorem; it is now proved. -/
theorem totalMomentumRegular [IsDomain K] (hm : 2 ≤ m) : TotalMomentumRegular K (m + 1) := by
  refine ⟨?_⟩
  show IsRegularSeq (wN (m + 1)) (massShell (m + 1))
    [(ptot (m + 1) 0, _), (ptot (m + 1) 1, _), (ptot (m + 1) 2, _), (ptot (m + 1) 3, _)]
  rw [← shellPtotIdeal_zero]
  refine ⟨ptot_isWeightedHomogeneous _ 0, ptot_ne_zero _ 0 0,
    fun h hh => mem_of_mul_ptot_mem hm 0 hh, ?_⟩
  rw [← shellPtotIdeal_of_insert (y := 1) (by decide)]
  refine ⟨ptot_isWeightedHomogeneous _ 1, ptot_ne_zero _ 0 1,
    fun h hh => mem_of_mul_ptot_mem hm 1 hh, ?_⟩
  rw [← shellPtotIdeal_of_insert (y := 2) (by decide)]
  refine ⟨ptot_isWeightedHomogeneous _ 2, ptot_ne_zero _ 0 2,
    fun h hh => mem_of_mul_ptot_mem hm 2 hh, ?_⟩
  rw [← shellPtotIdeal_of_insert (y := 3) (by decide)]
  exact ⟨ptot_isWeightedHomogeneous _ 3, ptot_ne_zero _ 0 3,
    fun h hh => mem_of_mul_ptot_mem hm 3 hh, trivial⟩

instance instTotalMomentumRegular [IsDomain K] (k : ℕ) : TotalMomentumRegular K (k + 3) :=
  totalMomentumRegular (m := k + 2) (by omega)

/-- **The on-shell count with integration by parts, with no regularity hypothesis**, for
`n ≥ 3` massless scalars: `(1 − t²)ⁿ ∏_μ (1 − P_μ)` times the monomial count. -/
theorem codim_onShell_ibp_of_three_le [IsDomain K] (k : ℕ) :
    codim (wN (k + 3)) (seqIdeal (massShell (K := K) (k + 3)) (ptotSeq (k + 3))) =
      (ptotSeq (K := K) (k + 3)).foldl (fun c p => koszulStep p.2 c)
        ((pSqSeq (K := K) (k + 3)).foldl (fun c p => koszulStep p.2 c)
          (codim (wN (k + 3)) (⊥ : Ideal (MvPolynomial (Fin (k + 3) × Fin 4) K)))) :=
  codim_onShell_ibp (k + 3)

end Transport

end ConformalEOM
