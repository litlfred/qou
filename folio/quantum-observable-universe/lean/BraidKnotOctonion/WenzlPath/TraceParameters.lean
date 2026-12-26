import BraidKnotOctonion.WenzlPath.AlcovePositivity

/-!
# The parameters of the Markov traces that factor over a star representation (Wenzl 1988, Theorem 3.6(b))

Let `S_n = ∑_{w ∈ S_{n+1}} q^{ℓ(w)} T_w ∈ H_{n+1}(q)`, written as the product of the sums over the
minimal coset representatives (`sym`). Then `S_n σ_i = q S_n` (`sym_mul_gen`), hence

`S_n S_n⋆ = ∏_{m ≤ n} (1 + q² + ⋯ + q^{2m}) · S_n⋆` (`sym_mul_absorb`),

which is `0` for `n = e - 1` if `1 + q² + ⋯ + q^{2(e-1)} = 0`. If a Markov trace factors over a
representation `ρ` in an algebra in which `a a⋆ = 0` implies `a = 0`, for example a C⋆-algebra, then
`ρ(S_{e-1}) = 0`, so `tr(S_{e-1}) = 0`. The Markov property gives

`tr(S_n) = ∏_{m ≤ n} (1 + q z (1 + q² + ⋯ + q^{2(m-1)}))`, `z = tr(σ_i)` (`tr_sym`).

So one factor vanishes, and `tr(e_i) = a_m(q) = a_{-(e-m)}(q)` for some `1 ≤ m ≤ e - 1`
(`exists_eq_coeff_of_factors`). No representation theory of `H_n(q)` is used.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeSpecialization

/-! ## The sum over the symmetric group -/

section Gen

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q : R) (g : ℕ → A)

/-- `D_{m,l} = g_m g_{m-1} ⋯ g_{m-l+1}`. -/
def dsc (m : ℕ) : ℕ → A
  | 0 => 1
  | l + 1 => dsc m l * g (m - l)

/-- `S_{m+1} = S_m ∑_{l ≤ m+1} q^l D_{m,l}`. -/
def sym : ℕ → A
  | 0 => 1
  | m + 1 => sym m * ∑ l ∈ range (m + 2), q ^ l • dsc g m l

theorem dsc_succ (m l : ℕ) : dsc g (m + 1) (l + 1) = g (m + 1) * dsc g m l := by
  induction l with
  | zero => rw [dsc, dsc, dsc, one_mul, mul_one, Nat.sub_zero]
  | succ l ih => rw [dsc, ih, dsc, mul_assoc, show m + 1 - (l + 1) = m - l by omega]

/-- The relations of the Hecke algebra for `g_0, …, g_{M-1}`. -/
structure Rel (qi : R) (M : ℕ) : Prop where
  quad : ∀ i < M, g i * g i = (q - qi) • g i + 1
  braid : ∀ i, i + 1 < M → g i * g (i + 1) * g i = g (i + 1) * g i * g (i + 1)
  comm : ∀ i j, i + 1 < j → j < M → g i * g j = g j * g i

variable {q g} {qi : R} {M : ℕ} (hr : Rel q g qi M)
include hr

theorem dsc_comm {m l i : ℕ} (hm : m < M) (hi : i + l < m) : dsc g m l * g i = g i * dsc g m l := by
  induction l with
  | zero => rw [dsc, one_mul, mul_one]
  | succ l ih =>
    rw [dsc, mul_assoc, ← hr.comm i (m - l) (by omega) (by omega), ← mul_assoc, ih (by omega),
      mul_assoc]

