import MathlibExt.QuantumKoszul.Complex
import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExactSequences
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.LinearAlgebra.FreeModule.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Ext groups of a module resolved by the Koszul complex

Let `b, c, a` be a `q`-normal triple in an `R`-algebra `E`, with `b, c, a - l` right regular, and let `M` be a left
`E`-module with a surjection `E → M` whose kernel is `E b + E c + E (a - l)`.

* `ext_vanish`: `Extⁱ (M, N) = 0` for `i ≥ 4` and every `E`-module `N`.
* `exists_ext_three`: there is one class `η ∈ Ext³ (M, E)` such that, for every `N`, the map `N → Ext³ (M, N)`,
  `n ↦ η` followed by `E → N`, `e ↦ e n`, is onto and has the kernel `b N + c N + (a - q² l) N`.
* `hom_eq_zero`, `ext_one_eq_zero`, `ext_two_eq_zero`: `Extⁱ (M, E) = 0` for `i = 0, 1, 2` if `b, c, a - q² l` is
  also left regular.
-/

set_option autoImplicit false

open CategoryTheory Abelian

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u w

variable {R E : Type u} [CommRing R] [Ring E] [Algebra R E]

/-- The short exact sequence of an injective and a surjective linear map. -/
def seq {X Y Z : Type u} [AddCommGroup X] [Module E X] [AddCommGroup Y] [Module E Y] [AddCommGroup Z] [Module E Z]
    (f : X →ₗ[E] Y) (g : Y →ₗ[E] Z) (h : ∀ x, g (f x) = 0) : ShortComplex (ModuleCat.{u} E) :=
  ShortComplex.mk (ModuleCat.ofHom f) (ModuleCat.ofHom g) (ModuleCat.hom_ext (LinearMap.ext h))

theorem seq_shortExact {X Y Z : Type u} [AddCommGroup X] [Module E X] [AddCommGroup Y] [Module E Y] [AddCommGroup Z]
    [Module E Z] (f : X →ₗ[E] Y) (g : Y →ₗ[E] Z) (h : ∀ x, g (f x) = 0) (hf : Function.Injective f)
    (hg : Function.Surjective g) (he : ∀ y, g y = 0 → ∃ x, f x = y) : (seq f g h).ShortExact where
  exact := (ShortComplex.moduleCat_exact_iff _).2 he
  mono_f := (ModuleCat.mono_iff_injective _).2 hf
  epi_g := (ModuleCat.epi_iff_surjective _).2 hg

section Shift

variable [HasExt.{w} (ModuleCat.{u} E)] {X Y Z N : Type u} [AddCommGroup X] [Module E X] [AddCommGroup Y] [Module E Y]
  [AddCommGroup Z] [Module E Z] [AddCommGroup N] [Module E N] {f : X →ₗ[E] Y} {g : Y →ₗ[E] Z}
  {h : ∀ x, g (f x) = 0} (hS : (seq f g h).ShortExact)

/-- The class in `Ext¹ (Z, X)` of a short exact sequence. -/
def seqClass : Ext (ModuleCat.of E Z) (ModuleCat.of E X) 1 := hS.extClass

/-- Dimension shifting: every class of positive degree comes from one degree lower. -/
theorem exists_shift [Module.Free E Y] {n m : ℕ} (hn : 1 + n = m) (x : Ext (ModuleCat.of E Z) (ModuleCat.of E N) m) :
    ∃ y : Ext (ModuleCat.of E X) (ModuleCat.of E N) n, (seqClass hS).comp y hn = x := by
  obtain rfl : m = n + 1 := by omega
  haveI : Projective (ModuleCat.of E Y) := ModuleCat.projective_of_free (Module.Free.chooseBasis E Y)
  exact Ext.contravariant_sequence_exact₃ hS _ x (Ext.eq_zero_of_projective (P := ModuleCat.of E Y) _) hn

/-- In positive degree the shift is injective. -/
theorem shift_injective [Module.Free E Y] {n m : ℕ} (hn : 1 + (n + 1) = m)
    (y : Ext (ModuleCat.of E X) (ModuleCat.of E N) (n + 1)) (hy : (seqClass hS).comp y hn = 0) : y = 0 := by
  haveI : Projective (ModuleCat.of E Y) := ModuleCat.projective_of_free (Module.Free.chooseBasis E Y)
  obtain ⟨z, hz⟩ := Ext.contravariant_sequence_exact₁ hS _ y hn hy
  have : z = 0 := Ext.eq_zero_of_projective (P := ModuleCat.of E Y) z
  rw [← hz, this, Ext.comp_zero]

