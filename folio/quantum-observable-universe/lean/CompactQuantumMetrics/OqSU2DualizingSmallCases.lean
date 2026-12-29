import CompactQuantumMetrics.OqSU2Dualizing
import MathlibExt.QuantumKoszul.TwistedBimodules
import BraidKnotOctonion.SL2ContactForm
import BraidKnotOctonion.SL2BraneBoundary
import MathlibExt.AlgebraicDeRhamPullback

/-!
# The rigid dualizing complex of `O_q(SU(2))` in small cases

`A = O_q(SU(2))` over a commutative ring `R`, for a unit `q`; `ν` is `α ↦ q² α`, `β ↦ β`, `γ ↦ γ`, `δ ↦ q⁻² δ`, and `Canon ν` is the
bimodule `ω`: the algebra `A` with right multiplication twisted by `ν⁻¹`.

* `top_group_items`: `Ext³ (A, A)` is a quotient of `A`; the class of `r α` is zero exactly when `1 - q²` divides `r`, the same holds
  for `δ`, and the class of `r β α` is zero exactly when `1 - q` divides `r`.
* `comm_one`, `exists_equiv_one`, `nu_one`: the case `q = 1`.
* `canon_iso_inverse_iff`: `Ext³ (A, A ⊗ Aᵐᵒᵖ)` is `Canon ν⁻¹`, the inverse of `Canon ν`. The two are isomorphic exactly when `q⁴ = 1`.
* `small_cases_every_item`: all of it.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual MathlibExt.QuantumKoszul

namespace QOU.AlgebraicSubstrate.OqSU2

universe u w

variable {R : Type u} [CommRing R]

/-- A subalgebra that contains `α, β, γ, δ` is everything. -/
theorem mem_of_generators {q : Rˣ} (S : Subalgebra R (OqSU2 R q)) (ha : α q ∈ S) (hb : β q ∈ S) (hc : γ q ∈ S) (hd : δ q ∈ S)
    (x : OqSU2 R q) : x ∈ S := by
  let f : OqSU2 R q →ₐ[R] S := liftQuadruple q ⟨_, ha⟩ ⟨_, hb⟩ ⟨_, hc⟩ ⟨_, hd⟩
    ⟨Subtype.ext (rel_ab q), Subtype.ext (rel_ag q), Subtype.ext (rel_bd q), Subtype.ext (rel_gd q), Subtype.ext (rel_bg q),
      Subtype.ext (rel_det_left q), Subtype.ext (rel_det_right q)⟩
  have h : S.val.comp f = AlgHom.id R _ := algHom_ext (congrArg Subtype.val (liftQuadruple_alpha ..))
    (congrArg Subtype.val (liftQuadruple_beta ..)) (congrArg Subtype.val (liftQuadruple_gamma ..))
    (congrArg Subtype.val (liftQuadruple_delta ..))
  have k := DFunLike.congr_fun h x
  exact Eq.subst (motive := fun y => y ∈ S) k (f x).2

/-- For `q = 1` the algebra is commutative. -/
theorem comm_one (x y : OqSU2 R 1) : x * y = y * x := by
  have ab := rel_ab (R := R) 1
  have ag := rel_ag (R := R) 1
  have bd := rel_bd (R := R) 1
  have gd := rel_gd (R := R) 1
  have bg := rel_bg (R := R) 1
  have dl := rel_det_left (R := R) 1
  have dr := rel_det_right (R := R) 1
  simp only [Units.val_one, inv_one, one_smul] at ab ag bd gd dl dr
  have ad : α (R := R) 1 * δ 1 = δ 1 * α 1 := by rw [sub_eq_iff_eq_add.1 dl, sub_eq_iff_eq_add.1 dr]
  have g : ∀ z : OqSU2 R 1, z * α 1 = α 1 * z → z * β 1 = β 1 * z → z * γ 1 = γ 1 * z → z * δ 1 = δ 1 * z → ∀ y, z * y = y * z :=
    fun z ha hb hc hd y => Subalgebra.mem_centralizer_iff R (s := {z}) |>.1
      (mem_of_generators (Subalgebra.centralizer R {z}) (Subalgebra.mem_centralizer_iff R |>.2 fun _ h => h ▸ ha)
        (Subalgebra.mem_centralizer_iff R |>.2 fun _ h => h ▸ hb) (Subalgebra.mem_centralizer_iff R |>.2 fun _ h => h ▸ hc)
        (Subalgebra.mem_centralizer_iff R |>.2 fun _ h => h ▸ hd) y) z rfl
  exact g x (g _ rfl ab ag ad x).symm (g _ ab.symm rfl bg bd x).symm (g _ ag.symm bg.symm rfl gd x).symm
    (g _ ad.symm bd.symm gd.symm rfl x).symm y

