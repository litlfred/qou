/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Tactic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Newton's identities and generators of a polynomial algebra

Let `h` and `x` be sequences in a commutative algebra with `h 0 = 1` and

`e (n+1) • h (n+1) = ∑ k ≤ n, c ^ (n+1-k) • (h k * x (n+1-k))`.

If `c` and all `e (n+1)` are units, `h` and `x` determine each other (`Newton.h_unique`, `Newton.x_unique`). So an algebra
that is a polynomial algebra in the elements of one sequence is one in the elements of the other. This is proved for
two pairs of sequences at once (`Newton.bijective`), over every commutative ring.
-/

namespace MathlibExt

open Finset

variable {R : Type*} [CommRing R] {L M : Type*} [CommRing L] [Algebra R L] [CommRing M] [Algebra R M]

/-- Newton's identities with coefficients -/
structure Newton (c : R) (e : ℕ → R) (h x : ℕ → L) : Prop where
  zero : h 0 = 1
  succ : ∀ n, e (n + 1) • h (n + 1) = ∑ k ∈ range (n + 1), c ^ (n + 1 - k) • (h k * x (n + 1 - k))

variable {c : R} {e : ℕ → R}

theorem Newton.map (φ : L →ₐ[R] M) {h x : ℕ → L} (N : Newton c e h x) :
    Newton c e (fun n => φ (h n)) fun n => φ (x n) where
  zero := by rw [N.zero, map_one]
  succ n := by rw [← map_smul, N.succ, map_sum]; exact sum_congr rfl fun k _ => by rw [map_smul, map_mul]

