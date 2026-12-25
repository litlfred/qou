import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.CharP.Algebra
import Mathlib.Algebra.CharP.Frobenius
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.RingTheory.TensorProduct.Maps

/-!
# Bialgebras with a divided power basis

Let `A` be a bialgebra over a commutative ring `R` with a basis `b_n`, `n ≥ 0`, such that
`b_0 = 1` and `Δ b_n = ∑_{i+j=n} b_i ⊗ b_j`. These are the distribution algebras of
one-dimensional formal group laws.

* `exists_smul_con`: the commutator of two basis elements is torsion, over every `R`.
* `comm_of_domain`: if `R` is a domain of characteristic `p`, then `A` is commutative.

If `A` is not commutative, the first basis element with a non-zero commutator gives a non-zero
derivation and then a character `χ` of `A` with `χ ≠ ε`, which commutes with everything; a second
use of the comultiplication shows that `A` is commutative.

-- Ref: M. Lazard, Sur les groupes de Lie formels à un paramètre, Bull. SMF 83 (1955).
-/

namespace DividedPowerBialgebra

open Finset
open scoped TensorProduct

noncomputable section

section Frob
open PowerSeries
variable {A : Type*} [CommRing A] (p : ℕ) [hp : Fact p.Prime] [CharP A p]

lemma coeff_pow_char (f : A⟦X⟧) (n : ℕ) :
    coeff n (f ^ p) = if p ∣ n then coeff (n / p) f ^ p else 0 := by
  haveI : CharP A⟦X⟧ p := charP_of_injective_ringHom (PowerSeries.C_injective (R := A)) p
  have hdiv : (X : A⟦X⟧) ^ (n + 1) ∣ f - (trunc (n + 1) f : A⟦X⟧) := by
    rw [X_pow_dvd_iff]; intro m hm
    rw [map_sub, Polynomial.coeff_coe, coeff_trunc, if_pos hm, sub_self]
  have h1 : coeff n (f ^ p) = coeff n ((trunc (n + 1) f : A⟦X⟧) ^ p) := by
    rw [← sub_eq_zero, ← map_sub, ← sub_pow_char]
    exact X_pow_dvd_iff.mp (hdiv.trans (dvd_pow_self _ hp.out.ne_zero)) n n.lt_succ_self
  rw [h1, ← Polynomial.coe_pow, Polynomial.coeff_coe, ← Polynomial.map_frobenius_expand p,
    Polynomial.coeff_map, Polynomial.coeff_expand hp.out.pos]
  split_ifs with h
  · rw [coeff_trunc, if_pos (Nat.lt_succ_of_le (Nat.div_le_self _ _))]; rfl
  · exact map_zero _

end Frob

section Triple
variable {M : Type*} [AddCommMonoid M]

lemma sum_triple (n : ℕ) (f : ℕ → ℕ → ℕ → M) :
    ∑ x ∈ antidiagonal n, ∑ y ∈ antidiagonal x.1, f y.1 y.2 x.2 =
      ∑ x ∈ antidiagonal n, ∑ y ∈ antidiagonal x.2, f x.1 y.1 y.2 := by
  rw [Finset.sum_sigma', Finset.sum_sigma']
  refine Finset.sum_nbij' (fun ⟨⟨_, j⟩, ⟨k, l⟩⟩ => ⟨(k, l + j), (l, j)⟩)
    (fun ⟨⟨i, _⟩, ⟨k, l⟩⟩ => ⟨(i + k, l), (i, k)⟩) ?_ ?_ ?_ ?_ ?_ <;>
  · rintro ⟨⟨i, j⟩, ⟨k, l⟩⟩ h
    simp only [mem_sigma, mem_antidiagonal] at h ⊢
    try (obtain ⟨h1, h2⟩ := h; subst h1; subst h2; simp [add_assoc])

lemma sum_triple' (n : ℕ) (f : ℕ → ℕ → ℕ → M) :
    ∑ x ∈ antidiagonal n, ∑ y ∈ antidiagonal x.2, f x.1 y.1 y.2 =
      ∑ x ∈ antidiagonal n, ∑ y ∈ antidiagonal x.2, f y.1 x.1 y.2 := by
  rw [← sum_triple, ← sum_triple n (fun a b c => f b a c)]
  refine Finset.sum_congr rfl fun x _ => ?_
  exact (Finset.Nat.sum_antidiagonal_swap (f := fun y : ℕ × ℕ => f y.1 y.2 x.2)).symm

end Triple

variable {R : Type*} [CommRing R] {D : Type*} [Ring D] [Algebra R D] (b : Module.Basis ℕ R D)
  (Δ : D →ₐ[R] D ⊗[R] D)
  (hΔ : ∀ n, Δ (b n) = ∑ q ∈ antidiagonal n, b q.1 ⊗ₜ[R] b q.2) (h0 : b 0 = 1)

/-- The structure constants. -/
def con (k i j : ℕ) : R := b.repr (b i * b j) k

def cc (k l : ℕ) : D ⊗[R] D →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (b.coord k) (b.coord l)

lemma cc_tmul (k l : ℕ) (x y : D) : cc b k l (x ⊗ₜ y) = b.repr x k * b.repr y l := rfl

include hΔ in
lemma cc_comul (k l : ℕ) (x : D) : cc b k l (Δ x) = b.repr x (k + l) := by
  have : cc b k l ∘ₗ Δ.toLinearMap = b.coord (k + l) := by
    refine b.ext fun n => ?_
    change cc b k l (Δ (b n)) = b.repr (b n) (k + l)
    rw [hΔ, map_sum, Module.Basis.repr_self, Finsupp.single_apply]
    simp only [cc_tmul, Module.Basis.repr_self, Finsupp.single_apply]
    split_ifs with h
    · rw [Finset.sum_eq_single (k, l)]
      · simp
      · rintro ⟨u, v⟩ - hne
        by_cases hu : u = k
        · rw [if_neg (show v ≠ l from fun hv => hne (by rw [hu, hv])), mul_zero]
        · rw [if_neg hu, zero_mul]
      · intro hn; exact absurd (mem_antidiagonal.mpr h.symm) hn
    · refine Finset.sum_eq_zero fun u hu => ?_
      rw [mem_antidiagonal] at hu
      by_cases h1 : u.1 = k
      · rw [if_neg (show u.2 ≠ l from fun hv => h (by rw [← hu, h1, hv])), mul_zero]
      · rw [if_neg h1, zero_mul]
  exact LinearMap.congr_fun this x

include hΔ in
lemma comul_mul_basis (i j : ℕ) : Δ (b i * b j) = ∑ x ∈ antidiagonal i, ∑ y ∈ antidiagonal j,
    (b x.1 * b y.1) ⊗ₜ[R] (b x.2 * b y.2) := by
  rw [map_mul, hΔ, hΔ, Finset.sum_mul_sum]
  simp only [Algebra.TensorProduct.tmul_mul_tmul]

