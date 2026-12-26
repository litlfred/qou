import QOU.Core.MilnorK.DegreeFiltration
import Mathlib.FieldTheory.PrimitiveElement

/-!
# FiniteExtension

**The kernel of `K₂(K) → K₂(F)` is torsion** for a finite separable extension `F/K` (via a primitive element and Milnor's exact sequence for `K₂(K(t))`).
-/

set_option autoImplicit false
open Polynomial nonZeroDivisors
namespace QOU.Core.MilnorK
variable {K : Type*} [Field K] {E : Type*} [Field E] [Algebra K[X] E] [IsFractionRing K[X] E]

theorem Big.ext' {d : ℕ} {π π' : Big K d} (h : π.poly = π'.poly) : π = π' := by
  cases π; cases π'; simp only at h; subst h; rfl

theorem Big.poly_eq {d d' : ℕ} (π : Big K d) (π' : Big K d') (h : π.poly ∣ π'.poly) : π.poly = π'.poly :=
  eq_of_monic_of_associated π.monic π'.monic (π.irr.associated_of_dvd π'.irr h)

variable (K E) in
/-- the elements which agree with the sum of the lifts of their residues in degree `d` -/
def good (d : ℕ) : AddSubgroup (MilnorK3 E) where
  carrier := {w | ∃ S : Finset (Big K d), ∀ T, S ⊆ T → (QuotientAddGroup.mk w : MilnorK3 E ⧸ lowDeg K E d) = ∑ π ∈ T, π.lift E (π.res w)}
  zero_mem' := ⟨∅, fun T _ => by simp only [map_zero, Finset.sum_const_zero]; rfl⟩
  add_mem' := by
    obtain ⟨dec⟩ : Nonempty (DecidableEq (Big K d)) := inferInstance
    rintro a b ⟨S, hS⟩ ⟨S', hS'⟩
    refine ⟨S ∪ S', fun T hT => ?_⟩
    rw [QuotientAddGroup.mk_add, hS T (Finset.union_subset_left hT), hS' T (Finset.union_subset_right hT), ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun π _ => by rw [map_add, map_add]
  neg_mem' := by
    rintro a ⟨S, hS⟩
    refine ⟨S, fun T hT => ?_⟩
    rw [QuotientAddGroup.mk_neg, hS T hT, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun π _ => by rw [map_neg, map_neg]

variable {d : ℕ}
theorem lowDeg_le_good : lowDeg K E d ≤ good K E d := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ ⟨p, q, r, hp, hq, hr, rfl⟩
  refine ⟨∅, fun T _ => ?_⟩
  rw [(QuotientAddGroup.eq_zero_iff _).2 (sym3_mem_lowDeg hp hq hr), Finset.sum_eq_zero]
  intro π _
  rw [π.res_units (π.not_dvd_small hp) (π.not_dvd_small hq) (π.not_dvd_small hr), map_zero]

theorem bss_good (π : Big K d) {g h : K[X]⁰} (dg : (g : K[X]).natDegree < d) (dh : (h : K[X]).natDegree < d) :
    sym3 (pu π.nz) (pu g) (pu h) ∈ good K E d := by
  refine ⟨{π}, fun T hT => ?_⟩
  rw [Finset.sum_eq_single_of_mem π (hT (Finset.mem_singleton_self π)),
    π.res_self (π.not_dvd_small dg) (π.not_dvd_small dh), π.lift_small dg dh _ _ (π.v_unit (π.not_dvd_small dg)).2 (π.v_unit (π.not_dvd_small dh)).2]
  intro π' _ hne
  rw [π'.res_units (Big.not_dvd_other hne) (π'.not_dvd_small dg) (π'.not_dvd_small dh), map_zero]

/-- small or big generators -/
def Gen (d : ℕ) (e : Eˣ) : Prop := (∃ g : K[X]⁰, (g : K[X]).natDegree < d ∧ e = pu g) ∨ ∃ π : Big K d, e = pu π.nz

theorem two_big (π π' : Big K d) (c : Eˣ) (h : ∀ g : K[X]⁰, (g : K[X]).natDegree < d → ∀ ϖ : Big K d, sym3 (pu ϖ.nz) (pu g) c ∈ good K E d) :
    sym3 (pu π.nz) (pu π'.nz) c ∈ good K E d := by
  let m : K[X]⁰ := ⟨-1, mem_nonZeroDivisors_of_ne_zero (neg_ne_zero.2 one_ne_zero)⟩
  have hm : (pu m : Eˣ) = -1 := Units.ext (by change algebraMap K[X] E (-1) = _; rw [map_neg, map_one]; rfl)
  have dm : (m : K[X]).natDegree < d := by change (-1 : K[X]).natDegree < d; rw [natDegree_neg, natDegree_one]; exact π.pos
  have self : ∀ ϖ : Big K d, sym3 (pu ϖ.nz) (pu ϖ.nz) c ∈ good K E d := fun ϖ => by
    rw [← mulR_sym2, sym2_self, ← hm]; exact h m dm ϖ
  by_cases e : π = π'
  · rw [← e]; exact self π
  have f0 : π.poly - π'.poly ≠ 0 := fun h0 => e (Big.ext' (sub_eq_zero.1 h0))
  let f : K[X]⁰ := ⟨π.poly - π'.poly, mem_nonZeroDivisors_of_ne_zero f0⟩
  have df : (f : K[X]).natDegree < d := by
    have hd : π.poly.degree = π'.poly.degree := by rw [degree_eq_natDegree π.monic.ne_zero, degree_eq_natDegree π'.monic.ne_zero, π.deg, π'.deg]
    have := degree_sub_lt hd π.monic.ne_zero (π.monic.trans π'.monic.symm)
    exact (natDegree_lt_natDegree f0 this).trans_eq π.deg
  have st : ((pu f * (pu π.nz)⁻¹ : Eˣ) : E) + (pu π'.nz * (pu π.nz)⁻¹ : Eˣ) = 1 := by
    have : ((pu f : Eˣ) : E) + (pu π'.nz : Eˣ) = (pu π.nz : Eˣ) := by
      change algebraMap K[X] E (π.poly - π'.poly) + algebraMap K[X] E π'.poly = algebraMap K[X] E π.poly
      rw [← map_add, sub_add_cancel]
    rw [Units.val_mul, Units.val_mul, ← add_mul, this, Units.mul_inv]
  have r := sym2_steinberg st
  rw [sym2_mul_left, sym2_mul_right, sym2_mul_right, sym2_inv_left, sym2_inv_left, sym2_inv_right, sym2_inv_right] at r
  have r' : sym2 (pu π.nz : Eˣ) (pu π'.nz) = -sym2 (pu π'.nz) (pu f) + sym2 (pu π.nz) (pu f) + sym2 (pu π.nz) (pu π.nz) := by
    rw [← sym2_skew, ← sub_eq_zero, sym2_skew (pu π.nz) (pu f), ← neg_eq_zero, ← r]; abel
  rw [← mulR_sym2, r', map_add, map_add, map_neg]
  exact add_mem (add_mem (neg_mem (h f df π')) (h f df π)) (self π)

theorem gen_good {a b c : Eˣ} (ha : Gen (K := K) d a) (hb : Gen (K := K) d b) (hc : Gen (K := K) d c) : sym3 a b c ∈ good K E d := by
  have bbs : ∀ (π π' : Big K d) (g : K[X]⁰), (g : K[X]).natDegree < d → sym3 (pu π.nz) (pu π'.nz) (pu g) ∈ good K E d :=
    fun π π' g dg => two_big π π' _ fun h dh ϖ => bss_good ϖ dh dg
  rcases ha with ⟨f, df, rfl⟩ | ⟨π, rfl⟩ <;> rcases hb with ⟨g, dg, rfl⟩ | ⟨π', rfl⟩ <;> rcases hc with ⟨h, dh, rfl⟩ | ⟨π'', rfl⟩
  · exact lowDeg_le_good (sym3_mem_lowDeg df dg dh)
  · rw [sym3_swap_right, sym3_swap_left, neg_neg]; exact bss_good _ df dg
  · rw [sym3_swap_left]; exact neg_mem (bss_good _ df dh)
  · rw [sym3_swap_left, sym3_swap_right, neg_neg]; exact bbs _ _ _ df
  · exact bss_good _ dg dh
  · rw [sym3_swap_right]; exact neg_mem (bbs _ _ _ dg)
  · exact bbs _ _ _ dh
  · refine two_big π π' _ fun g dg ϖ => ?_
    rw [sym3_swap_right]; exact neg_mem (bbs _ _ _ dg)

theorem mem_closure_gen (hd : 0 < d) (p : K[X]⁰) (hp : (p : K[X]).natDegree < d + 1) : (pu p : Eˣ) ∈ Subgroup.closure {e | Gen (K := K) d e} := by
  have small : ∀ g : K[X]⁰, (g : K[X]).natDegree < d → (pu g : Eˣ) ∈ Subgroup.closure {e | Gen (K := K) d e} :=
    fun g hg => Subgroup.subset_closure (Or.inl ⟨g, hg, rfl⟩)
  rcases (Nat.lt_succ_iff.1 hp).lt_or_eq with h | h
  · exact small p h
  have p0 := nonZeroDivisors.ne_zero p.2
  by_cases hi : Irreducible (p : K[X])
  · let c : K[X]⁰ := ⟨C (p : K[X]).leadingCoeff, mem_nonZeroDivisors_of_ne_zero (C_ne_zero.2 (leadingCoeff_ne_zero.2 p0))⟩
    let π : Big K d := ⟨p * C (p : K[X]).leadingCoeff⁻¹, monic_mul_leadingCoeff_inv p0,
      (irreducible_mul_leadingCoeff_inv).2 hi, by rw [natDegree_mul_leadingCoeff_inv _ p0, h]⟩
    have e : p = π.nz * c := Subtype.ext (by
      change (p : K[X]) = p * C (p : K[X]).leadingCoeff⁻¹ * C (p : K[X]).leadingCoeff
      rw [mul_assoc, ← C_mul, inv_mul_cancel₀ (leadingCoeff_ne_zero.2 p0), C_1, mul_one])
    rw [e, pu_mul]
    exact mul_mem (Subgroup.subset_closure (Or.inr ⟨π, rfl⟩)) (small c (by change (C _).natDegree < d; rwa [natDegree_C]))
  · have nu : ¬ IsUnit (p : K[X]) := fun hu => by rw [natDegree_eq_zero_of_isUnit hu] at h; omega
    rw [irreducible_iff, not_and] at hi
    have := hi nu
    push_neg at this
    obtain ⟨a, b, hab, ha, hb⟩ := this
    have a0 : a ≠ 0 := by rintro rfl; rw [zero_mul] at hab; exact p0 hab
    have b0 : b ≠ 0 := by rintro rfl; rw [mul_zero] at hab; exact p0 hab
    have da : 0 < a.natDegree := Nat.pos_of_ne_zero fun h0 => ha (isUnit_iff_degree_eq_zero.2 (by rw [degree_eq_natDegree a0, h0]; rfl))
    have db : 0 < b.natDegree := Nat.pos_of_ne_zero fun h0 => hb (isUnit_iff_degree_eq_zero.2 (by rw [degree_eq_natDegree b0, h0]; rfl))
    have hs : a.natDegree + b.natDegree = d := by rw [← natDegree_mul a0 b0, ← hab, h]
    have e : p = ⟨a, mem_nonZeroDivisors_of_ne_zero a0⟩ * ⟨b, mem_nonZeroDivisors_of_ne_zero b0⟩ := Subtype.ext hab
    rw [e, pu_mul]
    exact mul_mem (small _ (by change a.natDegree < d; omega)) (small _ (by change b.natDegree < d; omega))

theorem lowDeg_succ_le (hd : 0 < d) : lowDeg K E (d + 1) ≤ good K E d := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ ⟨p, q, r, hp, hq, hr, rfl⟩
  have s1 : ∀ b c : Eˣ, (∀ a, Gen (K := K) d a → sym3 a b c ∈ good K E d) → ∀ a ∈ Subgroup.closure {e | Gen (K := K) d e}, sym3 a b c ∈ good K E d := by
    intro b c H a ha
    induction ha using Subgroup.closure_induction with
    | mem x hx => exact H x hx
    | one => rw [← mulR_sym2, sym2_one_left, map_zero]; exact zero_mem _
    | mul x y _ _ hx hy => rw [sym3_mul_left]; exact add_mem hx hy
    | inv x _ hx => rw [sym3_inv_left]; exact neg_mem hx
  have s2 : ∀ a c : Eˣ, (∀ b, Gen (K := K) d b → sym3 a b c ∈ good K E d) → ∀ b ∈ Subgroup.closure {e | Gen (K := K) d e}, sym3 a b c ∈ good K E d := by
    intro a c H b hb
    rw [sym3_swap_left]
    exact neg_mem (s1 a c (fun x hx => by rw [sym3_swap_left]; exact neg_mem (H x hx)) b hb)
  have s3 : ∀ a b : Eˣ, (∀ c, Gen (K := K) d c → sym3 a b c ∈ good K E d) → ∀ c ∈ Subgroup.closure {e | Gen (K := K) d e}, sym3 a b c ∈ good K E d := by
    intro a b H c hc
    rw [sym3_swap_right]
    exact neg_mem (s2 a b (fun x hx => by rw [sym3_swap_right]; exact neg_mem (H x hx)) c hc)
  exact s1 _ _ (fun a ha => s2 _ _ (fun b hb => s3 _ _ (fun c hc => gen_good ha hb hc) _ (mem_closure_gen hd r hr)) _ (mem_closure_gen hd q hq)) _ (mem_closure_gen hd p hp)

/-- an element of degree at most `d` whose residues in degree `d` vanish has degree less than `d` -/
theorem lowDeg_descend (hd : 0 < d) {w : MilnorK3 E} (hw : w ∈ lowDeg K E (d + 1)) (hr : ∀ π : Big K d, π.res w = 0) : w ∈ lowDeg K E d := by
  obtain ⟨S, hS⟩ := lowDeg_succ_le hd hw
  refine (QuotientAddGroup.eq_zero_iff _).1 ((hS S subset_rfl).trans (Finset.sum_eq_zero fun π _ => by rw [hr, map_zero]))

theorem lowDeg_descend_all {n : ℕ} {w : MilnorK3 E} (hw : w ∈ lowDeg K E (n + 1)) (hr : ∀ d, ∀ π : Big K d, π.res w = 0) : w ∈ lowDeg K E 1 := by
  induction n with
  | zero => exact hw
  | succ n ih => exact ih (lowDeg_descend n.succ_pos hw (hr _))

theorem resInfty_v (p : K[X]⁰) : (resInfty (K := K) (E := E)).v (pu p) = Multiplicative.ofAdd (-((p : K[X]).natDegree : ℤ)) := extendFrac_pu (degPoly (K := K)) p
theorem resInfty_u (p : K[X]⁰) : (((resInfty (K := K) (E := E)).u (pu p) : Kˣ) : K) = (p : K[X]).leadingCoeff := congrArg Units.val (extendFrac_pu (leadPoly (K := K)) p)

theorem resInfty_low {w : MilnorK3 E} (hw : w ∈ lowDeg K E 1) : (resInfty (K := K) (E := E)).hom w = 0 := by
  have : lowDeg K E 1 ≤ (resInfty (K := K) (E := E)).hom.ker := by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro _ ⟨p, q, r, hp, hq, hr, rfl⟩
    have z : ∀ p : K[X]⁰, (p : K[X]).natDegree < 1 → (resInfty (K := K) (E := E)).v (pu p) = 1 := fun p hp => by
      rw [resInfty_v, Nat.lt_one_iff.1 hp]; rfl
    exact Residue.hom_units _ (z p hp) (z q hq) (z r hr)
  exact this hw

/-- a unit of `K` as a constant polynomial -/
noncomputable def cst (a : Kˣ) : K[X]⁰ := ⟨C (a : K), mem_nonZeroDivisors_of_ne_zero (C_ne_zero.2 a.ne_zero)⟩

/-- **the kernel of `K₂` in a simple finite extension is killed by the degree** -/
theorem kernel_adjoinRoot {n : ℕ} (π : Big K n) (x : MilnorK2 K) (hx : map2 (AdjoinRoot.of π.poly) x = 0) : n • x = 0 := by
  let E := FractionRing K[X]
  let w : MilnorK3 E := mulL (pu π.nz) (map2 ((algebraMap K[X] E).comp C) x)
  have cE : ∀ a : Kˣ, Units.map ((algebraMap K[X] E).comp C : K →* E) a = pu (cst a) := fun a => Units.ext rfl
  have sE : ∀ a b : Kˣ, mulL (pu π.nz) (map2 ((algebraMap K[X] E).comp C) (sym2 a b)) = sym3 (pu π.nz) (pu (cst a)) (pu (cst b)) := fun a b => by
    rw [map2_sym2, mulL_sym2]
    exact congrArg₂ (sym3 _) (cE a) (cE b)
  have n0 := π.pos
  have ndc : ∀ {d : ℕ} (ϖ : Big K d) (a : Kˣ), ¬ ϖ.poly ∣ cst a := fun ϖ a => ϖ.not_dvd_small (by change (C _).natDegree < _; rw [natDegree_C]; exact ϖ.pos)
  have hw : w ∈ lowDeg K E (n + 1) := by
    refine induction2 (P := fun x => mulL (pu π.nz) (map2 ((algebraMap K[X] E).comp C) x) ∈ lowDeg K E (n + 1)) x ?_ (fun a b => ?_) fun x y hx hy => ?_
    · beta_reduce; rw [map_zero, map_zero]; exact zero_mem _
    · beta_reduce; rw [sE]
      refine sym3_mem_lowDeg (p := π.nz) (q := cst a) (r := cst b) (Nat.lt_succ_iff.2 π.deg.le) ?_ ?_ <;>
      · change (C _).natDegree < _; rw [natDegree_C]; exact n.succ_pos
    · beta_reduce; rw [map_add, map_add]; exact add_mem hx hy
  have hres : ∀ d, ∀ ϖ : Big K d, ϖ.res w = 0 := by
    intro d ϖ
    by_cases h : ϖ.poly ∣ π.poly
    · have h1 := ϖ.poly_eq π h
      have h2 : d = n := by rw [← ϖ.deg, h1, π.deg]
      subst h2
      obtain rfl := Big.ext' h1
      rw [← hx]
      refine DFunLike.congr_fun (hom_ext2 (f := (ϖ.res.comp (mulL (pu ϖ.nz))).comp (map2 ((algebraMap K[X] E).comp C))) (g := map2 (AdjoinRoot.of ϖ.poly)) fun a b => ?_) x
      rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, sE, ϖ.res_self (ndc ϖ a) (ndc ϖ b), map2_sym2]
      congr 1
      · exact Units.ext (ϖ.v_unit (E := E) (ndc ϖ a)).2
      · exact Units.ext (ϖ.v_unit (E := E) (ndc ϖ b)).2
    · refine DFunLike.congr_fun (hom_ext2 (f := (ϖ.res.comp (mulL (pu π.nz))).comp (map2 ((algebraMap K[X] E).comp C))) (g := 0) fun a b => ?_) x
      rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, sE]
      exact ϖ.res_units (f := π.nz) h (ndc ϖ a) (ndc ϖ b)
  have hinf := resInfty_low (lowDeg_descend_all hw hres)
  have hc : (resInfty (K := K) (E := E)).hom w = (-(n : ℤ)) • x := by
    refine DFunLike.congr_fun (hom_ext2 (f := ((resInfty (K := K) (E := E)).hom.comp (mulL (pu π.nz))).comp (map2 ((algebraMap K[X] E).comp C)))
      (g := (-(n : ℤ)) • AddMonoidHom.id _) fun a b => ?_) x
    have zc : ∀ a : Kˣ, (resInfty (K := K) (E := E)).v (pu (cst a)) = 1 ∧ (resInfty (K := K) (E := E)).u (pu (cst a)) = a := fun a =>
      ⟨by rw [resInfty_v]; change Multiplicative.ofAdd (-((C (a : K)).natDegree : ℤ)) = 1; rw [natDegree_C]; rfl,
        Units.ext (by rw [resInfty_u]; exact leadingCoeff_C _)⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, sE]
    refine (Residue.hom_unif (resInfty (K := K) (E := E)) (a := pu π.nz) (b := pu (cst a)) (c := pu (cst b)) (n := -(n : ℤ)) ?_ ?_ (zc a).1 (zc b).1).trans ?_
    · rw [resInfty_v]; change Multiplicative.ofAdd (-(π.poly.natDegree : ℤ)) = _; rw [π.deg]
    · exact Units.ext (by rw [resInfty_u]; exact π.monic)
    · rw [(zc a).2, (zc b).2]; rfl
  rw [hc, neg_smul, neg_eq_zero, natCast_zsmul] at hinf
  exact hinf

/-- **the kernel of `K₂(K) → K₂(F)` for a finite separable extension is torsion** -/
theorem kernel_finite (F : Type*) [Field F] [Algebra K F] [FiniteDimensional K F] [Algebra.IsSeparable K F] (x : MilnorK2 K)
    (hx : map2 (algebraMap K F) x = 0) : ∃ n : ℕ, 0 < n ∧ n • x = 0 := by
  obtain ⟨α, hα⟩ := Field.exists_primitive_element K F
  have hi : IsIntegral K α := IsIntegral.of_finite K α
  let π : Big K (minpoly K α).natDegree := ⟨minpoly K α, minpoly.monic hi, minpoly.irreducible hi, rfl⟩
  let e : AdjoinRoot (minpoly K α) ≃ₐ[K] F := (IntermediateField.adjoinRootEquivAdjoin K hi).trans ((IntermediateField.equivOfEq hα).trans IntermediateField.topEquiv)
  refine ⟨_, π.pos, kernel_adjoinRoot π x ?_⟩
  have h := congrArg (map2 (e.symm : F →+* AdjoinRoot (minpoly K α))) hx
  rw [map_zero] at h
  rw [← h]
  refine DFunLike.congr_fun (hom_ext2 (f := map2 (AdjoinRoot.of π.poly)) (g := (map2 (e.symm : F →+* AdjoinRoot (minpoly K α))).comp (map2 (algebraMap K F))) fun a b => ?_) x
  change sym2 _ _ = sym2 _ _
  congr 1 <;> exact Units.ext (e.symm.commutes _).symm
end QOU.Core.MilnorK

#print axioms QOU.Core.MilnorK.kernel_finite
