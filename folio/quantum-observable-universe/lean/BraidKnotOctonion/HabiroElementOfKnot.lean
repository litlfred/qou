import BraidKnotOctonion.HabiroEveryKnot

/-!
# The coloured Jones polynomials of a knot at roots of unity: one element of the Habiro ring

For every knot there is one element `Φ` of the Habiro ring `lim ℤ[q]/((q;q)_N)` with the following property: for every `N ≥ 1`
and every `z` with `z^N = 1`, in any commutative ring, the value of `Φ` at `z` is the value at `q = z` of the coloured Jones
polynomial of dimension `N` (`exists_habiro_element`). By the theorem of Murakami and Murakami this value is Kashaev's invariant when
`z` is a primitive root of unity.

*Why it holds.* When `q^N = 1` the factor `q^N + q^{-N} - q^j - q^{-j}` of the cyclotomic expansion is `-q^{-j}(1 - q^j)²`. It does
not depend on `N`, and the product over `1 ≤ j ≤ i` vanishes modulo `(q;q)_N` for `i ≥ N`. So the series `∑_i a_i ∏_j (2 - q^j - q^{-j})`
converges in the Habiro ring, and at `z` it stops at `i = N - 1`.

For the torus knots this gives `IsKashaevInvariant` (`exists_isKashaevInvariant`).

-- Ref: [habiro2008] Section 6.2, formula (6.5); [habiro2004cyclotomic]
-/

set_option autoImplicit false

universe u

namespace QOU.BraidKnot.HabiroEveryKnot

open Finset LaurentPolynomial QOU.MathlibExt.Braid MathlibExt.KashaevJones MathlibExt.TorusJones MathlibExt.HabiroKnot
open QOU.Mass.QuantumSl2.Alg QCalculus.CyclotomicInterpolation QOU.BraidKnot.QHabiro
open QOU.HeckeTemperleyLieb.BraidedStrandAction

local notation "𝔸" => ℤ[T;T⁻¹]

/-! ### `q` is invertible in the Habiro ring -/

theorem exists_X_mul (N : ℕ) : ∃ g : Polynomial ℤ, Polynomial.X * g = 1 - qPoch N := by
  have h : (Polynomial.X : Polynomial ℤ) ∣ 1 - qPoch N := by
    rw [Polynomial.X_dvd_iff, Polynomial.coeff_sub, Polynomial.coeff_one_zero, Polynomial.coeff_zero_eq_eval_zero, qPoch,
      Polynomial.eval_prod, prod_eq_one fun k _ => by simp, sub_self]
  obtain ⟨g, hg⟩ := h
  exact ⟨g, hg.symm⟩

theorem mk_X_mul {N : ℕ} {g : Polynomial ℤ} (h : Polynomial.X * g = 1 - qPoch N) :
    Ideal.Quotient.mk (qPochIdeal N) Polynomial.X * Ideal.Quotient.mk (qPochIdeal N) g = 1 := by
  rw [← map_mul, h, map_sub, map_one, Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton_self _), sub_zero]

/-- `q⁻¹` in the Habiro ring. -/
noncomputable def qInv : Habiro := ⟨fun N => Ideal.Quotient.mk (qPochIdeal N) (exists_X_mul N).choose, fun N M h => by
  have h1 := mk_X_mul (exists_X_mul N).choose_spec
  have h2 := congrArg (bond h) (mk_X_mul (exists_X_mul M).choose_spec)
  rw [map_mul, map_one, bond, Ideal.Quotient.factor_mk] at h2
  exact (left_inv_eq_right_inv ((mul_comm _ _).trans h1) h2).symm⟩

/-- `q` as a unit of the Habiro ring. -/
noncomputable def qU : Habiroˣ :=
  have h : ofPoly Polynomial.X * qInv = 1 := Subtype.ext (funext fun N => mk_X_mul (exists_X_mul N).choose_spec)
  ⟨ofPoly Polynomial.X, qInv, h, (mul_comm _ _).trans h⟩

/-- The value at a root of unity, as a homomorphism of rings. -/
noncomputable def atRootHom {R : Type*} [CommRing R] {N : ℕ} (hN : 0 < N) {z : R} (hz : z ^ N = 1) : Habiro →+* R where
  toFun x := atRoot x hN hz
  map_one' := map_one _
  map_mul' _ _ := map_mul _ _ _
  map_zero' := map_zero _
  map_add' _ _ := map_add _ _ _

theorem atRootHom_ofPoly {R : Type*} [CommRing R] {N : ℕ} (hN : 0 < N) {z : R} (hz : z ^ N = 1) (P : Polynomial ℤ) :
    atRootHom hN hz (ofPoly P) = Polynomial.eval₂ (Int.castRingHom R) z P := atRoot_eq (ofPoly P) hN hz rfl

