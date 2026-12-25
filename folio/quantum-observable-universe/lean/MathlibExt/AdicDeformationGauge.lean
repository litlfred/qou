/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.AdicDeformation
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.RingTheory.Finiteness.Subalgebra
import Mathlib.Tactic.NoncommRing

/-!
# The gauge group of a deformation over an adic parameter algebra

For a deformation `π : A → O` over `(R, 𝔞)` (`MathlibExt.AdicDeformation.IsAdicDeformation`), the
gauge group is the group of units of `A` congruent to `1` modulo `𝔞` (`gauge`). It is filtered by
`u ≡ 1 (mod 𝔞ⁿ⁺¹)` (`IsAdicDeformation.step`); the filtration is separated and complete
(`gauge_separated`, `gauge_complete`), and the symbol `u ↦ [u - 1]` identifies the `n`-th layer with
the additive group of `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ O` (`gaugeSymbol_mul`, `gaugeSymbol_eq_one`,
`gaugeSymbol_surj`). Conjugation acts trivially on the layers (`gaugeSymbol_conj`).

-- Ref: [yekutieli2015-twisted-dq] §5 (the pronilpotent gauge groups)
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.AdicDeformation

universe w

section Layer

variable {R : Type w} [CommRing R] (𝔞 : Ideal R) (n : ℕ) {O P Q : Type w}
  [CommRing O] [Algebra R O] [CommRing P] [Algebra R P] [CommRing Q] [Algebra R Q]

/-- The additive group of `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ O`, written multiplicatively. -/
abbrev LayerGroup (O : Type w) [CommRing O] [Algebra R O] : Type w :=
  Multiplicative (grPiece 𝔞 (n + 1) ⊗[R] O)

/-- The map of layers induced by an algebra homomorphism `O → P`. -/
noncomputable def LayerGroup.map (f : O →ₐ[R] P) : LayerGroup 𝔞 n O →* LayerGroup 𝔞 n P :=
  AddMonoidHom.toMultiplicative (f.toLinearMap.lTensor (grPiece 𝔞 (n + 1))).toAddMonoidHom

theorem LayerGroup.map_id : LayerGroup.map 𝔞 n (AlgHom.id R O) = MonoidHom.id _ :=
  MonoidHom.ext fun x => congrArg Multiplicative.ofAdd
    (LinearMap.lTensor_id_apply (grPiece 𝔞 (n + 1)) O (Multiplicative.toAdd x))

theorem LayerGroup.map_comp (g : P →ₐ[R] Q) (f : O →ₐ[R] P) :
    LayerGroup.map 𝔞 n (g.comp f) = (LayerGroup.map 𝔞 n g).comp (LayerGroup.map 𝔞 n f) :=
  MonoidHom.ext fun x => congrArg Multiplicative.ofAdd
    (LinearMap.lTensor_comp_apply (grPiece 𝔞 (n + 1)) g.toLinearMap f.toLinearMap
      (Multiplicative.toAdd x))

end Layer

/-! ### The gauge group and its filtration -/

section Gauge

variable {R A O : Type w} [CommRing R] [Ring A] [Algebra R A] [CommRing O] [Algebra R O]
  {𝔞 : Ideal R} {π : A →ₐ[R] O}

/-- The gauge group: the units congruent to `1` modulo `𝔞`. -/
def gauge (π : A →ₐ[R] O) : Subgroup Aˣ := (Units.map (π : A →* O)).ker

theorem mem_gauge {u : Aˣ} : u ∈ gauge π ↔ π u = 1 := by
  rw [gauge, MonoidHom.mem_ker, Units.ext_iff]; rfl

namespace IsAdicDeformation

