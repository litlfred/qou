import Leitner2005.Thesis.Basic
import Leitner2005.Algebra.Lie.SkewedPoisson

/-!
# Transport of a deformation along `1 - λφ`, and Proposition 2.2.5

Let `D` be a deformation of order `n` of a `k`-algebra `A`, and `φ : A → A` a
`k`-linear map with `φ 1 = 0`.  Then

  `a ⋆' b = (1 - λφ)⁻¹ ((1 - λφ) a ⋆ (1 - λφ) b)`

is a deformation of order `n` with infinitesimal
`⋆₁ (a, b) + φ(ab) - a φ(b) - φ(a) b`.  Hence cohomologous infinitesimals lift
to the same orders (`exists_deformation_iff`), over any commutative ring `k`.

Proposition 2.2.5 is the case of `½{ , }` and `π_<` on `S𝔤`, which are
cohomologous by Lemma 2.2.4.  The thesis gives no proof (erratum E2.9).

The proof works with sequences `u : ℕ → A`, that is power series `Σ λⁱ uᵢ`, and
the shift `S`, multiplication by `λ`.  The inverse of `1 - λφ` is never
written: it is enough that `u = v` up to order `n` when `u - S φ u` and
`v - S φ v` agree up to order `n`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 2.2.5; erratum E2.9.
-/

namespace Leitner2005.Thesis.Transport

open Finset

/-- Multiplication by `λ`. -/
def shift {M : Type*} [Zero M] (u : ℕ → M) : ℕ → M
  | 0 => 0
  | n + 1 => u n

@[simp] theorem shift_zero {M : Type*} [Zero M] (u : ℕ → M) : shift u 0 = 0 := rfl

@[simp] theorem shift_succ {M : Type*} [Zero M] (u : ℕ → M) (n : ℕ) : shift u (n + 1) = u n := rfl

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]

/-- `u ⋆ v` for sequences `u`, `v` and coefficient maps `D`. -/
def conv (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v : ℕ → A) (N : ℕ) : A :=
  ∑ p ∈ antidiagonal N, ∑ r ∈ antidiagonal p.2, D p.1 (u r.1) (v r.2)

/-- The constant series. -/
def const (a : A) : ℕ → A
  | 0 => a
  | _ + 1 => 0

