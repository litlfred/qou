import BraidKnotOctonion.HeckeCharacterPairQuantumIntegers
import BraidKnotOctonion.HeckeTensorFrobenius
import BraidKnotOctonion.QPlancherelWordBound
import BraidKnotOctonion.SchurCauchy
import CompactQuantumMetrics.OqSLVacuumRing

/-!
# The trace formula and the channels of the strands

`V` is the strand of `O_q(SL_n)` over a commutative ring `R` with a unit `q`. The crossing acts on two equal letters by `-q⁻¹`
(`OqSLWordTower`), and the braiding used for the Hecke algebra in `JimboCoproductCommute` acts on them by its parameter. So minus
the crossing is that braiding at the parameter `q⁻¹`, with the colours in the opposite order (`braidOp_rv`), and `tau` is the
resulting action of the Hecke algebra on `V^{⊗(M+1)}`. Suppose that `1 + q² + ⋯ + q^(2(m-1))` is a unit of `R` for every `m ≤ M + 1`.
Then the Hecke algebra splits into blocks, one for each shape `λ` with `M + 1` cells, and the unit of the block `λ` is a sum of
idempotents `E`, one for each standard tableau of shape `λ`. The image of `E` in `V^{⊗(M+1)}` is a channel of shape `λ`.

* `wtr_tau`: the trace formula. Give the colour `i` a weight `x_i` in `R`. The weighted trace of `a` on `V^{⊗(M+1)}` is
  `∑_λ χ_λ(a) s_λ(x_1, …, x_n)`, with `χ_λ` the character of the block `λ` and `s_λ` the Schur polynomial.
* `wtr_unit`: the weighted trace of a channel of shape `λ` is `s_λ(x)`.
* `tau_unit_eq_zero`, `tau_unit_ne_zero`: a channel is zero if its shape has more than `n` rows, and is not zero otherwise.
* `exists_dim_poly`, `exists_qtr_unit`: the quantum trace of a channel of shape `λ` is a polynomial in `q + q⁻¹` with integer
  coefficients, which depends on `λ` and `n` but not on the ring or on `q`. So it lies in the vacuum ring.
* `bsum_column_weights`: shapes that differ by columns with `n` cells have the same quantum dimension. `OqSLColumn` shows
  that the channels are isomorphic over a local ring.

The formula is known when every `1 - q^m`, `m ≠ 0`, is a unit (`HeckeTensorFrobenius.trace_diag_eq`). A channel is given by one
formula in the Jucys–Murphy elements over every ring (`heckeMap_unit`). So its trace is the image of the one over
`ℤ[t, t⁻¹, [2]⁻¹, …, [M+1]⁻¹][x_1, …, x_n]`, which is a domain, and there the known formula holds over the fractions.

-- Ref: [ram1991] A. Ram, *A Frobenius formula for the characters of the Hecke algebras*, Invent. Math. 106 (1991), Thm. 3.8.
-/

set_option autoImplicit false

open scoped LaurentPolynomial
namespace QOU.AlgebraicSubstrate.OqMat.WordTower

open Finset Function SchurWeyl Braiding.JimboCoproduct MathlibExt.SymmetricCasimir
open SchurWeyl.HeckeSpecialization SchurWeyl.HeckeInclusion SchurWeyl.CharTableRing SchurWeyl.HeckeTensorFrobenius LittlewoodRichardson
open QOU.Mathlib (StandardYoungTableau partitionShape)
open QOU.Mathlib.RSSYTSchur (bsum)
open SchurWeyl.HeckeFrobenius (map_bsum)
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower (jimboDiag)

variable {n M : ℕ} {R : Type*} [CommRing R]

