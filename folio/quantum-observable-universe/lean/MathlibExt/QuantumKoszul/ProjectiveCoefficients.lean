import MathlibExt.QuantumKoszul.DerivedShift
import MathlibExt.QuantumKoszul.ExtGroups
import MathlibExt.QuantumKoszul.Transfer

/-!
# Ext groups of a Koszul module with projective coefficients

Let `M` be resolved by the Koszul complex of `b, c, a - l`, and let `b, c, a - q² l` be left regular. Then
`Extⁱ (M, P) = 0` for `i ≤ 2` and every projective module `P`, not only for `P = E`. With `Ext⁴ (M, -) = 0` this is the
hypothesis `DualityAt M 3`, so the lower Ext groups are the derived functors of the top one.
-/

set_option autoImplicit false

open CategoryTheory Abelian

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u w

variable {R E : Type u} [CommRing R] [Ring E] [Algebra R E]

/-- `b, c, a - m` is a regular sequence on the left module `N`. -/
structure ModRegular (m : R) (b c a : E) (N : Type u) [AddCommGroup N] [Module E N] : Prop where
  reg₁ : ∀ x : N, b • x = 0 → x = 0
  reg₂ : ∀ x y : N, c • x = b • y → ∃ z : N, x = b • z
  reg₃ : ∀ x y z : N, (a - algebraMap R E m) • x = b • y + c • z → ∃ y' z' : N, x = b • y' + c • z'

/-- A left regular sequence is regular on a free module. -/
theorem LeftRegular.finsupp {m : R} {b c a : E} (h : LeftRegular m b c a) (ι : Type u) :
    ModRegular m b c a (ι →₀ E) where
  reg₁ x hx := Finsupp.ext fun i => h.reg₁ _ (DFunLike.congr_fun hx i)
  reg₂ x y hx := by
    obtain ⟨g, h0, hg⟩ := exists_coeff (A := E) (B := E) (fun u z => u = b * z) (mul_zero b).symm
    refine ⟨x.mapRange g h0, Finsupp.ext fun i => ?_⟩
    exact hg _ (h.reg₂ _ _ (DFunLike.congr_fun hx i))
  reg₃ x y z hx := by
    obtain ⟨g, h0, hg⟩ := exists_coeff (A := E) (B := E × E) (fun u z => u = b * z.1 + c * z.2)
      (by change (0 : E) = b * 0 + c * 0; rw [mul_zero, mul_zero, add_zero])
    refine ⟨x.mapRange (fun u => (g u).1) (by (try dsimp only); rw [h0]; rfl), x.mapRange (fun u => (g u).2) (by (try dsimp only); rw [h0]; rfl),
      Finsupp.ext fun i => ?_⟩
    obtain ⟨y', z', e⟩ := h.reg₃ _ _ _ (DFunLike.congr_fun hx i)
    exact hg _ ⟨(y', z'), e⟩

/-- Regularity passes to a direct summand. -/
theorem ModRegular.retract {m : R} {b c a : E} {F N : Type u} [AddCommGroup F] [Module E F] [AddCommGroup N] [Module E N]
    (h : ModRegular m b c a F) (s : N →ₗ[E] F) (r : F →ₗ[E] N) (hrs : ∀ x, r (s x) = x) : ModRegular m b c a N where
  reg₁ x hx := by rw [← hrs x, h.reg₁ (s x) (by rw [← map_smul, hx, map_zero]), map_zero]
  reg₂ x y hx := by
    obtain ⟨z, hz⟩ := h.reg₂ (s x) (s y) (by rw [← map_smul, hx, map_smul])
    exact ⟨r z, by rw [← hrs x, hz, map_smul]⟩
  reg₃ x y z hx := by
    obtain ⟨y', z', hz⟩ := h.reg₃ (s x) (s y) (s z) (by rw [← map_smul, hx, map_add, map_smul, map_smul])
    exact ⟨r y', r z', by rw [← hrs x, hz, map_add, map_smul, map_smul]⟩

