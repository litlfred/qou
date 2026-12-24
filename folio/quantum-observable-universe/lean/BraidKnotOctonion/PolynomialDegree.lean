import BraidKnotOctonion.PolynomialGl
import BraidKnotOctonion.GhostContent

/-!
# The degree of a polynomial is the number of real letters of its word

`symW` carries a polynomial of degree at most `k+1` to a tensor in `(R^{n+1} ⊕ R)^{⊗(k+1)}`.

* `degP`: the operator that multiplies a homogeneous polynomial by its degree.
* `symW_degP`: `symW` carries `degP` to `Σ_x realE x`, the number of factors that are not the trivial letter.
* `numP l`: the operator that multiplies a monomial by its exponent of `x_l`.
* `symW_numP`: `symW` carries `numP l` to the number of letters `x_l` of the words.
* `pt_numP`: the same for `m+1` points: the total number of letters `x_l`.

Base ring: any commutative ring.

-- Ref: [toledano-laredo2000] §5.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.PolyBraid

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteEmbedding
  QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SymWords QOU.SchurWeyl.PolyR QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
  QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.PolyGl QOU.SchurWeyl.SkewSum QOU.HeckeTemperleyLieb.CableBraid KZHolonomy.Cabling QOU.SchurWeyl.CasimirSites

variable {R : Type*} [CommRing R] {n k D : ℕ}

/-- The degree of a polynomial. -/
def degP (R : Type*) [CommRing R] {N : ℕ} (mon : Num n N D) : Module.End R (Tensor R D 1) := dg 0 fun c => ((∑ l, (mon c).1 l : ℕ) : R)

theorem degP_trunc {N : ℕ} (mon : Num n N D) (a : Fin (n + 1) → ℕ) :
    degP R mon (trunc R mon (Finsupp.single a 1)) = ((∑ l, a l : ℕ) : R) • trunc R mon (Finsupp.single a 1) :=
  funext fun w => by
    rw [degP, dg_apply, Pi.smul_apply, smul_eq_mul, trunc_apply]
    by_cases h : a = (mon (w 0)).1
    · rw [h]
    · rw [Finsupp.single_eq_of_ne (Ne.symm h), mul_zero, mul_zero]