theorem Newton.h_unique (he : ∀ n, IsUnit (e (n + 1))) {h h' x x' : ℕ → L} (N : Newton c e h x)
    (N' : Newton c e h' x') (hx : ∀ n, x (n + 1) = x' (n + 1)) (n : ℕ) : h n = h' n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases n with _ | n
    · rw [N.zero, N'.zero]
    · refine (he n).smul_left_cancel.1 ?_
      rw [N.succ, N'.succ]
      refine sum_congr rfl fun k hk => ?_
      have hk := mem_range.1 hk
      rw [ih k hk, show n + 1 - k = (n - k) + 1 by omega, hx]

theorem Newton.x_unique (hc : IsUnit c) {h h' x x' : ℕ → L} (N : Newton c e h x)
    (N' : Newton c e h' x') (hh : ∀ n, h n = h' n) (n : ℕ) : x (n + 1) = x' (n + 1) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have h1 := N.succ n
    have h2 := N'.succ n
    rw [sum_range_succ', N.zero, one_mul] at h1
    rw [sum_range_succ', N'.zero, one_mul] at h2
    have h3 : ∑ k ∈ range n, c ^ (n + 1 - (k + 1)) • (h (k + 1) * x (n + 1 - (k + 1))) =
        ∑ k ∈ range n, c ^ (n + 1 - (k + 1)) • (h' (k + 1) * x' (n + 1 - (k + 1))) :=
      sum_congr rfl fun k hk => by
        have hk := mem_range.1 hk
        rw [hh, show n + 1 - (k + 1) = (n - k - 1) + 1 by omega, ih _ (by omega)]
    rw [hh, h2, h3] at h1
    exact ((hc.pow (n + 1 - 0)).smul_left_cancel.1 (add_left_cancel h1)).symm

/-- the sequence `h` from the sequence `x` -/
noncomputable def newtonH (c : R) (e' : ℕ → R) (x : ℕ → L) : ℕ → L
  | 0 => 1
  | n + 1 => e' (n + 1) • ∑ k : Fin (n + 1), c ^ (n + 1 - k.1) • (newtonH c e' x k.1 * x (n + 1 - k.1))

theorem newton_newtonH {e' : ℕ → R} (he : ∀ n, e (n + 1) * e' (n + 1) = 1) (x : ℕ → L) :
    Newton c e (newtonH c e' x) x where
  zero := by rw [newtonH]
  succ n := by
    rw [newtonH, smul_smul, he, one_smul]
    exact Fin.sum_univ_eq_sum_range (fun k => c ^ (n + 1 - k) • (newtonH c e' x k * x (n + 1 - k))) (n + 1)

/-- **Newton's identities give new generators of a polynomial algebra**, for two pairs of sequences. -/
theorem Newton.bijective {c d : R} {e f : ℕ → R} (hc : IsUnit c) (hd : IsUnit d) (he : ∀ n, IsUnit (e (n + 1)))
    (hf : ∀ n, IsUnit (f (n + 1))) {h x h' x' : ℕ → L} (N : Newton c e h x) (N' : Newton d f h' x')
    (hb : Function.Bijective (MvPolynomial.aeval (Sum.elim (fun n : ℕ => h (n + 1)) fun n : ℕ => h' (n + 1)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] L)) :
    Function.Bijective (MvPolynomial.aeval (Sum.elim (fun n : ℕ => x (n + 1)) fun n : ℕ => x' (n + 1)) :
      MvPolynomial (ℕ ⊕ ℕ) R →ₐ[R] L) := by
  let Y := MvPolynomial (ℕ ⊕ ℕ) R
  let y : ℕ → Y := fun n => MvPolynomial.X (.inl (n - 1))
  let y' : ℕ → Y := fun n => MvPolynomial.X (.inr (n - 1))
  choose e' he' using fun n => (he n).exists_right_inv
  choose f' hf' using fun n => (hf n).exists_right_inv
  have G : Newton c e (newtonH c (fun n => e' (n - 1)) y) y := newton_newtonH (fun n => he' n) y
  have G' : Newton d f (newtonH d (fun n => f' (n - 1)) y') y' := newton_newtonH (fun n => hf' n) y'
  set g := newtonH c (fun n => e' (n - 1)) y
  set g' := newtonH d (fun n => f' (n - 1)) y'
  let φ : Y →ₐ[R] L := MvPolynomial.aeval (Sum.elim (fun n : ℕ => x (n + 1)) fun n : ℕ => x' (n + 1))
  let ε : Y ≃ₐ[R] L := AlgEquiv.ofBijective _ hb
  let ψ : L →ₐ[R] Y := (MvPolynomial.aeval (Sum.elim (fun n : ℕ => g (n + 1)) fun n : ℕ => g' (n + 1))).comp
    (ε.symm : L →ₐ[R] Y)
  have ε1 : ∀ i, ε.symm (Sum.elim (fun n : ℕ => h (n + 1)) (fun n : ℕ => h' (n + 1)) i) = MvPolynomial.X i :=
    fun i => ε.symm_apply_eq.2 (MvPolynomial.aeval_X _ i).symm
  have h1 : ∀ n, ψ (h n) = g n := fun n => by
    rcases n with _ | n
    · rw [N.zero, G.zero, map_one]
    · exact (congrArg _ (ε1 (.inl n))).trans (MvPolynomial.aeval_X _ _)
  have h2 : ∀ n, ψ (h' n) = g' n := fun n => by
    rcases n with _ | n
    · rw [N'.zero, G'.zero, map_one]
    · exact (congrArg _ (ε1 (.inr n))).trans (MvPolynomial.aeval_X _ _)
  have k1 : ∀ n, φ (y (n + 1)) = x (n + 1) := fun n => MvPolynomial.aeval_X _ _
  have k2 : ∀ n, φ (y' (n + 1)) = x' (n + 1) := fun n => MvPolynomial.aeval_X _ _
  have l1 : ψ.comp φ = AlgHom.id R Y := MvPolynomial.algHom_ext fun i => by
    rcases i with n | n
    · exact (congrArg ψ (k1 n)).trans ((N.map ψ).x_unique hc G h1 n)
    · exact (congrArg ψ (k2 n)).trans ((N'.map ψ).x_unique hd G' h2 n)
  have l2 : (φ.comp ψ).comp (ε : Y →ₐ[R] L) = (AlgHom.id R L).comp (ε : Y →ₐ[R] L) :=
    MvPolynomial.algHom_ext fun i => by
      have e0 : ε (MvPolynomial.X i) = Sum.elim (fun n : ℕ => h (n + 1)) (fun n : ℕ => h' (n + 1)) i :=
        MvPolynomial.aeval_X _ i
      change φ (ψ (ε (MvPolynomial.X i))) = ε (MvPolynomial.X i)
      rw [e0]
      rcases i with n | n
      · exact (congrArg φ (h1 _)).trans ((G.map φ).h_unique he N k1 _)
      · exact (congrArg φ (h2 _)).trans ((G'.map φ).h_unique hf N' k2 _)
  refine ⟨Function.LeftInverse.injective (g := ψ) fun p => congrArg (fun f => f p) l1,
    Function.RightInverse.surjective (g := ψ) fun z => ?_⟩
  have := congrArg (fun f : Y →ₐ[R] L => f (ε.symm z)) l2
  simpa using this

end MathlibExt