theorem dsc_shift {m l i : ℕ} (hm : m < M) (h1 : m < i + 1 + l) (h2 : i + 1 ≤ m) (hl : l ≤ m)  :
    dsc g m (l + 1) * g (i + 1) = g i * dsc g m (l + 1) := by
  induction l with
  | zero => omega
  | succ l ih =>
    rcases Nat.lt_or_ge m (i + 1 + l) with h3 | h3
    · rw [dsc, mul_assoc, hr.comm (m - (l + 1)) (i + 1) (by omega) (by omega), ← mul_assoc,
        ih h3 (by omega), mul_assoc]
    · obtain rfl : m = i + 1 + l := by omega
      rw [dsc, dsc, show i + 1 + l - l = i + 1 by omega, show i + 1 + l - (l + 1) = i by omega,
        mul_assoc, mul_assoc, ← mul_assoc (g (i + 1)), ← hr.braid i (by omega), ← mul_assoc,
        ← mul_assoc, dsc_comm hr hm (by omega)]
      simp only [mul_assoc]

/-- If `N g_j = q N` for `j < m`, then `N ∑_l q^l D_{m,l}` has the same property for `j ≤ m`. -/
theorem absorb_step (hqi : q * qi = 1) {m : ℕ} (hm : m < M) {N : A}
    (hN : ∀ j < m, N * g j = q • N) {i : ℕ} (hi : i ≤ m) :
    N * (∑ l ∈ range (m + 2), q ^ l • dsc g m l) * g i
      = q • (N * ∑ l ∈ range (m + 2), q ^ l • dsc g m l) := by
  rw [← sub_eq_zero, mul_sum, sum_mul, smul_sum, ← sum_sub_distrib]
  rw [sum_eq_add (m - i) (m - i + 1) (by omega)]
  · have h1 : dsc g m (m - i + 1) = dsc g m (m - i) * g i := by
      rw [dsc, show m - (m - i) = i by omega]
    rw [h1]
    simp only [mul_smul_comm, smul_mul_assoc, mul_assoc]
    rw [hr.quad i (by omega)]
    simp only [mul_add, mul_smul_comm, mul_one, pow_succ]
    match_scalars
    · linear_combination (-(q ^ (m - i))) * hqi
    · ring
  · intro l hl h
    have hl' := mem_range.1 hl
    rw [sub_eq_zero]
    simp only [mul_smul_comm, smul_mul_assoc]
    rw [smul_comm q]
    congr 1
    rcases Nat.lt_or_ge (i + l) m with h1 | h1
    · rw [mul_assoc, dsc_comm hr hm h1, ← mul_assoc, hN i (by omega), smul_mul_assoc]
    · obtain ⟨l, rfl⟩ : ∃ l', l = l' + 1 := ⟨l - 1, by omega⟩
      obtain ⟨i, rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
      rw [mul_assoc, dsc_shift hr hm (by omega) (by omega) (by omega), ← mul_assoc,
        hN i (by omega), smul_mul_assoc]
  · intro h; exact absurd (mem_range.2 (by omega)) h
  · intro h; exact absurd (mem_range.2 (by omega)) h

/-- **`S_n σ_i = q S_n`.** -/
theorem sym_mul_gen (hqi : q * qi = 1) {n : ℕ} (hn : n ≤ M) : ∀ i < n, sym q g n * g i = q • sym q g n := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih => intro i hi; exact absorb_step hr hqi (by omega) (ih (by omega)) (by omega)

omit hr in
theorem mul_dsc {m : ℕ} {N : A} (hN : ∀ j ≤ m, N * g j = q • N) (l : ℕ) :
    N * dsc g m l = q ^ l • N := by
  induction l with
  | zero => rw [dsc, mul_one, pow_zero, one_smul]
  | succ l ih => rw [dsc, ← mul_assoc, ih, smul_mul_assoc, hN _ (Nat.sub_le _ _), smul_smul, pow_succ]