/-- The `n`-th step of the filtration: `u ≡ 1` modulo `𝔞ⁿ⁺¹`. -/
def step (𝔞 : Ideal R) (π : A →ₐ[R] O) (n : ℕ) : Subgroup (gauge π) where
  carrier := {u | (u.1 : A) - 1 ∈ fil 𝔞 A (n + 1)}
  one_mem' := by
    change (1 : A) - 1 ∈ fil 𝔞 A (n + 1)
    rw [sub_self]; exact zero_mem _
  mul_mem' := by
    intro u v hu hv
    have e : ((u * v).1 : A) - 1 = ((u.1 : A) - 1) * v.1 + ((v.1 : A) - 1) := by
      push_cast
      noncomm_ring
    change ((u * v).1 : A) - 1 ∈ fil 𝔞 A (n + 1)
    rw [e]
    exact add_mem (fil_mul_right _ hu) hv
  inv_mem' := by
    intro u hu
    have e : ((u⁻¹).1 : A) - 1 = -(((u.1 : A) - 1) * (u.1⁻¹ : Aˣ)) := by
      rw [sub_mul, Units.mul_inv, one_mul, neg_sub]; rfl
    change ((u⁻¹).1 : A) - 1 ∈ fil 𝔞 A (n + 1)
    rw [e]
    exact neg_mem (fil_mul_right _ hu)

theorem mem_step {n : ℕ} {u : gauge π} : u ∈ step 𝔞 π n ↔ (u.1 : A) - 1 ∈ fil 𝔞 A (n + 1) := Iff.rfl

/-- The symbol of a gauge element: the symbol of `u - 1` in `(𝔞ⁿ⁺¹/𝔞ⁿ⁺²) ⊗ O`. -/
noncomputable def gaugeSymbol (𝔞 : Ideal R) (π : A →ₐ[R] O) (n : ℕ) (u : gauge π) :
    LayerGroup 𝔞 n O :=
  Multiplicative.ofAdd (symbol 𝔞 π (n + 1) ((u.1 : A) - 1))

variable (H : IsAdicDeformation 𝔞 π)

include H

theorem step_zero : step 𝔞 π 0 = ⊤ :=
  eq_top_iff.2 fun u _ => H.mem_fil_one.1 (by rw [map_sub, mem_gauge.1 u.2, map_one, sub_self])

theorem gaugeSymbol_mul {n : ℕ} {u v : gauge π} (hu : u ∈ step 𝔞 π n) (hv : v ∈ step 𝔞 π n) :
    gaugeSymbol 𝔞 π n (u * v) = gaugeSymbol 𝔞 π n u * gaugeSymbol 𝔞 π n v := by
  have e : ((u * v).1 : A) - 1 = 1 * ((u.1 : A) - 1) * v.1 + ((v.1 : A) - 1) := by
    push_cast
    noncomm_ring
  rw [gaugeSymbol, gaugeSymbol, gaugeSymbol, ← ofAdd_add, e,
    H.symbol_add (fil_mul_right _ (fil_mul_left _ hu)) hv,
    H.symbol_mul_mul hu _ _ (by rw [map_one, one_mul]; exact mem_gauge.1 v.2)]

theorem gaugeSymbol_eq_one {n : ℕ} {u : gauge π} (hu : u ∈ step 𝔞 π n) :
    gaugeSymbol 𝔞 π n u = 1 ↔ u ∈ step 𝔞 π (n + 1) := by
  rw [gaugeSymbol, ← ofAdd_zero, Multiplicative.ofAdd.injective.eq_iff]
  exact H.symbol_eq_zero hu