theorem LeftRegular.projective {m : R} {b c a : E} (h : LeftRegular m b c a) (N : Type u) [AddCommGroup N] [Module E N]
    [Module.Projective E N] : ModRegular m b c a N := by
  obtain ⟨s, hs⟩ := Module.projective_lifting_property (Finsupp.linearCombination E (id : N → N)) LinearMap.id
    (Finsupp.linearCombination_id_surjective E N)
  exact (h.finsupp N).retract s (Finsupp.linearCombination E (id : N → N)) (LinearMap.congr_fun hs)

variable {q : Rˣ} {l : R} {b c a : E} {N : Type u} [AddCommGroup N] [Module E N]

/-- `q` acts injectively. -/
theorem unit_smul_mod {x : N} (h : algebraMap R E q • x = 0) : x = 0 := by
  rw [← one_smul E x, ← map_one (algebraMap R E), ← Units.inv_mul q, map_mul, mul_smul, h, smul_zero]

theorem QTriple.mod_b (h : QTriple q b c a) (r : R) (x : N) :
    (a - algebraMap R E (q * r)) • b • x = algebraMap R E q • b • (a - algebraMap R E r) • x := by
  rw [← mul_smul, h.sub_mul_b, Algebra.smul_def, mul_smul, mul_smul]

theorem QTriple.mod_c (h : QTriple q b c a) (r : R) (x : N) :
    (a - algebraMap R E (q * r)) • c • x = algebraMap R E q • c • (a - algebraMap R E r) • x := by
  rw [← mul_smul, h.sub_mul_c, Algebra.smul_def, mul_smul, mul_smul]

theorem scalar_comm (r : R) (e : E) (x : N) : e • algebraMap R E r • x = algebraMap R E r • e • x := by
  rw [← mul_smul, ← Algebra.commutes, mul_smul]

theorem QTriple.mod_bc (h : QTriple q b c a) (x : N) : b • c • x = c • b • x := by
  rw [← mul_smul, h.bc, mul_smul]

/-- Exactness of the dual complex at the first `N³`. -/
theorem mod_exact₁ (h : QTriple q b c a) (hr : ModRegular (q * (q * l)) b c a N) (u₁ u₂ u₃ : N)
    (h1 : b • u₂ = c • u₁) (h2 : (a - algebraMap R E (q * l)) • u₁ = algebraMap R E q • b • u₃) :
    ∃ t : N, u₁ = b • t ∧ u₂ = c • t ∧ u₃ = (a - algebraMap R E l) • t := by
  obtain ⟨t, ht⟩ := hr.reg₂ u₁ u₂ h1.symm
  refine ⟨t, ht, ?_, ?_⟩
  · refine sub_eq_zero.1 (hr.reg₁ _ ?_)
    rw [smul_sub, h1, ht, h.mod_bc, sub_self]
  · refine sub_eq_zero.1 (hr.reg₁ _ (unit_smul_mod (E := E) (q := q) ?_))
    rw [smul_sub, smul_sub, ← h2, ht, h.mod_b, sub_self]