/-- In degree `0` the shift kills exactly the maps that extend. -/
theorem shift_zero (φ : X →ₗ[E] N) : (seqClass hS).comp (Ext.mk₀ (ModuleCat.ofHom φ)) (add_zero 1) = 0 ↔
    ∃ ψ : Y →ₗ[E] N, ∀ x, φ x = ψ (f x) := by
  constructor
  · intro hy
    obtain ⟨z, hz⟩ := Ext.contravariant_sequence_exact₁ hS _ (Ext.mk₀ (ModuleCat.ofHom φ)) (add_zero 1) hy
    obtain ⟨ψ, rfl⟩ := (Ext.mk₀_bijective _ _).2 z
    have : (seq f g h).f ≫ ψ = ModuleCat.ofHom φ := (Ext.mk₀_bijective _ _).1 (by rw [← hz, Ext.mk₀_comp_mk₀])
    exact ⟨ψ.hom, fun x => (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom this) x).symm⟩
  · rintro ⟨ψ, hψ⟩
    have : ModuleCat.ofHom φ = (seq f g h).f ≫ ModuleCat.ofHom ψ := ModuleCat.hom_ext (LinearMap.ext hψ)
    rw [this, ← Ext.mk₀_comp_mk₀]
    exact hS.extClass_comp_assoc _

/-- Every class of degree `1` comes from a map. -/
theorem exists_shift_one [Module.Free E Y] (x : Ext (ModuleCat.of E Z) (ModuleCat.of E N) 1) :
    ∃ φ : X →ₗ[E] N, (seqClass hS).comp (Ext.mk₀ (ModuleCat.ofHom φ)) (add_zero 1) = x := by
  obtain ⟨y, rfl⟩ := exists_shift hS (add_zero 1) x
  obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 y
  exact ⟨φ.hom, rfl⟩

end Shift

/-- A module with a presentation by the Koszul complex. -/
structure Resolved (q : Rˣ) (l : R) (b c a : E) {M : Type u} [AddCommGroup M] [Module E M] (aug : E →ₗ[E] M) :
    Prop where
  triple : QTriple q b c a
  regular : RightRegular l b c a
  surj : Function.Surjective aug
  ker : ∀ e, aug e = 0 ↔ ∃ v, d₁ l b c a v = e

omit [CommRing R] [Algebra R E] in
/-- A map out of `E³` is given by the images of the three basis vectors. -/
theorem apply_prod {N : Type u} [AddCommGroup N] [Module E N] (ψ : (E × E × E) →ₗ[E] N) (v : E × E × E) :
    ψ v = v.1 • ψ (1, 0, 0) + v.2.1 • ψ (0, 1, 0) + v.2.2 • ψ (0, 0, 1) := by
  rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
  congr 1
  simp only [Prod.smul_mk, smul_eq_mul, mul_one, mul_zero, Prod.mk_add_mk, add_zero, zero_add]

section Resolution

variable {q : Rˣ} {l : R} {b c a : E} {M : Type u} [AddCommGroup M] [Module E M] {aug : E →ₗ[E] M}
  (h : Resolved q l b c a aug)

include h

theorem Resolved.aug_d₁ (v : E × E × E) : aug (d₁ l b c a v) = 0 := (h.ker _).2 ⟨v, rfl⟩

/-- `0 → ker aug → E → M → 0`. -/
theorem Resolved.exact₁ : (seq (LinearMap.ker aug).subtype aug fun x => x.2).ShortExact :=
  seq_shortExact _ _ _ Subtype.val_injective h.surj fun y hy => ⟨⟨y, hy⟩, rfl⟩

omit h in
/-- `d₁` as a map onto the kernel. -/
def toKer₁ (h : Resolved q l b c a aug) : (E × E × E) →ₗ[E] LinearMap.ker aug :=
  (d₁ l b c a).codRestrict _ h.aug_d₁

/-- `0 → ker d₁ → E³ → ker aug → 0`. -/
theorem Resolved.exact₂ : (seq (LinearMap.ker (d₁ l b c a)).subtype (toKer₁ h) fun x => Subtype.ext x.2).ShortExact :=
  seq_shortExact _ _ _ Subtype.val_injective
    (fun y => by obtain ⟨v, hv⟩ := (h.ker y.1).1 y.2; exact ⟨v, Subtype.ext hv⟩)
    fun y hy => ⟨⟨y, congrArg Subtype.val hy⟩, rfl⟩