omit hr in
theorem dsc_mul {m : ℕ} {Y : A} (hY : ∀ j ≤ m, g j * Y = q • Y) (l : ℕ) :
    dsc g m l * Y = q ^ l • Y := by
  induction l with
  | zero => rw [dsc, one_mul, pow_zero, one_smul]
  | succ l ih => rw [dsc, mul_assoc, hY _ (Nat.sub_le _ _), mul_smul_comm, ih, smul_smul, pow_succ']

omit hr in
/-- `S_n Y = ∏_{m ≤ n} (1 + q² + ⋯ + q^{2m}) Y` if `σ_i Y = q Y` for all `i`. -/
theorem sym_mul_absorb {n : ℕ} {Y : A} (hY : ∀ j < n, g j * Y = q • Y) :
    sym q g n * Y = (∏ m ∈ range n, ∑ l ∈ range (m + 2), (q ^ 2) ^ l) • Y := by
  induction n with
  | zero => rw [sym, one_mul, prod_range_zero, one_smul]
  | succ n ih =>
    rw [sym, mul_assoc, sum_mul]
    have h : ∀ l ∈ range (n + 2), (q ^ l • dsc g n l) * Y = (q ^ 2) ^ l • Y := fun l _ => by
      rw [smul_mul_assoc, dsc_mul (fun j hj => hY j (by omega)), smul_smul, ← pow_add, ← pow_mul]
      congr 2; ring
    rw [sum_congr rfl h, ← sum_smul, mul_smul_comm, ih fun j hj => hY j (by omega), smul_smul,
      prod_range_succ, mul_comm]

end Gen

theorem map_dsc {R A B : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) {g : ℕ → A} {g' : ℕ → B} {m : ℕ} (h : ∀ j ≤ m, f (g j) = g' j) (l : ℕ) :
    f (dsc g m l) = dsc g' m l := by
  induction l with
  | zero => rw [dsc, dsc, map_one]
  | succ l ih => rw [dsc, dsc, map_mul, ih, h _ (Nat.sub_le _ _)]

theorem map_sym {R A B : Type*} [CommRing R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (q : R) {g : ℕ → A} {g' : ℕ → B} {n : ℕ} (h : ∀ j < n, f (g j) = g' j) :
    f (sym q g n) = sym q g' n := by
  induction n with
  | zero => rw [sym, sym, map_one]
  | succ n ih =>
    rw [sym, sym, map_mul, ih fun j hj => h j (by omega), map_sum]
    congr 1
    exact sum_congr rfl fun l _ => by rw [map_smul, map_dsc f fun j hj => h j (by omega)]

/-! ## The trace of `S_n` -/

section Trace

variable {R : Type*} [CommRing R] {q qi : R}

/-- `σ_j`, for `j < n`. -/
noncomputable def gg (q qi : R) (n j : ℕ) : Hecke R q qi n :=
  if h : j < n then Hecke.σ R q qi n ⟨j, h⟩ else 1

theorem gg_of_lt {n j : ℕ} (h : j < n) : gg q qi n j = Hecke.σ R q qi n ⟨j, h⟩ := dif_pos h

theorem rel_gg (hqi : q * qi = 1) (n : ℕ) : Rel q (gg q qi n) qi n where
  quad i hi := by rw [gg_of_lt hi, Hecke.σ_quadratic, hqi, one_smul]
  braid i hi := by
    rw [gg_of_lt hi, gg_of_lt (by omega : i < n)]
    exact Hecke.σ_braid R q qi n ⟨i, _⟩ hi
  comm i j hij hj := by
    rw [gg_of_lt hj, gg_of_lt (by omega : i < n)]
    exact (Hecke.σ_commute R q qi n ⟨j, hj⟩ ⟨i, _⟩ (show i + 2 ≤ j from hij)).symm

theorem incl_gg {n j : ℕ} (h : j < n) : heckeIncl R q qi n (gg q qi n j) = gg q qi (n + 1) j := by
  rw [gg_of_lt h, gg_of_lt (by omega : j < n + 1), heckeIncl_σ]
  rfl

variable (τ : TraceTower q qi) {η : R} (hτ : τ.IsMarkov η) (hqi : q * qi = 1) (h2 : IsUnit (1 + q ^ 2))

include hτ hqi h2 in
/-- `tr(x σ_n) = (q - (q + q⁻¹) η) tr(x)`. -/
theorem tr_incl_mul_σ (n : ℕ) (x : Hecke R q qi n) :
    τ.tr (n + 1) (heckeIncl R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n))
      = (q - (q + qi) * η) * τ.tr n x := by
  rw [σ_eq_projGen (n + 1) hqi h2, mul_add, mul_smul_comm, mul_smul_comm, mul_one, map_add, map_smul,
    map_smul, τ.tr_incl, hτ n x, smul_eq_mul, smul_eq_mul]
  ring

include hτ hqi h2 in
/-- **`tr(S_n) = ∏_{m ≤ n} (1 + q z (1 + q² + ⋯ + q^{2(m-1)}))`.** -/
theorem tr_sym (n : ℕ) : τ.tr n (sym q (gg q qi n) n)
    = ∏ m ∈ range n, (1 + q * (q - (q + qi) * η) * ∑ l ∈ range (m + 1), (q ^ 2) ^ l) := by
  induction n with
  | zero => rw [sym, τ.tr_one, prod_range_zero]
  | succ n ih =>
    have h1 : sym q (gg q qi (n + 1)) n = heckeIncl R q qi n (sym q (gg q qi n) n) :=
      (map_sym _ q fun j hj => incl_gg hj).symm
    have hab := sym_mul_gen (rel_gg hqi n) hqi le_rfl
    have h3 : ∀ l ∈ range (n + 1), τ.tr (n + 1) (heckeIncl R q qi n (sym q (gg q qi n) n)
        * dsc (gg q qi (n + 1)) n (l + 1))
        = q ^ l * ((q - (q + qi) * η) * τ.tr n (sym q (gg q qi n) n)) := fun l hl => by
      have h4 : dsc (gg q qi (n + 1)) n (l + 1) = Hecke.σ R q qi (n + 1) (Fin.last n)
          * heckeIncl R q qi n (dsc (gg q qi n) (n - 1) l) := by
        cases n with
        | zero =>
          obtain rfl : l = 0 := by have := mem_range.1 hl; omega
          rw [dsc, dsc, dsc, map_one, one_mul, mul_one, gg_of_lt (by omega)]; rfl
        | succ n =>
          rw [dsc_succ, gg_of_lt (by omega),
            Nat.add_sub_cancel, map_dsc _ fun j hj => incl_gg (by omega)]
          rfl
      have h5 : sym q (gg q qi n) n * dsc (gg q qi n) (n - 1) l = q ^ l • sym q (gg q qi n) n := by
        cases n with
        | zero =>
          obtain rfl : l = 0 := by have := mem_range.1 hl; omega
          rw [dsc, mul_one, pow_zero, one_smul]
        | succ n => exact mul_dsc (fun j hj => hab j (by omega)) l
      rw [h4, ← mul_assoc, τ.tr_cyclic, ← mul_assoc, ← map_mul, tr_incl_mul_σ τ hτ hqi h2,
        τ.tr_cyclic, h5, map_smul, smul_eq_mul]
      ring
    rw [sym, h1, mul_sum, map_sum, sum_range_succ', prod_range_succ, ← ih]
    simp only [mul_smul_comm, map_smul, smul_eq_mul]
    rw [sum_congr rfl fun l hl => by rw [h3 l hl], pow_zero, one_mul, dsc, mul_one, τ.tr_incl,
      mul_sum, mul_add, mul_one, mul_sum, add_comm]
    congr 1
    exact sum_congr rfl fun l _ => by ring

end Trace

/-! ## The possible parameters -/

section Root

variable {L : Type*} [CommRing L] {u : Lˣ} {e : ℕ} (h : Root u e)

omit h in
theorem zpow_mul_br (d : ℕ) : ((u ^ (d : ℤ) : Lˣ) : L) * br u d
    = ((u : L) ^ 2 - 1) * ∑ l ∈ range d, ((u : L) ^ 2) ^ l := by
  rw [mul_comm ((u : L) ^ 2 - 1), geom_sum_mul, br, mul_sub, ← Units.val_mul, ← Units.val_mul,
    ← zpow_add, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one, ← pow_mul,
    show (d : ℤ) + d = ((2 * d : ℕ) : ℤ) by push_cast; ring, zpow_natCast, Units.val_pow_eq_pow_val]

include h in
theorem isUnit_sq_sub_one : IsUnit ((u : L) ^ 2 - 1) := by
  have h1 : IsUnit (br u 1) := isUnit_br h.sep one_ne_zero (by have := h.three_le; simp; omega)
  have h3 := zpow_mul_br (u := u) 1
  rw [sum_range_one, pow_zero, mul_one] at h3
  rw [← h3]
  exact (Units.isUnit _).mul (by exact_mod_cast h1)

include h in
theorem br_sub (d : ℤ) : br u (d - e) = ((u ^ (e : ℤ) : Lˣ) : L) * br u d := by
  have h1 : u ^ (2 * (e : ℤ)) = 1 := Units.ext (by simpa [qpow2] using h.root)
  have h2 : u ^ (d - e) = u ^ (e : ℤ) * u ^ d := by
    rw [← zpow_add, show (e : ℤ) + d = (d - e) + 2 * e by ring, zpow_add _ (d - e), h1, mul_one]
  have h3 : u ^ (-(d - e)) = u ^ (e : ℤ) * u ^ (-d) := by
    rw [← zpow_add]; congr 1; ring
  rw [br, br, h2, h3, Units.val_mul, Units.val_mul, mul_sub]

include h in
/-- `a_m = a_{m-e}` at a root of unity. -/
theorem coeff_sub {m : ℕ} (h1 : 1 ≤ m) (h2 : m < e) :
    coeff (u : L) ((u⁻¹ : Lˣ) : L) (m - e) = coeff (u : L) ((u⁻¹ : Lˣ) : L) m := by
  have e1 := coeff_mul_br h (d := (m : ℤ)) (by omega) (by omega)
  have e2 := coeff_mul_br h (d := (m : ℤ) - e) (by omega) (by omega)
  rw [br_sub h, show (m : ℤ) - e + 1 = (m + 1) - e by ring, br_sub h] at e2
  have h3 : IsUnit (1 + (u : L) ^ 2) := by
    have := h.three_le
    simpa [Finset.sum_range_succ] using SeparatedUpTo.regular h.sep 2 (by omega) (by omega)
  apply ((h3.mul (isUnit_br h.sep (d := (m : ℤ)) (by omega) (by omega))).mul
    (Units.isUnit (u ^ (e : ℤ)))).mul_left_cancel
  linear_combination e2 - ((u ^ (e : ℤ) : Lˣ) : L) * e1

include h in
theorem geom_eq_zero : ∑ l ∈ range e, ((u : L) ^ 2) ^ l = 0 := by
  apply (isUnit_sq_sub_one h).mul_left_cancel
  rw [mul_zero, mul_comm, geom_sum_mul, sub_eq_zero, ← pow_mul]
  have := h.root
  rw [qpow2] at this
  exact_mod_cast this

variable [NoZeroDivisors L] [StarRing L] (hu : star (u : L) = ((u⁻¹ : Lˣ) : L))
  (τ : TraceTower (u : L) ((u⁻¹ : Lˣ) : L)) {η : L} (hτ : τ.IsMarkov η)

include h hτ in
/-- **Wenzl 1988, Theorem 3.6(b), the only-if part.** Let `q = u²` be a primitive `e`-th root of unity.
If a Markov trace with `tr(e_i) = η` factors over a representation of `H_∞(q)` that respects the
involution, in an algebra in which `a a⋆ = 0` implies `a = 0`, then `η = a_{-k}(q)` for some
`1 ≤ k ≤ e - 1`. -/
theorem exists_eq_coeff_of_factors {A : ℕ → Type*} [∀ n, Ring (A n)] [∀ n, StarRing (A n)]
    [∀ n, Algebra L (A n)] (hA : ∀ n (a : A n), a * star a = 0 → a = 0)
    (ρ : ∀ n, Hecke L (u : L) ((u⁻¹ : Lˣ) : L) n →ₐ[L] A n)
    (hρ : ∀ n x, ρ n (ustar u.mul_inv hu n x) = star (ρ n x))
    (hker : ∀ n x, ρ n x = 0 → τ.tr n x = 0) :
    ∃ k : ℕ, 1 ≤ k ∧ k < e ∧ η = coeff (u : L) ((u⁻¹ : Lˣ) : L) (-k) := by
  have h3 := h.three_le
  rcases subsingleton_or_nontrivial L with hL | hL
  · exact ⟨1, le_rfl, by omega, Subsingleton.elim _ _⟩
  have h2 : IsUnit (1 + (u : L) ^ 2) := isUnit_one_add_sq h
  obtain ⟨n, rfl⟩ : ∃ n, e = n + 1 := ⟨e - 1, by omega⟩
  set S := sym (u : L) (gg (u : L) ((u⁻¹ : Lˣ) : L) n) n with hS
  have hab := sym_mul_gen (rel_gg u.mul_inv n) u.mul_inv le_rfl
  have hY : ∀ j < n, gg (u : L) ((u⁻¹ : Lˣ) : L) n j * ustar u.mul_inv hu n S
      = (u : L) • ustar u.mul_inv hu n S := fun j hj => by
    have h4 := congrArg (ustar u.mul_inv hu n) (hab j hj)
    rw [← hS, ustar_mul, ustar_smul, hu, gg_of_lt hj, ustar_σ] at h4
    have h5 := congrArg (fun x => (u : L) • (Hecke.σ L (u : L) ((u⁻¹ : Lˣ) : L) n ⟨j, hj⟩ * x)) h4
    simp only [← mul_assoc, mul_sinv u.mul_inv, one_mul, mul_smul_comm, smul_smul, u.mul_inv,
      one_smul] at h5
    rw [gg_of_lt hj, h5]
  have h0 : S * ustar u.mul_inv hu n S = 0 := by
    rw [hS, sym_mul_absorb hY]
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [prod_range_succ, geom_eq_zero h, mul_zero, zero_smul]
  have h1 : ρ n S = 0 := hA _ _ (by rw [← hρ, ← map_mul, h0, map_zero])
  have h4 := hker n S h1
  rw [hS, tr_sym τ hτ u.mul_inv h2, prod_eq_zero_iff] at h4
  obtain ⟨m, hm, h5⟩ := h4
  have hm' := mem_range.1 hm
  refine ⟨n - m, by omega, by omega, ?_⟩
  have e1 := coeff_sub h (m := m + 1) (by omega) (by omega)
  rw [show (((m + 1 : ℕ) : ℤ) - ((n + 1 : ℕ) : ℤ)) = -((n - m : ℕ) : ℤ) by
    push_cast [Nat.cast_sub hm'.le]; ring] at e1
  rw [e1]
  have e2 := coeff_mul_br h (d := ((m + 1 : ℕ) : ℤ)) (by omega) (by omega)
  have e3 := zpow_mul_br (u := u) (m + 1)
  have e4 := zpow_mul_br (u := u) (m + 1 + 1)
  rw [sum_range_succ', ← sum_congr rfl fun l _ => (pow_succ' ((u : L) ^ 2) l).symm, ← mul_sum,
    pow_zero, Nat.cast_succ, zpow_add_one, Units.val_mul] at e4
  have hb := isUnit_br h.sep (d := ((m + 1 : ℕ) : ℤ)) (by omega) (by omega)
  apply ((Units.isUnit (u ^ ((m + 1 : ℕ) : ℤ))).mul (h2.mul hb)).mul_left_cancel
  linear_combination (((u : L) ^ 2 - 1)) * (-h5) + (1 + (u : L) ^ 2) * η * e3
    - ((u ^ ((m + 1 : ℕ) : ℤ) : Lˣ) : L) * e2 - e4
    + (((u : L) ^ 2 - 1) * η * (∑ l ∈ range (m + 1), ((u : L) ^ 2) ^ l)) * (-u.mul_inv)

end Root

end QOU.WenzlPath.Alcove
