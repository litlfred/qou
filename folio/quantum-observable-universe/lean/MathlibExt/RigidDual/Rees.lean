import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.RingTheory.Finiteness.Projective

/-!
# The Rees algebra of a filtered algebra, over a commutative ring

`A` is an algebra over a commutative ring `R`, not necessarily commutative, with a multiplicative filtration
`F 0 ≤ F 1 ≤ …` by submodules. Its Rees algebra is the subalgebra of `A[t]` of the polynomials whose coefficient of
`t ^ n` is in `F n`. It is an algebra over `R[t]`.

`rees_finite_projective`: if `A` is finitely generated as a module, the filtration is exhaustive, and the quotients
`F n / F (n - 1)` are projective, then `A` is projective over `R` and the Rees algebra is finite and projective over
`R[t]`.
-/

set_option autoImplicit false

open Polynomial

noncomputable section

namespace MathlibExt.RigidDual

/-- A multiplicative filtration of an algebra, indexed by the natural numbers. -/
structure RingFiltration (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  /-- the steps -/
  F : ℕ → Submodule R A
  mono : Monotone F
  one_mem : (1 : A) ∈ F 0
  mul_mem : ∀ {m n : ℕ} {a b : A}, a ∈ F m → b ∈ F n → a * b ∈ F (m + n)

namespace RingFiltration

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (Φ : RingFiltration R A)

/-- The step before `F n`; it is zero for `n = 0`. -/
def prev : ℕ → Submodule R A
  | 0 => ⊥
  | n + 1 => Φ.F n

theorem prev_le (n : ℕ) : Φ.prev n ≤ Φ.F n := by
  cases n with
  | zero => exact bot_le
  | succ n => exact Φ.mono n.le_succ

/-- The quotient `F n / F (n - 1)`. -/
abbrev Piece (n : ℕ) : Type _ := Φ.F n ⧸ (Φ.prev n).comap (Φ.F n).subtype

/-- The Rees algebra as a subalgebra of `A[t]`. -/
def reesSubalgebra : Subalgebra R A[X] where
  carrier := {p | ∀ n, p.coeff n ∈ Φ.F n}
  mul_mem' {p q} hp hq n := by
    rw [coeff_mul]
    refine Submodule.sum_mem _ fun x hx => ?_
    have := Φ.mul_mem (hp x.1) (hq x.2)
    rwa [Finset.mem_antidiagonal.1 hx] at this
  add_mem' {p q} hp hq n := by rw [coeff_add]; exact Submodule.add_mem _ (hp n) (hq n)
  algebraMap_mem' r n := by
    rw [algebraMap_apply, coeff_C]
    split_ifs with h
    · subst h
      rw [Algebra.algebraMap_eq_smul_one]
      exact Submodule.smul_mem _ _ Φ.one_mem
    · exact Submodule.zero_mem _

/-- The Rees algebra. -/
def Rees : Type _ := Φ.reesSubalgebra

instance : Ring Φ.Rees := inferInstanceAs (Ring Φ.reesSubalgebra)
instance : Algebra R Φ.Rees := inferInstanceAs (Algebra R Φ.reesSubalgebra)

/-- The polynomial of an element of the Rees algebra. -/
def poly : Φ.Rees →ₐ[R] A[X] := Φ.reesSubalgebra.val

theorem poly_injective : Function.Injective Φ.poly := Subtype.val_injective

/-- The coefficient of `t ^ n`. -/
def cf (x : Φ.Rees) (n : ℕ) : A := (Φ.poly x).coeff n

theorem cf_mem (x : Φ.Rees) (n : ℕ) : Φ.cf x n ∈ Φ.F n := x.2 n

variable {Φ} in
theorem ext_cf {x y : Φ.Rees} (h : ∀ n, Φ.cf x n = Φ.cf y n) : x = y := Φ.poly_injective (Polynomial.ext h)

@[simp] theorem cf_add (x y : Φ.Rees) (n : ℕ) : Φ.cf (x + y) n = Φ.cf x n + Φ.cf y n := by
  rw [cf, map_add, coeff_add]; rfl

@[simp] theorem cf_zero (n : ℕ) : Φ.cf 0 n = 0 := by rw [cf, map_zero, coeff_zero]

theorem cf_sum {ι : Type*} (s : Finset ι) (x : ι → Φ.Rees) (n : ℕ) :
    Φ.cf (∑ i ∈ s, x i) n = ∑ i ∈ s, Φ.cf (x i) n := by
  rw [cf, map_sum, finset_sum_coeff]; rfl

/-- The element `a t ^ n`, for `a` in `F n`. -/
def mon (n : ℕ) (a : Φ.F n) : Φ.Rees := ⟨monomial n (a : A), fun m => by
  rw [coeff_monomial]
  split_ifs with h
  · exact h ▸ a.2
  · exact Submodule.zero_mem _⟩

theorem poly_mon (n : ℕ) (a : Φ.F n) : Φ.poly (Φ.mon n a) = monomial n (a : A) := rfl

/-- The element `t`. -/
def T : Φ.Rees := Φ.mon 1 ⟨1, Φ.mono zero_le_one Φ.one_mem⟩

theorem poly_T : Φ.poly Φ.T = X := rfl

theorem commute_T (x : Φ.Rees) : Commute Φ.T x := Φ.poly_injective <| by
  rw [map_mul, map_mul, poly_T, X_mul]

theorem commute_aeval (p : R[X]) (x : Φ.Rees) : Commute (aeval Φ.T p) x := by
  rw [aeval_eq_sum_range]
  exact Commute.sum_left _ _ _ fun i _ => ((Φ.commute_T x).pow_left i).smul_left _

instance : Algebra R[X] Φ.Rees := (aeval Φ.T).toRingHom.toAlgebra' fun p x => Φ.commute_aeval p x

theorem smul_def (p : R[X]) (x : Φ.Rees) : p • x = aeval Φ.T p * x := rfl

theorem C_smul (r : R) (x : Φ.Rees) : (C r : R[X]) • x = r • x := by
  rw [smul_def, aeval_C, ← Algebra.smul_def]

instance : IsScalarTower R R[X] Φ.Rees := ⟨fun r p x => by
  rw [smul_def, smul_def, map_smul, smul_mul_assoc]⟩

theorem X_smul (x : Φ.Rees) : (X : R[X]) • x = Φ.T * x := by rw [smul_def, aeval_X]

theorem poly_smul (p : R[X]) (x : Φ.Rees) : Φ.poly (p • x) = p.map (algebraMap R A) * Φ.poly x := by
  rw [smul_def, map_mul, ← aeval_algHom_apply, poly_T]
  rfl

@[simp] theorem cf_smul (r : R) (x : Φ.Rees) (n : ℕ) : Φ.cf (r • x) n = r • Φ.cf x n := by
  rw [cf, map_smul, coeff_smul]; rfl

theorem cf_X_smul_zero (x : Φ.Rees) : Φ.cf ((X : R[X]) • x) 0 = 0 := by
  rw [cf, X_smul, map_mul, poly_T, coeff_X_mul_zero]

theorem cf_X_smul_succ (x : Φ.Rees) (n : ℕ) : Φ.cf ((X : R[X]) • x) (n + 1) = Φ.cf x n := by
  rw [cf, X_smul, map_mul, poly_T, coeff_X_mul]; rfl

theorem cf_smul_mon (p : R[X]) (i : ℕ) (a : Φ.F i) (n : ℕ) :
    Φ.cf (p • Φ.mon i a) n = if i ≤ n then p.coeff (n - i) • (a : A) else 0 := by
  rw [cf, poly_smul, poly_mon, ← C_mul_X_pow_eq_monomial, ← mul_assoc, coeff_mul_X_pow']
  split_ifs
  · rw [coeff_mul_C, coeff_map, Algebra.smul_def]
  · rfl

/-- A map of `R[t]`-modules is a map that commutes with `R` and with `t`. -/
def toLin (f : Φ.Rees →ₗ[R] R[X]) (h : ∀ x, f ((X : R[X]) • x) = X * f x) : Φ.Rees →ₗ[R[X]] R[X] :=
  { f with
    map_smul' := fun p x => by
      change f (p • x) = p * f x
      induction p using Polynomial.induction_on' with
      | add p q hp hq => rw [add_smul, map_add, hp, hq, add_mul]
      | monomial n r =>
        rw [← C_mul_X_pow_eq_monomial, mul_smul, C_smul, map_smul, mul_assoc, ← smul_eq_C_mul]
        congr 1
        induction n with
        | zero => simp
        | succ n ih => rw [pow_succ', mul_smul, h, ih, mul_assoc] }

/-- The form `∑ x_n t ^ n ↦ ∑ c (x_n) t ^ (n - i)`, as a map over `R`. -/
def form₀ (c : A →ₗ[R] R) (i : ℕ) : Φ.Rees →ₗ[R] R[X] where
  toFun x := (Φ.poly x).sum fun n a => if i ≤ n then monomial (n - i) (c a) else 0
  map_add' x y := by
    rw [map_add]
    refine sum_add_index _ _ _ (fun n => by simp) fun n a b => ?_
    split_ifs <;> simp
  map_smul' r x := by
    rw [map_smul, sum_smul_index' _ _ _ (fun n => by simp), RingHom.id_apply, Polynomial.smul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    dsimp only
    split_ifs <;> simp [smul_monomial]

theorem coeff_form₀ (c : A →ₗ[R] R) (i : ℕ) (x : Φ.Rees) (m : ℕ) :
    (Φ.form₀ c i x).coeff m = c (Φ.cf x (m + i)) := by
  change ((Φ.poly x).sum fun n a => if i ≤ n then monomial (n - i) (c a) else 0).coeff m = _
  rw [sum_def, finset_sum_coeff, Finset.sum_eq_single (m + i)]
  · rw [if_pos (Nat.le_add_left i m), Nat.add_sub_cancel, coeff_monomial_same]; rfl
  · intro n _ hn
    split_ifs with h
    · exact coeff_monomial_of_ne _ (by omega)
    · rfl
  · intro h
    rw [notMem_support_iff.1 h, map_zero, monomial_zero_right, ite_self, coeff_zero]

/-- The form `∑ x_n t ^ n ↦ ∑ c (x_n) t ^ (n - i)`, for a linear form `c` on `A` that is zero on the steps before
`F i`. -/
def form (c : A →ₗ[R] R) (i : ℕ) (hc : ∀ n < i, ∀ a ∈ Φ.F n, c a = 0) : Φ.Rees →ₗ[R[X]] R[X] :=
  Φ.toLin (Φ.form₀ c i) fun x => by
    ext m
    rw [coeff_form₀]
    cases m with
    | zero =>
      rw [coeff_X_mul_zero]
      cases i with
      | zero => rw [cf_X_smul_zero, map_zero]
      | succ i => rw [show 0 + (i + 1) = i + 1 by omega, cf_X_smul_succ, hc i i.lt_succ_self _ (Φ.cf_mem x i)]
    | succ m => rw [coeff_X_mul, coeff_form₀, show m + 1 + i = m + i + 1 by omega, cf_X_smul_succ]

theorem coeff_form (c : A →ₗ[R] R) (i : ℕ) (hc : ∀ n < i, ∀ a ∈ Φ.F n, c a = 0) (x : Φ.Rees) (m : ℕ) :
    (Φ.form c i hc x).coeff m = c (Φ.cf x (m + i)) := Φ.coeff_form₀ c i x m

section Projective

/-- The filtration is exhaustive with projective pieces. -/
structure IsSplit : Prop where
  exhaustive : ∀ a : A, ∃ n, a ∈ Φ.F n
  projective : ∀ n, Module.Projective R (Φ.Piece n)

variable {Φ}

theorem exists_top [Module.Finite R A] (h : ∀ a : A, ∃ n, a ∈ Φ.F n) : ∃ N, Φ.F N = ⊤ := by
  obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := R) (M := A)
  choose d hd using h
  refine ⟨s.sup d, top_le_iff.1 (hs ▸ Submodule.span_le.2 fun a ha => ?_)⟩
  exact Φ.mono (Finset.le_sup ha) (hd a)

/-- A retraction of each step onto the one before. -/
theorem exists_step (hp : ∀ n, Module.Projective R (Φ.Piece n)) (n : ℕ) : ∃ s : Φ.Piece n →ₗ[R] Φ.F n,
    ∀ x : Φ.F n, (x - s (Submodule.Quotient.mk x) : Φ.F n) ∈ (Φ.prev n).comap (Φ.F n).subtype := by
  haveI := hp n
  obtain ⟨s, hs⟩ := Module.projective_lifting_property ((Φ.prev n).comap (Φ.F n).subtype).mkQ LinearMap.id
    (Submodule.mkQ_surjective _)
  refine ⟨s, fun x => ?_⟩
  rw [← Submodule.Quotient.mk_eq_zero, Submodule.Quotient.mk_sub, sub_eq_zero]
  exact (LinearMap.congr_fun hs (Submodule.Quotient.mk x)).symm

theorem projective_step (hp : ∀ n, Module.Projective R (Φ.Piece n)) (n : ℕ) : Module.Projective R (Φ.F n) := by
  have key : ∀ n, Module.Projective R (Φ.prev n) → Module.Projective R (Φ.F n) := fun n h => by
    haveI := hp n
    obtain ⟨s, hs⟩ := exists_step hp n
    let r : Φ.F n →ₗ[R] Φ.prev n := LinearMap.codRestrict _
      ((Φ.F n).subtype ∘ₗ (LinearMap.id - s ∘ₗ ((Φ.prev n).comap (Φ.F n).subtype).mkQ)) fun x => by exact hs x
    refine Module.Projective.of_split (M := Φ.prev n × Φ.Piece n)
      (r.prod ((Φ.prev n).comap (Φ.F n).subtype).mkQ)
      ((Submodule.inclusion (Φ.prev_le n)).coprod s) (LinearMap.ext fun x => Subtype.ext ?_)
    change ((x - s (Submodule.Quotient.mk x) : Φ.F n) : A) + s (Submodule.Quotient.mk x) = x
    rw [Submodule.coe_sub, sub_add_cancel]
  induction n with
  | zero => exact key 0 (inferInstanceAs (Module.Projective R (⊥ : Submodule R A)))
  | succ n ih => exact key (n + 1) ih

/-- Projections of `A` onto the steps. -/
theorem exists_proj [Module.Finite R A] (h : Φ.IsSplit) : ∃ (N : ℕ) (e : ℕ → A →ₗ[R] A),
    (∀ n a, e n a ∈ Φ.F n) ∧ (∀ n, ∀ a ∈ Φ.F n, e n a = a) ∧ e N = LinearMap.id := by
  obtain ⟨N, hN⟩ := exists_top h.exhaustive
  have key : ∀ k n, n + k = N → ∃ e : A →ₗ[R] A, (∀ a, e a ∈ Φ.F n) ∧ ∀ a ∈ Φ.F n, e a = a := fun k => by
    induction k with
    | zero =>
      rintro n rfl
      exact ⟨LinearMap.id, fun a => by rw [show Φ.F n = ⊤ from hN]; trivial, fun _ _ => rfl⟩
    | succ k ih =>
      intro n hn
      obtain ⟨e, he, he'⟩ := ih (n + 1) (by omega)
      obtain ⟨s, hs⟩ := exists_step h.projective (n + 1)
      let e₁ : A →ₗ[R] Φ.F (n + 1) := e.codRestrict _ he
      refine ⟨(Φ.F (n + 1)).subtype ∘ₗ
        (LinearMap.id - s ∘ₗ ((Φ.prev (n + 1)).comap (Φ.F (n + 1)).subtype).mkQ) ∘ₗ e₁,
        fun a => by exact hs (e₁ a), fun a ha => ?_⟩
      have h1 : e₁ a = ⟨a, Φ.mono n.le_succ ha⟩ := Subtype.ext (he' a (Φ.mono n.le_succ ha))
      have h2 : ((Φ.prev (n + 1)).comap (Φ.F (n + 1)).subtype).mkQ (e₁ a) = 0 := by
        rw [h1]; exact (Submodule.Quotient.mk_eq_zero _).2 ha
      change ((e₁ a - s (((Φ.prev (n + 1)).comap (Φ.F (n + 1)).subtype).mkQ (e₁ a)) : Φ.F (n + 1)) : A) = a
      rw [h2, map_zero, sub_zero, h1]
  have key' : ∀ n, ∃ e : A →ₗ[R] A, (∀ a, e a ∈ Φ.F n) ∧ (∀ a ∈ Φ.F n, e a = a) ∧ (N ≤ n → e = LinearMap.id) :=
    fun n => by
      by_cases hn : N ≤ n
      · have : Φ.F n = ⊤ := top_le_iff.1 (hN ▸ Φ.mono hn)
        exact ⟨LinearMap.id, fun a => by rw [this]; trivial, fun _ _ => rfl, fun _ => rfl⟩
      · obtain ⟨e, h1, h2⟩ := key (N - n) n (by omega)
        exact ⟨e, h1, h2, fun h => absurd h hn⟩
  choose e h1 h2 h3 using key'
  exact ⟨N, e, h1, h2, h3 N le_rfl⟩

theorem projective_of_isSplit [Module.Finite R A] (h : Φ.IsSplit) : Module.Projective R A := by
  obtain ⟨N, hN⟩ := exists_top h.exhaustive
  haveI := projective_step h.projective N
  exact Module.Projective.of_equiv ((LinearEquiv.ofEq _ _ hN).trans Submodule.topEquiv)

/-- **The Rees algebra is finite and projective over `R[t]`.** -/
theorem rees_finite_projective [Module.Finite R A] (h : Φ.IsSplit) :
    Module.Finite R[X] Φ.Rees ∧ Module.Projective R[X] Φ.Rees := by
  haveI := projective_of_isSplit h
  obtain ⟨N, e, he, he', heN⟩ := exists_proj h
  obtain ⟨k, p, p', -, -, hp⟩ := Module.Finite.exists_comp_eq_id_of_projective R A
  let q : ℕ → A →ₗ[R] A := fun i => Nat.casesOn i (e 0) fun i => e (i + 1) - e i
  have hq : ∀ i a, q i a ∈ Φ.F i := fun i a => by
    cases i with
    | zero => exact he 0 a
    | succ i => exact Submodule.sub_mem _ (he _ a) (Φ.mono i.le_succ (he _ a))
  have hq0 : ∀ i, ∀ n < i, ∀ a ∈ Φ.F n, q i a = 0 := fun i n hn a ha => by
    cases i with
    | zero => omega
    | succ i =>
      change e (i + 1) a - e i a = 0
      rw [he' _ a (Φ.mono (by omega) ha), he' _ a (Φ.mono (by omega) ha), sub_self]
  have hsum : ∀ n a, ∑ i ∈ Finset.range (n + 1), q i a = e n a := fun n a => by
    induction n with
    | zero => simp [q]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      change e n a + (e (n + 1) a - e n a) = _
      abel
  let f : Φ.Rees →ₗ[R[X]] (Fin (N + 1) × Fin k → R[X]) := LinearMap.pi fun ij =>
    Φ.form (LinearMap.proj ij.2 ∘ₗ p' ∘ₗ q ij.1) ij.1 fun n hn a ha => by
      rw [LinearMap.comp_apply, LinearMap.comp_apply, hq0 _ n hn a ha, map_zero, map_zero]
  let g : (Fin (N + 1) × Fin k → R[X]) →ₗ[R[X]] Φ.Rees := Fintype.linearCombination R[X] fun ij =>
    Φ.mon ij.1 ⟨e ij.1 (p (Pi.single ij.2 1)), he _ _⟩
  have hgf : g ∘ₗ f = LinearMap.id := LinearMap.ext fun x => ext_cf fun n => by
    have h1 : ∀ i a, ∑ j, p' (q i a) j • e i (p (Pi.single j 1)) = q i a := fun i a => by
      simp_rw [← map_smul, ← map_sum, ← Pi.single_smul, smul_eq_mul, mul_one]
      rw [Finset.univ_sum_single, show p (p' (q i a)) = q i a from LinearMap.congr_fun hp _, he' _ _ (hq i a)]
    rw [LinearMap.comp_apply, Fintype.linearCombination_apply, cf_sum, Fintype.sum_prod_type]
    simp only [cf_smul_mon]
    have h2 : ∀ i : Fin (N + 1), (∑ j : Fin k, if (i : ℕ) ≤ n then
        (f x (i, j)).coeff (n - i) • e i (p (Pi.single j 1)) else 0) = q i (Φ.cf x n) := fun i => by
      split_ifs with hi
      · rw [← h1]
        refine Finset.sum_congr rfl fun j _ => ?_
        congr 1
        exact (Φ.coeff_form₀ (LinearMap.proj j ∘ₗ p' ∘ₗ q i) i x (n - i)).trans (by rw [Nat.sub_add_cancel hi]; rfl)
      · rw [Finset.sum_const_zero, hq0 _ n (by omega) _ (Φ.cf_mem x n)]
    rw [Finset.sum_congr rfl fun i _ => h2 i, Fin.sum_univ_eq_sum_range (fun i => q i (Φ.cf x n)), hsum, heN]
    rfl
  exact ⟨Module.Finite.of_surjective g fun x => ⟨f x, LinearMap.congr_fun hgf x⟩,
    Module.Projective.of_split f g hgf⟩

end Projective

end RingFiltration

end MathlibExt.RigidDual