omit h in
/-- `d₂` as a map onto the kernel of `d₁`. -/
def toKer₂ (h : Resolved q l b c a aug) : (E × E × E) →ₗ[E] LinearMap.ker (d₁ l b c a) :=
  (d₂ q l b c a).codRestrict _ (d₁_comp_d₂ h.triple)

/-- `0 → E → E³ → ker d₁ → 0`. -/
theorem Resolved.exact₃ :
    (seq (d₃ q l b c a) (toKer₂ h) fun x => Subtype.ext (d₂_comp_d₃ h.triple x)).ShortExact :=
  seq_shortExact _ _ _ (d₃_injective h.regular)
    (fun y => by obtain ⟨v, hv⟩ := QuantumKoszul.exact₁ h.triple h.regular y.1 y.2; exact ⟨v, Subtype.ext hv⟩)
    fun y hy => QuantumKoszul.exact₂ h.triple h.regular y (congrArg Subtype.val hy)

omit h in
/-- The map `E³ → N` with given images of the basis vectors. -/
def ofRow {N : Type u} [AddCommGroup N] [Module E N] (n₁ n₂ n₃ : N) : (E × E × E) →ₗ[E] N where
  toFun v := v.1 • n₁ + v.2.1 • n₂ + v.2.2 • n₃
  map_add' v w := by simp only [Prod.fst_add, Prod.snd_add, add_smul]; abel
  map_smul' e v := by simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_smul, smul_add, RingHom.id_apply]

variable [HasExt.{w} (ModuleCat.{u} E)]

/-- **`Extⁱ (M, N) = 0` for `i ≥ 4`.** -/
theorem Resolved.ext_vanish (N : Type u) [AddCommGroup N] [Module E N] (n : ℕ)
    (x : Ext (ModuleCat.of E M) (ModuleCat.of E N) (n + 4)) : x = 0 := by
  obtain ⟨x₁, rfl⟩ := exists_shift h.exact₁ (n := n + 3) (by omega) x
  obtain ⟨x₂, rfl⟩ := exists_shift h.exact₂ (n := n + 2) (by omega) x₁
  obtain ⟨x₃, rfl⟩ := exists_shift h.exact₃ (n := n + 1) (by omega) x₂
  haveI : Projective (ModuleCat.of E E) := ModuleCat.projective_of_free (Module.Free.chooseBasis E E)
  rw [Ext.eq_zero_of_projective x₃, Ext.comp_zero, Ext.comp_zero, Ext.comp_zero]

omit h [HasExt.{w} (ModuleCat.{u} E)] in
/-- The map `E → N`, `e ↦ e n`. -/
def toMod {N : Type u} [AddCommGroup N] [Module E N] (n : N) : ModuleCat.of E E ⟶ ModuleCat.of E N :=
  ModuleCat.ofHom (LinearMap.toSpanSingleton E N n)

omit h in
/-- The Yoneda class of the resolution. -/
def Resolved.top (h : Resolved q l b c a aug) : Ext (ModuleCat.of E M) (ModuleCat.of E E) 3 :=
  (seqClass h.exact₁).comp ((seqClass h.exact₂).comp (seqClass h.exact₃) (show 1 + 1 = 2 from rfl))
    (show 1 + 2 = 3 from rfl)

theorem Resolved.top_comp {N : Type u} [AddCommGroup N] [Module E N] (φ : ModuleCat.of E E ⟶ ModuleCat.of E N) :
    h.top.comp (Ext.mk₀ φ) (add_zero 3) = (seqClass h.exact₁).comp ((seqClass h.exact₂).comp
      ((seqClass h.exact₃).comp (Ext.mk₀ φ) (add_zero 1)) (show 1 + 1 = 2 from rfl)) (show 1 + 2 = 3 from rfl) := by
  rw [Resolved.top, Ext.comp_assoc_of_third_deg_zero, Ext.comp_assoc_of_third_deg_zero]

/-- Every class in `Ext³ (M, N)` is the image of the class of the resolution under a map `E → N`. -/
theorem Resolved.top_surjective {N : Type u} [AddCommGroup N] [Module E N]
    (x : Ext (ModuleCat.of E M) (ModuleCat.of E N) 3) : ∃ n : N, h.top.comp (Ext.mk₀ (toMod n)) (add_zero 3) = x := by
  obtain ⟨x₁, rfl⟩ := exists_shift h.exact₁ (n := 2) rfl x
  obtain ⟨x₂, rfl⟩ := exists_shift h.exact₂ (n := 1) rfl x₁
  obtain ⟨φ, rfl⟩ := exists_shift_one h.exact₃ x₂
  refine ⟨φ 1, (h.top_comp _).trans ?_⟩
  have : toMod (φ 1) = ModuleCat.ofHom φ := ModuleCat.hom_ext (LinearMap.ext_ring (one_smul E _))
  rw [this]