theorem conv_shift_left (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v : ℕ → A) :
    conv D (shift u) v = shift (conv D u v) := by
  funext N
  cases N with
  | zero => simp [conv]
  | succ N =>
    rw [conv, Nat.sum_antidiagonal_succ', shift_succ, conv]
    simp [Nat.sum_antidiagonal_succ]

theorem conv_shift_right (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v : ℕ → A) :
    conv D u (shift v) = shift (conv D u v) := by
  funext N
  cases N with
  | zero => simp [conv]
  | succ N =>
    rw [conv, Nat.sum_antidiagonal_succ', shift_succ, conv]
    simp [Nat.sum_antidiagonal_succ']

theorem conv_shift_op (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v : ℕ → A) :
    conv (shift D) u v = shift (conv D u v) := by
  funext N
  cases N with
  | zero => simp [conv]
  | succ N => rw [conv, Nat.sum_antidiagonal_succ, shift_succ, conv]; simp

theorem conv_add_left (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u u' v : ℕ → A) :
    conv D (u + u') v = conv D u v + conv D u' v := by
  funext N; simp [conv, sum_add_distrib]

theorem conv_add_right (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v v' : ℕ → A) :
    conv D u (v + v') = conv D u v + conv D u v' := by
  funext N; simp [conv, sum_add_distrib]

theorem conv_sub_left (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u u' v : ℕ → A) :
    conv D (u - u') v = conv D u v - conv D u' v := by
  funext N; simp [conv, sum_sub_distrib]

theorem conv_sub_right (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u v v' : ℕ → A) :
    conv D u (v - v') = conv D u v - conv D u v' := by
  funext N; simp [conv, sum_sub_distrib]

theorem eq_const_add_shift (u : ℕ → A) : u = const (u 0) + shift fun n => u (n + 1) := by
  funext n; cases n <;> simp [const]

theorem conv_const (D : ℕ → A →ₗ[k] A →ₗ[k] A) (a b : A) (N : ℕ) :
    conv D (const a) (const b) N = D N a b := by
  rw [conv, Finset.sum_eq_single (N, 0)]
  · simp [const]
  · rintro ⟨i, j⟩ hp hne
    refine sum_eq_zero fun r hr => ?_
    have h1 := mem_antidiagonal.1 hp
    have h2 := mem_antidiagonal.1 hr
    rcases r with ⟨_ | r1, _ | r2⟩
    · exact absurd (by simp at h1 h2 ⊢; omega) hne
    all_goals simp [const]
  · intro h; simp at h

theorem conv_const_right (D : ℕ → A →ₗ[k] A →ₗ[k] A) (u : ℕ → A) (c : A) (N : ℕ) :
    conv D u (const c) N = ∑ p ∈ antidiagonal N, D p.1 (u p.2) c := by
  refine sum_congr rfl fun p _ => ?_
  rw [Finset.sum_eq_single (p.2, 0)]
  · simp [const]
  · rintro ⟨r1, _ | r2⟩ hr hne
    · exact absurd (by simp at hr ⊢; omega) hne
    · simp [const]
  · intro h; simp at h

theorem conv_const_left (D : ℕ → A →ₗ[k] A →ₗ[k] A) (a : A) (v : ℕ → A) (N : ℕ) :
    conv D (const a) v N = ∑ p ∈ antidiagonal N, D p.1 a (v p.2) := by
  refine sum_congr rfl fun p _ => ?_
  rw [Finset.sum_eq_single (0, p.2)]
  · simp [const]
  · rintro ⟨_ | r1, r2⟩ hr hne
    · exact absurd (by simp at hr ⊢; omega) hne
    · simp [const]
  · intro h; simp at h

/-- Associativity up to order `n` on `A` gives it on sequences. -/
theorem conv_assoc {D : ℕ → A →ₗ[k] A →ₗ[k] A} {n : ℕ∞}
    (h : ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ a b c : A,
      ∑ p ∈ antidiagonal N, D p.1 (D p.2 a b) c = ∑ p ∈ antidiagonal N, D p.1 a (D p.2 b c)) :
    ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ u v w : ℕ → A,
      conv D (conv D u v) w N = conv D u (conv D v w) N := by
  intro N
  induction N with
  | zero =>
    intro hN u v w
    have := h 0 hN (u 0) (v 0) (w 0)
    simpa [conv] using this
  | succ N ih =>
    intro hN u v w
    have hN' : (N : ℕ∞) ≤ n := le_trans (by exact_mod_cast N.le_succ) hN
    -- split off the constant term of `u`, then of `v`, then of `w`
    have hw : ∀ (a b : A) (w : ℕ → A), conv D (conv D (const a) (const b)) w (N + 1) =
        conv D (const a) (conv D (const b) w) (N + 1) := by
      intro a b w
      rw [eq_const_add_shift w]
      simp only [conv_add_right, conv_shift_right, Pi.add_apply, shift_succ, ih hN']
      congr 1
      rw [conv_const_right, conv_const_left]
      simp only [conv_const]
      exact h (N + 1) hN _ _ _
    have hv : ∀ (a : A) (v w : ℕ → A), conv D (conv D (const a) v) w (N + 1) =
        conv D (const a) (conv D v w) (N + 1) := by
      intro a v w
      rw [eq_const_add_shift v]
      simp only [conv_add_left, conv_add_right, conv_shift_left, conv_shift_right, Pi.add_apply,
        shift_succ, ih hN', hw]
    rw [eq_const_add_shift u]
    simp only [conv_add_left, conv_shift_left, Pi.add_apply, shift_succ, ih hN', hv]

variable (φ : A →ₗ[k] A) (D : ℕ → A →ₗ[k] A →ₗ[k] A)

/-- `(1 - λφ) u`. -/
def oneSub (u : ℕ → A) : ℕ → A := u - shift fun n => φ (u n)

/-- `(1 - λφ) a ⋆ (1 - λφ) b`, by coefficients. -/
def twisted : ℕ → A →ₗ[k] A →ₗ[k] A :=
  D - (shift fun n => (D n).comp φ) - (shift fun n => (D n).compl₂ φ) +
    shift (shift fun n => ((D n).comp φ).compl₂ φ)

/-- The transported product: `(1 - λφ) (a ⋆' b) = (1 - λφ) a ⋆ (1 - λφ) b`. -/
def transport : ℕ → A →ₗ[k] A →ₗ[k] A
  | 0 => twisted φ D 0
  | n + 1 => twisted φ D (n + 1) + (transport n).compr₂ φ

theorem oneSub_inj {n : ℕ∞} {u v : ℕ → A}
    (h : ∀ N : ℕ, (N : ℕ∞) ≤ n → oneSub φ u N = oneSub φ v N) :
    ∀ N : ℕ, (N : ℕ∞) ≤ n → u N = v N := by
  intro N
  induction N with
  | zero => intro hN; simpa [oneSub] using h 0 hN
  | succ N ih =>
    intro hN
    have h1 := h (N + 1) hN
    have h2 := ih (le_trans (by exact_mod_cast N.le_succ) hN)
    simpa [oneSub, h2] using h1

theorem conv_twisted (u v : ℕ → A) :
    conv (twisted φ D) u v = conv D (oneSub φ u) (oneSub φ v) := by
  have h1 : conv (twisted φ D) u v = conv D u v - conv (shift fun n => (D n).comp φ) u v -
      conv (shift fun n => (D n).compl₂ φ) u v +
        conv (shift (shift fun n => ((D n).comp φ).compl₂ φ)) u v := by
    funext N; simp [conv, twisted, sum_add_distrib, sum_sub_distrib]
  rw [h1, oneSub, oneSub, conv_sub_left, conv_sub_right, conv_sub_right]
  simp only [conv_shift_op, conv_shift_left, conv_shift_right]
  have e1 : conv (fun n => (D n).comp φ) u v = conv D (fun n => φ (u n)) v := rfl
  have e2 : conv (fun n => (D n).compl₂ φ) u v = conv D u (fun n => φ (v n)) := rfl
  have e3 : conv (fun n => ((D n).comp φ).compl₂ φ) u v =
      conv D (fun n => φ (u n)) (fun n => φ (v n)) := rfl
  rw [e1, e2, e3]
  abel

theorem oneSub_conv_transport (u v : ℕ → A) :
    oneSub φ (conv (transport φ D) u v) = conv D (oneSub φ u) (oneSub φ v) := by
  rw [← conv_twisted]
  have h1 : transport φ D = twisted φ D + shift fun n => (transport φ D n).compr₂ φ := by
    funext n; cases n <;> simp [transport]
  have h2 : conv (transport φ D) u v =
      conv (twisted φ D) u v + shift fun N => φ (conv (transport φ D) u v N) := by
    have h3 : (fun N => φ (conv (transport φ D) u v N)) =
        conv (fun n => (transport φ D n).compr₂ φ) u v := by
      funext N; simp [conv, map_sum]
    rw [h3, ← conv_shift_op]
    conv_lhs => rw [h1]
    funext N; simp [conv, sum_add_distrib]
  rw [oneSub, sub_eq_iff_eq_add]
  exact h2

/-- **Transport of a deformation.** -/
theorem exists_transport {n : ℕ∞} (D : Deformation k A n) (φ : A →ₗ[k] A) (hφ : φ 1 = 0) :
    ∃ E : Deformation k A n, ∀ a b : A,
      E.star 1 a b = D.star 1 a b + (φ (a * b) - a * φ b - φ a * b) := by
  have h0 : transport φ D.star 0 = LinearMap.mul k A := by
    simp only [transport, twisted, Pi.add_apply, Pi.sub_apply, shift_zero, D.star_zero]
    abel
  have hassoc : ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ a b c : A,
      ∑ p ∈ antidiagonal N, transport φ D.star p.1 (transport φ D.star p.2 a b) c =
        ∑ p ∈ antidiagonal N, transport φ D.star p.1 a (transport φ D.star p.2 b c) := by
    intro N hN a b c
    have h := oneSub_inj φ (n := n)
      (u := conv (transport φ D.star) (conv (transport φ D.star) (const a) (const b)) (const c))
      (v := conv (transport φ D.star) (const a) (conv (transport φ D.star) (const b) (const c)))
      (fun N hN => by
        simp only [oneSub_conv_transport]
        exact conv_assoc D.assoc N hN _ _ _) N hN
    rw [conv_const_right, conv_const_left] at h
    simpa only [conv_const] using h
  have hl : ∀ i : ℕ, 0 < i → ∀ a : A, transport φ D.star i 1 a = 0 := by
    intro i hi a
    induction i with
    | zero => exact absurd hi (lt_irrefl _)
    | succ i ih =>
      rcases i with _ | i
      · simp [transport, twisted, D.one_star, hφ, D.star_zero]
      · have := ih (Nat.succ_pos _)
        rw [transport, LinearMap.add_apply, LinearMap.add_apply, LinearMap.compr₂_apply, this]
        simp [twisted, D.one_star, hφ]
  have hr : ∀ i : ℕ, 0 < i → ∀ a : A, transport φ D.star i a 1 = 0 := by
    intro i hi a
    induction i with
    | zero => exact absurd hi (lt_irrefl _)
    | succ i ih =>
      rcases i with _ | i
      · simp [transport, twisted, D.star_one, hφ, D.star_zero]
      · have := ih (Nat.succ_pos _)
        rw [transport, LinearMap.add_apply, LinearMap.add_apply, LinearMap.compr₂_apply, this]
        simp [twisted, D.star_one, hφ]
  -- cut off the coefficients above `n`
  refine ⟨{ star := fun i => if (i : ℕ∞) ≤ n then transport φ D.star i else 0
            one_le := D.one_le
            star_zero := by simp [h0]
            star_eq_zero := fun i hi => if_neg (not_le.2 hi)
            assoc := fun N hN a b c => ?_
            one_star := fun i hi a => ?_
            star_one := fun i hi a => ?_ }, fun a b => ?_⟩
  · have hle : ∀ p ∈ antidiagonal N, ((p.1 : ℕ∞) ≤ n) ∧ ((p.2 : ℕ∞) ≤ n) := by
      intro p hp
      have := mem_antidiagonal.1 hp
      exact ⟨le_trans (by exact_mod_cast (by omega : p.1 ≤ N)) hN,
        le_trans (by exact_mod_cast (by omega : p.2 ≤ N)) hN⟩
    refine (sum_congr rfl fun p hp => ?_).trans
      ((hassoc N hN a b c).trans (sum_congr rfl fun p hp => ?_)) <;>
    simp [(hle p hp).1, (hle p hp).2]
  · split_ifs
    · exact hl i hi a
    · rfl
  · split_ifs
    · exact hr i hi a
    · rfl
  · have h1 : ((1 : ℕ) : ℕ∞) ≤ n := by exact_mod_cast D.one_le
    simp only [h1, if_true]
    simp [transport, twisted, D.star_zero]
    abel

/-- Cohomologous infinitesimals lift to the same orders. -/
theorem exists_deformation_iff {n : ℕ∞} {m m' : A →ₗ[k] A →ₗ[k] A} (φ : A →ₗ[k] A)
    (hφ : φ 1 = 0) (h : ∀ a b, m' a b - m a b = φ (a * b) - a * φ b - φ a * b) :
    (∃ D : Deformation k A n, D.star 1 = m) ↔ ∃ E : Deformation k A n, E.star 1 = m' := by
  constructor
  · rintro ⟨D, rfl⟩
    obtain ⟨E, hE⟩ := exists_transport D φ hφ
    exact ⟨E, LinearMap.ext₂ fun a b => by rw [hE, ← h]; abel⟩
  · rintro ⟨E, rfl⟩
    obtain ⟨D, hD⟩ := exists_transport E (-φ) (by simp [hφ])
    refine ⟨D, LinearMap.ext₂ fun a b => ?_⟩
    have h1 := h a b
    rw [hD, sub_eq_iff_eq_add.1 h1]
    simp only [LinearMap.neg_apply, mul_neg, neg_mul]
    abel

end Leitner2005.Thesis.Transport

namespace Leitner2005.Thesis

open MvPolynomial

variable {σ : Type*} [Fintype σ] [LinearOrder σ] {k : Type*} [CommRing k]

/-- **Proposition 2.2.5.** For an alternating bracket and `2` invertible in `k`, the
infinitesimal `½{ , }` lifts to a deformation of order `n` of `S𝔤` iff the infinitesimal `π_<`
does. -/
theorem prop_2_2_5 [Invertible (2 : k)] (br : σ → σ → MvPolynomial σ k)
    (hskew : ∀ α β, br β α = -br α β) (n : ℕ∞) :
    (∃ D : Deformation k (MvPolynomial σ k) n,
        D.star 1 = (⅟2 : k) • PoissonAlgebra.kksBracketBilin br) ↔
      (∃ E : Deformation k (MvPolynomial σ k) n,
        E.star 1 = PoissonAlgebra.skewedBracketBilin br) := by
  obtain ⟨φ, hφ⟩ := PoissonAlgebra.skewedBracket_cohomologous br hskew
  refine Transport.exists_deformation_iff φ ?_ fun a b => ?_
  · have h := hφ 1 1
    simp [PoissonAlgebra.skewedBracket, PoissonAlgebra.kksBracket] at h
    exact h
  · rw [← hφ]
    simp [PoissonAlgebra.skewedBracketBilin_apply, PoissonAlgebra.kksBracketBilin_apply,
      MvPolynomial.smul_eq_C_mul]

end Leitner2005.Thesis