theorem act_g (q : Rˣ) : ∀ {M : ℕ} (p : Fin M) (v : W n (M + 1) → R) (c : W n (M + 1)),
    act (g q M p) v c = -(braidDiag q (c p.castSucc) (c p.succ) * v c +
      braidSwap R (c p.castSucc) (c p.succ) * v (c ∘ Equiv.swap p.castSucc p.succ))
  | M + 1, ⟨0, _⟩, v, c => by
    revert c
    refine forall_con.2 fun i => forall_con.2 fun k J => ?_
    have h1 : con i (con k J) ∘ Equiv.swap (⟨0, by omega⟩ : Fin (M + 1 + 1)) ⟨0 + 1, by omega⟩ = con k (con i J) := by
      funext x
      refine Fin.cases ?_ (fun x => Fin.cases ?_ (fun x => ?_) x) x
      · rw [comp_apply]; exact (congrArg _ (Equiv.swap_apply_left _ _)).trans rfl
      · rw [comp_apply]; exact (congrArg _ (Equiv.swap_apply_right _ _)).trans rfl
      · rw [comp_apply, Equiv.swap_apply_of_ne_of_ne] <;> first | rfl | simp [Fin.ext_iff]
    exact (act_tw q v i k J).trans (by rw [← h1]; rfl)
  | M + 1, ⟨p + 1, hp⟩, v, c => by
    revert c
    refine forall_con.2 fun j c => ?_
    have h0 := act_g q ⟨p, Nat.lt_of_succ_lt_succ hp⟩ (fun K => v (con j K)) c
    have h1 : con j c ∘ Equiv.swap (⟨p + 1, by omega⟩ : Fin (M + 1 + 1)) ⟨p + 1 + 1, by omega⟩ =
        con j (c ∘ Equiv.swap (⟨p, by omega⟩ : Fin (M + 1)) ⟨p + 1, by omega⟩) := by
      funext x
      refine Fin.cases ?_ (fun x => ?_) x
      · rw [comp_apply, Equiv.swap_apply_of_ne_of_ne] <;> first | rfl | simp [Fin.ext_iff]
      · change _ = c (Equiv.swap _ _ x)
        rw [comp_apply]
        have h2 := (Fin.succ_injective (M + 1)).swap_apply (⟨p, by omega⟩ : Fin (M + 1)) ⟨p + 1, by omega⟩ x
        exact (congrArg (con j c) h2).trans rfl
    exact (act_up (g q M p) v j c).trans (h0.trans (congrArg (fun z => -(braidDiag q (c ⟨p, by omega⟩) (c ⟨p + 1, by omega⟩) * v (con j c) +
      braidSwap R (c ⟨p, by omega⟩) (c ⟨p + 1, by omega⟩) * v z)) h1.symm))

/-- The colours in the opposite order. -/
def rvE (n M : ℕ) : W n M ≃ W n M := (Equiv.refl (Fin M)).arrowCongr Fin.revPerm

theorem rvE_apply (c : W n M) (k : Fin M) : rvE n M c k = Fin.rev (c k) := rfl

/-- The braiding of the corpus at `q⁻¹`, with the colours in the opposite order, is minus the crossing. -/
theorem braidOp_rv (q : Rˣ) (i : Fin M) (v : W n (M + 1) → R) (c : W n (M + 1)) :
    braidOp ((q⁻¹ : Rˣ) : R) (q : R) i (v ∘ rvE n (M + 1)) (rvE n (M + 1) c) = -act (g q M i) v c := by
  have h0 : ∀ d, rvE n (M + 1) (rvE n (M + 1) d) = d := fun d => funext fun k => Fin.rev_rev _
  have h1 : rvE n (M + 1) (swapAt i (rvE n (M + 1) c)) = c ∘ Equiv.swap i.castSucc i.succ := funext fun k => Fin.rev_rev _
  rw [act_g, neg_neg, braidOp, comp_apply, comp_apply, h0, h1, rvE_apply, rvE_apply]
  simp only [jimboDiag, braidDiag, braidSwap, Fin.rev_inj, Fin.rev_lt_rev]
  split_ifs <;> ring

variable (n) in
/-- The action of the Hecke algebra on words in which a generator is minus the crossing: its eigenvalue on two equal letters
is `q⁻¹`. -/
noncomputable def tau (q : Rˣ) (M : ℕ) : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M →ₐ[R] Op R n (M + 1) :=
  ((LinearEquiv.funCongrLeft R R (rvE n (M + 1))).conjAlgEquiv R).toAlgHom.comp (jimboEnd q.inv_mul)

theorem ker_tau (q : Rˣ) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) (c d : W n (M + 1)) :
    ker (tau n q M a) c d = jimboEnd q.inv_mul a (Pi.single (rvE n _ d) 1) (rvE n _ c) := by
  change jimboEnd q.inv_mul a (Pi.single d 1 ∘ (rvE n _).symm) (rvE n _ c) = _
  have h : (Pi.single d 1 ∘ (rvE n (M + 1)).symm : W n (M + 1) → R) = Pi.single (rvE n _ d) 1 := funext fun x => by
    simp only [comp_apply, Pi.single_apply, Equiv.symm_apply_eq]
  rw [h]

theorem tau_σ (q : Rˣ) (i : Fin M) : tau n q M (Hecke.σ R _ _ M i) = -g q M i := by
  refine ext_act fun v => funext fun c => ?_
  have h : act (-g (n := n) q M i) v c = -act (g q M i) v c := by
    rw [← neg_one_smul R (g q M i), act_smul, Pi.smul_apply, neg_one_smul]
  rw [h, ← braidOp_rv]
  refine (apply_eq _ v c).symm.trans ?_
  change jimboEnd q.inv_mul (Hecke.σ R _ _ M i) (v ∘ (rvE n (M + 1)).symm) (rvE n (M + 1) c) = _
  rw [jimboEnd_σ]; rfl

/-! ### Change of the ring -/

section Map
variable {S : Type*} [CommRing S]