/-- **The kernel of `N → Ext³ (M, N)`** is `b N + c N + (a - q² l) N`. -/
theorem Resolved.top_eq_zero {N : Type u} [AddCommGroup N] [Module E N] (n : N) :
    h.top.comp (Ext.mk₀ (toMod n)) (add_zero 3) = 0 ↔
      ∃ n₁ n₂ n₃ : N, n = b • n₁ + c • n₂ + (a - algebraMap R E (q * (q * l))) • n₃ := by
  have hq : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
  rw [h.top_comp]
  constructor
  · intro h0
    obtain ⟨ψ, hψ⟩ := (shift_zero h.exact₃ _).1 (shift_injective h.exact₂ (n := 0) rfl _
      (shift_injective h.exact₁ (n := 1) rfl _ h0))
    have h1 := hψ 1
    rw [apply_prod, LinearMap.toSpanSingleton_apply, one_smul] at h1
    refine ⟨-(algebraMap R E q • ψ (0, 0, 1)), algebraMap R E q • ψ (0, 1, 0), ψ (1, 0, 0), ?_⟩
    rw [h1]
    change ((1 : E) * _) • _ + ((q : R) • ((1 : E) * c)) • _ + (-((q : R) • ((1 : E) * b))) • _ = _
    rw [one_mul, one_mul, one_mul, neg_smul, smul_neg, smul_smul, smul_smul, ← Algebra.commutes, ← Algebra.commutes,
      Algebra.smul_def, Algebra.smul_def]
    abel
  · rintro ⟨n₁, n₂, n₃, rfl⟩
    suffices h0 : (seqClass h.exact₃).comp (Ext.mk₀ (toMod (b • n₁ + c • n₂ +
        (a - algebraMap R E (q * (q * l))) • n₃))) (add_zero 1) = 0 by rw [h0, Ext.comp_zero, Ext.comp_zero]
    refine (shift_zero h.exact₃ (LinearMap.toSpanSingleton E N _)).2 ⟨ofRow n₃ (algebraMap R E ((q⁻¹ : Rˣ) : R) • n₂) (-(algebraMap R E ((q⁻¹ : Rˣ) : R) • n₁)), fun e => ?_⟩
    have hs : ∀ (x : E) (m : N), ((q : R) • (e * x)) • algebraMap R E ((q⁻¹ : Rˣ) : R) • m = e • x • m := fun x m => by
      rw [smul_smul, ← Algebra.commutes, ← Algebra.smul_def, smul_smul, hq, one_smul, mul_smul]
    change e • (b • n₁ + c • n₂ + (a - algebraMap R E (q * (q * l))) • n₃) =
      (e * (a - algebraMap R E (q * (q * l)))) • n₃ + ((q : R) • (e * c)) • algebraMap R E ((q⁻¹ : Rˣ) : R) • n₂ +
        (-((q : R) • (e * b))) • (-(algebraMap R E ((q⁻¹ : Rˣ) : R) • n₁))
    rw [neg_smul, smul_neg, neg_neg, hs, hs, mul_smul, smul_add, smul_add]
    abel

section Dual

variable (hl : LeftRegular (q * (q * l)) b c a)

include hl

omit [HasExt.{w} (ModuleCat.{u} E)] in
/-- `Hom (M, E) = 0`. -/
theorem Resolved.hom_eq_zero (φ : M →ₗ[E] E) : φ = 0 := by
  have h1 : b * φ (aug 1) = 0 := by
    have : aug b = 0 := (h.ker b).2 ⟨(1, 0, 0), by
      change (1 : E) * b + 0 * c + 0 * _ = b
      rw [one_mul, zero_mul, zero_mul, add_zero, add_zero]⟩
    rw [← smul_eq_mul, ← map_smul, ← map_smul, smul_eq_mul, mul_one, this, map_zero]
  refine LinearMap.ext fun m => ?_
  obtain ⟨e, rfl⟩ := h.surj m
  rw [← mul_one e, ← smul_eq_mul, map_smul, map_smul, hl.reg₁ _ h1, smul_zero, LinearMap.zero_apply]