include hΔ in
lemma con_add (k l i j : ℕ) : con b (k + l) i j =
    ∑ x ∈ antidiagonal i, ∑ y ∈ antidiagonal j, con b k x.1 y.1 * con b l x.2 y.2 := by
  rw [con, ← cc_comul b Δ hΔ, comul_mul_basis b Δ hΔ]
  simp only [map_sum, cc_tmul]
  rfl

include h0 in
lemma con_zero_left (k j : ℕ) : con b k 0 j = if j = k then 1 else 0 := by
  rw [con, h0, one_mul, Module.Basis.repr_self, Finsupp.single_apply]

include h0 in
lemma con_zero_right (k i : ℕ) : con b k i 0 = if i = k then 1 else 0 := by
  rw [con, h0, mul_one, Module.Basis.repr_self, Finsupp.single_apply]

include hΔ h0 in
/-- The counit is multiplicative. -/
lemma con_zero (i j : ℕ) : con b 0 i j = if i = 0 ∧ j = 0 then 1 else 0 := by
  induction hn : i + j using Nat.strong_induction_on generalizing i j with
  | _ n ih =>
    by_cases hi : i = 0
    · subst hi; rw [con_zero_left b h0]; simp
    by_cases hj : j = 0
    · subst hj; rw [con_zero_right b h0]; simp
    rw [if_neg fun h => hi h.1]
    have h := con_add b Δ hΔ 0 0 i j
    rw [add_zero, ← Finset.sum_product',
      Finset.sum_eq_add (a := ((i, 0), (j, 0))) (b := ((0, i), (0, j)))] at h
    · simp only [con_zero_left b h0, if_true, mul_one, one_mul] at h
      exact left_eq_add.mp h
    · intro h; exact hi (congrArg (fun x => x.1.1) h)
    · rintro ⟨⟨a, c⟩, ⟨d, e⟩⟩ hx ⟨h1, h2⟩
      simp only [mem_product, mem_antidiagonal] at hx
      obtain ⟨rfl, rfl⟩ := hx
      by_cases hz : a = 0 ∧ d = 0
      · exact absurd (by simp [hz.1, hz.2]) h2
      · by_cases hz' : c = 0 ∧ e = 0
        · exact absurd (by simp [hz'.1, hz'.2]) h1
        · rw [ih (a + d) (by omega) a d rfl, if_neg hz, zero_mul]
    · intro h; simp at h
    · intro h; simp at h

include hΔ h0 in
lemma con_eq_zero {k i j : ℕ} (h : i + j < k) : con b k i j = 0 := by
  induction k generalizing i j with
  | zero => omega
  | succ k ih =>
    rw [con_add b Δ hΔ]
    refine Finset.sum_eq_zero fun x hx => Finset.sum_eq_zero fun y hy => ?_
    rw [mem_antidiagonal] at hx hy
    by_cases hz : x.2 = 0 ∧ y.2 = 0
    · rw [hz.1, hz.2, con_zero_left b h0]; simp
    · rw [ih (by omega), zero_mul]

include hΔ h0 in
/-- The leading coefficient of `δ_1 δ_n` is `n + 1`. -/
lemma con_top (n : ℕ) : con b (n + 1) 1 n = (n + 1 : ℕ) := by
  have h11 : ∀ j, con b 1 0 j = if j = 1 then 1 else 0 := con_zero_left b h0 1
  induction n with
  | zero => rw [con_zero_right b h0]; simp
  | succ n ih =>
    rw [con_add b Δ hΔ, Finset.Nat.antidiagonal_succ]
    simp only [Finset.Nat.antidiagonal_zero, Finset.sum_cons, map_singleton, Finset.sum_singleton]
    have e1 : ∑ y ∈ antidiagonal (n + 1), con b (n + 1) 0 y.1 * con b 1 1 y.2 = 1 := by
      rw [Finset.sum_eq_single (n + 1, 0)]
      · rw [con_zero_left b h0, con_zero_right b h0]; simp
      · rintro ⟨u, v⟩ hu hne
        rw [con_zero_left b h0, if_neg, zero_mul]
        rintro rfl
        rw [mem_antidiagonal] at hu
        exact hne (by simp at hu; simp [hu])
      · intro h; simp at h
    have e2 : ∑ y ∈ antidiagonal (n + 1), con b (n + 1) 1 y.1 * con b 1 0 y.2 =
        (n + 1 : ℕ) := by
      rw [Finset.sum_eq_single (n, 1)]
      · rw [h11, if_pos rfl, mul_one, ih]
      · rintro ⟨u, v⟩ hu hne
        rw [h11, if_neg, mul_zero]
        rintro rfl
        rw [mem_antidiagonal] at hu
        exact hne (by simp at hu; simp [hu])
      · intro h; simp at h
    refine Eq.trans (congrArg₂ (· + ·) e1 e2) ?_
    push_cast; ring

/-! ### Torsion -/