theorem tau_map (φ : R →+* S) (q : Rˣ) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    bc φ (tau n q M a) = tau n (Units.map φ.toMonoidHom q) M (heckeMap φ ((q⁻¹ : Rˣ) : R) (q : R) M a) := by
  have ha : a ∈ Algebra.adjoin R (Set.range (Hecke.σ R ((q⁻¹ : Rˣ) : R) (q : R) M)) := by
    rw [adjoin_range_σ_eq_top]; trivial
  induction ha using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [tau_σ, map_neg, bc_g, heckeMap_σ]
    exact (tau_σ (Units.map φ.toMonoidHom q) i).symm
  | algebraMap r =>
    rw [Algebra.algebraMap_eq_smul_one, map_smul, map_one, bc_smul, map_one, heckeMap_smul, map_one]
    exact ((map_smul (tau n (Units.map φ.toMonoidHom q) M) (φ r) 1).trans
      (congrArg (φ r • ·) (map_one (tau n (Units.map φ.toMonoidHom q) M)))).symm
  | add x y _ _ hx hy =>
    rw [map_add, map_add, hx, hy, map_add]
    exact (map_add (tau n (Units.map φ.toMonoidHom q) M) _ _).symm
  | mul x y _ _ hx hy =>
    rw [map_mul, map_mul, hx, hy, map_mul]
    exact (map_mul (tau n (Units.map φ.toMonoidHom q) M) _ _).symm

end Map

/-! ### The weighted trace -/

/-- The trace weighted by `x_{c_1} ⋯ x_{c_M}` on the word `c`. -/
def wtr (x : Fin n → R) (X : Op R n M) : R := ∑ c, (∏ k, x (c k)) * ker X c c

theorem wtr_add (x : Fin n → R) (X Y : Op R n M) : wtr x (X + Y) = wtr x X + wtr x Y := by
  simp only [wtr, ker_add, mul_add, sum_add_distrib]

theorem wtr_smul (x : Fin n → R) (r : R) (X : Op R n M) : wtr x (r • X) = r * wtr x X := by
  simp only [wtr, ker_smul, mul_sum, mul_left_comm]

/-- The weighted trace as a linear map. -/
def wtrₗ (x : Fin n → R) : Op R n M →ₗ[R] R where
  toFun := wtr x
  map_add' := wtr_add x
  map_smul' := wtr_smul x

theorem map_wtr {S : Type*} [CommRing S] (φ : R →+* S) (x : Fin n → R) (X : Op R n M) :
    φ (wtr x X) = wtr (fun i => φ (x i)) (bc φ X) := by
  simp only [wtr, map_sum, map_mul, map_prod, ker_bc]

theorem qtr_eq_wtr (q : Rˣ) (X : Op R n M) :
    qtr q X = wtr (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Rˣ) : R)) X :=
  sum_congr rfl fun c _ => by rw [Units.coe_prod]

theorem wtr_one_eq (X : Op R n M) : wtr (fun _ => 1) X = LinearMap.trace R _ X := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R _), wtr]
  refine sum_congr rfl fun c _ => ?_
  rw [prod_const_one, one_mul]
  change _ = LinearMap.toMatrix _ _ X c c
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]; rfl

theorem wtr_tau_eq_trace (q : Rˣ) (x : Fin n → R) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    wtr x (tau n q M a) = LinearMap.trace R (Vec R M n) (diagOpₗ (fun i => x (Fin.rev i)) * jimboEnd q.inv_mul a) := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R _), wtr, ← (rvE n (M + 1)).sum_comp]
  refine sum_congr rfl fun c _ => ?_
  have h0 : rvE n (M + 1) (rvE n (M + 1) c) = c := funext fun k => Fin.rev_rev _
  rw [ker_tau, h0]
  change _ = LinearMap.toMatrix _ _ _ c c
  rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr, Module.End.mul_apply]
  rfl

/-- The Schur polynomials do not change when the variables are reversed. -/
theorem bsum_rev (μ : YoungDiagram) (x : Fin n → R) : bsum μ n (fun i => x (Fin.rev i)) = bsum μ n x := by
  have hwt : ∀ (y : Fin n → R) (T : Filling n μ ⊥), ∏ c, y (T c) = ∏ i, y i ^ LittlewoodRichardson.wt T i := fun y T => by
    rw [← prod_fiberwise univ T fun c => y (T c)]
    refine prod_congr rfl fun i _ => ?_
    rw [prod_congr rfl fun c hc => by rw [(mem_filter.mp hc).2], prod_const]
    rfl
  rw [← QPlancherelProcess.ssyt_sum_eq_bsum, ← QPlancherelProcess.ssyt_sum_eq_bsum]
  have h := ssytSum_comp_perm μ ⊥ (Fin.revPerm (n := n)) fun w => ∏ i, x i ^ w i
  simp only [ssytSum] at h
  rw [sum_congr rfl fun T _ => hwt x T, ← h]
  refine sum_congr rfl fun T _ => ?_
  rw [hwt fun i => x (Fin.rev i)]
  refine (Equiv.prod_comp (Fin.revPerm (n := n)) _).symm.trans (prod_congr rfl fun i _ => ?_)
  simp

