import BraidKnotOctonion.WenzlPath.OrthogonalForm
import BraidKnotOctonion.WenzlPath.MarkovTraceWeights

/-!
# Positive traces on the Hecke algebra (Wenzl 1988, §2 and the proof of Theorem 3.6)

Let `L` be a commutative star-ordered ring, for example `ℂ`, and `q` a selfadjoint unit. The Hecke
algebra `H_{n+1}(q)` has a conjugate-linear involution `x ↦ x⋆` that fixes the generators (`hstar`), so
the projections `e_i` are selfadjoint. If the square roots in the orthogonal form are selfadjoint and
even, the tableaux are an orthonormal basis and `π_λ(x⋆)` is the adjoint of `π_λ(x)`
(`tabRep_hstar`). For a trace with weights `W` this gives:

* `tr(x x⋆) ≥ 0` for all `x` if and only if all `W_λ ≥ 0` (`nonneg_iff_weight`);
* if all `W_λ ≥ 0`, then `tr(x x⋆) = 0` if and only if `π_λ(x) = 0` for all `λ` with `W_λ ≠ 0`
  (`null_iff`).
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit QOU.SchurWeyl.HeckeSpecialization
open QOU.SchurWeyl.GenericParameter QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.SemisimpleCriterion
open QOU.Mathlib (partitionShape)

/-! ## Vectors with contents -/

section

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ} (hqi : q * qi = 1) (hN : Regular q (n + 1))

include hqi hN