/-- `Ext¹ (M, E) = 0`. -/
theorem Resolved.ext_one_eq_zero (x : Ext (ModuleCat.of E M) (ModuleCat.of E E) 1) : x = 0 := by
  obtain ⟨φ, rfl⟩ := exists_shift_one h.exact₁ x
  let ψ : (E × E × E) →ₗ[E] E := φ ∘ₗ toKer₁ h
  have hψ : ∀ v, ψ (d₂ q l b c a v) = 0 := fun v => by
    have : toKer₁ h (d₂ q l b c a v) = 0 := Subtype.ext (d₁_comp_d₂ h.triple v)
    rw [LinearMap.comp_apply, this, map_zero]
  have e₁ := hψ (1, 0, 0)
  have e₂ := hψ (0, 1, 0)
  rw [apply_prod] at e₁ e₂
  simp only [d₂, LinearMap.coe_mk, AddHom.coe_mk, zero_mul, one_mul, zero_sub, add_zero, sub_zero, smul_zero,
    neg_zero, smul_eq_mul, neg_mul, smul_mul_assoc] at e₁ e₂
  obtain ⟨t, h1, h2, h3⟩ := dual_exact₁ h.triple hl (ψ (1, 0, 0)) (ψ (0, 1, 0)) (ψ (0, 0, 1))
    (neg_add_eq_zero.1 e₁).symm (by rw [← sub_eq_add_neg] at e₂; exact sub_eq_zero.1 e₂)
  refine (shift_zero h.exact₁ φ).2 ⟨LinearMap.toSpanSingleton E E t, fun y => ?_⟩
  obtain ⟨v, hv⟩ := (h.ker y.1).1 y.2
  have hy : y = toKer₁ h v := Subtype.ext hv.symm
  have : φ y = ψ v := by rw [hy]; rfl
  rw [this, apply_prod, h1, h2, h3]
  change _ = (y : E) • t
  rw [← hv]
  change _ = (v.1 * b + v.2.1 * c + v.2.2 * (a - algebraMap R E l)) * t
  simp only [smul_eq_mul, add_mul, mul_assoc]

/-- `Ext² (M, E) = 0`. -/
theorem Resolved.ext_two_eq_zero (x : Ext (ModuleCat.of E M) (ModuleCat.of E E) 2) : x = 0 := by
  obtain ⟨x₁, rfl⟩ := exists_shift h.exact₁ (n := 1) rfl x
  obtain ⟨φ, rfl⟩ := exists_shift_one h.exact₂ x₁
  let ψ : (E × E × E) →ₗ[E] E := φ ∘ₗ toKer₂ h
  have e₁ : ψ (d₃ q l b c a 1) = 0 := by
    have : toKer₂ h (d₃ q l b c a 1) = 0 := Subtype.ext (d₂_comp_d₃ h.triple 1)
    rw [LinearMap.comp_apply, this, map_zero]
  rw [apply_prod] at e₁
  simp only [d₃, LinearMap.coe_mk, AddHom.coe_mk, one_mul, smul_eq_mul, neg_mul, smul_mul_assoc] at e₁
  obtain ⟨t₁, t₂, t₃, h1, h2, h3⟩ := dual_exact₂ h.triple hl (ψ (1, 0, 0)) (ψ (0, 1, 0)) (ψ (0, 0, 1))
    (by rw [← sub_eq_add_neg] at e₁; exact sub_eq_zero.1 e₁)
  rw [(shift_zero h.exact₂ φ).2, Ext.comp_zero]
  refine ⟨ofRow t₁ t₂ t₃, fun y => ?_⟩
  obtain ⟨v, hv⟩ := QuantumKoszul.exact₁ h.triple h.regular y.1 y.2
  have hy : y = toKer₂ h v := Subtype.ext hv.symm
  have : φ y = ψ v := by rw [hy]; rfl
  rw [this, apply_prod, h1, h2, h3]
  change _ = ofRow t₁ t₂ t₃ (y : E × E × E)
  rw [← hv]
  change _ = (v.2.1 * (a - algebraMap R E (q * l)) - v.1 * c) * t₁ + (v.1 * b + v.2.2 * (a - algebraMap R E (q * l))) * t₂ +
    -((q : R) • (v.2.1 * b + v.2.2 * c)) * t₃
  simp only [smul_eq_mul, add_mul, mul_sub, sub_mul, neg_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, smul_add]
  abel

end Dual

end Resolution

end MathlibExt.QuantumKoszul