lemma expand_basis {x : D} {m : ℕ} (h : ∀ k, m ≤ k → b.repr x k = 0) :
    x = ∑ k ∈ range m, b.repr x k • b k := by
  refine b.repr.injective (Finsupp.ext fun n => ?_)
  simp only [map_sum, map_smul, Module.Basis.repr_self, Finsupp.finset_sum_apply,
    Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
    Finset.sum_ite_eq', mem_range]
  split_ifs with hn
  · rfl
  · exact h n (not_lt.mp hn)

include hΔ h0 in
lemma exists_smul_mem_adjoin (n : ℕ) : ∃ N : ℕ, N ≠ 0 ∧ N • b n ∈ Algebra.adjoin R {b 1} := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases n with _ | n
    · exact ⟨1, one_ne_zero, by rw [h0, one_smul]; exact one_mem _⟩
    · choose! N hN hmem using ih
      have hexp := expand_basis b (x := b 1 * b n) (m := n + 2) fun k hk =>
        con_eq_zero b Δ hΔ h0 (show 1 + n < k by omega)
      change _ = ∑ k ∈ range (n + 2), con b k 1 n • b k at hexp
      rw [Finset.sum_range_succ, con_top b Δ hΔ h0] at hexp
      set K := ∏ k ∈ range (n + 1), N k with hK
      have hKmem : ∀ k ≤ n, K • b k ∈ Algebra.adjoin R {b 1} := fun k hk => by
        obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem N (mem_range.mpr (Nat.lt_succ_of_le hk))
        rw [hK, hc, mul_comm, mul_smul]
        exact nsmul_mem (hmem k (Nat.lt_succ_of_le hk)) _
      refine ⟨K * (n + 1), Nat.mul_ne_zero (Finset.prod_ne_zero_iff.mpr fun k hk =>
        hN k (mem_range.mp hk)) n.succ_ne_zero, ?_⟩
      have h2 : (K * (n + 1)) • b (n + 1) =
          b 1 * (K • b n) - ∑ k ∈ range (n + 1), con b k 1 n • (K • b k) := by
        rw [mul_smul_comm, hexp, smul_add, Finset.smul_sum, mul_smul, Nat.cast_smul_eq_nsmul]
        simp only [smul_comm K]
        rw [add_sub_cancel_left]
      rw [h2]
      refine sub_mem (mul_mem (Algebra.subset_adjoin rfl) (hKmem n le_rfl)) (sum_mem fun k hk => ?_)
      exact Subalgebra.smul_mem _ (hKmem k (Nat.lt_succ_iff.mp (mem_range.mp hk))) _

include hΔ h0 in
/-- A commutator of basis elements is a torsion element. -/
theorem exists_smul_commutator (i j : ℕ) :
    ∃ N : ℕ, N ≠ 0 ∧ N • (b i * b j - b j * b i) = 0 := by
  obtain ⟨N, hN, h1⟩ := exists_smul_mem_adjoin b Δ hΔ h0 i
  obtain ⟨M, hM, h2⟩ := exists_smul_mem_adjoin b Δ hΔ h0 j
  refine ⟨N * M, Nat.mul_ne_zero hN hM, ?_⟩
  have hc : ∀ x ∈ Algebra.adjoin R {b 1}, ∀ y ∈ Algebra.adjoin R {b 1}, x * y = y * x :=
    fun x hx y hy => (Algebra.commute_of_mem_adjoin_singleton_of_commute hy
      (Algebra.commute_of_mem_adjoin_self hx).symm)
  have h := hc _ h1 _ h2
  rw [smul_mul_smul_comm, smul_mul_smul_comm, mul_comm M N] at h
  rw [smul_sub, h, sub_self]

include hΔ h0 in
lemma exists_smul_con (i j : ℕ) :
    ∃ N : ℕ, N ≠ 0 ∧ ∀ k, N • (con b k i j - con b k j i) = 0 := by
  obtain ⟨N, hN, h⟩ := exists_smul_commutator b Δ hΔ h0 i j
  refine ⟨N, hN, fun k => ?_⟩
  have h1 := congrArg (fun z => b.repr z k) h
  change b.repr (N • (b i * b j - b j * b i)) k = b.repr 0 k at h1
  rw [map_nsmul, map_sub, map_zero] at h1
  exact h1

/-! ### Primitive elements -/

include hΔ h0 in
lemma eq_smul_of_primitive {x : D} (hx : Δ x = x ⊗ₜ 1 + 1 ⊗ₜ x) : x = b.repr x 1 • b 1 := by
  have h : ∀ k l, b.repr x (k + l) =
      b.repr x k * (if l = 0 then 1 else 0) + (if k = 0 then 1 else 0) * b.repr x l := by
    intro k l
    rw [← cc_comul b Δ hΔ, hx, map_add, cc_tmul, cc_tmul, ← h0, Module.Basis.repr_self,
      Finsupp.single_apply, Finsupp.single_apply]
    simp only [eq_comm]
  refine b.repr.injective (Finsupp.ext fun n => ?_)
  rw [map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_apply, smul_eq_mul]
  rcases n with _ | _ | n
  · have := h 0 0
    simp only [add_zero, if_true, mul_one, one_mul] at this
    simpa using this
  · simp
  · rw [show n + 1 + 1 = 1 + (n + 1) by omega, h 1 (n + 1)]; simp

/-! ### Coderivations -/

/-- `θ ↦ (b_n ↦ ∑_{i+j=n} θ_i b_j)`. -/
def act (θ : ℕ → R) : D →ₗ[R] D := b.constr R fun n => ∑ q ∈ antidiagonal n, θ q.1 • b q.2

lemma act_basis (θ : ℕ → R) (n : ℕ) : act b θ (b n) = ∑ q ∈ antidiagonal n, θ q.1 • b q.2 :=
  b.constr_basis _ _ _

/-- The functional with values `θ_n` on the basis. -/
def fn (θ : ℕ → R) : D →ₗ[R] R := b.constr R θ

lemma fn_basis (θ : ℕ → R) (n : ℕ) : fn b θ (b n) = θ n := b.constr_basis _ _ _

/-- `δ_1 ∑ λ(x_1, y_1) x_2 y_2` determines `λ`. -/
lemma eq_zero_of_twist (h0 : b 0 = 1) (l : ℕ → ℕ → R)
    (h : ∀ m n, ∑ x ∈ antidiagonal m, ∑ y ∈ antidiagonal n,
      l x.1 y.1 • (b 1 * (b x.2 * b y.2)) = 0) (m n : ℕ) : l m n = 0 := by
  induction hN : m + n using Nat.strong_induction_on generalizing m n with
  | _ N ih =>
    have h1 := h m n
    rw [← Finset.sum_product', Finset.sum_eq_single ((m, 0), (n, 0))] at h1
    · simp only [h0, mul_one] at h1
      have := congrArg (fun z => b.repr z 1) h1
      simpa using this
    · rintro ⟨⟨a, c⟩, ⟨d, e⟩⟩ hx hne
      simp only [mem_product, mem_antidiagonal] at hx
      obtain ⟨h2, h3⟩ := hx
      have : a + d < N := by
        by_contra hcon
        have hc : c = 0 := by omega
        have he : e = 0 := by omega
        subst hc; subst he
        exact hne (by rw [add_zero] at h2 h3; rw [h2, h3])
      dsimp only
      rw [ih _ this a d rfl, zero_smul]
    · intro h; simp at h

include hΔ h0 in
/-- A coderivation is `x ↦ δ_1 ∑ θ(x_1) x_2` for a functional `θ`. -/
lemma exists_of_coderivation (E : D →ₗ[R] D)
    (hE : ∀ n, Δ (E (b n)) = ∑ q ∈ antidiagonal n, (E (b q.1) ⊗ₜ b q.2 + b q.1 ⊗ₜ E (b q.2))) :
    ∃ θ : ℕ → R, ∀ x, E x = b 1 * act b θ x := by
  suffices H : ∀ N, ∃ θ : ℕ → R, ∀ n < N, E (b n) = b 1 * act b θ (b n) by
    choose Θ hΘ using H
    have huniq : ∀ N M n, n < N → n < M → Θ N n = Θ M n := by
      intro N M n
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro hN hM
        have h1 := (hΘ N n hN).symm.trans (hΘ M n hM)
        rw [act_basis, act_basis] at h1
        have hrest : ∀ F : ℕ → R, ∑ q ∈ antidiagonal n, F q.1 • b q.2 =
            F n • b 0 + ∑ q ∈ (antidiagonal n).erase (n, 0), F q.1 • b q.2 := fun F =>
          (Finset.add_sum_erase _ (a := (n, 0)) (fun q : ℕ × ℕ => F q.1 • b q.2)
            (mem_antidiagonal.mpr (add_zero n))).symm
        rw [hrest, hrest (Θ M), Finset.sum_congr rfl (g := fun q : ℕ × ℕ => Θ M q.1 • b q.2)] at h1
        · rw [mul_add, mul_add, add_left_inj, h0, mul_smul_comm, mul_smul_comm, mul_one] at h1
          have := congrArg (fun z => b.repr z 1) h1
          simpa using this
        · rintro ⟨u, v⟩ hu
          rw [mem_erase, mem_antidiagonal] at hu
          have : u < n := by
            rcases Nat.eq_zero_or_pos v with rfl | hv
            · exact absurd (by rw [← hu.2, add_zero]) hu.1
            · dsimp only at hu; omega
          rw [ih u this (this.trans hN) (this.trans hM)]
    refine ⟨fun n => Θ (n + 1) n, fun x => ?_⟩
    have : E = LinearMap.mulLeft R (b 1) ∘ₗ act b (fun n => Θ (n + 1) n) := by
      refine b.ext fun n => ?_
      rw [hΘ (n + 1) n n.lt_succ_self]
      change _ = b 1 * act b _ (b n)
      rw [act_basis, act_basis]
      congr 1
      refine Finset.sum_congr rfl fun q hq => ?_
      have := Finset.HasAntidiagonal.antidiagonal.fst_le hq
      rw [huniq (n + 1) (q.1 + 1) q.1 (by omega) (by omega)]
    exact LinearMap.congr_fun this x
  intro N
  induction N with
  | zero => exact ⟨0, fun n hn => absurd hn (Nat.not_lt_zero _)⟩
  | succ N ih =>
    obtain ⟨θ, hθ⟩ := ih
    set W : D →ₗ[R] D := LinearMap.mulLeft R (b 1) ∘ₗ act b θ with hW
    have hWb : ∀ n, W (b n) = ∑ q ∈ antidiagonal n, θ q.1 • (b 1 * b q.2) := fun n => by
      change b 1 * act b θ (b n) = _
      rw [act_basis, Finset.mul_sum]
      simp only [mul_smul_comm]
    have hWΔ : ∀ n, Δ (W (b n)) =
        ∑ q ∈ antidiagonal n, (W (b q.1) ⊗ₜ b q.2 + b q.1 ⊗ₜ W (b q.2)) := by
      intro n
      have h1 : Δ (b 1) = b 1 ⊗ₜ 1 + 1 ⊗ₜ b 1 := by
        rw [hΔ]; simp [Finset.Nat.antidiagonal_succ, h0, add_comm]
      rw [hWb, map_sum]
      simp only [map_smul, map_mul, h1, hΔ, Finset.mul_sum, add_mul,
        Algebra.TensorProduct.tmul_mul_tmul, one_mul, Finset.sum_add_distrib, smul_add,
        Finset.smul_sum, hWb, TensorProduct.sum_tmul, TensorProduct.tmul_sum]
      congr 1
      · rw [← sum_triple n fun u v w => θ u • ((b 1 * b v) ⊗ₜ[R] b w)]
        simp only [TensorProduct.smul_tmul']
      · rw [sum_triple' n fun u v w => θ u • (b v ⊗ₜ[R] (b 1 * b w))]
        simp only [TensorProduct.tmul_smul]
    have hprim : Δ (E (b N) - W (b N)) = (E (b N) - W (b N)) ⊗ₜ 1 + 1 ⊗ₜ (E (b N) - W (b N)) := by
      rw [map_sub, hE, hWΔ, ← Finset.sum_sub_distrib]
      have : ∀ q ∈ antidiagonal N, (E (b q.1) ⊗ₜ[R] b q.2 + b q.1 ⊗ₜ[R] E (b q.2) -
          (W (b q.1) ⊗ₜ[R] b q.2 + b q.1 ⊗ₜ[R] W (b q.2))) =
          (if q = (N, 0) then (E (b N) - W (b N)) ⊗ₜ[R] (1 : D) else 0) +
          (if q = (0, N) then (1 : D) ⊗ₜ[R] (E (b N) - W (b N)) else 0) := by
        rintro ⟨u, v⟩ hu
        rw [mem_antidiagonal] at hu
        have e1 : (E (b u) - W (b u)) ⊗ₜ[R] b v =
            if (u, v) = (N, 0) then (E (b N) - W (b N)) ⊗ₜ[R] (1 : D) else 0 := by
          split_ifs with h
          · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; rw [h0]
          · have : u < N := by
              rcases Nat.eq_zero_or_pos v with rfl | hv
              · exact absurd (by simp at hu; simp [hu]) h
              · dsimp only at hu; omega
            rw [hθ u this]; change (W (b u) - W (b u)) ⊗ₜ[R] b v = 0
            rw [sub_self, TensorProduct.zero_tmul]
        have e2 : b u ⊗ₜ[R] (E (b v) - W (b v)) =
            if (u, v) = (0, N) then (1 : D) ⊗ₜ[R] (E (b N) - W (b N)) else 0 := by
          split_ifs with h
          · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; rw [h0]
          · have : v < N := by
              rcases Nat.eq_zero_or_pos u with rfl | hv
              · exact absurd (by simp at hu; simp [hu]) h
              · dsimp only at hu; omega
            rw [hθ v this]; change b u ⊗ₜ[R] (W (b v) - W (b v)) = 0
            rw [sub_self, TensorProduct.tmul_zero]
        rw [← e1, ← e2, TensorProduct.sub_tmul, TensorProduct.tmul_sub]
        abel
      rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_ite_eq',
        Finset.sum_ite_eq', if_pos (by simp), if_pos (by simp)]
    have hr := eq_smul_of_primitive b Δ hΔ h0 hprim
    set r := b.repr (E (b N) - W (b N)) 1
    refine ⟨fun n => if n = N then θ N + r else θ n, fun n hn => ?_⟩
    rw [act_basis]
    rcases Nat.lt_succ_iff_lt_or_eq.mp hn with h | rfl
    · rw [hθ n h, act_basis]
      congr 1
      refine Finset.sum_congr rfl fun q hq => ?_
      have := Finset.HasAntidiagonal.antidiagonal.fst_le hq
      rw [if_neg (by omega)]
    · rw [sub_eq_iff_eq_add] at hr
      rw [hr, hWb, ← Finset.add_sum_erase _ _ (show (n, 0) ∈ antidiagonal n by simp),
        ← Finset.add_sum_erase (antidiagonal n) (fun q : ℕ × ℕ => (if q.1 = n then θ n + r else
          θ q.1) • b q.2) (show (n, 0) ∈ antidiagonal n by simp), mul_add, Finset.mul_sum]
      simp only [if_true, h0, mul_one, mul_smul_comm, add_smul]
      rw [← add_assoc, add_comm (r • b 1), mul_add, mul_smul_comm, mul_smul_comm, mul_one]
      congr 1
      refine Finset.sum_congr rfl fun q hq => ?_
      rw [mem_erase, mem_antidiagonal] at hq
      rw [if_neg]
      intro h
      exact hq.1 (Prod.ext h (by dsimp only; omega))

/-! ### Functionals and products -/

lemma act_mul (θ θ' : ℕ → R) (m n : ℕ) : act b θ (b m) * act b θ' (b n) =
    ∑ x ∈ antidiagonal m, ∑ y ∈ antidiagonal n, (θ x.1 * θ' y.1) • (b x.2 * b y.2) := by
  rw [act_basis, act_basis, Finset.sum_mul_sum]
  simp only [smul_mul_smul_comm]

include hΔ in
lemma act_mul_basis (θ : ℕ → R) (m n : ℕ) : act b θ (b m * b n) =
    ∑ x ∈ antidiagonal m, ∑ y ∈ antidiagonal n, fn b θ (b x.1 * b y.1) • (b x.2 * b y.2) := by
  have h : act b θ = (TensorProduct.lid R D).toLinearMap ∘ₗ
      LinearMap.rTensor D (fn b θ) ∘ₗ Δ.toLinearMap := by
    refine b.ext fun n => ?_
    change _ = TensorProduct.lid R D (LinearMap.rTensor D (fn b θ) (Δ (b n)))
    rw [act_basis, hΔ, map_sum, map_sum]
    simp only [LinearMap.rTensor_tmul, TensorProduct.lid_tmul, fn_basis]
  rw [h]
  change TensorProduct.lid R D (LinearMap.rTensor D (fn b θ) (Δ (b m * b n))) = _
  rw [comul_mul_basis b Δ hΔ]
  simp only [map_sum, LinearMap.rTensor_tmul, TensorProduct.lid_tmul]

/-- The counit, as a sequence. -/
def e0 (n : ℕ) : R := if n = 0 then 1 else 0

lemma act_e0 (x : D) : act b (e0 (R := R)) x = x := by
  have : act b (e0 (R := R)) = LinearMap.id := by
    refine b.ext fun n => ?_
    rw [act_basis, Finset.sum_eq_single (0, n)]
    · simp [e0]
    · rintro ⟨u, v⟩ hu hne
      rw [e0, if_neg, zero_smul]
      rintro rfl
      rw [mem_antidiagonal] at hu
      exact hne (Prod.ext rfl (by simpa using hu))
    · intro h; simp at h
  exact LinearMap.congr_fun this x

lemma act_sub (θ θ' : ℕ → R) (x : D) :
    act b (fun n => θ n - θ' n) x = act b θ x - act b θ' x := by
  have : act b (fun n => θ n - θ' n) = act b θ - act b θ' := by
    refine b.ext fun n => ?_
    rw [LinearMap.sub_apply, act_basis, act_basis, act_basis, ← Finset.sum_sub_distrib]
    simp only [sub_smul]
  exact LinearMap.congr_fun this x

/-- `ψ(xy) = ψ(x)ε(y) + ε(x)ψ(y) + κ ψ(x)ψ(y)`: a homomorphism to the additive (`κ = 0`) or
multiplicative (`κ = 1`) group. -/
def IsChar (κ : R) (ψ : ℕ → R) : Prop :=
  ∀ i j, fn b ψ (b i * b j) = ψ i * e0 j + e0 i * ψ j + κ * (ψ i * ψ j)

include hΔ h0 in
/-- If `δ_1` is not central, there is a nonzero homomorphism to the multiplicative group. -/
lemma exists_char_of_one (h : ∃ n, b 1 * b n ≠ b n * b 1) :
    ∃ ψ : ℕ → R, IsChar b 1 ψ ∧ ψ 0 = 0 ∧ ∃ n, ψ n ≠ 0 := by
  have h1 : Δ (b 1) = b 1 ⊗ₜ 1 + 1 ⊗ₜ b 1 := by
    rw [hΔ]; simp [Finset.Nat.antidiagonal_succ, h0, add_comm]
  obtain ⟨θ, hθ⟩ := exists_of_coderivation b Δ hΔ h0
    (LinearMap.mulLeft R (b 1) - LinearMap.mulRight R (b 1)) (fun n => by
      change Δ (b 1 * b n - b n * b 1) = ∑ q ∈ antidiagonal n,
        ((b 1 * b q.1 - b q.1 * b 1) ⊗ₜ b q.2 + b q.1 ⊗ₜ (b 1 * b q.2 - b q.2 * b 1))
      rw [map_sub, map_mul, map_mul, h1, hΔ, Finset.mul_sum, Finset.sum_mul,
        ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun q _ => ?_
      simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
        TensorProduct.sub_tmul, TensorProduct.tmul_sub]
      abel)
  have hθ' : ∀ x, b 1 * x - x * b 1 = b 1 * act b θ x := hθ
  set χ : ℕ → R := fun n => e0 n - θ n with hχ
  have hr : ∀ x, x * b 1 = b 1 * act b χ x := fun x => by
    rw [hχ, act_sub, act_e0, mul_sub, ← hθ' x]; abel
  have hmul : ∀ m n, fn b χ (b m * b n) = χ m * χ n := by
    intro m n
    rw [← sub_eq_zero]
    refine eq_zero_of_twist b h0 (fun m n => fn b χ (b m * b n) - χ m * χ n) (fun m n => ?_) m n
    have e : b m * b n * b 1 = b 1 * (act b χ (b m) * act b χ (b n)) := by
      rw [mul_assoc, hr (b n), ← mul_assoc, hr (b m), mul_assoc]
    rw [hr, act_mul, act_mul_basis b Δ hΔ, Finset.mul_sum, Finset.mul_sum, ← sub_eq_zero,
      ← Finset.sum_sub_distrib] at e
    rw [← e]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [mul_smul_comm, mul_smul_comm, sub_smul]
  have hfe : ∀ i j, fn b (e0 (R := R)) (b i * b j) = e0 i * e0 j := by
    intro i j
    have : fn b (e0 (R := R)) = b.coord 0 := by
      refine b.ext fun n => ?_
      rw [fn_basis, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]; rfl
    rw [this]
    change con b 0 i j = _
    rw [con_zero b Δ hΔ h0, e0, e0]
    split_ifs <;> simp_all
  have hχ0 : χ 0 = 1 := by
    have h2 := congrArg (fun z => b.repr z 1) (hr (b 0))
    rw [act_basis] at h2
    simp only [h0, one_mul, Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton, mul_smul_comm,
      mul_one, map_smul, Module.Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
      smul_eq_mul] at h2
    exact h2.symm
  refine ⟨fun n => χ n - e0 n, fun i j => ?_, by simp [hχ0, e0], ?_⟩
  · have : fn b (fun n => χ n - e0 n) = fn b χ - fn b (e0 (R := R)) := b.ext fun n => by
      rw [LinearMap.sub_apply, fn_basis, fn_basis, fn_basis]
    rw [this, LinearMap.sub_apply, hmul, hfe]; ring
  · by_contra hcon
    push_neg at hcon
    obtain ⟨n, hn⟩ := h
    refine hn ?_
    rw [hr, show χ = e0 from funext fun n => sub_eq_zero.mp (hcon n), act_e0]

include hΔ h0 in
/-- If `δ_1, …, δ_{m-1}` are central and `δ_m` is not, there is a nonzero homomorphism to the
additive group. -/
lemma exists_char_of_min {m : ℕ} (hm : 2 ≤ m) (hc : ∀ i < m, ∀ x, b i * x = x * b i)
    (h : ∃ n, b m * b n ≠ b n * b m) : ∃ ψ : ℕ → R, IsChar b 0 ψ ∧ ψ 0 = 0 ∧ ∃ n, ψ n ≠ 0 := by
  obtain ⟨θ, hθ⟩ := exists_of_coderivation b Δ hΔ h0
    (LinearMap.mulLeft R (b m) - LinearMap.mulRight R (b m)) (fun n => by
      change Δ (b m * b n - b n * b m) = ∑ q ∈ antidiagonal n,
        ((b m * b q.1 - b q.1 * b m) ⊗ₜ b q.2 + b q.1 ⊗ₜ (b m * b q.2 - b q.2 * b m))
      rw [map_sub, comul_mul_basis b Δ hΔ, comul_mul_basis b Δ hΔ, Finset.sum_comm (s := antidiagonal n),
        ← Finset.sum_sub_distrib]
      simp only [← Finset.sum_sub_distrib]
      rw [Finset.sum_eq_add (a := (m, 0)) (b := (0, m)), ← Finset.sum_add_distrib]
      · refine Finset.sum_congr rfl fun q _ => ?_
        simp only [h0, one_mul, mul_one, TensorProduct.sub_tmul, TensorProduct.tmul_sub]
      · intro h; have := congrArg Prod.fst h; dsimp only at this; omega
      · rintro ⟨u, v⟩ hu ⟨h1, h2⟩
        rw [mem_antidiagonal] at hu
        dsimp only at hu
        have hu' : u < m := by
          rcases Nat.eq_zero_or_pos v with rfl | hv
          · exact absurd (by rw [← hu, add_zero]) h1
          · omega
        have hv' : v < m := by
          rcases Nat.eq_zero_or_pos u with rfl | hv
          · exact absurd (by rw [← hu, zero_add]) h2
          · omega
        refine Finset.sum_eq_zero fun q _ => ?_
        dsimp only
        rw [hc u hu', hc v hv', sub_self]
      · intro h; simp at h
      · intro h; simp at h)
  have hθ' : ∀ x, b m * x - x * b m = b 1 * act b θ x := hθ
  have hθ0 : θ 0 = 0 := by
    have h2 := congrArg (fun z => b.repr z 1) (hθ' (b 0))
    rw [act_basis] at h2
    simp only [h0, one_mul, Finset.HasAntidiagonal.antidiagonal_zero, Finset.sum_singleton, mul_smul_comm,
      mul_one, sub_self, map_zero, map_smul, Module.Basis.repr_self, Finsupp.smul_apply,
      Finsupp.single_eq_same, smul_eq_mul, Finsupp.coe_zero, Pi.zero_apply] at h2
    exact h2.symm
  refine ⟨θ, fun i j => ?_, hθ0, ?_⟩
  · rw [zero_mul, add_zero, ← sub_eq_zero]
    refine eq_zero_of_twist b h0 (fun i j => fn b θ (b i * b j) - (θ i * e0 j + e0 i * θ j))
      (fun i j => ?_) i j
    have e : b 1 * act b θ (b i * b j) = b 1 * (act b θ (b i) * act b e0 (b j)) +
        b 1 * (act b e0 (b i) * act b θ (b j)) := by
      rw [act_e0, act_e0, ← mul_assoc (b 1), ← mul_assoc (b 1), hc 1 (by omega) (b i),
        mul_assoc (b i), ← hθ', ← hθ', ← hθ']
      noncomm_ring
    rw [act_mul, act_mul, act_mul_basis b Δ hΔ, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum,
      ← Finset.sum_add_distrib, ← sub_eq_zero, ← Finset.sum_sub_distrib] at e
    rw [← e]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [mul_smul_comm, mul_smul_comm, mul_smul_comm, sub_smul, add_smul]
  · by_contra hcon
    push_neg at hcon
    obtain ⟨n, hn⟩ := h
    refine hn (sub_eq_zero.mp ?_)
    rw [hθ', act_basis, Finset.sum_eq_zero fun q _ => by rw [hcon, zero_smul], mul_zero]

/-! ### Characteristic `p` -/

section CharP
variable (p : ℕ) [hp : Fact p.Prime] [CharP R p]

/-- `F(X, Y)^k` as a power series in `X` over the power series in `Y`. -/
def ser (k : ℕ) : PowerSeries (PowerSeries R) :=
  PowerSeries.mk fun i => PowerSeries.mk fun j => con b k i j

include hΔ in
lemma ser_add (k l : ℕ) : ser b (k + l) = ser b k * ser b l := by
  refine PowerSeries.ext fun i => PowerSeries.ext fun j => ?_
  rw [PowerSeries.coeff_mul, map_sum, ser, PowerSeries.coeff_mk, PowerSeries.coeff_mk,
    con_add b Δ hΔ]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [PowerSeries.coeff_mul]
  simp only [ser, PowerSeries.coeff_mk]

include hΔ h0 in
lemma ser_mul (k n : ℕ) : ser b (k * n) = ser b k ^ n := by
  induction n with
  | zero =>
    refine PowerSeries.ext fun i => PowerSeries.ext fun j => ?_
    rw [mul_zero, pow_zero, ser, PowerSeries.coeff_mk, PowerSeries.coeff_mk, con_zero b Δ hΔ h0,
      PowerSeries.coeff_one]
    split_ifs with h1 h2 h2
    · rw [PowerSeries.coeff_one, if_pos h1.2]
    · exact absurd h1.1 h2
    · rw [PowerSeries.coeff_one, if_neg fun h => h1 ⟨h2, h⟩]
    · exact (map_zero _).symm
  | succ n ih => rw [Nat.mul_succ, ser_add b Δ hΔ, ih, pow_succ]

include hΔ h0 in
lemma con_mul_prime (k i j : ℕ) : con b (k * p) i j =
    if p ∣ i ∧ p ∣ j then con b k (i / p) (j / p) ^ p else 0 := by
  haveI : CharP (PowerSeries R) p :=
    charP_of_injective_ringHom (PowerSeries.C_injective (R := R)) p
  have h : con b (k * p) i j = PowerSeries.coeff j (PowerSeries.coeff i (ser b k ^ p)) := by
    rw [← ser_mul b Δ hΔ h0, ser, PowerSeries.coeff_mk, PowerSeries.coeff_mk]
  rw [h, coeff_pow_char p]
  by_cases h1 : p ∣ i
  · rw [if_pos h1, coeff_pow_char p]
    simp only [h1, true_and, ser, PowerSeries.coeff_mk]
  · rw [if_neg h1, if_neg fun h => h1 h.1, map_zero]

include hΔ h0 in
lemma con_mul_prime_pow (h k i j : ℕ) :
    con b (k * p ^ h) (i * p ^ h) (j * p ^ h) = con b k i j ^ p ^ h := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [pow_succ, ← mul_assoc, ← mul_assoc, ← mul_assoc, con_mul_prime b Δ hΔ h0 p,
      if_pos ⟨Dvd.intro_left _ rfl, Dvd.intro_left _ rfl⟩, Nat.mul_div_cancel _ hp.out.pos,
      Nat.mul_div_cancel _ hp.out.pos, ih, ← pow_mul]

/-- Convolution powers of `ψ`. -/
def cpow (ψ : ℕ → R) : ℕ → ℕ → R
  | 0 => e0
  | k + 1 => fun n => ∑ q ∈ antidiagonal n, ψ q.1 * cpow ψ k q.2

lemma fn_eq_sum (θ : ℕ → R) (x : D) {m : ℕ} (h : ∀ k, m ≤ k → b.repr x k = 0) :
    fn b θ x = ∑ k ∈ range m, b.repr x k * θ k := by
  conv_lhs => rw [expand_basis b h]
  simp only [map_sum, map_smul, fn_basis, smul_eq_mul]

include hΔ in
lemma fn_conv_mul (θ θ' : ℕ → R) (i j : ℕ) :
    fn b (fun n => ∑ q ∈ antidiagonal n, θ q.1 * θ' q.2) (b i * b j) =
      ∑ x ∈ antidiagonal i, ∑ y ∈ antidiagonal j,
        fn b θ (b x.1 * b y.1) * fn b θ' (b x.2 * b y.2) := by
  have h : fn b (fun n => ∑ q ∈ antidiagonal n, θ q.1 * θ' q.2) =
      LinearMap.mul' R R ∘ₗ TensorProduct.map (fn b θ) (fn b θ') ∘ₗ Δ.toLinearMap := by
    refine b.ext fun n => ?_
    change _ = LinearMap.mul' R R (TensorProduct.map (fn b θ) (fn b θ') (Δ (b n)))
    rw [fn_basis, hΔ, map_sum, map_sum]
    simp only [TensorProduct.map_tmul, LinearMap.mul'_apply, fn_basis]
  rw [h]
  change LinearMap.mul' R R (TensorProduct.map (fn b θ) (fn b θ') (Δ (b i * b j))) = _
  rw [comul_mul_basis b Δ hΔ]
  simp only [map_sum, TensorProduct.map_tmul, LinearMap.mul'_apply]

include hΔ h0 in
lemma fn_cpow_comm {ψ : ℕ → R} (hψ : ∀ i j, fn b ψ (b i * b j) = fn b ψ (b j * b i)) (k i j : ℕ) :
    fn b (cpow ψ k) (b i * b j) = fn b (cpow ψ k) (b j * b i) := by
  induction k generalizing i j with
  | zero =>
    have : fn b (cpow ψ 0) = b.coord 0 := by
      refine b.ext fun n => ?_
      rw [fn_basis, Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]; rfl
    rw [this]
    change con b 0 i j = con b 0 j i
    rw [con_zero b Δ hΔ h0, con_zero b Δ hΔ h0]
    simp only [and_comm]
  | succ k ih =>
    rw [cpow, fn_conv_mul b Δ hΔ, fn_conv_mul b Δ hΔ, Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => ?_
    rw [hψ, ih]

lemma cpow_eq {ψ : ℕ → R} {q : ℕ} (hq : ∀ n, ψ n ≠ 0 → q ≤ n) (k : ℕ) :
    (∀ n < q * k, cpow ψ k n = 0) ∧ cpow ψ k (q * k) = ψ q ^ k := by
  induction k with
  | zero => simp [cpow, e0]
  | succ k ih =>
    constructor
    · intro n hn
      rw [cpow]
      refine Finset.sum_eq_zero fun x hx => ?_
      rw [mem_antidiagonal] at hx
      by_cases h : ψ x.1 = 0
      · rw [h, zero_mul]
      · rw [ih.1 _ (by have := hq _ h; rw [Nat.mul_succ] at hn; omega), mul_zero]
    · change ∑ x ∈ antidiagonal (q * (k + 1)), ψ x.1 * cpow ψ k x.2 = _
      rw [Finset.sum_eq_single (q, q * k), ih.2, pow_succ']
      · rintro ⟨u, v⟩ hx hne
        rw [mem_antidiagonal, Nat.mul_succ] at hx
        dsimp only at hx ⊢
        by_cases h : ψ u = 0
        · rw [h, zero_mul]
        · have := hq _ h
          rw [ih.1 v, mul_zero]
          by_contra hcon
          exact hne (Prod.ext (by dsimp only; omega) (by dsimp only; omega))
      · intro h; exact absurd (mem_antidiagonal.mpr (by rw [Nat.mul_succ, add_comm])) h

include hΔ h0 p in
/-- Over a domain of characteristic `p`, a formal group with a nonzero homomorphism to the
additive or multiplicative group is commutative. -/
theorem comm_of_char [IsDomain R] {κ : R} {ψ : ℕ → R} (hψ : IsChar b κ ψ) (hψ0 : ψ 0 = 0)
    (hne : ∃ n, ψ n ≠ 0) (i j : ℕ) : b i * b j = b j * b i := by
  have hstep : ∀ h, (∀ n, ψ n ≠ 0 → p ^ h ∣ n) → ψ (p ^ h) = 0 → ∀ n, ψ n ≠ 0 → p ^ (h + 1) ∣ n := by
    intro h hd hz
    set q := p ^ h with hq
    have hqpos : 0 < q := pow_pos hp.out.pos _
    have key : ∀ n, ψ (n * q) ≠ 0 → p ∣ n := by
      intro n
      induction n using Nat.strong_induction_on with
      | _ n ih =>
        intro hn
        rcases n with _ | n
        · exact dvd_zero _
        by_contra hpn
        have h1 : fn b ψ (b (1 * q) * b (n * q)) = 0 := by
          rw [hψ, one_mul, hz, show (e0 q : R) = 0 from if_neg hqpos.ne']; ring
        rw [fn_eq_sum b ψ _ (m := (n + 1) * q + 1) (fun k hk => con_eq_zero b Δ hΔ h0
          (by rw [← add_mul, add_comm 1 n]; omega)), Finset.sum_range_succ,
          Finset.sum_eq_zero, zero_add] at h1
        · change con b ((n + 1) * q) (1 * q) (n * q) * _ = 0 at h1
          rw [hq, con_mul_prime_pow b Δ hΔ h0 p, con_top b Δ hΔ h0, ← hq] at h1
          rcases mul_eq_zero.mp h1 with h2 | h2
          · exact hpn ((CharP.cast_eq_zero_iff R p _).mp (pow_eq_zero_iff hqpos.ne' |>.mp h2))
          · exact hn h2
        · intro k hk
          rw [mem_range] at hk
          by_cases hk0 : ψ k = 0
          · rw [hk0, mul_zero]
          obtain ⟨k', rfl⟩ := hd k hk0
          rw [mul_comm q k'] at hk0 hk ⊢
          obtain ⟨m, rfl⟩ := ih k' (lt_of_mul_lt_mul_right hk hqpos.le) hk0
          change con b (p * m * q) (1 * q) (n * q) * _ = 0
          rw [hq, con_mul_prime_pow b Δ hΔ h0 p, mul_comm p m, con_mul_prime b Δ hΔ h0 p,
            if_neg fun h => hp.out.one_lt.ne' (Nat.dvd_one.mp h.1),
            zero_pow (pow_pos hp.out.pos _).ne', zero_mul]
    intro n hn
    obtain ⟨n', rfl⟩ := hd n hn
    rw [pow_succ]
    exact Nat.mul_dvd_mul_left _ (key n' (by rwa [mul_comm]))
  obtain ⟨h, hd, hz⟩ : ∃ h, (∀ n, ψ n ≠ 0 → p ^ h ∣ n) ∧ ψ (p ^ h) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    have hall : ∀ h n, ψ n ≠ 0 → p ^ h ∣ n := by
      intro h
      induction h with
      | zero => intro n _; simp
      | succ h ih => exact hstep h ih (hcon h ih)
    obtain ⟨n, hn⟩ := hne
    have hn0 : 0 < n := Nat.pos_of_ne_zero fun h => hn (h ▸ hψ0)
    exact absurd (Nat.le_of_dvd hn0 (hall n n hn)) (not_le.mpr (Nat.lt_pow_self hp.out.one_lt))
  set q := p ^ h with hq
  have hqpos : 0 < q := pow_pos hp.out.pos _
  have hle : ∀ n, ψ n ≠ 0 → q ≤ n := fun n hn =>
    Nat.le_of_dvd (Nat.pos_of_ne_zero fun h => hn (h ▸ hψ0)) (hd n hn)
  have hsymm : ∀ i j, fn b ψ (b i * b j) = fn b ψ (b j * b i) := fun i j => by
    rw [hψ, hψ]; ring
  -- the coordinates `T^{qk}` of a commutator vanish
  have hcoord : ∀ i j k, con b (k * q) i j = con b (k * q) j i := by
    intro i j
    set z := b i * b j - b j * b i with hz'
    have hbig : ∀ k, i + j + 1 ≤ k → b.repr z k = 0 := fun k hk => by
      rw [hz', map_sub, Finsupp.sub_apply]
      change con b k i j - con b k j i = 0
      rw [con_eq_zero b Δ hΔ h0 (by omega), con_eq_zero b Δ hΔ h0 (by omega), sub_self]
    have hpow : ∀ k, fn b (cpow ψ k) z = 0 := fun k => by
      rw [hz', map_sub, fn_cpow_comm b Δ hΔ h0 hsymm, sub_self]
    have hdiv : ∀ k n, cpow ψ k n ≠ 0 → q ∣ n := by
      intro k
      induction k with
      | zero =>
        intro n hn
        by_cases h : n = 0
        · rw [h]; exact dvd_zero _
        · exact absurd (if_neg h) hn
      | succ k ih =>
        intro n hn
        obtain ⟨x, hx, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hn
        rw [← mem_antidiagonal.mp hx]
        exact dvd_add (hd _ (left_ne_zero_of_mul hne)) (ih _ (right_ne_zero_of_mul hne))
    have hzero : ∀ d k, i + j + 1 ≤ k * q + d → b.repr z (k * q) = 0 := by
      intro d
      induction d with
      | zero => intro k hk; exact hbig _ hk
      | succ d ih =>
        intro k hk
        by_cases hk' : i + j + 1 ≤ k * q
        · exact hbig _ hk'
        have h1 := hpow k
        rw [fn_eq_sum b _ z hbig, Finset.sum_eq_single (k * q)] at h1
        · rw [mul_comm k q, (cpow_eq hle k).2] at h1
          rw [mul_comm k q]
          exact (mul_eq_zero.mp h1).resolve_right (pow_ne_zero _ hz)
        · intro n _ hn
          by_cases h2 : cpow ψ k n = 0
          · rw [h2, mul_zero]
          obtain ⟨m, rfl⟩ := hdiv k n h2
          have h3 : ¬ q * m < q * k := fun h => h2 ((cpow_eq hle k).1 _ h)
          have h4 : k * q < m * q := by
            rw [mul_comm k, mul_comm m]
            exact lt_of_le_of_ne (not_lt.mp h3) fun h => hn (by rw [← h, mul_comm])
          rw [mul_comm q m, ih m (by omega), zero_mul]
        · intro h; exact absurd (mem_range.mpr (by omega)) h
    intro k
    have := hzero (i + j + 1) k (by omega)
    rw [hz', map_sub, Finsupp.sub_apply, sub_eq_zero] at this
    exact this
  refine b.repr.injective (Finsupp.ext fun k => ?_)
  have h1 := hcoord (i * q) (j * q) k
  rw [hq, con_mul_prime_pow b Δ hΔ h0 p, con_mul_prime_pow b Δ hΔ h0 p] at h1
  rw [← sub_eq_zero, ← sub_pow_char_pow] at h1
  exact sub_eq_zero.mp (pow_eq_zero_iff (pow_pos hp.out.pos h).ne' |>.mp h1)

include hΔ h0 p in
/-- **One-dimensional formal groups over a domain of characteristic `p` are commutative.** -/
theorem comm_of_domain [IsDomain R] (i j : ℕ) : b i * b j = b j * b i := by
  have h1 : ∀ n, b 1 * b n = b n * b 1 := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨ψ, hψ, hψ0, hne⟩ := exists_char_of_one b Δ hΔ h0 hcon
    obtain ⟨n, hn⟩ := hcon
    exact hn (comm_of_char b Δ hΔ h0 p hψ hψ0 hne _ _)
  have hx : ∀ i, (∀ n, b i * b n = b n * b i) → ∀ x, b i * x = x * b i := fun i h x =>
    LinearMap.congr_fun (f := LinearMap.mulLeft R (b i)) (g := LinearMap.mulRight R (b i))
      (b.ext h) x
  induction i using Nat.strong_induction_on generalizing j with
  | _ i ih =>
    rcases i with _ | _ | i
    · rw [h0, one_mul, mul_one]
    · exact h1 j
    · by_contra hcon
      obtain ⟨ψ, hψ, hψ0, hne⟩ := exists_char_of_min b Δ hΔ h0 (m := i + 2) (by omega)
        (fun k hk => hx k fun n => ih k hk n) ⟨j, hcon⟩
      exact hcon (comm_of_char b Δ hΔ h0 p hψ hψ0 hne _ _)

end CharP

end

end DividedPowerBialgebra