/-- In any representation, `p_T` is the projection to the joint eigenvectors with the contents of
`T`. -/
theorem pathIdem_apply_of_contents {V : Type*} [AddCommGroup V] [Module R V]
    (ρ : Hecke R q qi n →ₐ[R] Module.End R V) (S : Tab n) (v : V)
    (hv : ∀ k ≤ n, ρ (jm q qi n k) v = num q qi (S.content k) • v) (T : Tab n) :
    ρ (pathIdem q qi T) v = if S = T then v else 0 := by
  have h0 : ∀ U, S ≠ U → ρ (pathIdem q qi U) v = 0 := fun U hU => by
    obtain ⟨k, hk, h1, h2⟩ := Tab.exists_content_ne hU
    have e1 := LinearMap.congr_fun (congrArg ρ (pathIdem_mul_jm hqi hN U hk)) v
    rw [map_mul, Module.End.mul_apply, hv k hk, map_smul, map_smul, LinearMap.smul_apply] at e1
    rw [← sub_eq_zero, ← sub_smul] at e1
    exact ((isUnit_num_sub' hqi hN h1 h2).smul_eq_zero).1 e1
  split_ifs with h
  · subst h
    have e1 := LinearMap.congr_fun (congrArg ρ (sum_pathIdem (n := n) hqi hN)) v
    rw [map_sum, map_one, LinearMap.sum_apply, Module.End.one_apply,
      sum_eq_single S (fun U _ hU => h0 U hU.symm) fun h => absurd (mem_univ S) h] at e1
    exact e1
  · exact h0 T h

end

section

variable {R : Type*} [CommRing R] {u : Rˣ} {m : ℕ} (hg : GenericUnits (u : R))

include hg

theorem isUnit_sub_inv : IsUnit ((u : R) - ((u⁻¹ : Rˣ) : R)) := by
  have h := (WenzlRingTransfer.isUnit_one_sub_pow hg two_pos).neg.mul u⁻¹.isUnit
  have e : -(1 - (u : R) ^ 2) * ((u⁻¹ : Rˣ) : R) = u - ((u⁻¹ : Rˣ) : R) := by
    linear_combination (u : R) * u.mul_inv
  rwa [e] at h

/-- The trace of `π_λ` has the weight vector `δ_λ`. -/
theorem trace_tabRep_pathIdem {D : SeminormalScalars R} (G : Good u m D) (hq : D.q = u)
    (hqi : D.qi = ((u⁻¹ : Rˣ) : R)) (lam : Nat.Partition (m + 1)) (T : Tab m) :
    LinearMap.trace R _ (tabRep G (partitionShape lam) (pathIdem D.q D.qi T))
      = if lam = T.1 then 1 else 0 := by
  have hq1 : D.q * D.qi = 1 := by rw [hq, hqi]; exact u.mul_inv
  have hg' : GenericUnits D.q := by rwa [hq]
  have hN := regular_of_genericUnits hg' (m + 1)
  have hu : IsUnit (D.q - D.qi) := by rw [hq, hqi]; exact isUnit_sub_inv hg
  let E := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam)
  have key : ∀ S : QOU.Mathlib.StandardYoungTableau (partitionShape lam),
      tabRep G (partitionShape lam) (pathIdem D.q D.qi T) (Pi.single (E S) 1)
        = if (⟨lam, S⟩ : Tab m) = T then Pi.single (E S) 1 else 0 := fun S => by
    refine pathIdem_apply_of_contents hq1 hN _ ⟨lam, S⟩ _ (fun k hk => ?_) T
    apply (hu.smul_left_cancel).1
    have h1 := congrArg (fun x => tabRep G (partitionShape lam) x (Pi.single (E S) (1 : R)))
      (qJM_eq (R := R) D.q D.qi hq1 m k)
    simp only [map_add, map_one, map_smul, LinearMap.add_apply, Module.End.one_apply,
      LinearMap.smul_apply] at h1
    have h2 : tabRep G (partitionShape lam) (qJM R D.q D.qi m k) (Pi.single (E S) (1 : R))
        = qpow2 u (Tab.content (⟨lam, S⟩ : Tab m) k) • Pi.single (E S) 1 := by
      funext U
      rw [tabRep_qJM G _ k (Nat.lt_succ_of_le hk), Pi.smul_apply, smul_eq_mul]
      by_cases hU : U = E S
      · subst hU; rfl
      · rw [Pi.single_eq_of_ne hU, mul_zero, mul_zero]
    rw [h2] at h1
    have h3 : (D.q - D.qi) * num D.q D.qi (Tab.content (⟨lam, S⟩ : Tab m) k)
        = qpow2 u (Tab.content (⟨lam, S⟩ : Tab m) k) - 1 := by
      rw [hq, hqi]; exact sub_mul_num u _
    rw [smul_smul, h3, sub_smul (qpow2 _ _), one_smul]
    exact (eq_sub_of_add_eq' h1.symm)
  rw [trace_eq_sum_apply, ← E.sum_comp]
  have h4 : ∀ S : QOU.Mathlib.StandardYoungTableau (partitionShape lam),
      tabRep G (partitionShape lam) (pathIdem D.q D.qi T) (Pi.single (E S) 1) (E S)
      = if (⟨lam, S⟩ : Tab m) = T then 1 else 0 := fun S => by
    rw [key]
    split_ifs
    · exact Pi.single_eq_same _ _
    · rfl
  simp only [h4]
  obtain ⟨mu, T⟩ := T
  by_cases h : lam = mu
  · subst h
    rw [if_pos rfl, sum_eq_single T]
    · rw [if_pos rfl]
    · exact fun S _ hS => if_neg fun e => hS (by simpa using e)
    · exact fun h => absurd (mem_univ T) h
  · rw [if_neg h]
    exact sum_eq_zero fun S _ => if_neg fun e => h (congrArg Sigma.fst e)

end

/-! ## The involution -/

section Star

variable {L : Type*} [CommRing L] [StarRing L] {q qi : L} (hs : star q = q) (hsi : star qi = qi)
  (n : ℕ)

/-- The conjugate-linear involution as a map to the opposite algebra. -/
noncomputable def hstarOp :
    Hecke L (starRingEnd L q) (starRingEnd L qi) n →ₐ[L] (Hecke L q qi n)ᵐᵒᵖ :=
  Hecke.lift L _ _ n (fun i => MulOpposite.op (Hecke.σ L q qi n i))
    (fun i => by
      have h := congrArg MulOpposite.op (Hecke.σ_quadratic L q qi n i)
      rw [show starRingEnd L q = q from hs, show starRingEnd L qi = qi from hsi]
      simpa using h)
    (fun i hi => by
      have h := congrArg MulOpposite.op (Hecke.σ_braid L q qi n i hi)
      simpa only [MulOpposite.op_mul, mul_assoc] using h)
    (fun i j hij => (congrArg MulOpposite.op (Hecke.σ_commute L q qi n i j hij)).symm)

/-- **The conjugate-linear involution `x ↦ x⋆`** of the Hecke algebra that fixes the generators. -/
noncomputable def hstar (x : Hecke L q qi n) : Hecke L q qi n :=
  (hstarOp hs hsi n (heckeMap (starRingEnd L) q qi n x)).unop

theorem hstar_add (x y : Hecke L q qi n) :
    hstar hs hsi n (x + y) = hstar hs hsi n x + hstar hs hsi n y := by
  simp only [hstar, map_add, MulOpposite.unop_add]

theorem hstar_mul (x y : Hecke L q qi n) :
    hstar hs hsi n (x * y) = hstar hs hsi n y * hstar hs hsi n x := by
  simp only [hstar, map_mul, MulOpposite.unop_mul]

theorem hstar_one : hstar hs hsi n (1 : Hecke L q qi n) = 1 := by
  simp only [hstar, map_one, MulOpposite.unop_one]

theorem hstar_smul (r : L) (x : Hecke L q qi n) :
    hstar hs hsi n (r • x) = star r • hstar hs hsi n x := by
  simp only [hstar, heckeMap_smul, map_smul, MulOpposite.unop_smul]
  rfl

theorem hstar_σ (i : Fin n) : hstar hs hsi n (Hecke.σ L q qi n i) = Hecke.σ L q qi n i := by
  rw [hstar, heckeMap_σ, hstarOp, Hecke.lift_σ, MulOpposite.unop_op]

theorem hstar_sum {ι : Type*} (s : Finset ι) (f : ι → Hecke L q qi n) :
    hstar hs hsi n (∑ i ∈ s, f i) = ∑ i ∈ s, hstar hs hsi n (f i) := by
  exact map_sum (AddMonoidHom.mk' (hstar hs hsi n) (hstar_add hs hsi n)) f s

theorem hstar_jm : ∀ k, hstar hs hsi n (jm q qi n k) = jm q qi n k
  | 0 => by simp only [jm, hstar, map_zero, MulOpposite.unop_zero]
  | k + 1 => by
    simp only [jm]
    split_ifs with h
    · rw [hstar_add, hstar_mul, hstar_mul, hstar_σ, hstar_jm k, mul_assoc]
    · exact hstar_jm k

include hs hsi in
theorem star_num (d : ℤ) : star (num q qi d) = num q qi d := by
  have h := map_num (starRingEnd L) q qi d
  rwa [show starRingEnd L q = q from hs, show starRingEnd L qi = qi from hsi] at h

variable {n}

/-- The path idempotents are selfadjoint. -/
theorem hstar_pathIdem (hqi : q * qi = 1) (hN : Regular q (n + 1)) (T : Tab n) :
    hstar hs hsi n (pathIdem q qi T) = pathIdem q qi T := by
  have h1 : ∀ (S : Tab n), ∀ k ≤ n, jm q qi n k * hstar hs hsi n (pathIdem q qi S)
      = num q qi (S.content k) • hstar hs hsi n (pathIdem q qi S) := fun S k hk => by
    have h := congrArg (hstar hs hsi n) (pathIdem_mul_jm hqi hN S hk)
    rwa [hstar_mul, hstar_smul, hstar_jm, star_num hs hsi] at h
  have h2 : ∀ S : Tab n, S ≠ T → pathIdem q qi T * hstar hs hsi n (pathIdem q qi S) = 0 := by
    intro S hS
    obtain ⟨k, hk, h3, h4⟩ := Tab.exists_content_ne hS
    have e := congrArg (· * hstar hs hsi n (pathIdem q qi S)) (pathIdem_mul_jm hqi hN T hk)
    (try simp only at e)
    rw [mul_assoc, h1 S k hk, mul_smul_comm, smul_mul_assoc, ← sub_eq_zero, ← sub_smul] at e
    exact ((isUnit_num_sub' hqi hN h3 h4).smul_eq_zero).1 e
  have h5 : ∀ S : Tab n, S ≠ T → pathIdem q qi S * hstar hs hsi n (pathIdem q qi T) = 0 := by
    intro S hS
    obtain ⟨k, hk, h3, h4⟩ := Tab.exists_content_ne hS
    have e := congrArg (· * hstar hs hsi n (pathIdem q qi T)) (pathIdem_mul_jm hqi hN S hk)
    (try simp only at e)
    rw [mul_assoc, h1 T k hk, mul_smul_comm, smul_mul_assoc, eq_comm, ← sub_eq_zero, ← sub_smul] at e
    exact ((isUnit_num_sub' hqi hN h3 h4).smul_eq_zero).1 e
  have e1 : pathIdem q qi T * hstar hs hsi n (pathIdem q qi T) = pathIdem q qi T := by
    have h := congrArg (fun x => pathIdem q qi T * hstar hs hsi n x) (sum_pathIdem (n := n) hqi hN)
    simp only [hstar_sum, mul_sum, hstar_one, mul_one] at h
    rwa [sum_eq_single T (fun S _ hS => h2 S hS) fun h => absurd (mem_univ T) h] at h
  have e2 : pathIdem q qi T * hstar hs hsi n (pathIdem q qi T)
      = hstar hs hsi n (pathIdem q qi T) := by
    have h := congrArg (fun x => x * hstar hs hsi n (pathIdem q qi T)) (sum_pathIdem (n := n) hqi hN)
    simp only [sum_mul, one_mul] at h
    rwa [sum_eq_single T (fun S _ hS => h5 S hS) fun h => absurd (mem_univ T) h] at h
  exact e2.symm.trans e1

end Star

/-! ## The orthogonal form is a star representation -/

section Form

variable {L : Type*} [CommRing L] [StarRing L] {u : Lˣ} {m : ℕ}

/-- The form for which the tableaux are orthonormal. -/
def form {ι : Type*} [Fintype ι] (v w : ι → L) : L := ∑ T, v T * star (w T)

variable (hs : star (u : L) = u) (hsi : star ((u⁻¹ : Lˣ) : L) = ((u⁻¹ : Lˣ) : L))
  {s : ℤ → L} (hs1 : ∀ d, star (s d) = s d) (hs2 : ∀ d, s (-d) = s d)

include hs hsi in
theorem star_aR (h : SeparatedUpTo u (m + 1)) {x : ℤ} (hx : x ≠ 0) (hb : x.natAbs ≤ m) :
    star (aR u (fun x => Ring.inverse (qpow2 u x - 1)) x)
      = aR u (fun x => Ring.inverse (qpow2 u x - 1)) x := by
  have h2 : ∀ {y : L}, IsUnit y → star y = y → star (Ring.inverse y) = Ring.inverse y := by
    intro y hy e
    have h := WenzlRingTransfer.map_inverse_of_isUnit (starRingEnd L) hy
    change star _ = Ring.inverse (star y) at h
    rwa [e] at h
  have hq : ∀ d : ℤ, star (num (u : L) ((u⁻¹ : Lˣ) : L) d) = num (u : L) ((u⁻¹ : Lˣ) : L) d :=
    star_num hs hsi
  have hr := SeparatedUpTo.regular h
  rw [aR_eq_coeff h hx hb, coeff]
  simp only [star_sub, star_mul', star_add, hs, hsi, hq]
  rw [h2 (isUnit_num (Units.mul_inv u) hr (by omega) (by omega)) (hq _), h2 ?_ (by
    rw [star_add, star_one, star_pow, hs])]
  simpa [Finset.sum_range_succ] using hr 2 (by omega) (by omega)

include hs hsi hs1 hs2 in
/-- The generators are symmetric in the orthogonal form. -/
theorem form_gen (h : SeparatedUpTo u (m + 1)) (μ : YoungDiagram) (i : Fin m)
    (v w : SeminormalGeneral.SYT μ (m + 1) → L) :
    form (genLin (wenzlScalars u s) μ m i v) w = form v (genLin (wenzlScalars u s) μ m i w) := by
  have hij : ((i.succ : Fin (m + 1)) : ℕ) = (i.castSucc : Fin (m + 1)) + 1 := by simp
  have hne : i.castSucc ≠ i.succ := fun h => by rw [h] at hij; omega
  have hc : ∀ x, (wenzlScalars u s).c (-x) = (wenzlScalars u s).c x := fun x => by
    change -((u + ((u⁻¹ : Lˣ) : L)) * s (- -x)) = -((u + ((u⁻¹ : Lˣ) : L)) * s (-x))
    rw [hs2]
  have hc' : ∀ x, star ((wenzlScalars u s).c x) = (wenzlScalars u s).c x := fun x => by
    change star (-((u + ((u⁻¹ : Lˣ) : L)) * s (-x))) = -((u + ((u⁻¹ : Lˣ) : L)) * s (-x))
    rw [star_neg, star_mul', star_add, hs, hsi, hs1]
  have hrho : ∀ p : Filling μ (m + 1), rho (p ∘ Equiv.swap i.castSucc i.succ) i.castSucc i.succ
      = -rho p i.castSucc i.succ := by
    intro p; rw [rho_comp, Equiv.swap_apply_left, Equiv.swap_apply_right]; unfold rho; ring
  have hss : ∀ p : Filling μ (m + 1), (p ∘ Equiv.swap i.castSucc i.succ) ∘ Equiv.swap i.castSucc i.succ
      = p := fun p => comp_swap_swap p _ _
  simp only [form, genLin_apply, gen]
  simp only [add_mul, star_add, mul_add, sum_add_distrib]
  congr 1
  · refine sum_congr rfl fun T _ => ?_
    have ha : star ((wenzlScalars u s).a (rho T.1 i.castSucc i.succ))
        = (wenzlScalars u s).a (rho T.1 i.castSucc i.succ) :=
      star_aR hs hsi h (T.2.rho_ne_zero hij) (T.2.natAbs_rho_le le_rfl _ _)
    rw [star_mul', ha]; ring
  · rw [← sum_filter_add_sum_filter_not univ (fun T : SeminormalGeneral.SYT μ (m + 1) =>
      IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ)),
      ← sum_filter_add_sum_filter_not (univ : Finset (SeminormalGeneral.SYT μ (m + 1)))
        (fun T => IsStd μ (m + 1) (T.1 ∘ Equiv.swap i.castSucc i.succ)) (fun T => v T * _)]
    congr 1
    · refine sum_bij' (fun T hT => ⟨_, (mem_filter.1 hT).2⟩) (fun T hT => ⟨_, (mem_filter.1 hT).2⟩)
        (fun T hT => mem_filter.2 ⟨mem_univ _, by
          change IsStd μ (m + 1) ((T.1 ∘ _) ∘ _); rw [hss]; exact T.2⟩)
        (fun T hT => mem_filter.2 ⟨mem_univ _, by
          change IsStd μ (m + 1) ((T.1 ∘ _) ∘ _); rw [hss]; exact T.2⟩)
        (fun T hT => Subtype.ext (hss _)) (fun T hT => Subtype.ext (hss _)) fun T hT => ?_
      have h1 := (mem_filter.1 hT).2
      have h2 : IsStd μ (m + 1) ((T.1 ∘ Equiv.swap i.castSucc i.succ)
          ∘ Equiv.swap i.castSucc i.succ) := by rw [hss]; exact T.2
      rw [dif_pos h1, dif_pos h2]
      have e : (⟨_, h2⟩ : SeminormalGeneral.SYT μ (m + 1)) = T := Subtype.ext (hss _)
      simp only [e, hrho, neg_neg, star_mul', hc, hc']
      ring
    · rw [sum_eq_zero, sum_eq_zero]
      · intro T hT
        rw [dif_neg (mem_filter.1 hT).2, star_zero, mul_zero]
      · intro T hT
        rw [dif_neg (mem_filter.1 hT).2, zero_mul]

include hs1 hs2 in
/-- **`π_λ(x⋆)` is the adjoint of `π_λ(x)`.** -/
theorem tabRep_hstar (h : SeparatedUpTo u (m + 1)) (hc : Couplings u m s) (μ : YoungDiagram)
    (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) : ∀ v w : SeminormalGeneral.SYT μ (m + 1) → L,
    form (tabRep (good_wenzlScalars h hc) μ x v) w
      = form v (tabRep (good_wenzlScalars h hc) μ (hstar hs hsi m x) w) := by
  have h1 : ∀ v w : SeminormalGeneral.SYT μ (m + 1) → L, ∀ r : L,
      form (r • v) w = form v (star r • w) := fun v w r => by
    simp only [form, Pi.smul_apply, smul_eq_mul, star_mul', star_star]
    exact sum_congr rfl fun T _ => by ring
  obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective L
    (HeckeRel L (u : L) ((u⁻¹ : Lˣ) : L) m) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
    intro v w
    have e : RingQuot.mkAlgHom L (HeckeRel L (u : L) ((u⁻¹ : Lˣ) : L) m) (algebraMap L _ r)
        = r • (1 : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :=
      (AlgHom.commutes _ r).trans (Algebra.algebraMap_eq_smul_one r)
    rw [e, hstar_smul, hstar_one]
    erw [map_smul, map_smul, map_one]
    exact h1 v w r
  | grade1 i =>
    intro v w
    have e : RingQuot.mkAlgHom L (HeckeRel L (u : L) ((u⁻¹ : Lˣ) : L) m) (FreeAlgebra.ι L i)
        = Hecke.σ L (u : L) ((u⁻¹ : Lˣ) : L) m i := rfl
    rw [e, hstar_σ]
    have e2 : tabRep (good_wenzlScalars h hc) μ (Hecke.σ L (u : L) ((u⁻¹ : Lˣ) : L) m i)
        = genLin (wenzlScalars u s) μ m i := tabRep_σ (good_wenzlScalars h hc) μ i
    rw [e2]
    exact form_gen hs hsi hs1 hs2 h μ i v w
  | mul a b ha hb =>
    intro v w
    rw [map_mul]; erw [hstar_mul]
    erw [map_mul, map_mul]
    rw [Module.End.mul_apply, Module.End.mul_apply]
    exact (ha _ w).trans (hb v _)
  | add a b ha hb =>
    intro v w
    rw [map_add]; erw [hstar_add]
    erw [map_add, map_add]
    have e1 : ∀ a b c : SeminormalGeneral.SYT μ (m + 1) → L, form (a + b) c = form a c + form b c :=
      fun a b c => by simp only [form, Pi.add_apply, add_mul, sum_add_distrib]
    have e2 : ∀ a b c : SeminormalGeneral.SYT μ (m + 1) → L, form c (a + b) = form c a + form c b :=
      fun a b c => by simp only [form, Pi.add_apply, star_add, mul_add, sum_add_distrib]
    rw [LinearMap.add_apply, LinearMap.add_apply, e1, e2]
    exact congrArg₂ (· + ·) (ha v w) (hb v w)

end Form

/-! ## Positivity of a trace -/

section Trace

variable {L : Type*} [CommRing L] [StarRing L] {u : Lˣ} {m : ℕ}
  (hs : star (u : L) = u) (hsi : star ((u⁻¹ : Lˣ) : L) = ((u⁻¹ : Lˣ) : L))
  {s : ℤ → L} (hs1 : ∀ d, star (s d) = s d) (hs2 : ∀ d, s (-d) = s d)
  (hg : GenericUnits (u : L)) (hc : Couplings u m s)

omit [StarRing L] in
theorem separated_of_genericUnits (hg : GenericUnits (u : L)) (N : ℕ) : SeparatedUpTo u N := by
  intro x hx _
  have h := (hg (2 * x) (by omega)).neg
  rw [neg_sub, rzpow_eq_units u.isUnit, IsUnit.unit_of_val_units] at h
  exact h

variable (s) in
/-- The entries of `π_λ(x)` in the orthonormal basis. -/
noncomputable def entry (h : SeparatedUpTo u (m + 1)) (hc : Couplings u m s) (μ : YoungDiagram)
    (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) (U T : SeminormalGeneral.SYT μ (m + 1)) : L :=
  tabRep (good_wenzlScalars h hc) μ x (Pi.single T 1) U

theorem form_single {ι : Type*} [Fintype ι] [DecidableEq ι] (v : ι → L) (T : ι) :
    form v (Pi.single T 1) = v T := by
  rw [form, sum_eq_single T]
  · rw [Pi.single_eq_same, star_one, mul_one]
  · intro U _ hU
    rw [Pi.single_eq_of_ne hU, star_zero, mul_zero]
  · exact fun h => absurd (mem_univ T) h

include hs hsi hs1 hs2 in
theorem entry_hstar (h : SeparatedUpTo u (m + 1)) (μ : YoungDiagram)
    (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) (U T : SeminormalGeneral.SYT μ (m + 1)) :
    entry s h hc μ (hstar hs hsi m x) U T = star (entry s h hc μ x T U) := by
  have h1 := tabRep_hstar hs hsi hs1 hs2 h hc μ x (Pi.single U 1) (Pi.single T 1)
  rw [form_single] at h1
  have h2 : ∀ v : SeminormalGeneral.SYT μ (m + 1) → L, form (Pi.single U 1) v = star (v U) := by
    intro v
    rw [form, sum_eq_single U]
    · rw [Pi.single_eq_same, one_mul]
    · intro U' _ hU
      rw [Pi.single_eq_of_ne hU, zero_mul]
    · exact fun h => absurd (mem_univ U) h
  rw [h2] at h1
  rw [entry, entry, h1, star_star]

omit [StarRing L] in
theorem entry_mul (h : SeparatedUpTo u (m + 1)) (μ : YoungDiagram)
    (x y : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) (U T : SeminormalGeneral.SYT μ (m + 1)) :
    entry s h hc μ (x * y) U T = ∑ V, entry s h hc μ x U V * entry s h hc μ y V T := by
  have e : ∀ v : SeminormalGeneral.SYT μ (m + 1) → L, v = ∑ V, v V • Pi.single V (1 : L) := by
    intro v
    funext W
    rw [Finset.sum_apply, sum_eq_single W]
    · rw [Pi.smul_apply, Pi.single_eq_same, smul_eq_mul, mul_one]
    · intro V _ hV
      rw [Pi.smul_apply, Pi.single_eq_of_ne hV.symm, smul_zero]
    · exact fun h => absurd (mem_univ W) h
  simp only [entry]
  erw [map_mul]; rw [Module.End.mul_apply]
  conv_lhs => rw [e (tabRep (good_wenzlScalars h hc) μ y (Pi.single T 1)), map_sum]
  rw [Finset.sum_apply]
  exact sum_congr rfl fun V _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

include hs hsi hs1 hs2 in
/-- **`tr(x x⋆) = ∑_λ W_λ ∑ |π_λ(x)_{UV}|²`** for the trace with weights `W`. -/
theorem trace_mul_hstar (hg : GenericUnits (u : L)) (h : SeparatedUpTo u (m + 1))
    {φ : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m →ₗ[L] L} (hφ : ∀ x y, φ (x * y) = φ (y * x))
    {W : YoungDiagram → L} (hW : ∀ T : Tab m, φ (pathIdem (u : L) ((u⁻¹ : Lˣ) : L) T)
      = W (partitionShape T.1)) (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    φ (x * hstar hs hsi m x) = ∑ lam : Nat.Partition (m + 1), ∑ U, ∑ V,
      W (partitionShape lam) * (entry s h hc (partitionShape lam) x U V
        * star (entry s h hc (partitionShape lam) x U V)) := by
  have hN := regular_of_genericUnits hg (m + 1)
  have hq1 : (u : L) * ((u⁻¹ : Lˣ) : L) = 1 := u.mul_inv
  let G := good_wenzlScalars h hc
  let ψ : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m →ₗ[L] L := ∑ lam : Nat.Partition (m + 1),
    W (partitionShape lam) • (LinearMap.trace L _ ∘ₗ (tabRep G (partitionShape lam)).toLinearMap)
  have hψ : ∀ x, ψ x = ∑ lam : Nat.Partition (m + 1), W (partitionShape lam)
      * LinearMap.trace L _ (tabRep G (partitionShape lam) x) := fun x => by
    simp only [ψ]
    erw [LinearMap.sum_apply (M := Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) (M₂ := L)]
    rfl
  have e : φ = ψ := by
    refine trace_ext hq1 hN hφ (fun x y => ?_) fun T => ?_
    · rw [hψ, hψ]
      refine sum_congr rfl fun lam _ => congrArg _ ?_
      have h2 : ∀ x y, tabRep G (partitionShape lam) (x * y)
          = tabRep G (partitionShape lam) x * tabRep G (partitionShape lam) y :=
        map_mul (tabRep G (partitionShape lam))
      exact (congrArg _ (h2 x y)).trans ((LinearMap.trace_mul_comm L _ _).trans
        (congrArg _ (h2 y x)).symm)
    · rw [hW, hψ, sum_eq_single T.1]
      · have h1 := trace_tabRep_pathIdem hg G rfl rfl T.1 T
        rw [if_pos rfl] at h1
        exact (mul_one _).symm.trans (congrArg _ h1.symm)
      · intro lam _ hl
        have h1 := trace_tabRep_pathIdem hg G rfl rfl lam T
        rw [if_neg hl] at h1
        exact (congrArg _ h1).trans (mul_zero _)
      · exact fun h => absurd (mem_univ _) h
  rw [e, hψ]
  refine sum_congr rfl fun lam _ => ?_
  rw [trace_eq_sum_apply, mul_sum]
  refine sum_congr rfl fun U _ => ?_
  rw [← mul_sum]
  refine congrArg _ ((entry_mul hc h _ x _ U U).trans (sum_congr rfl fun V _ => ?_))
  rw [entry_hstar hs hsi hs1 hs2 hc h]

variable [PartialOrder L] [StarOrderedRing L]

include hs1 hs2 hc in
/-- **A trace is positive if and only if its weights are nonnegative.** -/
theorem nonneg_iff_weight (hg : GenericUnits (u : L))
    {φ : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m →ₗ[L] L} (hφ : ∀ x y, φ (x * y) = φ (y * x))
    {W : YoungDiagram → L} (hW : ∀ T : Tab m, φ (pathIdem (u : L) ((u⁻¹ : Lˣ) : L) T)
      = W (partitionShape T.1)) :
    (∀ x, 0 ≤ φ (x * hstar hs hsi m x)) ↔
      ∀ lam : Nat.Partition (m + 1), 0 ≤ W (partitionShape lam) := by
  have h := separated_of_genericUnits hg (m + 1)
  constructor
  · intro hp lam
    obtain ⟨T⟩ := QOU.SchurWeyl.HeckeSimpleModules.nonempty_syt (partitionShape lam)
    have hN := regular_of_genericUnits hg (m + 1)
    have h1 := hp (pathIdem (u : L) ((u⁻¹ : Lˣ) : L) (⟨lam, T⟩ : Tab m))
    rwa [hstar_pathIdem hs hsi u.mul_inv hN, pathIdem_mul_self u.mul_inv hN, hW] at h1
  · intro hp x
    rw [trace_mul_hstar hs hsi hs1 hs2 hc hg h hφ hW]
    refine sum_nonneg fun lam _ => sum_nonneg fun U _ => sum_nonneg fun V _ => ?_
    rw [← mul_assoc, mul_comm (W _)]
    exact star_right_conjugate_nonneg (hp lam) _

include hs1 hs2 in
/-- **The null space**: for nonnegative weights, `tr(x x⋆) = 0` if and only if `π_λ(x) = 0` for every
`λ` with `W_λ ≠ 0`. -/
theorem null_iff [NoZeroDivisors L] (hg : GenericUnits (u : L)) (h : SeparatedUpTo u (m + 1))
    {φ : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m →ₗ[L] L} (hφ : ∀ x y, φ (x * y) = φ (y * x))
    {W : YoungDiagram → L} (hW : ∀ T : Tab m, φ (pathIdem (u : L) ((u⁻¹ : Lˣ) : L) T)
      = W (partitionShape T.1)) (hp : ∀ lam : Nat.Partition (m + 1), 0 ≤ W (partitionShape lam))
    (x : Hecke L (u : L) ((u⁻¹ : Lˣ) : L) m) :
    φ (x * hstar hs hsi m x) = 0 ↔ ∀ lam : Nat.Partition (m + 1), W (partitionShape lam) ≠ 0 →
      tabRep (good_wenzlScalars h hc) (partitionShape lam) x = 0 := by
  have hnn : ∀ (lam : Nat.Partition (m + 1)) (z : L), 0 ≤ W (partitionShape lam) * (z * star z) :=
    fun lam z => by
      rw [← mul_assoc, mul_comm (W _)]
      exact star_right_conjugate_nonneg (hp lam) _
  rw [trace_mul_hstar hs hsi hs1 hs2 hc hg h hφ hW,
    sum_eq_zero_iff_of_nonneg fun lam _ => sum_nonneg fun U _ => sum_nonneg fun V _ => hnn _ _]
  refine ⟨fun h1 lam hl => ?_, fun h1 lam _ => ?_⟩
  · have h2 := (sum_eq_zero_iff_of_nonneg fun U _ => sum_nonneg fun V _ => hnn _ _).1
      (h1 lam (mem_univ _))
    refine LinearMap.pi_ext' fun V => LinearMap.ext_ring (funext fun U => ?_)
    have h3 := (sum_eq_zero_iff_of_nonneg fun V _ => hnn _ _).1 (h2 U (mem_univ _)) V (mem_univ _)
    rcases mul_eq_zero.1 ((mul_eq_zero.1 h3).resolve_left hl) with h4 | h4
    · exact h4
    · exact star_eq_zero.1 h4
  · by_cases hl : W (partitionShape lam) = 0
    · exact sum_eq_zero fun U _ => sum_eq_zero fun V _ => by rw [hl, zero_mul]
    · refine sum_eq_zero fun U _ => sum_eq_zero fun V _ => ?_
      have h2 : entry s h hc (partitionShape lam) x U V = 0 :=
        congrFun (LinearMap.congr_fun (h1 lam hl) (Pi.single V 1)) U
      rw [h2, zero_mul, mul_zero]

end Trace

end QOU.WenzlPath