theorem gaugeSymbol_surj (n : ℕ) (l : LayerGroup 𝔞 n O) :
    ∃ u ∈ step 𝔞 π n, gaugeSymbol 𝔞 π n u = l := by
  obtain ⟨y, hy, e⟩ := H.exists_symbol_eq (n + 1) (Multiplicative.toAdd l)
  have h1 : y ∈ fil 𝔞 A 1 :=
    Submodule.smul_mono_left (Ideal.pow_le_pow_right (Nat.le_add_left 1 n)) hy
  obtain ⟨u, hu⟩ := H.isUnit_of_sub_one_mem (x := 1 + y) (by rwa [add_sub_cancel_left])
  have e' : (u : A) - 1 = y := by rw [hu, add_sub_cancel_left]
  have hg : u ∈ gauge π := mem_gauge.2 (by rw [hu, map_add, H.mem_fil_one.2 h1, map_one, add_zero])
  refine ⟨⟨u, hg⟩, mem_step.2 (by rw [e']; exact hy), ?_⟩
  rw [gaugeSymbol, e', e]; rfl

omit H in
theorem conj_sub_one (v u : gauge π) : ((v * u * v⁻¹).1 : A) - 1 =
    v.1 * ((u.1 : A) - 1) * (v.1⁻¹ : Aˣ) := by
  rw [mul_sub, sub_mul, mul_one, Units.mul_inv]; rfl

omit H in
theorem conj_mem_step {n : ℕ} (v : gauge π) {u : gauge π} (hu : u ∈ step 𝔞 π n) :
    v * u * v⁻¹ ∈ step 𝔞 π n := by
  rw [mem_step, conj_sub_one]
  exact fil_mul_right _ (fil_mul_left _ hu)

theorem gaugeSymbol_conj {n : ℕ} (v : gauge π) {u : gauge π} (hu : u ∈ step 𝔞 π n) :
    gaugeSymbol 𝔞 π n (v * u * v⁻¹) = gaugeSymbol 𝔞 π n u := by
  rw [gaugeSymbol, conj_sub_one, H.symbol_mul_mul hu _ _ (by rw [← map_mul, Units.mul_inv, map_one])]
  rfl

theorem gauge_separated (u : gauge π) (hu : ∀ n, u ∈ step 𝔞 π n) : u = 1 :=
  Subtype.ext (Units.ext (sub_eq_zero.1 (H.separated fun n => fil_succ_le n (hu n))))

theorem gauge_complete (s : ℕ → gauge π) (hs : ∀ n, s (n + 1) * (s n)⁻¹ ∈ step 𝔞 π n) :
    ∃ x : gauge π, ∀ n, x * (s n)⁻¹ ∈ step 𝔞 π n := by
  have quot : ∀ (u v : gauge π) (n : ℕ), u * v⁻¹ ∈ step 𝔞 π n ↔
      (u.1 : A) - v.1 ∈ fil 𝔞 A (n + 1) := by
    intro u v n
    have e : ((u * v⁻¹).1 : A) - 1 = ((u.1 : A) - v.1) * (v.1⁻¹ : Aˣ) := by
      rw [sub_mul, Units.mul_inv]; rfl
    rw [mem_step, e]
    refine ⟨fun h => ?_, fun h => fil_mul_right _ h⟩
    have h' := fil_mul_right (v.1 : A) h
    rwa [mul_assoc, Units.inv_mul, mul_one] at h'
  obtain ⟨x, hx⟩ := H.exists_lim (fun n => ((s n).1 : A)) fun n => (quot _ _ n).1 (hs n)
  have h0 : π x = 1 := by
    rw [← sub_add_cancel x ((s 0).1 : A), map_add, H.mem_fil_one.2 (hx 0), zero_add]
    exact mem_gauge.1 (s 0).2
  obtain ⟨u, rfl⟩ := H.isUnit_of_sub_one_mem (x := x)
    (H.mem_fil_one.1 (by rw [map_sub, h0, map_one, sub_self]))
  exact ⟨⟨u, mem_gauge.2 h0⟩, fun n => (quot ⟨u, mem_gauge.2 h0⟩ (s n) n).2 (hx n)⟩

end IsAdicDeformation

variable {B P : Type w} [Ring B] [Algebra R B] [CommRing P] [Algebra R P] {ρ : B →ₐ[R] P}

/-- An algebra homomorphism over `f : O → P` maps gauge elements to gauge elements. -/
def gaugeMap (φ : A →ₐ[R] B) (f : O →ₐ[R] P) (e : ∀ x, ρ (φ x) = f (π x)) : gauge π →* gauge ρ :=
  ((Units.map (φ : A →* B)).comp (gauge π).subtype).codRestrict _ fun u =>
    mem_gauge.2 ((e _).trans ((congrArg f (mem_gauge.1 u.2)).trans (map_one f)))

theorem gaugeMap_sub_one (φ : A →ₐ[R] B) (f : O →ₐ[R] P) (e : ∀ x, ρ (φ x) = f (π x))
    (u : gauge π) : ((gaugeMap φ f e u).1 : B) - 1 = φ ((u.1 : A) - 1) := by
  rw [map_sub, map_one]; rfl

theorem gaugeMap_mem (φ : A →ₐ[R] B) (f : O →ₐ[R] P) (e : ∀ x, ρ (φ x) = f (π x)) {n : ℕ}
    {u : gauge π} (hu : u ∈ IsAdicDeformation.step 𝔞 π n) :
    gaugeMap φ f e u ∈ IsAdicDeformation.step 𝔞 ρ n := by
  rw [IsAdicDeformation.mem_step, gaugeMap_sub_one]
  exact fil_map φ hu

theorem gaugeSymbol_gaugeMap (H : IsAdicDeformation 𝔞 π) (H' : IsAdicDeformation 𝔞 ρ)
    (φ : A →ₐ[R] B) (f : O →ₐ[R] P) (e : ∀ x, ρ (φ x) = f (π x)) {n : ℕ} {u : gauge π}
    (hu : u ∈ IsAdicDeformation.step 𝔞 π n) :
    IsAdicDeformation.gaugeSymbol 𝔞 ρ n (gaugeMap φ f e u) =
      LayerGroup.map 𝔞 n f (IsAdicDeformation.gaugeSymbol 𝔞 π n u) := by
  rw [IsAdicDeformation.gaugeSymbol, gaugeMap_sub_one, H.symbol_map H' φ f e hu]; rfl

/-- A map of deformations of the same algebra, over the identity, is injective. -/
theorem IsAdicDeformation.eq_zero_of_map {A B O : Type w} [Ring A] [Algebra R A] [Ring B]
    [Algebra R B] [CommRing O] [Algebra R O] {π : A →ₐ[R] O} {ρ : B →ₐ[R] O}
    (H : IsAdicDeformation 𝔞 π) (H' : IsAdicDeformation 𝔞 ρ) (φ : A →ₐ[R] B)
    (e : ∀ x, ρ (φ x) = π x) {x : A} (hx : φ x = 0) : x = 0 := by
  refine H.separated fun n => ?_
  induction n with
  | zero => rw [fil_zero]; trivial
  | succ n ih =>
    have h := H.symbol_map H' φ (AlgHom.id R O) e ih
    rw [hx, H'.symbol_eq_zero_of_mem (zero_mem _)] at h
    exact (H.symbol_eq_zero ih).1 (h.trans (LinearMap.lTensor_id_apply _ _ _)).symm

end Gauge

/-! ### Transport of deformations along isomorphisms -/

section Transport

variable {R : Type w} [CommRing R] {𝔞 : Ideal R}

theorem IsAdicDeformation.of_equiv {A B O : Type w} [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    [CommRing O] [Algebra R O] {ρ : B →ₐ[R] O} (H : IsAdicDeformation 𝔞 ρ) (e : A ≃ₐ[R] B)
    (π : A →ₐ[R] O) (h : ∀ x, π x = ρ (e x)) : IsAdicDeformation 𝔞 π := by
  have hf : ∀ (n : ℕ) (x : A), x ∈ (𝔞 ^ n • ⊤ : Submodule R A) ↔
      e x ∈ (𝔞 ^ n • ⊤ : Submodule R B) := fun n x =>
    ⟨fun hx => fil_map (e : A →ₐ[R] B) hx, fun hx => by
      have h' : e.symm (e x) ∈ (𝔞 ^ n • ⊤ : Submodule R A) :=
        fil_map (e.symm : B →ₐ[R] A) hx
      rwa [AlgEquiv.symm_apply_apply] at h'⟩
  haveI := H.flat
  haveI := H.complete
  refine ⟨Module.Flat.of_linearEquiv e.toLinearEquiv, ?_, fun o => ?_, fun x => ?_⟩
  · refine { haus' := fun x hx => ?_, prec' := fun f hf' => ?_ }
    · refine e.injective ((H.separated fun n => ?_).trans (map_zero e).symm)
      exact (hf n x).1 (SModEq.zero.1 (hx n))
    · obtain ⟨L, hL⟩ := IsPrecomplete.prec (I := 𝔞) (M := B) inferInstance (f := fun n => e (f n))
        fun {m n} hmn => by
          rw [SModEq.sub_mem, ← map_sub]
          exact (hf m _).1 (SModEq.sub_mem.1 (hf' hmn))
      refine ⟨e.symm L, fun n => ?_⟩
      rw [SModEq.sub_mem, hf, map_sub, AlgEquiv.apply_symm_apply]
      exact SModEq.sub_mem.1 (hL n)
  · obtain ⟨b, hb⟩ := H.surj o
    exact ⟨e.symm b, by rw [h, AlgEquiv.apply_symm_apply, hb]⟩
  · rw [h, H.ker]
    have := hf 1 x
    rw [pow_one] at this
    exact this.symm

end Transport

/-! ### Coordinates on the layers -/

section Coordinates

variable {R : Type w} [CommRing R] {𝔞 : Ideal R}

/-- If `𝔞` is maximal and finitely generated, every `𝔞ⁿ/𝔞ⁿ⁺¹` has finitely many coordinates with
values in `R/𝔞`. -/
theorem exists_coordinates [𝔞.IsMaximal] (h : 𝔞.FG) (n : ℕ) :
    ∃ (ι : Type w) (_ : Fintype ι) (m : ι → grPiece 𝔞 n) (c : ι → grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞),
      ∀ x, ∃ r : ι → R, (∀ a, Ideal.Quotient.mk 𝔞 (r a) = c a x) ∧ ∑ a, r a • m a = x := by
  haveI : Module.Finite R (𝔞 ^ n : Ideal R) := Module.Finite.iff_fg.2 (Submodule.FG.pow h n)
  haveI : Module.Finite (R ⧸ 𝔞) (grPiece 𝔞 n) := Module.Finite.of_restrictScalars_finite R _ _
  haveI : Module.Free (R ⧸ 𝔞) (grPiece 𝔞 n) := @Module.Free.of_divisionRing (R ⧸ 𝔞) _
    (Ideal.Quotient.field 𝔞).toDivisionRing _ _
  let b := Module.Free.chooseBasis (R ⧸ 𝔞) (grPiece 𝔞 n)
  refine ⟨_, inferInstance, b, fun a => (b.coord a).restrictScalars R, fun x => ?_⟩
  choose r hr using fun a => Ideal.Quotient.mk_surjective (b.repr x a)
  refine ⟨r, hr, ?_⟩
  conv_rhs => rw [← b.sum_repr x]
  exact Finset.sum_congr rfl fun a _ => by
    rw [← hr a]; exact (algebraMap_smul (R ⧸ 𝔞) (r a) (b a)).symm

variable {O P : Type w} [CommRing O] [Algebra R O] [CommRing P] [Algebra R P] {n : ℕ}

/-- A coordinate `c` on `𝔞ⁿ/𝔞ⁿ⁺¹` extended to `(𝔞ⁿ/𝔞ⁿ⁺¹) ⊗ O → O`, `x ⊗ o ↦ c(x) o`. -/
noncomputable def coordMap (c : grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞) (g : R ⧸ 𝔞 →ₐ[R] O) :
    grPiece 𝔞 n ⊗[R] O →ₗ[R] O :=
  TensorProduct.lift ((LinearMap.mul R O).comp (g.toLinearMap.comp c))

theorem coordMap_tmul (c : grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞) (g : R ⧸ 𝔞 →ₐ[R] O) (x : grPiece 𝔞 n) (o : O) :
    coordMap c g (x ⊗ₜ o) = g (c x) * o := rfl

theorem map_coordMap (c : grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞) (g : R ⧸ 𝔞 →ₐ[R] O) (g' : R ⧸ 𝔞 →ₐ[R] P)
    (f : O →ₐ[R] P) (z : grPiece 𝔞 n ⊗[R] O) :
    f (coordMap c g z) = coordMap c g' (f.toLinearMap.lTensor _ z) := by
  induction z with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul x o =>
    rw [LinearMap.lTensor_tmul, coordMap_tmul, coordMap_tmul, map_mul]
    obtain ⟨r, hr⟩ := Ideal.Quotient.mk_surjective (c x)
    have e1 : g (Ideal.Quotient.mk 𝔞 r) = algebraMap R O r := g.commutes r
    have e2 : g' (Ideal.Quotient.mk 𝔞 r) = algebraMap R P r := g'.commutes r
    rw [← hr, e1, e2, AlgHom.commutes]; rfl

/-- Coordinates recover an element of `(𝔞ⁿ/𝔞ⁿ⁺¹) ⊗ O`. -/
theorem sum_coordMap {ι : Type w} [Fintype ι] {m : ι → grPiece 𝔞 n}
    {c : ι → grPiece 𝔞 n →ₗ[R] R ⧸ 𝔞}
    (h : ∀ x, ∃ r : ι → R, (∀ a, Ideal.Quotient.mk 𝔞 (r a) = c a x) ∧ ∑ a, r a • m a = x)
    (g : R ⧸ 𝔞 →ₐ[R] O) (z : grPiece 𝔞 n ⊗[R] O) : ∑ a, m a ⊗ₜ[R] coordMap (c a) g z = z := by
  induction z with
  | zero => simp only [map_zero, tmul_zero, Finset.sum_const_zero]
  | add x y hx hy => simp only [map_add, tmul_add, Finset.sum_add_distrib, hx, hy]
  | tmul x o =>
    obtain ⟨r, hr, e⟩ := h x
    conv_rhs => rw [← e, sum_tmul]
    refine Finset.sum_congr rfl fun a _ => ?_
    have e1 : g (Ideal.Quotient.mk 𝔞 (r a)) = algebraMap R O (r a) := g.commutes (r a)
    rw [coordMap_tmul, ← hr a, e1, ← Algebra.smul_def, smul_tmul]

/-- `∑ₐ mₐ ⊗ xₐ`, in the layer. -/
noncomputable def combine {ι : Type w} [Fintype ι] (m : ι → grPiece 𝔞 (n + 1)) (x : ι → O) :
    LayerGroup 𝔞 n O := Multiplicative.ofAdd (∑ a, m a ⊗ₜ[R] x a)

/-- A coordinate as a homomorphism from the layer. -/
noncomputable def coord (c : grPiece 𝔞 (n + 1) →ₗ[R] R ⧸ 𝔞) (g : R ⧸ 𝔞 →ₐ[R] O) :
    LayerGroup 𝔞 n O →* Multiplicative O :=
  AddMonoidHom.toMultiplicative (coordMap c g).toAddMonoidHom

variable {ι : Type w} [Fintype ι]

theorem combine_add (m : ι → grPiece 𝔞 (n + 1)) (x y : ι → O) :
    combine m (fun a => x a + y a) = combine m x * combine m y := by
  refine congrArg Multiplicative.ofAdd (Eq.trans ?_ Finset.sum_add_distrib)
  exact Finset.sum_congr rfl fun a _ => tmul_add _ _ _

theorem map_combine (m : ι → grPiece 𝔞 (n + 1)) (f : O →ₐ[R] P) (x : ι → O) :
    LayerGroup.map 𝔞 n f (combine m x) = combine m fun a => f (x a) :=
  congrArg Multiplicative.ofAdd (map_sum (f.toLinearMap.lTensor (grPiece 𝔞 (n + 1))) _ _)

theorem map_coord (c : grPiece 𝔞 (n + 1) →ₗ[R] R ⧸ 𝔞) (g : R ⧸ 𝔞 →ₐ[R] O) (g' : R ⧸ 𝔞 →ₐ[R] P)
    (f : O →ₐ[R] P) (z : LayerGroup 𝔞 n O) :
    f (coord c g z).toAdd = (coord c g' (LayerGroup.map 𝔞 n f z)).toAdd :=
  map_coordMap c g g' f z.toAdd

/-- **The layers have finitely many coordinates**, natural in `O`: coordinates `c a` with values in
`R/𝔞` and elements `m a` with `z = ∑ₐ mₐ ⊗ cₐ(z)` for every `z`. -/
theorem exists_combine_coord [𝔞.IsMaximal] (h : 𝔞.FG) (n : ℕ) :
    ∃ (ι : Type w) (_ : Fintype ι) (m : ι → grPiece 𝔞 (n + 1))
      (c : ι → grPiece 𝔞 (n + 1) →ₗ[R] R ⧸ 𝔞),
      ∀ {O : Type w} [CommRing O] [Algebra R O] (g : R ⧸ 𝔞 →ₐ[R] O) (z : LayerGroup 𝔞 n O),
        combine m (fun a => (coord (c a) g z).toAdd) = z := by
  obtain ⟨ι, i, m, c, hc⟩ := exists_coordinates h (n + 1)
  exact ⟨ι, i, m, c, fun g z => congrArg Multiplicative.ofAdd (sum_coordMap hc g z.toAdd)⟩

end Coordinates

end MathlibExt.AdicDeformation