/-- **The degree is the number of real letters.** -/
theorem symW_degP (q qi : R) (mon : Num n (k + 1) D) :
    symW q qi mon ∘ₗ degP R mon = (∑ x, realE R (n + 1) x : Module.End R (Tensor R (n + 2) (k + 1))) ∘ₗ symW q qi mon := by
  refine ext_trunc mon fun a ha => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, degP_trunc, map_smul, symW_trunc mon ha]
  funext w
  rw [LinearMap.sum_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
  simp only [realE_apply]
  by_cases h : jw q qi n (k + 1) (Finsupp.single a 1) w = 0
  · simp only [h, ite_self, mul_zero, Finset.sum_const_zero]
  · obtain ⟨-, hw⟩ := jw_support _ _ _ h
    rw [Finset.sum_congr rfl fun (x : Fin (k + 1)) _ => show (if w x = Fin.last (n + 1) then 0 else jw q qi n (k + 1) (Finsupp.single a 1) w) =
        (if (x : ℕ) < ∑ l, a l then (1 : R) else 0) * jw q qi n (k + 1) (Finsupp.single a 1) w by
      by_cases hx : (x : ℕ) < ∑ l, a l
      · rw [if_neg ((hw x).2 hx), if_pos hx, one_mul]
      · rw [if_pos (not_not.1 fun e => hx ((hw x).1 e)), if_neg hx, zero_mul], ← Finset.sum_mul]
    congr 1
    rw [Fin.sum_univ_eq_sum_range (fun x => if x < ∑ l, a l then (1 : R) else 0), Finset.sum_boole]
    congr 1
    rw [show (Finset.range (k + 1)).filter (· < ∑ l, a l) = Finset.range (∑ l, a l) from Finset.ext fun x => by
      simp only [Finset.mem_filter, Finset.mem_range]; omega, Finset.card_range]

/-- The exponent of `x_l`. -/
noncomputable def numOp (R : Type*) [CommRing R] (n l : ℕ) : Module.End R (Fock R n) := monOp id fun a => (ev l a : R)

theorem numOp_mon (l : ℕ) (a : Fin (n + 1) → ℕ) : numOp R n l (Finsupp.single a 1) = (ev l a : R) • Finsupp.single a 1 :=
  monOp_single _ _ _

/-- `symW` counts the letters `x_l`. -/
theorem jw_numOp (q qi : R) {l : ℕ} (hl : l < n + 1) (N : ℕ) (φ : Fock R n) :
    jw q qi n N (numOp R n l φ) = tot N (lt n l) (lt n l) (jw q qi n N φ) := by
  rw [← skew_one_eq_tot]
  refine jw_skew (G := 1) (fun c => ?_) (fun _ => rfl) (fun c => ?_) (fun φ => ?_) N φ
  · rw [mul_one, one_mul, one_smul]
  · rw [one_smul, one_mul]
    refine ext_mon fun a => ?_
    rcases letter_cases c with rfl | ⟨l', hl', rfl⟩
    · rw [lop_last, if_neg (lt_ne_last _).symm, add_zero, Module.End.mul_apply, Module.End.mul_apply, numOp_mon, map_smul,
        cst_mon, map_smul, numOp_mon, smul_comm]
    · rw [lop_lt hl', LinearMap.add_apply, Module.End.mul_apply, Module.End.mul_apply, numOp_mon, map_smul, dOp_mon, map_smul,
        numOp_mon, if_congr (lt_inj hl' (by omega)) rfl rfl, ev_dn a (show l' < n + 1 by omega) l]
      by_cases h : l' = l
      · subst h
        rw [if_pos rfl, if_pos rfl, lop_lt hl', dOp_mon, smul_smul, smul_smul, ← add_smul]
        refine congrArg (· • _) ?_
        by_cases h0 : ev l' a = 0
        · rw [h0, qintOf_zero]; ring
        obtain ⟨r, hr⟩ := Nat.exists_eq_succ_of_ne_zero h0
        rw [hr, Nat.succ_eq_add_one, Nat.add_sub_cancel]; push_cast; ring
      · rw [if_neg (Ne.symm h), if_neg h, LinearMap.zero_apply, add_zero, Nat.sub_zero, smul_smul, smul_smul, mul_comm]
  · have h : Finsupp.lapply (R := R) 0 ∘ₗ numOp R n l = 0 := ext_mon fun a => by
      rw [LinearMap.comp_apply, numOp_mon, map_smul]
      by_cases h0 : a = 0
      · rw [h0, ev_eq_zero (by simp), Nat.cast_zero, zero_smul]; rfl
      · exact (congrArg _ (Finsupp.single_eq_of_ne (Ne.symm h0))).trans (smul_zero _)
    exact LinearMap.congr_fun h φ

/-- The exponent of `x_l`, on polynomials of bounded degree. -/
def numP (R : Type*) [CommRing R] {N : ℕ} (mon : Num n N D) (l : Fin (n + 1)) : Module.End R (Tensor R D 1) :=
  dg 0 fun c => ((mon c).1 l : R)

theorem numP_eq {N : ℕ} (mon : Num n N D) (l : Fin (n + 1)) : numP R mon l = polyOp mon (numOp R n l) := by
  refine ext_trunc mon fun a ha => ?_
  rw [polyOp, LinearMap.comp_apply, LinearMap.comp_apply, incl_trunc mon ha, numOp_mon, map_smul, ev_eq a l.2]
  funext w
  rw [numP, dg_apply, Pi.smul_apply, smul_eq_mul, trunc_apply]
  by_cases h : a = (mon (w 0)).1
  · rw [h]
  · rw [Finsupp.single_eq_of_ne (Ne.symm h), mul_zero, mul_zero]

theorem symW_numP (q qi : R) (mon : Num n (k + 1) D) (l : Fin (n + 1)) :
    symW q qi mon ∘ₗ numP R mon l = tot (k + 1) (lt n l) (lt n l) ∘ₗ symW q qi mon := by
  rw [numP_eq]
  exact symW_polyOp mon (fun a => ⟨_, a, numOp_mon l a, fun _ => rfl⟩) (jw_numOp q qi l.2 (k + 1))

/-- The number of letters `x_l` at all points. -/
theorem pt_numP (q qi : R) (mon : Num n (k + 1) D) {m : ℕ} (l : Fin (n + 1)) :
    pt one (blockSites m k) (fun _ => symW q qi mon) ∘ₗ (∑ a : Fin (m + 1), siteEnd (one a) (numP R mon l)) =
      tot (len m k + 1) (lt n l) (lt n l) ∘ₗ pt one (blockSites m k) (fun _ => symW q qi mon) := by
  have h : (tot (len m k + 1) (lt n l) (lt n l) : Module.End R (Tensor R (n + 2) (len m k + 1))) =
      ∑ a : Fin (m + 1), siteEnd (blockSites m k a) (tot (k + 1) (lt n l) (lt n l)) := by
    have e : ∀ a : Fin (m + 1), siteEnd (blockSites m k a) (tot (k + 1) (lt n l) (lt n l) : Module.End R (Tensor R (n + 2) (k + 1))) =
        ∑ x, mv (blockSites m k a x) (lt n l) (lt n l) := fun a => by
      rw [← totS_mv, siteEnd_totS]; exact Finset.sum_congr rfl fun x _ => siteEnd_mv _ _ _
    simp only [e]
    rw [tot]
    rw [← Fintype.sum_prod_type']
    exact (Fintype.sum_equiv finProdFinEquiv (fun x : Fin (m + 1) × Fin (k + 1) =>
      (mv (blockSites m k x.1 x.2) (lt n l) (lt n l) : Module.End R (Tensor R (n + 2) (len m k + 1)))) _ fun x => rfl).symm
  rw [h]
  have h2 := fun a : Fin (m + 1) => pt_siteEnd (isSplit_one (m + 1)) (isSplit_blockSites m k) (fun _ => symW q qi mon) (a := a)
    (symW_numP q qi mon l)
  refine LinearMap.ext fun ψ => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  exact Finset.sum_congr rfl fun a _ => LinearMap.congr_fun (h2 a) ψ

end QOU.SchurWeyl.PolyBraid