/-- Exactness of the dual complex at the second `N³`. -/
theorem mod_exact₂ (h : QTriple q b c a) (hr : ModRegular (q * (q * l)) b c a N) (u₁ u₂ u₃ : N)
    (h1 : (a - algebraMap R E (q * (q * l))) • u₁ + algebraMap R E q • c • u₂ = algebraMap R E q • b • u₃) :
    ∃ t₁ t₂ t₃ : N, u₁ = b • t₂ - c • t₁ ∧ u₂ = (a - algebraMap R E (q * l)) • t₁ - algebraMap R E q • b • t₃ ∧
      u₃ = (a - algebraMap R E (q * l)) • t₂ - algebraMap R E q • c • t₃ := by
  obtain ⟨t₂, t₁, ht⟩ := hr.reg₃ u₁ (algebraMap R E q • u₃) (-(algebraMap R E q • u₂)) (by
    rw [scalar_comm, smul_neg, scalar_comm, ← sub_eq_add_neg, ← h1, add_sub_cancel_right])
  have key : c • (u₂ - (a - algebraMap R E (q * l)) • (-t₁)) = b • (u₃ - (a - algebraMap R E (q * l)) • t₂) := by
    refine sub_eq_zero.1 (unit_smul_mod (E := E) (q := q) ?_)
    rw [ht, smul_add, h.mod_b, h.mod_c] at h1
    rw [smul_neg, sub_neg_eq_add, smul_add, smul_sub, smul_sub, smul_add, smul_sub, ← h1]
    abel
  obtain ⟨s, hs⟩ := hr.reg₂ _ _ key
  have hs' : u₃ - (a - algebraMap R E (q * l)) • t₂ = c • s := by
    refine sub_eq_zero.1 (hr.reg₁ _ ?_)
    rw [smul_sub, ← key, hs, h.mod_bc, sub_self]
  have hq : ∀ x : N, algebraMap R E q • algebraMap R E ((q⁻¹ : Rˣ) : R) • x = x := fun x => by
    rw [← mul_smul, ← map_mul, Units.mul_inv, map_one, one_smul]
  refine ⟨-t₁, t₂, -(algebraMap R E ((q⁻¹ : Rˣ) : R) • s), ?_, ?_, ?_⟩
  · rw [ht, smul_neg, sub_neg_eq_add]
  · rw [smul_neg b, scalar_comm, smul_neg (algebraMap R E q), hq, ← hs]; abel
  · rw [smul_neg c, scalar_comm, smul_neg (algebraMap R E q), hq, ← hs']; abel

section Resolution

variable {M : Type u} [AddCommGroup M] [Module E M] {aug : E →ₗ[E] M} (h : Resolved q l b c a aug)
  (hr : ModRegular (q * (q * l)) b c a N)

include h hr

/-- `Hom (M, N) = 0`. -/
theorem Resolved.hom_eq_zero' (φ : M →ₗ[E] N) : φ = 0 := by
  have h1 : b • φ (aug 1) = 0 := by
    have : aug b = 0 := (h.ker b).2 ⟨(1, 0, 0), by
      change (1 : E) * b + 0 * c + 0 * _ = b
      rw [one_mul, zero_mul, zero_mul, add_zero, add_zero]⟩
    rw [← map_smul, ← map_smul, smul_eq_mul, mul_one, this, map_zero]
  refine LinearMap.ext fun m => ?_
  obtain ⟨e, rfl⟩ := h.surj m
  rw [← mul_one e, ← smul_eq_mul, map_smul, map_smul, hr.reg₁ _ h1, smul_zero, LinearMap.zero_apply]

variable [HasExt.{w} (ModuleCat.{u} E)]

/-- `Ext¹ (M, N) = 0`. -/
theorem Resolved.ext_one_eq_zero' (x : Ext (ModuleCat.of E M) (ModuleCat.of E N) 1) : x = 0 := by
  obtain ⟨φ, rfl⟩ := exists_shift_one h.exact₁ x
  let ψ : (E × E × E) →ₗ[E] N := φ ∘ₗ toKer₁ h
  have hψ : ∀ v, ψ (d₂ q l b c a v) = 0 := fun v => by
    have : toKer₁ h (d₂ q l b c a v) = 0 := Subtype.ext (d₁_comp_d₂ h.triple v)
    rw [LinearMap.comp_apply, this, map_zero]
  have e₁ := hψ (1, 0, 0)
  have e₂ := hψ (0, 1, 0)
  rw [apply_prod] at e₁ e₂
  simp only [d₂, LinearMap.coe_mk, AddHom.coe_mk, zero_mul, one_mul, zero_sub, add_zero, sub_zero, smul_zero,
    neg_zero, zero_smul, neg_smul, Algebra.smul_def, mul_smul] at e₁ e₂
  obtain ⟨t, h1, h2, h3⟩ := mod_exact₁ h.triple hr (ψ (1, 0, 0)) (ψ (0, 1, 0)) (ψ (0, 0, 1))
    (neg_add_eq_zero.1 e₁).symm (by rw [← sub_eq_add_neg] at e₂; exact sub_eq_zero.1 e₂)
  refine (shift_zero h.exact₁ φ).2 ⟨LinearMap.toSpanSingleton E N t, fun y => ?_⟩
  obtain ⟨v, hv⟩ := (h.ker y.1).1 y.2
  have hy : y = toKer₁ h v := Subtype.ext hv.symm
  have : φ y = ψ v := by rw [hy]; rfl
  rw [this, apply_prod, h1, h2, h3]
  change _ = (y : E) • t
  rw [← hv]
  change _ = (v.1 * b + v.2.1 * c + v.2.2 * (a - algebraMap R E l)) • t
  simp only [add_smul, mul_smul]

/-- `Ext² (M, N) = 0`. -/
theorem Resolved.ext_two_eq_zero' (x : Ext (ModuleCat.of E M) (ModuleCat.of E N) 2) : x = 0 := by
  obtain ⟨x₁, rfl⟩ := exists_shift h.exact₁ (n := 1) rfl x
  obtain ⟨φ, rfl⟩ := exists_shift_one h.exact₂ x₁
  let ψ : (E × E × E) →ₗ[E] N := φ ∘ₗ toKer₂ h
  have e₁ : ψ (d₃ q l b c a 1) = 0 := by
    have : toKer₂ h (d₃ q l b c a 1) = 0 := Subtype.ext (d₂_comp_d₃ h.triple 1)
    rw [LinearMap.comp_apply, this, map_zero]
  rw [apply_prod] at e₁
  simp only [d₃, LinearMap.coe_mk, AddHom.coe_mk, one_mul, neg_smul, Algebra.smul_def, mul_smul] at e₁
  obtain ⟨t₁, t₂, t₃, h1, h2, h3⟩ := mod_exact₂ h.triple hr (ψ (1, 0, 0)) (ψ (0, 1, 0)) (ψ (0, 0, 1))
    (by rw [← sub_eq_add_neg] at e₁; exact sub_eq_zero.1 e₁)
  rw [(shift_zero h.exact₂ φ).2, Ext.comp_zero]
  refine ⟨ofRow t₁ t₂ t₃, fun y => ?_⟩
  obtain ⟨v, hv⟩ := QuantumKoszul.exact₁ h.triple h.regular y.1 y.2
  have hy : y = toKer₂ h v := Subtype.ext hv.symm
  have : φ y = ψ v := by rw [hy]; rfl
  rw [this, apply_prod, h1, h2, h3]
  change _ = ofRow t₁ t₂ t₃ (y : E × E × E)
  rw [← hv]
  change _ = (v.2.1 * (a - algebraMap R E (q * l)) - v.1 * c) • t₁ + (v.1 * b + v.2.2 * (a - algebraMap R E (q * l))) • t₂ +
    (-((q : R) • (v.2.1 * b + v.2.2 * c))) • t₃
  simp only [add_smul, sub_smul, smul_sub, neg_smul, Algebra.smul_def, mul_smul, mul_add, scalar_comm]
  abel

end Resolution

/-- **The duality hypothesis** for a module with a Koszul resolution. -/
theorem Resolved.dualityAt [HasExt.{w} (ModuleCat.{u} E)] {M : Type u} [AddCommGroup M] [Module E M] {aug : E →ₗ[E] M}
    (h : Resolved q l b c a aug) (hl : LeftRegular (q * (q * l)) b c a) : DualityAt (ModuleCat.of E M) 3 where
  low P hP i hi x := by
    haveI : Module.Projective E P := (IsProjective.iff_projective P).2 hP
    have hr := hl.projective P
    match i, hi with
    | 0, _ =>
      obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
      have : φ = 0 := ModuleCat.hom_ext (h.hom_eq_zero' hr φ.hom)
      rw [this, Ext.mk₀_zero]
    | 1, _ => exact h.ext_one_eq_zero' hr x
    | 2, _ => exact h.ext_two_eq_zero' hr x
  high N x := h.ext_vanish N 0 x

end MathlibExt.QuantumKoszul