open BraidKnot.SL2Coordinate MathlibExt.GradedDifferentialForms MathlibExt.AlgebraicDeRham in
/-- For `q = 1` the algebra is the coordinate ring of `SL₂`. -/
theorem exists_equiv_one : ∃ e : OqSU2 R 1 ≃ₐ[R] O R, e (α 1) = x 0 ∧ e (β 1) = x 1 ∧ e (γ 1) = x 2 ∧ e (δ 1) = x 3 := by
  letI : CommRing (OqSU2 R 1) := { (inferInstance : Ring (OqSU2 R 1)) with mul_comm := comm_one }
  have dl := rel_det_left (R := R) 1
  rw [Units.val_one, one_smul] at dl
  have d := det (R := R)
  let f : OqSU2 R 1 →ₐ[R] O R := liftQuadruple 1 (x 0) (x 1) (x 2) (x 3)
    { ab := by rw [Units.val_one, one_smul, mul_comm]
      ag := by rw [Units.val_one, one_smul, mul_comm]
      bd := by rw [Units.val_one, one_smul, mul_comm]
      gd := by rw [Units.val_one, one_smul, mul_comm]
      bg := mul_comm _ _
      det_left := by rw [Units.val_one, one_smul]; exact d
      det_right := by rw [inv_one, Units.val_one, one_smul, mul_comm (x 3 : O R)]; exact d }
  let g : O R →ₐ[R] OqSU2 R 1 := lift ![α 1, β 1, γ 1, δ 1] dl
  have f0 : f (α 1) = x 0 := liftQuadruple_alpha ..
  have f1 : f (β 1) = x 1 := liftQuadruple_beta ..
  have f2 : f (γ 1) = x 2 := liftQuadruple_gamma ..
  have f3 : f (δ 1) = x 3 := liftQuadruple_delta ..
  have g0 : g (x 0) = α 1 := lift_x _ _ 0
  have g1 : g (x 1) = β 1 := lift_x _ _ 1
  have g2 : g (x 2) = γ 1 := lift_x _ _ 2
  have g3 : g (x 3) = δ 1 := lift_x _ _ 3
  have fg : f.comp g = AlgHom.id R _ := hom_ext fun i => by
    fin_cases i
    · exact (congrArg f g0).trans f0
    · exact (congrArg f g1).trans f1
    · exact (congrArg f g2).trans f2
    · exact (congrArg f g3).trans f3
  have gf : g.comp f = AlgHom.id R _ := algHom_ext ((congrArg g f0).trans g0) ((congrArg g f1).trans g1) ((congrArg g f2).trans g2)
    ((congrArg g f3).trans g3)
  exact ⟨AlgEquiv.ofAlgHom f g fg gf, f0, f1, f2, f3⟩

theorem nu_one : nuAlgEquiv (R := R) 1 = AlgEquiv.refl := by
  have h : (nuAlgEquiv (R := R) 1).toAlgHom = AlgHom.id R _ := algHom_ext (by simp) (by simp) (by simp) (by simp)
  exact AlgEquiv.ext fun x => DFunLike.congr_fun h x

/-- The subgroup of the relations `u x = x ν(u)`. -/
def relations (q : Rˣ) : AddSubgroup (OqSU2 R q) := AddSubgroup.closure {m | ∃ u x, m = u * x - x * nuAlgEquiv q u}

theorem smul_mem_relations {q : Rˣ} (r : R) {m : OqSU2 R q} (h : m ∈ relations q) : r • m ∈ relations q := by
  induction h using AddSubgroup.closure_induction with
  | mem m hm =>
    obtain ⟨u, x, rfl⟩ := hm
    exact AddSubgroup.subset_closure ⟨u, r • x, by rw [mul_smul_comm, smul_mul_assoc, smul_sub]⟩
  | zero => rw [smul_zero]; exact zero_mem _
  | add a b _ _ ha hb => rw [smul_add]; exact add_mem ha hb
  | neg a _ ha => rw [smul_neg]; exact neg_mem ha

/-- An algebra map to a commutative algebra that is invariant under `ν` vanishes on the relations. -/
theorem map_relations {q : Rˣ} {B : Type*} [CommRing B] [Algebra R B] (f : OqSU2 R q →ₐ[R] B) (h : ∀ x, f (nuAlgEquiv q x) = f x)
    {m : OqSU2 R q} (hm : m ∈ relations q) : f m = 0 := by
  induction hm using AddSubgroup.closure_induction with
  | mem m hm =>
    obtain ⟨u, x, rfl⟩ := hm
    rw [map_sub, map_mul, map_mul, h, mul_comm, sub_self]
  | zero => exact map_zero f
  | add a b _ _ ha hb => rw [map_add, ha, hb, add_zero]
  | neg a _ ha => rw [map_neg, ha, neg_zero]

theorem quot_eq_one {s t : R} (h : s ∣ 1 - t) : algebraMap R (R ⧸ Ideal.span {s}) t = 1 :=
  (sub_eq_zero.1 ((map_sub (Ideal.Quotient.mk (Ideal.span {s})) 1 t).symm.trans
    (Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.mem_span_singleton.2 h)))).symm