theorem atRootHom_lev {R : Type*} [CommRing R] {N : ℕ} (hN : 0 < N) {z : Rˣ} (hz : (z : R) ^ N = 1) (p : 𝔸) :
    atRootHom hN hz (lev qU p) = lev z p := by
  rw [map_lev]
  congr 2
  refine Units.ext ((atRootHom_ofPoly hN hz Polynomial.X).trans ?_)
  rw [Polynomial.eval₂_X]

/-! ### The series -/

/-- `∏_{j=1}^i (2 - q^j - q^{-j})`. -/
noncomputable def pz (i : ℕ) : 𝔸 := ∏ j ∈ Icc 1 i, (2 - (T (j : ℤ) + T (-(j : ℤ))))

/-- The terms vanish modulo `(q;q)_N` for `i ≥ N`. -/
theorem term_apply {i N : ℕ} (h : N ≤ i) (p : 𝔸) :
    ((lev qU (p * pz i) : Habiro) : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = 0 := by
  have h1 : pz i = (∏ j ∈ Icc 1 i, (-T (-(j : ℤ)) * (1 - T (j : ℤ)))) * Polynomial.toLaurent (qPoch i) := by
    have h2 : Polynomial.toLaurent (qPoch i) = ∏ j ∈ Icc 1 i, (1 - T (j : ℤ) : 𝔸) := by
      clear h
      induction i with
      | zero => simp
      | succ i ih => rw [qPoch_succ, map_mul, ih, prod_Icc_succ_top (by omega), map_sub, map_one, Polynomial.toLaurent_X_pow]
    rw [h2, ← prod_mul_distrib, pz]
    exact prod_congr rfl fun j _ => by linear_combination -(2 - T (j : ℤ)) * T_mul_T_neg (j : ℤ)
  have h3 : lev qU (Polynomial.toLaurent (qPoch i)) = ofPoly (qPoch i) := by
    refine DFunLike.congr_fun (f := (lev qU).comp Polynomial.toLaurent) (g := ofPoly)
      (Polynomial.ringHom_ext' (RingHom.ext_int _ _) ?_) (qPoch i)
    rw [RingHom.comp_apply, Polynomial.toLaurent_X, lev_T, zpow_one]; rfl
  have h4 : ((ofPoly (qPoch i) : Habiro) : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = 0 :=
    Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton.2 (qPoch_dvd_of_le h))
  rw [h1, ← mul_assoc, map_mul, h3]
  change _ * ((ofPoly (qPoch i) : Habiro) : ∀ N, Polynomial ℤ ⧸ qPochIdeal N) N = 0
  rw [h4, mul_zero]

/-- The component at `N` as a homomorphism. -/
noncomputable def cmp (N : ℕ) : Habiro →+* Polynomial ℤ ⧸ qPochIdeal N :=
  (Pi.evalRingHom (fun N => Polynomial ℤ ⧸ qPochIdeal N) N).comp Habiro.subtype

theorem hom_sum {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (s : Finset ℕ) (g : ℕ → A) :
    f (∑ i ∈ s, g i) = ∑ i ∈ s, f (g i) := map_sum f g s

/-- `∑_i a_i ∏_{j=1}^i (2 - q^j - q^{-j})` in the Habiro ring. -/
noncomputable def series (a : ℕ → 𝔸) : Habiro := ⟨fun N => cmp N (∑ i ∈ range N, lev qU (a i * pz i)), fun N M h => by
  have h1 : bond h (cmp M (∑ i ∈ range M, lev qU (a i * pz i))) = cmp N (∑ i ∈ range M, lev qU (a i * pz i)) :=
    (∑ i ∈ range M, lev qU (a i * pz i)).2 N M h
  rw [h1]
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le h
  have h2 : cmp N (∑ i ∈ range t, lev qU (a (N + i) * pz (N + i))) = 0 :=
    (hom_sum (cmp N) _ _).trans (sum_eq_zero fun i _ => term_apply (Nat.le_add_right N i) _)
  rw [sum_range_add]
  exact ((cmp N).map_add _ _).trans ((congrArg _ h2).trans (add_zero _))⟩

theorem atRoot_series (a : ℕ → 𝔸) {R : Type*} [CommRing R] {N : ℕ} (hN : 0 < N) {z : Rˣ} (hz : (z : R) ^ N = 1) :
    atRoot (series a) hN hz = lev z (∑ i ∈ range N, a i * pp i N) := by
  have h1 : atRoot (series a) hN hz = atRootHom hN hz (∑ i ∈ range N, lev qU (a i * pz i)) := rfl
  rw [h1, hom_sum, hom_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [atRootHom_lev, map_mul, map_mul, pz, pp, map_prod, map_prod]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  have h2 : z ^ (N : ℤ) = 1 := Units.ext (by rw [zpow_natCast, Units.val_pow_eq_pow_val, hz]; rfl)
  rw [map_sub, map_sub, uu, uu, map_add _ (T (N : ℤ)), lev_T, lev_T, zpow_neg, h2, inv_one, Units.val_one]
  congr 1
  rw [map_ofNat]; norm_num

variable {n : ℕ} {b : BraidGroup n}

/-- **One element of the Habiro ring has the values of all coloured Jones polynomials of a knot at roots of unity.** The number `z` is
any element of a commutative ring with `z^N = 1`, and `J N` is the coloured Jones polynomial of dimension `N` in the variable `q`. -/
theorem exists_habiro_element (hb : KnotBraid b) : ∃ Φ : Habiro, ∀ J, IsColoured b J → ∀ (R : Type*) [CommRing R] (N : ℕ) (hN : 0 < N)
    (z : Rˣ) (hz : (z : R) ^ N = 1), atRoot Φ hN hz = lev z (J N) := by
  obtain ⟨J, hJ⟩ := exists_isColoured hb
  obtain ⟨a, ha⟩ := exists_cyclotomic_expansion (interpolates hb hJ) (symmetric hb hJ)
  refine ⟨series a, fun J' hJ' R _ N hN z hz => ?_⟩
  obtain ⟨d, rfl⟩ : ∃ d, N = d + 1 := ⟨N - 1, by omega⟩
  have h : J' (d + 1) = J (d + 1) := qT4_injective (by rw [hJ, hJ'])
  rw [atRoot_series, ← ha _ hN, h]

/-- The same for the value of the coloured Jones polynomial at a unit `r` with `r^{4N} = 1`, `q = r⁴`. -/
theorem exists_habiro_element_colouredJones (hb : KnotBraid b) : ∃ Φ : Habiro, ∀ (R : Type*) [CommRing R] (d : ℕ) (r : Rˣ)
    (hr : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1), atRoot Φ d.succ_pos hr = colouredJones (d + 1) r ⟨n, b⟩ := by
  obtain ⟨J, hJ⟩ := exists_isColoured hb
  obtain ⟨Φ, h⟩ := exists_habiro_element hb
  refine ⟨Φ, fun R _ d r hr => ?_⟩
  rw [h J hJ R (d + 1) d.succ_pos (r ^ 4) hr, ← spec_qT4, hJ]; rfl

/-! ### Torus knots -/

theorem braidPerm_cox (n k : ℕ) (hk : k ≤ n) (x : Fin (n + 1)) : (braidPerm n (cox n k) x : ℕ) =
    if (x : ℕ) < k then (x : ℕ) + 1 else if (x : ℕ) = k then 0 else x := by
  induction k generalizing x with
  | zero =>
    rw [cox, map_one, Equiv.Perm.one_apply]; split_ifs <;> omega
  | succ k ih =>
    rw [cox, map_mul, sg, dif_pos (show k < n from hk), braidPerm_σ, Equiv.Perm.mul_apply, ih (by omega), Equiv.swap_apply_def]
    simp only [Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> simp_all <;> omega

theorem braidPerm_cox_pow (n m : ℕ) (x : Fin (n + 1)) : ((braidPerm n (cox n n) ^ m) x : ℕ) = (x + m) % (n + 1) := by
  induction m with
  | zero => exact (Nat.mod_eq_of_lt x.2).symm
  | succ m ih =>
    have h1 := Nat.mod_lt ((x : ℕ) + m) n.succ_pos
    have h2 : ((x : ℕ) + (m + 1)) % (n + 1) = ((x + m) % (n + 1) + 1) % (n + 1) := by rw [Nat.mod_add_mod, add_assoc]
    rw [pow_succ', Equiv.Perm.mul_apply, braidPerm_cox n n le_rfl, ih, h2]
    split_ifs
    · exact (Nat.mod_eq_of_lt (by omega)).symm
    · rw [show (x + m) % (n + 1) + 1 = n + 1 by omega, Nat.mod_self]
    · omega

/-- **The closure of the torus braid is a knot** when `t` is prime to the number of strands. -/
theorem knotBraid_torus {n t : ℕ} (h : t.Coprime (n + 1)) : KnotBraid (torusBraid n t) := by
  intro i j
  let u : (ZMod (n + 1))ˣ := ZMod.unitOfCoprime t h
  let y : ZMod (n + 1) := (((j : ℕ) : ZMod (n + 1)) - ((i : ℕ) : ZMod (n + 1))) * (u⁻¹ : (ZMod (n + 1))ˣ)
  refine ⟨(y.val : ℕ), Fin.ext ?_⟩
  rw [torusBraid, map_pow, zpow_natCast, ← pow_mul, braidPerm_cox_pow]
  have h2 : ((i + t * y.val : ℕ) : ZMod (n + 1)) = (j : ℕ) := by
    rw [Nat.cast_add, Nat.cast_mul, ZMod.natCast_zmod_val, show (t : ZMod (n + 1)) = (u : ZMod (n + 1)) from rfl]
    change _ + (u : ZMod (n + 1)) * (_ * (u⁻¹ : (ZMod (n + 1))ˣ)) = _
    rw [mul_left_comm, Units.mul_inv, mul_one, add_sub_cancel]
  exact ((ZMod.natCast_eq_natCast_iff' _ _ _).1 h2).trans (Nat.mod_eq_of_lt j.2)

/-- **Kashaev's invariant of every torus knot is an element of the Habiro ring.** -/
theorem exists_isKashaevInvariant {s t : ℕ} (h1 : 1 < s) (h2 : s < t) (h3 : s.Coprime t) :
    ∃ Φ : Habiro, ∀ (K : Type*) [CommRing K], IsKashaevInvariant K s t Φ 0 := by
  obtain ⟨n, rfl⟩ : ∃ n, s = n + 1 := ⟨s - 1, by omega⟩
  obtain ⟨Φ, h⟩ := exists_habiro_element (knotBraid_torus h3.symm)
  refine ⟨Φ, fun K _ N hN z hz => ?_⟩
  rw [zpow_zero, Units.val_one, one_mul]
  exact h (torusJones (n + 1) t) (fun d => (jonesPoly_eq_torusJones ⟨h1, h2, h3⟩ d n t (.inl ⟨rfl, rfl⟩)).symm) K N hN z hz.pow_eq_one

/-! ### The statement of the paper -/

/-- **Habiro's theorem on the coloured Jones polynomials of a knot.** Let the closure of the braid `b` be a knot, `q = T⁴`.
1. There are unique `a_i ∈ ℤ[q^{±1}]`, not depending on `N`, with `J_N = ∑_{i<N} a_i ∏_{j=1}^i (q^N + q^{-N} - q^j - q^{-j})`.
2. There is an element `Φ` of the Habiro ring such that, over every commutative ring and for every unit `r` with `r^{4N} = 1`, the value of
   `Φ` at `r⁴` is the value of `J_N` at `r`.
3. If moreover `r` is a root of the cyclotomic polynomial `Φ_{4N}` and `N` is invertible, this value is Kashaev's invariant: it is the
   scalar by which the open trace of Kashaev's enhanced operator acts. -/
theorem habiro_theorem {n : ℕ} {b : BraidGroup n} (hb : ∀ i j, (braidPerm n b).SameCycle i j) :
    (∃! a : ℕ → 𝔸, ∀ d : ℕ, jonesPoly (d + 1) ⟨n, b⟩ = ∑ i ∈ range (d + 1), qT4 (a i) *
      ∏ j ∈ Icc 1 i, (T (4 * (d + 1 : ℕ)) + T (-(4 * (d + 1 : ℕ))) - (T (4 * (j : ℤ)) + T (-(4 * (j : ℤ)))))) ∧
    ∃ Φ : Habiro, (∀ (R : Type u) [CommRing R] (d : ℕ) (r : Rˣ) (hr : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1),
      atRoot Φ d.succ_pos hr = colouredJones (d + 1) r ⟨n, b⟩) ∧
      ∀ (R : Type u) [CommRing R] (d : ℕ) [Invertible ((d + 1 : ℕ) : R)] (r : Rˣ)
        (hr : (Polynomial.cyclotomic (4 * (d + 1)) R).IsRoot (r : R)),
        ∃ h : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1, (kashaevEnh hr).openInv n b = atRoot Φ d.succ_pos h • 1 := by
  obtain ⟨Φ, h⟩ := exists_habiro_element hb
  obtain ⟨J, hJ⟩ := exists_isColoured hb
  have h1 : ∀ (R : Type u) [CommRing R] (d : ℕ) (r : Rˣ) (hr : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1),
      atRoot Φ d.succ_pos hr = colouredJones (d + 1) r ⟨n, b⟩ := fun R _ d r hr => by
    rw [h J hJ R (d + 1) d.succ_pos (r ^ 4) hr, ← spec_qT4, hJ]; rfl
  refine ⟨cyclotomic_expansion hb, Φ, h1, fun R _ d _ r hr => ?_⟩
  have h2 : ((r ^ 4 : Rˣ) : R) ^ (d + 1) = 1 := by
    have h3 := (hr.dvd (Polynomial.cyclotomic.dvd_X_pow_sub_one (4 * (d + 1)) R))
    rw [Polynomial.IsRoot, Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, sub_eq_zero] at h3
    rw [Units.val_pow_eq_pow_val, ← pow_mul, h3]
  exact ⟨h2, by rw [kashaevEnh_openInv, h1 R d r h2]⟩

end QOU.BraidKnot.HabiroEveryKnot