/-! ### The trace of a channel -/

section Channel

variable {q : Rˣ}

theorem QUnits.pow (h : QUnits q M) (m : ℕ) (h1 : 1 ≤ m) (h2 : m ≤ M + 1) : IsUnit (∑ i ∈ range m, (q : R) ^ (2 * i)) := by
  rcases h1.eq_or_lt with rfl | h3
  · simp
  · simpa only [pow_mul] using h m h3 h2

theorem qUnits_of_pow (h : ∀ m, 1 ≤ m → m ≤ M + 1 → IsUnit (∑ i ∈ range m, (q : R) ^ (2 * i))) : QUnits q M :=
  fun m h1 h2 => by simpa only [pow_mul] using h m (by omega) h2

theorem QUnits.inv (h : QUnits q M) : QUnits q⁻¹ M := qUnits_of_pow fun m h1 h2 => by
  have h3 : ∑ i ∈ range m, ((q⁻¹ : Rˣ) : R) ^ (2 * i) = ((q⁻¹ : Rˣ) : R) ^ (2 * (m - 1)) * ∑ i ∈ range m, (q : R) ^ (2 * i) := by
    rw [← sum_range_reflect, mul_sum]
    refine sum_congr rfl fun i hi => ?_
    have h4 := mem_range.1 hi
    have h5 : 2 * (m - 1) = 2 * (m - 1 - i) + 2 * i := by omega
    rw [h5, pow_add, mul_assoc, ← mul_pow, q.inv_mul, one_pow, mul_one]
  rw [h3]
  exact (q⁻¹.isUnit.pow _).mul (h.pow m h1 h2)

theorem QUnits.map {S : Type*} [CommRing S] (φ : R →+* S) (h : QUnits q M) : QUnits (Units.map φ.toMonoidHom q) M :=
  fun m h1 h2 => by
    have h3 := (h m h1 h2).map φ
    simp only [map_sum, map_pow] at h3
    exact h3

/-- The splittings of the Hecke algebra by the contents of tableaux. -/
abbrev Spl (q : Rˣ) (M : ℕ) := Splitting R ((q⁻¹ : Rˣ) : R) (q : R) M

theorem QUnits.exists_spl (h : QUnits q M) : ∃ e : Spl q M, ByContents e := exists_byContents q.inv_mul h.inv.pow

/-- The formula over the fractions of a domain in which `q` is not a root of unity. -/
theorem wtr_unit_frac {P : Type*} [CommRing P] [IsDomain P] [CharZero (FractionRing P)] {q : (FractionRing P)ˣ}
    (hq : GenericParameter.GenericUnits ((q⁻¹ : (FractionRing P)ˣ) : FractionRing P)) {e : Spl q M} (he : ByContents e)
    (x : Fin n → FractionRing P) (l : Nat.Partition (M + 1)) (s : StandardYoungTableau (partitionShape l)) :
    wtr x (tau n q M (unit e l s s)) = bsum (partitionShape l) n x := by
  rw [wtr_tau_eq_trace, trace_diag_eq q.inv_mul hq]
  simp only [bsum_rev, ← blockChar_eq_character q.inv_mul hq he, blockChar_unit]
  rw [sum_eq_single l (fun m _ h => by rw [ite_eq_right fun h' => h h'.1, zero_mul]) (fun h => absurd (mem_univ _) h),
    ite_eq_left ⟨rfl, trivial⟩, one_mul]

/-- The unit `t` of the universal ring, and its image in an algebra. -/
theorem genericUnits_of_injective {P : Type*} [CommRing P] [IsDomain P] (f : HeckeSplit.Univ M →+* P) (hf : Injective f) :
    GenericParameter.GenericUnits (algebraMap P (FractionRing P) (f (HeckeSplit.tUnit M))) := by
  refine GenericParameter.notRootOfUnity_iff_genericUnits.1 fun m hm h => ?_
  refine GenericParameter.notRootOfUnity_iff_genericUnits.2 (HeckeSplit.genericUnits_tUnit M) m hm ?_
  rw [← map_pow, ← map_pow, ← map_one (algebraMap P (FractionRing P)), ← map_one f] at h
  rw [← map_pow, hf (IsFractionRing.injective P (FractionRing P) h), map_one]