/-- A diagonal character modulo `1 - q²`. -/
theorem exists_diag (q : Rˣ) : ∃ f : OqSU2 R q →ₐ[R] (R ⧸ Ideal.span {1 - (q : R) ^ 2}), f (α q) = 1 ∧ f (β q) = 0 ∧ f (γ q) = 0 ∧
    f (δ q) = 1 ∧ ∀ x, f (nuAlgEquiv q x) = f x := by
  let f : OqSU2 R q →ₐ[R] (R ⧸ Ideal.span {1 - (q : R) ^ 2}) := liftQuadruple q 1 0 0 1
    ⟨by simp, by simp, by simp, by simp, rfl, by simp, by simp⟩
  have f0 : f (α q) = 1 := liftQuadruple_alpha ..
  have f1 : f (β q) = 0 := liftQuadruple_beta ..
  have f2 : f (γ q) = 0 := liftQuadruple_gamma ..
  have f3 : f (δ q) = 1 := liftQuadruple_delta ..
  have k : algebraMap R (R ⧸ Ideal.span {1 - (q : R) ^ 2}) ((q : R) ^ 2) = 1 := quot_eq_one dvd_rfl
  have k' : algebraMap R (R ⧸ Ideal.span {1 - (q : R) ^ 2}) (((q⁻¹ : Rˣ) : R) ^ 2) = 1 := quot_eq_one ⟨-((q⁻¹ : Rˣ) : R) ^ 2, by
    have : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    linear_combination -((q : R) * ((q⁻¹ : Rˣ) : R) + 1) * this⟩
  have h : f.comp (nuAlgEquiv q).toAlgHom = f := algHom_ext
    (by change f (nuAlgEquiv q (α q)) = _; rw [nuAlgEquiv_alpha, map_smul, f0, Algebra.smul_def, k, one_mul])
    (by change f (nuAlgEquiv q (β q)) = _; rw [nuAlgEquiv_beta])
    (by change f (nuAlgEquiv q (γ q)) = _; rw [nuAlgEquiv_gamma])
    (by change f (nuAlgEquiv q (δ q)) = _; rw [nuAlgEquiv_delta, map_smul, f3, Algebra.smul_def, k', one_mul])
  exact ⟨f, f0, f1, f2, f3, fun x => DFunLike.congr_fun h x⟩

/-- The point `(1, 1; 0, 1)` modulo `1 - q`. -/
theorem exists_unipotent (q : Rˣ) : ∃ f : OqSU2 R q →ₐ[R] (R ⧸ Ideal.span {1 - (q : R)}), f (α q) = 1 ∧ f (β q) = 1 ∧
    ∀ x, f (nuAlgEquiv q x) = f x := by
  have k : algebraMap R (R ⧸ Ideal.span {1 - (q : R)}) (q : R) = 1 := quot_eq_one dvd_rfl
  have k' : algebraMap R (R ⧸ Ideal.span {1 - (q : R)}) ((q⁻¹ : Rˣ) : R) = 1 := quot_eq_one ⟨-((q⁻¹ : Rˣ) : R), by
    have : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
    linear_combination -this⟩
  let f : OqSU2 R q →ₐ[R] (R ⧸ Ideal.span {1 - (q : R)}) := liftQuadruple q 1 1 0 1
    ⟨by rw [Algebra.smul_def, k, one_mul, one_mul], by simp, by rw [Algebra.smul_def, k, one_mul, one_mul], by simp, by simp, by simp,
      by simp⟩
  have f0 : f (α q) = 1 := liftQuadruple_alpha ..
  have f1 : f (β q) = 1 := liftQuadruple_beta ..
  have f3 : f (δ q) = 1 := liftQuadruple_delta ..
  have h : f.comp (nuAlgEquiv q).toAlgHom = f := algHom_ext
    (by change f (nuAlgEquiv q (α q)) = _; rw [nuAlgEquiv_alpha, map_smul, f0, Algebra.smul_def, map_pow, k, one_pow, one_mul])
    (by change f (nuAlgEquiv q (β q)) = _; rw [nuAlgEquiv_beta])
    (by change f (nuAlgEquiv q (γ q)) = _; rw [nuAlgEquiv_gamma])
    (by change f (nuAlgEquiv q (δ q)) = _; rw [nuAlgEquiv_delta, map_smul, f3, Algebra.smul_def, map_pow, k', one_pow, one_mul])
  exact ⟨f, f0, f1, fun x => DFunLike.congr_fun h x⟩

theorem dvd_of_smul {q : Rˣ} {s : R} (f : OqSU2 R q →ₐ[R] (R ⧸ Ideal.span {s})) (h : ∀ x, f (nuAlgEquiv q x) = f x) {m : OqSU2 R q}
    (hm : f m = 1) {r : R} (hr : r • m ∈ relations q) : s ∣ r := by
  have k := map_relations f h hr
  rw [map_smul, hm, Algebra.smul_def, mul_one] at k
  exact Ideal.mem_span_singleton.1 (Ideal.Quotient.eq_zero_iff_mem.1 k)

/-- Which multiples of `α`, `δ` and `β α` are relations. -/
theorem relations_items (q : Rˣ) (r : R) : (r • α q ∈ relations q ↔ 1 - (q : R) ^ 2 ∣ r) ∧ (r • δ q ∈ relations q ↔ 1 - (q : R) ^ 2 ∣ r) ∧
    (r • (β q * α q) ∈ relations q ↔ 1 - (q : R) ∣ r) := by
  obtain ⟨f, f0, -, -, f3, hf⟩ := exists_diag (R := R) q
  obtain ⟨g, g0, g1, hg⟩ := exists_unipotent (R := R) q
  refine ⟨⟨dvd_of_smul f hf f0, ?_⟩, ⟨dvd_of_smul f hf f3, ?_⟩, ⟨dvd_of_smul g hg (by rw [map_mul, g0, g1, mul_one]), ?_⟩⟩
  · rintro ⟨t, rfl⟩
    rw [mul_comm, mul_smul]
    exact smul_mem_relations t (AddSubgroup.subset_closure ⟨α q, 1, by rw [mul_one, one_mul, nuAlgEquiv_alpha, sub_smul, one_smul]⟩)
  · rintro ⟨t, rfl⟩
    rw [mul_comm, mul_smul]
    refine smul_mem_relations t ?_
    have h : δ q - (((q⁻¹ : Rˣ) : R)) ^ 2 • δ q ∈ relations q :=
      AddSubgroup.subset_closure ⟨δ q, 1, by rw [mul_one, one_mul, nuAlgEquiv_delta]⟩
    have k := smul_mem_relations (-(q : R) ^ 2) h
    have e : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by rw [← mul_pow, q.mul_inv, one_pow]
    rwa [smul_sub, smul_smul, neg_mul, e, sub_eq_add_neg, ← neg_smul, neg_neg, add_comm, neg_smul, ← sub_eq_add_neg, ← sub_smul] at k
  · rintro ⟨t, rfl⟩
    rw [mul_comm, mul_smul]
    exact smul_mem_relations t (AddSubgroup.subset_closure ⟨β q, α q, by rw [nuAlgEquiv_beta, rel_ab, sub_smul, one_smul]⟩)

/-- `Canon ν^a` and `Canon ν^b`: the isomorphism `Canon ν ≅ Canon ν⁻¹` exists exactly for `q⁴ = 1`. -/
theorem canon_iso_inverse_iff (q : Rˣ) :
    (BimoduleIso (OqSU2 R q) (Canon (nuAlgEquiv (R := R) q)) (Canon (nuAlgEquiv (R := R) q).symm) ↔ (q : R) ^ 4 = 1) ∧
    ((∃ w : (OqSU2 R q)ˣ, ∀ z, nuAlgEquiv q (nuAlgEquiv q z) = ↑w⁻¹ * z * w) ↔ (q : R) ^ 4 = 1) ∧
    ((∀ z, nuAlgEquiv (R := R) q (nuAlgEquiv q z) = z) ↔ (q : R) ^ 4 = 1) := by
  have e2 : ((q⁻¹ : Rˣ) : R) * q = 1 := q.inv_mul
  have ch : ∀ w : (OqSU2 R q)ˣ, IsUnit (diagCharAlgHom q 1 (w : OqSU2 R q)) := fun w => w.isUnit.map _
  have cα : diagCharAlgHom (R := R) q 1 (α q) = 1 := (liftQuadruple_alpha ..).trans Units.val_one
  have A : (∃ w : (OqSU2 R q)ˣ, ∀ z, nuAlgEquiv q (nuAlgEquiv q z) = ↑w⁻¹ * z * w) → (q : R) ^ 4 = 1 := by
    rintro ⟨w, h⟩
    have k := h (α q)
    rw [mul_assoc, Units.eq_inv_mul_iff_mul_eq] at k
    have k2 := congrArg (diagCharAlgHom (R := R) q 1) k
    simp only [nuAlgEquiv_alpha, map_smul, map_mul, cα, smul_eq_mul, mul_one, one_mul] at k2
    refine (ch w).mul_left_cancel ?_
    linear_combination k2
  have B : (q : R) ^ 4 = 1 → ∀ z, nuAlgEquiv (R := R) q (nuAlgEquiv q z) = z := fun h => by
    have e4 : ((q⁻¹ : Rˣ) : R) ^ 4 = 1 := by
      have : (((q⁻¹ : Rˣ) : R) * q) ^ 4 = 1 := by rw [e2, one_pow]
      rwa [mul_pow, h, mul_one] at this
    have k : ((nuAlgEquiv (R := R) q).trans (nuAlgEquiv q)).toAlgHom = AlgHom.id R _ := algHom_ext
      (by change nuAlgEquiv q (nuAlgEquiv q (α q)) = α q
          rw [nuAlgEquiv_alpha, map_smul, nuAlgEquiv_alpha, smul_smul, ← pow_add, h, one_smul])
      (by change nuAlgEquiv q (nuAlgEquiv q (β q)) = β q; rw [nuAlgEquiv_beta, nuAlgEquiv_beta])
      (by change nuAlgEquiv q (nuAlgEquiv q (γ q)) = γ q; rw [nuAlgEquiv_gamma, nuAlgEquiv_gamma])
      (by change nuAlgEquiv q (nuAlgEquiv q (δ q)) = δ q
          rw [nuAlgEquiv_delta, map_smul, nuAlgEquiv_delta, smul_smul, ← pow_add, e4, one_smul])
    exact fun z => DFunLike.congr_fun k z
  have C : (∀ z, nuAlgEquiv (R := R) q (nuAlgEquiv q z) = z) → ∃ w : (OqSU2 R q)ˣ, ∀ z, nuAlgEquiv q (nuAlgEquiv q z) = ↑w⁻¹ * z * w :=
    fun h => ⟨1, fun z => by rw [h, inv_one, Units.val_one, one_mul, mul_one]⟩
  refine ⟨(canon_iso_iff _ _).trans ⟨fun ⟨w, h⟩ => A ⟨w, fun z => ?_⟩, fun h => ⟨1, fun z => ?_⟩⟩, ⟨A, fun h => C (B h)⟩,
    fun h => A (C h), B⟩
  · have k := h (nuAlgEquiv q z)
    rw [AlgEquiv.symm_apply_apply] at k
    rw [mul_assoc, k, ← mul_assoc, Units.inv_mul, one_mul]; rfl
  · rw [Units.val_one, mul_one, one_mul, AlgEquiv.symm_apply_eq]; exact (B h z).symm

/-- `ω` is the bimodule `A` itself exactly for `q² = 1`. -/
theorem canon_iso_refl_iff (q : Rˣ) :
    BimoduleIso (OqSU2 R q) (Canon (nuAlgEquiv (R := R) q)) (Canon (AlgEquiv.refl : OqSU2 R q ≃ₐ[R] OqSU2 R q)) ↔ (q : R) ^ 2 = 1 := by
  have cα : diagCharAlgHom (R := R) q 1 (α q) = 1 := (liftQuadruple_alpha ..).trans Units.val_one
  refine (canon_iso_iff _ _).trans ⟨fun ⟨w, h⟩ => ?_, fun h => ⟨1, fun z => ?_⟩⟩
  · have k := h (nuAlgEquiv q (α q))
    rw [AlgEquiv.symm_apply_apply] at k
    change α q * (w : OqSU2 R q) = w * nuAlgEquiv q (α q) at k
    have k2 := congrArg (diagCharAlgHom (R := R) q 1) k
    simp only [nuAlgEquiv_alpha, map_smul, map_mul, cα, smul_eq_mul, mul_one, one_mul] at k2
    refine (w.isUnit.map (diagCharAlgHom (R := R) q 1)).mul_left_cancel ?_
    linear_combination -k2
  · have e4 : ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
      have : (((q⁻¹ : Rˣ) : R) * q) ^ 2 = 1 := by rw [q.inv_mul, one_pow]
      rwa [mul_pow, h, mul_one] at this
    have k : (nuAlgEquiv (R := R) q).toAlgHom = AlgHom.id R _ := algHom_ext
      (by change nuAlgEquiv q (α q) = α q; rw [nuAlgEquiv_alpha, h, one_smul]) (nuAlgEquiv_beta q) (nuAlgEquiv_gamma q)
      (by change nuAlgEquiv q (δ q) = δ q; rw [nuAlgEquiv_delta, e4, one_smul])
    rw [Units.val_one, mul_one, one_mul, AlgEquiv.symm_apply_eq]
    exact (DFunLike.congr_fun k z).symm

/-- `A` as a module over `A ⊗ Aᵐᵒᵖ`. -/
abbrev Bim (R : Type u) [CommRing R] (q : Rˣ) : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ) :=
  ModuleCat.of _ (Env R (OqSU2 R q) (OqSU2 R q))

/-- `A ⊗ Aᵐᵒᵖ` as a module over itself. -/
abbrev Free (R : Type u) [CommRing R] (q : Rˣ) : ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ) :=
  ModuleCat.of _ (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ)

/-- The top group with coefficients in `A`. -/
theorem top_group_items (q : Rˣ) [HasExt.{w} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))] :
    ∃ Θ : OqSU2 R q →+ Ext (Bim R q) (Bim R q) 3, Function.Surjective Θ ∧ (∀ n, Θ n = 0 ↔ n ∈ relations q) ∧
      ∀ (f : Env R (OqSU2 R q) (OqSU2 R q) →ₗ[OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ] Env R (OqSU2 R q) (OqSU2 R q)) (n : OqSU2 R q),
        (Θ n).comp (Ext.mk₀ (ModuleCat.ofHom f)) (add_zero 3) = Θ (f n) := by
  have h := env_resolved (R := R) q
  refine ⟨topMap h (Env R (OqSU2 R q) (OqSU2 R q)), topMap_surjective h (Env R (OqSU2 R q) (OqSU2 R q)), fun n => ?_,
    fun f n => topMap_comp h (N := Env R (OqSU2 R q) (OqSU2 R q)) (N' := Env R (OqSU2 R q) (OqSU2 R q)) f n⟩
  refine (topMap_eq_zero h (twisting q) (isCoAntipode q) (Env R (OqSU2 R q) (OqSU2 R q)) n).trans ?_
  rw [twist_span]
  have e : {m : Env R (OqSU2 R q) (OqSU2 R q) | ∃ (u : OqSU2 R q) (m' : Env R (OqSU2 R q) (OqSU2 R q)),
      m = (u ⊗ₜ[R] (1 : (OqSU2 R q)ᵐᵒᵖ)) • m' - ((1 : OqSU2 R q) ⊗ₜ[R] op (nuAlgEquiv q u)) • m'} =
      {m : OqSU2 R q | ∃ u x, m = u * x - x * nuAlgEquiv q u} := by
    have k : ∀ u x : OqSU2 R q, u * (x * 1) - 1 * (x * nuAlgEquiv q u) = u * x - x * nuAlgEquiv q u := fun u x => by
      rw [mul_one, one_mul]
    ext m
    exact exists_congr fun u => exists_congr fun x => ⟨fun h => h.trans (k u x), fun h => h.trans (k u x).symm⟩
  rw [e]; rfl

open BraidKnot.SL2Coordinate MathlibExt.GradedDifferentialForms MathlibExt.AlgebraicDeRham in
/-- **The forms `W₀, W₁, W₂` and the volume form are left invariant**: the pullback along `f ↦ f(g x)` fixes them. -/
theorem forms_left_invariant (g : SL2 R) (F : Forms R (O R) →+* Forms R (O R)) (h0 : ∀ a, F (algebraMap (O R) _ a) =
    algebraMap (O R) _ (bi g 1 a)) (hd : ∀ a, F (dF R a) = dF R (bi g 1 a)) : (∀ i, F (W R i) = W R i) ∧ F (vol3 R) = vol3 R := by
  have hg := arr_det g
  have k : ∀ (r : R) (a : O R), dF R (algebraMap R (O R) r * a) = algebraMap R (O R) r • dF R a := fun r a => by
    
    rw [← Algebra.smul_def, dF, show dF R a = ExteriorAlgebra.ι (O R) (KaehlerDifferential.D R (O R) a) from rfl, ← map_smul]
    exact congrArg _ (((KaehlerDifferential.D R (O R)).map_smul r a).trans
      (algebraMap_smul (O R) r (KaehlerDifferential.D R (O R) a)).symm)
  have b : ∀ i, bi g 1 (x i : O R) = biV g 1 i := fun i => lift_x _ _ _
  have e : ∀ i, biV g 1 i = ![algebraMap R (O R) (arr g 0) * x 0 + algebraMap R (O R) (arr g 1) * x 2,
      algebraMap R (O R) (arr g 0) * x 1 + algebraMap R (O R) (arr g 1) * x 3,
      algebraMap R (O R) (arr g 2) * x 0 + algebraMap R (O R) (arr g 3) * x 2,
      algebraMap R (O R) (arr g 2) * x 1 + algebraMap R (O R) (arr g 3) * x 3] i := fun i => by
    fin_cases i <;> simp [biV, mulC, arr]
  have c : ∀ a b : O R, F (c0 a * dF R b) = bi g 1 a • dF R (bi g 1 b) := fun a b => by rw [map_mul, h0, hd, smul_eq_c0_mul]
  have m : ∀ y : Forms R (O R), (algebraMap R (O R) (arr g 0) * algebraMap R (O R) (arr g 3) -
      algebraMap R (O R) (arr g 1) * algebraMap R (O R) (arr g 2)) • y = y := fun y => by rw [hg, one_smul_F]
  have hW : ∀ i, F (W R i) = W R i := fun i => by
    have h1 := m ((x 3 : O R) • dF R (x 0) - (x 1 : O R) • dF R (x 2))
    have h2 := m ((x 3 : O R) • dF R (x 1) - (x 1 : O R) • dF R (x 3))
    have h3 := m ((x 0 : O R) • dF R (x 2) - (x 2 : O R) • dF R (x 0))
    rw [W_eq]
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val, map_sub F, c, b, e, dF_add, k] <;>
      simp only [c0_mul]
    · linear_combination (norm := module) h1
    · linear_combination (norm := module) h2
    · linear_combination (norm := module) h3
  exact ⟨hW, by rw [vol3, map_mul, map_mul, hW, hW, hW]⟩

open BraidKnot.SL2Coordinate MathlibExt.GradedDifferentialForms MathlibExt.AlgebraicDeRham in
/-- **The rigid dualizing complex of `O_q(SU(2))` in small cases, every item.** -/
theorem small_cases_every_item (R : Type u) [CommRing R] :
    (∀ (q : Rˣ) [HasExt.{w} (ModuleCat.{u} (OqSU2 R q ⊗[R] (OqSU2 R q)ᵐᵒᵖ))],
      -- `Ext³ (A, A)` is `A` modulo the relations `u x = x ν(u)`, and the classes of the multiples of `α`, `δ` and `β α`
      (∃ Θ : OqSU2 R q →+ Ext (Bim R q) (Bim R q) 3, Function.Surjective Θ ∧
        (∀ n, Θ n = 0 ↔ n ∈ AddSubgroup.closure {m | ∃ u x, m = u * x - x * nuAlgEquiv q u}) ∧
        ∀ r : R, (Θ (r • α q) = 0 ↔ 1 - (q : R) ^ 2 ∣ r) ∧ (Θ (r • δ q) = 0 ↔ 1 - (q : R) ^ 2 ∣ r) ∧
          (Θ (r • (β q * α q)) = 0 ↔ 1 - (q : R) ∣ r)) ∧
      -- `Ext³ (A, A ⊗ Aᵐᵒᵖ)` is `A` with the action `v x ν(u)`, that is `Canon ν⁻¹`
      (∃ Φ : Ext (Bim R q) (Free R q) 3 ≃+ Canon (nuAlgEquiv (R := R) q).symm, ∀ (z : _) (u v : OqSU2 R q),
        Φ (z.comp (Ext.mk₀ (ModuleCat.ofHom (LinearMap.toSpanSingleton _ _ (u ⊗ₜ[R] op v)))) (add_zero 3)) = v • op u • Φ z) ∧
      (∀ u v x : OqSU2 R q, v • op u • (show Canon (nuAlgEquiv (R := R) q).symm from x) =
        (show Canon (nuAlgEquiv (R := R) q).symm from v * (x * nuAlgEquiv q u))) ∧
      -- it is the inverse of `ω = Canon ν` for the tensor product over `A`
      ((∃ μ : Canon (nuAlgEquiv (R := R) q) →+ Canon (nuAlgEquiv (R := R) q).symm →+ Canon (AlgEquiv.refl : OqSU2 R q ≃ₐ[R] OqSU2 R q),
          IsBalancedTensor (OqSU2 R q) _ _ _ μ) ∧
        ∃ μ : Canon (nuAlgEquiv (R := R) q).symm →+ Canon (nuAlgEquiv (R := R) q) →+ Canon (AlgEquiv.refl : OqSU2 R q ≃ₐ[R] OqSU2 R q),
          IsBalancedTensor (OqSU2 R q) _ _ _ μ) ∧
      -- `ω` and its inverse are isomorphic exactly when `ν²` is inner, and exactly when `q⁴ = 1`; `ω` is `A` exactly when `q² = 1`
      (BimoduleIso (OqSU2 R q) (Canon (nuAlgEquiv (R := R) q)) (Canon (nuAlgEquiv (R := R) q).symm) ↔ (q : R) ^ 4 = 1) ∧
      ((∃ w : (OqSU2 R q)ˣ, ∀ z, nuAlgEquiv q (nuAlgEquiv q z) = ↑w⁻¹ * z * w) ↔ (q : R) ^ 4 = 1) ∧
      ((∀ z, nuAlgEquiv (R := R) q (nuAlgEquiv q z) = z) ↔ (q : R) ^ 4 = 1) ∧
      (BimoduleIso (OqSU2 R q) (Canon (nuAlgEquiv (R := R) q)) (Canon (AlgEquiv.refl : OqSU2 R q ≃ₐ[R] OqSU2 R q)) ↔ (q : R) ^ 2 = 1)) ∧
    -- TWISTED BIMODULES, for every algebra `A`: `x ⊗ y ↦ x σ⁻¹(y)` is an isomorphism `A_σ ⊗ A_τ ≅ A_{τσ}`
    (∀ (A : Type u) [Ring A] [Algebra R A] (σ τ : A ≃ₐ[R] A),
      (∃ μ : Canon σ →+ Canon τ →+ Canon (σ.trans τ), (∀ x y : A, (μ x y : A) = x * σ.symm y) ∧ IsBalancedTensor A _ _ _ μ) ∧
      -- the isomorphisms `A_σ → A_τ` are the right multiplications by the units `w` with `σ⁻¹(z) w = w τ⁻¹(z)`
      ∀ f : Canon σ →+ Canon τ, (Function.Bijective f ∧ (∀ (a : A) x, f (a • x) = a • f x) ∧ ∀ (a : A) x, f (op a • x) = op a • f x) ↔
        ∃ w : Aˣ, (∀ z, σ.symm z * w = w * τ.symm z) ∧ ∀ x : A, (show A from f x) = x * (w : A)) ∧
    -- THE CASE `q = 1`: the coordinate ring of `SL₂`, with `ν = 1`
    (∃ e : OqSU2 R 1 ≃ₐ[R] O R, e (α 1) = x 0 ∧ e (β 1) = x 1 ∧ e (γ 1) = x 2 ∧ e (δ 1) = x 3) ∧
    nuAlgEquiv (R := R) 1 = AlgEquiv.refl ∧
    (∀ a b c : OqSU2 R 1, a • op b • (show Canon (nuAlgEquiv (R := R) 1) from c) = (show Canon (nuAlgEquiv (R :=
        R) 1) from a * (c * b))) ∧
    -- the one-forms are free on three left-invariant forms, and the three-forms are free on their product
    ((∃ b : Module.Basis (Fin 3) (O R) (Ω[O R⁄R]), ∀ i, ExteriorAlgebra.ι (O R) (b i) = W R i) ∧ vol3 R = W R 0 * (W R 1 * W R 2) ∧
      vol3 R ∈ ⋀[O R]^3 (Ω[O R⁄R]) ∧ ∀ y ∈ ⋀[O R]^3 (Ω[O R⁄R]), ∃! a : O R, y = a • vol3 R) ∧
    -- the three forms and their product are left invariant: `f ↦ f(g x)` has one pullback to the forms, and it fixes them
    (∀ g : SL2 R, (∀ (k : SL2 R) (a : O R), ev k (bi g 1 a) = ev (g * k) a) ∧ ∃ F : Forms R (O R) →+* Forms R (O R),
      ((∀ a, F (algebraMap (O R) _ a) = algebraMap (O R) _ (bi g 1 a)) ∧ ∀ a, F (dF R a) = dF R (bi g 1 a)) ∧
      (∀ G : Forms R (O R) →+* Forms R (O R),
        ((∀ a, G (algebraMap (O R) _ a) = algebraMap (O R) _ (bi g 1 a)) ∧ ∀ a, G (dF R a) = dF R (bi g 1 a)) → G = F) ∧
      (∀ i, F (W R i) = W R i) ∧ F (vol3 R) = vol3 R) ∧
    -- `Ext³ (A, A)` is `A`, compatibly with the endomorphisms of the bimodule `A`
    ∀ [HasExt.{w} (ModuleCat.{u} (OqSU2 R 1 ⊗[R] (OqSU2 R 1)ᵐᵒᵖ))], ∃ Ξ : OqSU2 R 1 ≃+ Ext (Bim R 1) (Bim R 1) 3,
      ∀ (f : Env R (OqSU2 R 1) (OqSU2 R 1) →ₗ[OqSU2 R 1 ⊗[R] (OqSU2 R 1)ᵐᵒᵖ] Env R (OqSU2 R 1) (OqSU2 R 1)) (n : OqSU2 R 1),
        (Ξ n).comp (Ext.mk₀ (ModuleCat.ofHom f)) (add_zero 3) = Ξ (f n) := by
  refine ⟨fun q _ => ?_, fun A _ _ σ τ => ⟨canon_tensor σ τ, canon_iso_eq σ τ⟩, exists_equiv_one, nu_one, fun a b c => ?_, ⟨⟨formBasis,
      fun i => ?_⟩, rfl, vol_mem, fun y hy => ?_⟩, fun g => ⟨fun k a => ?_, ?_⟩, ?_⟩
  · obtain ⟨Θ, h1, h2, -⟩ := top_group_items (R := R) q
    obtain ⟨i1, i2, i3⟩ := canon_iso_inverse_iff (R := R) q
    refine ⟨⟨Θ, h1, h2, fun r => ?_⟩, ⟨(extThree (env_resolved q) (twisting q) (isCoAntipode q)).symm, fun z u v => ?_⟩, fun u v x => rfl,
      canon_inverse _, i1, i2, i3, canon_iso_refl_iff q⟩
    · obtain ⟨r1, r2, r3⟩ := relations_items q r
      exact ⟨(h2 _).trans r1, (h2 _).trans r2, (h2 _).trans r3⟩
    · exact (extThree_symm_comp (env_resolved q) (twisting q) (isCoAntipode q) z u v).trans (mul_assoc _ _ _)
  · change a * ((c : OqSU2 R 1) * (nuAlgEquiv (R := R) 1).symm b) = a * (c * b)
    rw [nu_one]; rfl
  · exact congrArg _ (formBasis_apply i)
  · obtain ⟨a, rfl⟩ := three_forms hy
    exact ⟨a, rfl, fun b hb => (vol_injective hb).symm⟩
  · rw [ev_bi, mul_one]
  · obtain ⟨F, hF, u⟩ := exists_unique_pullback (bi g 1)
    exact ⟨F, hF, u, forms_left_invariant g F hF.1 hF.2⟩
  · intro _
    obtain ⟨Θ, h1, h2, h3⟩ := top_group_items (R := R) 1
    refine ⟨AddEquiv.ofBijective Θ ⟨(injective_iff_map_eq_zero Θ).2 fun n hn => ?_, h1⟩, h3⟩
    refine (AddSubgroup.closure_le (⊥ : AddSubgroup (OqSU2 R 1))).2 ?_ ((h2 n).1 hn)
    rintro _ ⟨u, x, rfl⟩
    rw [nu_one, comm_one u x]
    exact sub_self (x * u)

end QOU.AlgebraicSubstrate.OqSU2