/-- **The weighted trace of a channel is the Schur polynomial of its shape.** -/
theorem wtr_unit (h : QUnits q M) {e : Spl q M} (he : ByContents e) (x : Fin n → R) (l : Nat.Partition (M + 1))
    (s : StandardYoungTableau (partitionShape l)) :
    wtr x (tau n q M (unit e l s s)) = bsum (partitionShape l) n x := by
  obtain ⟨ψ, h1, h2⟩ := exists_univ_hom ((q⁻¹ : Rˣ) : R) (q : R) q.inv_mul M h.inv.pow
  let P := MvPolynomial (Fin n) (HeckeSplit.Univ M)
  let c : HeckeSplit.Univ M →+* P := MvPolynomial.C
  let t : Pˣ := Units.map c.toMonoidHom (HeckeSplit.tUnit M)⁻¹
  let Φ : P →+* R := MvPolynomial.eval₂Hom ψ x
  have hΦc : ∀ a, Φ (c a) = ψ a := fun a => MvPolynomial.eval₂Hom_C _ _ _
  have hΦx : ∀ i, Φ (MvPolynomial.X i) = x i := fun i => MvPolynomial.eval₂Hom_X' _ _ _
  have ht : QUnits t M := (qUnits_of_pow (HeckeSplit.isUnit_tUnit M)).inv.map c
  have : CharZero (HeckeSplit.Univ M) := (algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))).charZero
  have : CharZero P := charZero_of_injective_ringHom (MvPolynomial.C_injective (Fin n) (HeckeSplit.Univ M))
  have : CharZero (FractionRing P) := charZero_of_injective_algebraMap (IsFractionRing.injective P (FractionRing P))
  obtain rfl : Units.map Φ.toMonoidHom t = q := Units.ext ((hΦc _).trans h2)
  let ι := algebraMap P (FractionRing P)
  obtain ⟨eP, heP⟩ := ht.exists_spl
  have hK : QUnits (Units.map ι.toMonoidHom t) M := ht.map ι
  obtain ⟨eK, heK⟩ := hK.exists_spl
  have hP : wtr (MvPolynomial.X : Fin n → P) (tau n t M (unit eP l s s)) = bsum (partitionShape l) n MvPolynomial.X := by
    apply IsFractionRing.injective P (FractionRing P)
    change ι _ = ι _
    rw [map_wtr, tau_map, heckeMap_unit ι t.inv_mul ht.inv.pow heP heK ⟨l, s⟩, map_bsum]
    exact wtr_unit_frac (genericUnits_of_injective c (MvPolynomial.C_injective _ _)) heK _ l s
  have h5 := congrArg Φ hP
  rw [map_wtr, tau_map, heckeMap_unit Φ t.inv_mul ht.inv.pow heP he ⟨l, s⟩, map_bsum, funext hΦx] at h5
  exact h5

/-- **A channel whose shape has more rows than the strand has colours is zero.** -/
theorem tau_unit_eq_zero (h : QUnits q M) {e : Spl q M} (he : ByContents e) {l : Nat.Partition (M + 1)}
    (hl : n < (partitionShape l).colLen 0) (s t : StandardYoungTableau (partitionShape l)) : tau n q M (unit e l s t) = 0 := by
  have key : tau n q M (unit e l s s) = 0 := by
    obtain ⟨ψ, h1, h2⟩ := exists_univ_hom ((q⁻¹ : Rˣ) : R) (q : R) q.inv_mul M h.inv.pow
    let t : (HeckeSplit.Univ M)ˣ := (HeckeSplit.tUnit M)⁻¹
    have ht : QUnits t M := (qUnits_of_pow (HeckeSplit.isUnit_tUnit M)).inv
    obtain rfl : Units.map ψ.toMonoidHom t = q := Units.ext h2
    let ι := algebraMap (HeckeSplit.Univ M) (FractionRing (HeckeSplit.Univ M))
    obtain ⟨eP, heP⟩ := ht.exists_spl
    have hK : QUnits (Units.map ι.toMonoidHom t) M := ht.map ι
    obtain ⟨eK, heK⟩ := hK.exists_spl
    have h3 : tau n _ M (unit eK l s s) = 0 := by
      have hi : IsIdempotentElem (tau n _ M (unit eK l s s)) := by
        rw [IsIdempotentElem, ← map_mul, unit_mul_unit]
      refine (LinearMap.IsIdempotentElem.trace_eq_zero_iff hi).1 ?_
      rw [← wtr_one_eq, wtr_unit hK heK, QPlancherelProcess.bsum_eq_zero hl]
    have h4 : tau n t M (unit eP l s s) = 0 := by
      have h5 : bc ι (tau n t M (unit eP l s s)) = 0 := by
        rw [tau_map, heckeMap_unit ι t.inv_mul ht.inv.pow heP heK ⟨l, s⟩]; exact h3
      refine ker_ext fun c d => IsFractionRing.injective _ (FractionRing (HeckeSplit.Univ M)) ?_
      have h6 := congrArg (fun X => ker X c d) h5
      simp only [ker_bc, ker_zero] at h6
      rw [ker_zero, map_zero]; exact h6
    have h5 := congrArg (bc ψ) h4
    rw [tau_map, heckeMap_unit ψ t.inv_mul ht.inv.pow heP he ⟨l, s⟩, map_zero] at h5
    exact h5
  rw [← unit_mul_unit e l s s t, map_mul, key, zero_mul]

theorem wtr_tau_cyclic (q : Rˣ) (x : Fin n → R) (a b : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    wtr x (tau n q M (a * b)) = wtr x (tau n q M (b * a)) := by
  rw [wtr_tau_eq_trace, wtr_tau_eq_trace, map_mul (jimboEnd _), map_mul (jimboEnd _), ← mul_assoc, LinearMap.trace_mul_comm,
    ← mul_assoc, (commute_diag q.inv_mul _ b).eq, mul_assoc]

theorem wtr_unit_of_ne {e : Spl q M} (x : Fin n → R) (l : Nat.Partition (M + 1)) {s t : StandardYoungTableau (partitionShape l)}
    (hst : s ≠ t) : wtr x (tau n q M (unit e l s t)) = 0 := by
  have h0 : unit e l s t * unit e l s s = 0 := by
    have h := unit_mul_mul e l s t s s 1
    rw [mul_one, map_one] at h
    rw [h]
    simp [Pi.single_eq_of_ne hst.symm]
  rw [← unit_mul_unit e l s s t, wtr_tau_cyclic, h0, map_zero]
  exact (wtrₗ x).map_zero

/-- **The trace formula.** The weighted trace of an element of the Hecke algebra on words is the sum over the shapes of its
character times the Schur polynomial. -/
theorem wtr_tau (h : QUnits q M) {e : Spl q M} (he : ByContents e) (x : Fin n → R) (a : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M) :
    wtr x (tau n q M a) = ∑ l, blockChar e l a * bsum (partitionShape l) n x := by
  let f : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M →ₗ[R] R := wtrₗ x ∘ₗ (tau n q M).toLinearMap
  let g' : Hecke R ((q⁻¹ : Rˣ) : R) (q : R) M →ₗ[R] R := ∑ l, bsum (partitionShape l) n x • blockChar e l
  have hg : ∀ a, g' a = ∑ l, blockChar e l a * bsum (partitionShape l) n x := fun a => by
    simp only [g', LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, mul_comm]
  have hu : ∀ m s t, f (unit e m s t) = g' (unit e m s t) := fun m s t => by
    rw [hg, sum_eq_single m (fun l _ hl => by rw [blockChar_unit, ite_eq_right fun h' => hl h'.1, zero_mul])
      (fun h' => absurd (mem_univ _) h'), blockChar_unit]
    by_cases hst : s = t
    · subst hst
      rw [ite_eq_left ⟨rfl, rfl⟩, one_mul]
      exact wtr_unit h he x m s
    · rw [ite_eq_right fun h' => hst h'.2, zero_mul]
      exact wtr_unit_of_ne x m hst
  rw [← hg]
  change f a = g' a
  rw [HeckeSplit.eq_sum_unit e a]
  simp only [map_sum, map_smul, hu]

/-! ### Shapes with at most as many rows as colours -/

/-- The Schur polynomial at `1, t, t², …` has leading coefficient one: only one tableau has the largest sum of entries. -/
theorem coeff_bsum_top {μ : YoungDiagram} (hμ : μ.colLen 0 ≤ n) :
    (bsum μ n fun i : Fin n => (Polynomial.X : Polynomial R) ^ (i : ℕ)).coeff (∑ c : MajStandardization.Cell μ, (n - 1 - c.1.1)) = 1 := by
  have hrow : ∀ c : MajStandardization.Cell μ, c.1.1 < n := fun c =>
    (YoungDiagram.mem_iff_lt_colLen.1 (μ.up_left_mem le_rfl (Nat.zero_le _) ((YoungDiagram.mem_cells _).1 c.2))).trans_le hμ
  have hle : ∀ T : MajStandardization.Cell μ → Fin n, QOU.Mathlib.RSSYTSchur.IsBT T → ∀ c, (T c : ℕ) ≤ n - 1 - c.1.1 := fun T hT c => by
    cases n with
    | zero => exact (T c).elim0
    | succ m => have := QOU.Mathlib.RSSYTSchur.val_add_row_le T hT c.1.1 c.1.2 c.2; change (T c : ℕ) + _ ≤ _ at this; omega
  let T0 : MajStandardization.Cell μ → Fin n := fun c => ⟨n - 1 - c.1.1, by have := hrow c; omega⟩
  have h0 : QOU.Mathlib.RSSYTSchur.IsBT T0 :=
    ⟨fun c d h _ => by change n - 1 - _ ≤ n - 1 - _; omega, fun c d _ h => by
      have h1 := hrow c; have h2 := hrow d; change n - 1 - _ < n - 1 - _; omega⟩
  simp only [bsum, prod_pow_eq_pow_sum, Polynomial.finsetSum_coeff, Polynomial.coeff_X_pow]
  rw [sum_eq_single T0, ite_eq_left rfl]
  · intro T hT hne
    refine ite_eq_right fun h => hne (funext fun c => Fin.ext ?_)
    exact (sum_eq_sum_iff_of_le fun c _ => hle T (mem_filter.1 hT).2 c).1 h.symm c (mem_univ c)
  · exact fun h => absurd (mem_filter.2 ⟨mem_univ _, h0⟩) h

/-- If a channel is zero, the Schur polynomial of its shape vanishes at all points over all algebras. -/
theorem bsum_eq_zero_of_tau {S : Type*} [CommRing S] (φ : R →+* S) (h : QUnits q M) {e : Spl q M} (he : ByContents e)
    {l : Nat.Partition (M + 1)} {s : StandardYoungTableau (partitionShape l)} (h0 : tau n q M (unit e l s s) = 0) (x : Fin n → S) :
    bsum (partitionShape l) n x = 0 := by
  have h1 : QUnits (Units.map φ.toMonoidHom q) M := h.map φ
  obtain ⟨e', he'⟩ := h1.exists_spl
  rw [← wtr_unit h1 he' x l s]
  have h2 := congrArg (bc φ) h0
  rw [tau_map, heckeMap_unit φ q.inv_mul h.inv.pow he he' ⟨l, s⟩, map_zero] at h2
  exact (congrArg (wtrₗ x) h2).trans (map_zero _)

/-- **A channel is not zero if its shape has at most as many rows as the strand has colours.** -/
theorem tau_unit_ne_zero [Nontrivial R] (h : QUnits q M) {e : Spl q M} (he : ByContents e) {l : Nat.Partition (M + 1)}
    (hl : (partitionShape l).colLen 0 ≤ n) (s : StandardYoungTableau (partitionShape l)) : tau n q M (unit e l s s) ≠ 0 := by
  intro h0
  have h5 := coeff_bsum_top (R := R) hl
  rw [bsum_eq_zero_of_tau Polynomial.C h he h0, Polynomial.coeff_zero] at h5
  exact zero_ne_one h5

end Channel

/-! ### The dimension of a channel -/

theorem evq_uT_zpow {K : Type*} [CommRing K] (q : Kˣ) (z : ℤ) : evq q ((uT ^ z : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = ((q ^ z : Kˣ) : K) := by
  have h := congrArg (fun u : Kˣ => ((u ^ z : Kˣ) : K)) (evq_uT q)
  rw [← map_zpow] at h
  exact h

/-- **The quantum dimension of a channel is an integral polynomial in the loop value.** One polynomial serves every ring. -/
theorem exists_dim_poly (μ : YoungDiagram) (n : ℕ) : ∃ P : Polynomial ℤ, ∀ {K : Type*} [CommRing K] (q : Kˣ),
    bsum μ n (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Kˣ) : K)) = Polynomial.aeval ((q : K) + ((q⁻¹ : Kˣ) : K)) P := by
  let f : ℤ[T;T⁻¹] := bsum μ n fun i : Fin n => ((uT ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹])
  have hf : tinv f = f := by
    change tinv (bsum μ n _) = bsum μ n _
    rw [map_bsum, ← bsum_rev μ fun i : Fin n => ((uT ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹])]
    congr 1
    funext i
    have h1 : Units.map tinv.toMonoidHom uT = uT⁻¹ := Units.ext tinv_uT
    have h2 := congrArg (fun u : ℤ[T;T⁻¹]ˣ => ((u ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹])) h1
    rw [← map_zpow] at h2
    refine Eq.trans h2 ?_
    have h3 : (n : ℤ) - 1 - 2 * ((Fin.rev i : Fin n) : ℕ) = -((n : ℤ) - 1 - 2 * (i : ℕ)) := by
      rw [Fin.val_rev]; have := i.2; omega
    rw [h3, inv_zpow, zpow_neg]
  obtain ⟨P, hP⟩ := mem_of_tinv hf
  refine ⟨P, fun {K} _ q => ?_⟩
  have h1 := congrArg (evq q) hP
  have h2 : evq q f = bsum μ n (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Kˣ) : K)) := by
    change evq q (bsum μ n _) = _
    rw [map_bsum]
    simp only [evq_uT_zpow]
  rw [← h2, ← h1]
  have h3 : evq q dT = (q : K) + ((q⁻¹ : Kˣ) : K) := by
    have h4 := evq_uT_zpow q 1
    have h5 := evq_uT_zpow q (-1)
    rw [zpow_one, zpow_one] at h4
    rw [zpow_neg_one, zpow_neg_one] at h5
    rw [dT_eq, map_add, h4, h5]
  rw [← h3]
  exact (Polynomial.map_aeval_eq_aeval_map (φ := RingHom.id ℤ) (ψ := evq q) (RingHom.ext_int _ _) P dT).trans (by rw [Polynomial.map_id])

variable {q : Rˣ}

/-- **The quantum trace of a channel is an integral polynomial in `q + q⁻¹`**, the same over every ring. -/
theorem exists_qtr_unit (n : ℕ) (l : Nat.Partition (M + 1)) : ∃ P : Polynomial ℤ, ∀ {K : Type*} [CommRing K] (q : Kˣ), QUnits q M →
    ∀ (e : Spl q M), ByContents e → ∀ s, qtr q (tau n q M (unit e l s s)) = Polynomial.aeval ((q : K) + ((q⁻¹ : Kˣ) : K)) P := by
  obtain ⟨P, hP⟩ := exists_dim_poly (partitionShape l) n
  exact ⟨P, fun {K} _ q h e he s => by rw [qtr_eq_wtr, wtr_unit h he, hP]⟩

/-! ### Full columns -/

section Column

open QOU.Mathlib.AlternantDiagram QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantWalk SchurWeyl.HeckeFrobenius

/-- Adding a column with `n` cells multiplies the Schur polynomial in `n` variables by their product. -/
theorem bsum_column {μ ν : YoungDiagram} (hν : ν.rowLen n = 0) (hμ : μ.rowLen n = 0)
    (h : ∀ i < n, ν.rowLen i = μ.rowLen i + 1) (x : Fin n → R) : bsum ν n x = (∏ i, x i) * bsum μ n x := by
  have h1 : bsum ν n (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) = (∏ i, MvPolynomial.X i) * bsum μ n MvPolynomial.X := by
    refine isRegular_alt_stair.left ?_
    change _ * _ = _ * _
    rw [mul_left_comm, ← QOU.Mathlib.SchurCauchy.altOf_eq_bsum, ← QOU.Mathlib.SchurCauchy.altOf_eq_bsum, altOf, altOf, ite_eq_left hν, ite_eq_left hμ]
    have h2 : expo n ν = fun i => expo n μ i + 1 := by
      funext i
      rw [expo_apply, expo_apply, h _ (by have := i.2; omega)]; omega
    rw [h2]
    have h3 := alt_mul_sum (MvPolynomial.X : Fin n → MvPolynomial (Fin n) R) (fun κ => if κ = fun _ => 1 then 1 else 0)
      (fun κ σ => if_congr ⟨fun h' => funext fun i => by simpa using congrFun h' (σ.symm i), fun h' => by rw [h']; rfl⟩ rfl rfl)
      n (expo n μ)
    have hm : (fun _ : Fin n => 1) ∈ piAntidiag (univ : Finset (Fin n)) n := by simp
    simp only [ite_mul, one_mul, zero_mul, sum_ite_eq', hm, ite_true, pow_one] at h3
    rw [mul_comm, ← h3]; rfl
  have h2 := congrArg (MvPolynomial.aeval x : MvPolynomial (Fin n) R →ₐ[R] R).toRingHom h1
  rw [map_mul, map_bsum, map_bsum, map_prod] at h2
  simpa using h2

/-- The product of the quantum weights of all colours is one. -/
theorem prod_weights (q : Rˣ) : ∏ i : Fin n, ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Rˣ) : R) = 1 := by
  have h0 : ∀ (f : Fin n → ℤ) (s : Finset (Fin n)), ∏ i ∈ s, q ^ f i = q ^ ∑ i ∈ s, f i := fun f s => by
    induction s using Finset.cons_induction with
    | empty => simp
    | cons a s ha ih => rw [prod_cons, sum_cons, ih, zpow_add]
  rw [← Units.coe_prod, h0]
  have h : ∑ i : Fin n, ((n : ℤ) - 1 - 2 * (i : ℕ)) = 0 := by
    have h1 : ∑ i : Fin n, ((n : ℤ) - 1 - 2 * (i : ℕ)) = ∑ i : Fin n, -((n : ℤ) - 1 - 2 * (i : ℕ)) := by
      rw [← Equiv.sum_comp Fin.revPerm]
      refine sum_congr rfl fun i _ => ?_
      rw [Fin.revPerm_apply, Fin.val_rev]; have := i.2; omega
    rw [sum_neg_distrib] at h1; omega
  rw [h, zpow_zero, Units.val_one]

/-- **The column rule for the quantum trace.** Full columns, those with `n` cells, do not change the quantum dimension of a shape. -/
theorem bsum_column_weights {μ ν : YoungDiagram} (hν : ν.rowLen n = 0) (hμ : μ.rowLen n = 0) (h : ∀ i < n, ν.rowLen i = μ.rowLen i + 1)
    (q : Rˣ) : bsum ν n (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Rˣ) : R)) =
      bsum μ n (fun i : Fin n => ((q ^ ((n : ℤ) - 1 - 2 * (i : ℕ)) : Rˣ) : R)) := by
  rw [bsum_column hν hμ h, prod_weights, one_mul]

end Column

end QOU.AlgebraicSubstrate.OqMat.WordTower
