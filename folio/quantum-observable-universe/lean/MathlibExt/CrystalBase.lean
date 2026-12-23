/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.LinearAlgebra.Quotient.Defs
import MathlibExt.KashiwaraOperators

/-!
# Crystal bases and the bar involution, over a commutative ring

`M` is an integrable weight module over a commutative ring `R` (`Integrable`), `A ⊆ R` a subring and `t ∈ A`. For
`R = ℚ(q)`, the ring `A₀` of rational functions regular at `0` and `t = q` give Kashiwara's crystal bases at `q = 0`,
and the ring `A_∞` and `t = q⁻¹` give crystal bases at `q = ∞`.

* `IsCrystalBase A t L 𝓑`: `L` is a free `A`-lattice in `M`, the sum of its weight parts and stable under `ẽ i`, `f̃ i`;
  `𝓑` is a basis of `L/tL` over `A/tA` of weight vectors, with `ẽ i 𝓑, f̃ i 𝓑 ⊆ 𝓑 ∪ {0}` and
  `b' = f̃ i b ↔ b = ẽ i b'`.
* `IsCrystalBase.bar`: a bar map `ψ` of `M` over `σ` carries a crystal base for `(A, t)` to one for `(σ A, σ t)`.
* `barQuot`: the bijection `b ↦ ψ b`, which commutes with `ẽ i` and `f̃ i` and preserves weights.

## References
- [kashiwara1991] M. Kashiwara, *On crystal bases of the `q`-analogue of universal enveloping algebras*, §2.3
-/

set_option autoImplicit false

universe u v

namespace QuantumStrings

open QuantumWeight Finset

variable {R : Type u} {M : Type v} {I Λ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup Λ]
  [DecidableEq Λ]

noncomputable section

/-- `t L`. -/
def tL {A : Subring R} (t : A) (L : Submodule A M) : Submodule A M := L.map (LinearMap.lsmul A M t)

theorem mem_tL {A : Subring R} {t : A} {L : Submodule A M} {x : M} : x ∈ tL t L ↔ ∃ y ∈ L, t • y = x := Iff.rfl

variable {q : Rˣ} {d : I → ℕ} {α : I → Λ} {h : I → Λ →+ ℤ} {V : Λ → Submodule R M} {E F : I → M →ₗ[R] M}

/-- A crystal base of `M` for the subring `A` and the parameter `t`. The elements of `𝓑` are classes in `M/tL` of
elements of `L`. -/
structure IsCrystalBase (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V) (A : Subring R) (t : A)
    (L : Submodule A M) (𝓑 : Set (M ⧸ tL t L)) : Prop where
  /-- `L` has an `A`-basis that is an `R`-basis of `M`. -/
  lattice : ∃ (κ : Type v) (b : Module.Basis κ R M), L = Submodule.span A (Set.range b)
  /-- `L` is the sum of its weight parts. -/
  weight : L = ⨆ μ, L ⊓ (V μ).restrictScalars A
  eT_mem : ∀ i, ∀ x ∈ L, H.eT hV i x ∈ L
  fT_mem : ∀ i, ∀ x ∈ L, H.fT hV i x ∈ L
  /-- `𝓑` consists of weight vectors of `L/tL`. -/
  B_weight : ∀ b ∈ 𝓑, ∃ μ, ∃ x ∈ L, x ∈ V μ ∧ (tL t L).mkQ x = b
  /-- `𝓑` spans `L/tL`. -/
  B_span : L.map (tL t L).mkQ ≤ Submodule.span A 𝓑
  /-- `𝓑` is linearly independent over `A/tA`. -/
  B_indep : ∀ c : 𝓑 →₀ A, (c.sum fun b r => r • (b : M ⧸ tL t L)) = 0 → ∀ b, t ∣ c b
  B_eT : ∀ i, ∀ x ∈ L, (tL t L).mkQ x ∈ 𝓑 → (tL t L).mkQ (H.eT hV i x) ∈ 𝓑 ∨ H.eT hV i x ∈ tL t L
  B_fT : ∀ i, ∀ x ∈ L, (tL t L).mkQ x ∈ 𝓑 → (tL t L).mkQ (H.fT hV i x) ∈ 𝓑 ∨ H.fT hV i x ∈ tL t L
  B_adj : ∀ i, ∀ x ∈ L, ∀ y ∈ L, (tL t L).mkQ x ∈ 𝓑 → (tL t L).mkQ y ∈ 𝓑 →
    ((tL t L).mkQ y = (tL t L).mkQ (H.fT hV i x) ↔ (tL t L).mkQ x = (tL t L).mkQ (H.eT hV i y))

section Bar

variable {σ : R ≃+* R} {ψ : M ≃+ M} (B : Integrable.Bar V E F q σ ψ) {A : Subring R}

/-- `σ t`, in `σ A`. -/
def barElt (σ : R ≃+* R) (t : A) : A.map (σ : R →+* R) := ⟨σ t, ⟨t, t.2, rfl⟩⟩

theorem exists_barElt (r : A.map (σ : R →+* R)) : ∃ a : A, barElt σ a = r := by
  obtain ⟨_, a, ha, rfl⟩ := r; exact ⟨⟨a, ha⟩, rfl⟩

include B in
omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem bar_smul (a : A) (x : M) : ψ (a • x) = barElt σ a • ψ x := B.smul a x

/-- The bar image `ψ L`, a module over `σ A`. -/
def barLat (B : Integrable.Bar V E F q σ ψ) (L : Submodule A M) : Submodule (A.map (σ : R →+* R)) M where
  carrier := ψ '' L
  add_mem' := by rintro _ _ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩; exact ⟨x + y, L.add_mem hx hy, map_add _ _ _⟩
  zero_mem' := ⟨0, L.zero_mem, map_zero _⟩
  smul_mem' := by
    rintro r _ ⟨x, hx, rfl⟩
    obtain ⟨a, rfl⟩ := exists_barElt r
    exact ⟨a • x, L.smul_mem a hx, bar_smul B a x⟩

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem mem_barLat {L : Submodule A M} {x : M} : ψ x ∈ barLat B L ↔ x ∈ L :=
  ⟨fun ⟨_, hy, h⟩ => ψ.injective h ▸ hy, fun h => ⟨x, h, rfl⟩⟩

omit [AddCommGroup Λ] [DecidableEq Λ] in
/-- `ψ (t L) = σ(t) ψ L`. -/
theorem barLat_tL (t : A) (L : Submodule A M) : barLat B (tL t L) = tL (barElt σ t) (barLat B L) := by
  refine Submodule.ext fun x => ?_
  obtain ⟨x, rfl⟩ := ψ.surjective x
  rw [mem_barLat, mem_tL, mem_tL]
  constructor
  · rintro ⟨y, hy, rfl⟩; exact ⟨ψ y, (mem_barLat B).2 hy, (bar_smul B t y).symm⟩
  · rintro ⟨_, ⟨y, hy, rfl⟩, h1⟩; exact ⟨y, hy, ψ.injective ((bar_smul B t y).trans h1)⟩

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem mem_tL_bar (t : A) (L : Submodule A M) (x : M) : ψ x ∈ tL (barElt σ t) (barLat B L) ↔ x ∈ tL t L := by
  rw [← barLat_tL, mem_barLat]

/-- `ψ` induces an additive isomorphism `M/tL ≃ M/σ(t)ψL`, which carries `L/tL` to `ψL/σ(t)ψL`. -/
def barQuot (t : A) (L : Submodule A M) : (M ⧸ tL t L) ≃+ (M ⧸ tL (barElt σ t) (barLat B L)) :=
  QuotientAddGroup.congr _ _ ψ (by
    refine AddSubgroup.ext fun x => ?_
    obtain ⟨x, rfl⟩ := ψ.surjective x
    rw [AddSubgroup.mem_map]
    exact ⟨fun ⟨y, hy, h1⟩ => ψ.injective h1 ▸ (mem_tL_bar B t L y).2 hy, fun h1 => ⟨x, (mem_tL_bar B t L x).1 h1, rfl⟩⟩)

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem barQuot_mk (t : A) (L : Submodule A M) (x : M) :
    barQuot B t L ((tL t L).mkQ x) = (tL (barElt σ t) (barLat B L)).mkQ (ψ x) := rfl

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem barQuot_smul (t : A) (L : Submodule A M) (a : A) (x : M ⧸ tL t L) :
    barQuot B t L (a • x) = barElt σ a • barQuot B t L x := by
  obtain ⟨x, rfl⟩ := (tL t L).mkQ_surjective x
  rw [← map_smul, barQuot_mk, barQuot_mk, ← map_smul, bar_smul B]

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem barLat_span (S : Set M) : barLat B (Submodule.span A S) = Submodule.span _ (ψ '' S) := by
  refine le_antisymm ?_ (Submodule.span_le.2 ?_)
  · rintro _ ⟨x, hx, rfl⟩
    replace hx : x ∈ Submodule.span A S := hx
    induction hx using Submodule.span_induction with
    | mem x hx => exact Submodule.subset_span ⟨x, hx, rfl⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
    | smul a x _ h1 => rw [bar_smul B]; exact Submodule.smul_mem _ _ h1
  · rintro _ ⟨x, hx, rfl⟩; exact (mem_barLat B).2 (Submodule.subset_span hx)

/-- The image of an `R`-basis under a bar map. -/
def barBasis (B : Integrable.Bar V E F q σ ψ) {κ : Type v} (b : Module.Basis κ R M) : Module.Basis κ R M :=
  have hs : ∀ (r : R) x, ψ.symm (r • x) = σ.symm r • ψ.symm x := fun r x => by
    rw [AddEquiv.symm_apply_eq, B.smul, RingEquiv.apply_symm_apply, AddEquiv.apply_symm_apply]
  .ofRepr
    { toFun := fun x => (b.repr (ψ.symm x)).mapRange σ (map_zero σ)
      invFun := fun f => ψ (b.repr.symm (f.mapRange σ.symm (map_zero _)))
      map_add' := fun x y => by
        rw [map_add, map_add]; exact Finsupp.mapRange_add (map_add σ) _ _
      map_smul' := fun r x => Finsupp.ext fun k => by
        rw [hs, map_smul, Finsupp.mapRange_apply, Finsupp.smul_apply, smul_eq_mul, map_mul,
          RingEquiv.apply_symm_apply]
        rfl
      left_inv := fun x => by
        have h1 : ((b.repr (ψ.symm x)).mapRange σ (map_zero σ)).mapRange σ.symm (map_zero _) = b.repr (ψ.symm x) :=
          Finsupp.ext fun k => σ.symm_apply_apply _
        change ψ (b.repr.symm (((b.repr (ψ.symm x)).mapRange σ (map_zero σ)).mapRange σ.symm (map_zero _))) = x
        rw [h1, LinearEquiv.symm_apply_apply, AddEquiv.apply_symm_apply]
      right_inv := fun f => Finsupp.ext fun k => by
        change σ (b.repr (ψ.symm (ψ (b.repr.symm (f.mapRange σ.symm (map_zero _))))) k) = f k
        rw [AddEquiv.symm_apply_apply, LinearEquiv.apply_symm_apply]
        exact σ.apply_symm_apply _ }

omit [AddCommGroup Λ] [DecidableEq Λ] in
theorem barBasis_apply {κ : Type v} (b : Module.Basis κ R M) (k : κ) : barBasis B b k = ψ (b k) := by
  refine (barBasis B b).apply_eq_iff.2 ?_
  change (b.repr (ψ.symm (ψ (b k)))).mapRange σ (map_zero σ) = _
  rw [AddEquiv.symm_apply_apply, Module.Basis.repr_self, Finsupp.mapRange_single, map_one]

/-- **The bar image of a crystal base is a crystal base** at the opposite point: if `(L, 𝓑)` is a crystal base for
`(A, t)`, then `(ψ L, ψ 𝓑)` is a crystal base for `(σ A, σ t)`. -/
theorem IsCrystalBase.bar {H : Integrable q d α h V E F} {hV : DirectSum.IsInternal V} {t : A} {L : Submodule A M}
    {𝓑 : Set (M ⧸ tL t L)} (hB : IsCrystalBase H hV A t L 𝓑) :
    IsCrystalBase H hV (A.map (σ : R →+* R)) (barElt σ t) (barLat B L) (barQuot B t L '' 𝓑) := by
  have key : ∀ x, (tL (barElt σ t) (barLat B L)).mkQ (ψ x) ∈ barQuot B t L '' 𝓑 ↔ (tL t L).mkQ x ∈ 𝓑 := fun x => by
    rw [← barQuot_mk]; exact (barQuot B t L).injective.mem_set_image
  have keq : ∀ x y, (tL (barElt σ t) (barLat B L)).mkQ (ψ x) = (tL (barElt σ t) (barLat B L)).mkQ (ψ y) ↔
      (tL t L).mkQ x = (tL t L).mkQ y := fun x y => by
    rw [← barQuot_mk, ← barQuot_mk]; exact (barQuot B t L).injective.eq_iff
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨κ, b, hb⟩ := hB.lattice
    refine ⟨κ, barBasis B b, ?_⟩
    have h1 : Set.range (barBasis B b) = ψ '' Set.range b := by
      rw [← Set.range_comp]; exact congrArg _ (funext fun k => barBasis_apply B b k)
    rw [h1, ← barLat_span, ← hb]
  · refine le_antisymm ?_ (iSup_le fun _ => inf_le_left)
    rintro _ ⟨x, hx, rfl⟩
    have hx' : x ∈ ⨆ μ, L ⊓ (V μ).restrictScalars A := hB.weight ▸ hx
    clear hx
    induction hx' using Submodule.iSup_induction' with
    | mem μ x hx =>
      exact Submodule.mem_iSup_of_mem μ ⟨(mem_barLat B).2 hx.1, B.mem hx.2⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  · rintro i _ ⟨x, hx, rfl⟩; rw [← Integrable.Bar.eT H hV B]; exact (mem_barLat B).2 (hB.eT_mem i x hx)
  · rintro i _ ⟨x, hx, rfl⟩; rw [← Integrable.Bar.fT H hV B]; exact (mem_barLat B).2 (hB.fT_mem i x hx)
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨μ, x, hx, hμ, rfl⟩ := hB.B_weight b hb
    exact ⟨μ, ψ x, (mem_barLat B).2 hx, B.mem hμ, rfl⟩
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    have h1 : (tL t L).mkQ x ∈ Submodule.span A 𝓑 := hB.B_span ⟨x, hx, rfl⟩
    rw [← barQuot_mk]
    generalize (tL t L).mkQ x = z at h1
    induction h1 using Submodule.span_induction with
    | mem x hx => exact Submodule.subset_span ⟨x, hx, rfl⟩
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
    | smul a x _ hx => rw [barQuot_smul]; exact Submodule.smul_mem _ _ hx
  · intro c hc
    have hinv : ∀ r : A.map (σ : R →+* R), σ.symm r ∈ A := fun r => by
      obtain ⟨a, rfl⟩ := exists_barElt r
      change σ.symm (σ a) ∈ A
      rw [RingEquiv.symm_apply_apply]; exact a.2
    set g : A.map (σ : R →+* R) → A := fun r => ⟨σ.symm r, hinv r⟩ with hg
    have hg1 : ∀ r, barElt σ (g r) = r := fun r => Subtype.ext (σ.apply_symm_apply _)
    set e := Equiv.Set.image (barQuot B t L) 𝓑 (barQuot B t L).injective with he
    have hc' := hB.B_indep ((Finsupp.equivMapDomain e.symm c).mapRange g (Subtype.ext (map_zero σ.symm))) (by
      refine (barQuot B t L).injective ?_
      refine (congrArg _ (Finsupp.sum_mapRange_index (h := fun (b : 𝓑) (r : A) => r • (b : M ⧸ tL t L))
        fun b => zero_smul _ _)).trans ?_
      rw [Finsupp.sum_equivMapDomain, map_zero, ← hc, map_finsuppSum]
      refine Finsupp.sum_congr fun b _ => ?_
      rw [barQuot_smul, hg1]
      exact congrArg _ (congrArg Subtype.val (e.apply_symm_apply b)))
    intro b
    obtain ⟨a, ha⟩ := hc' (e.symm b)
    refine ⟨barElt σ a, ?_⟩
    have h1 := congrArg (barElt σ) ha
    rw [Finsupp.mapRange_apply, hg1, Finsupp.equivMapDomain_apply, Equiv.symm_symm, Equiv.apply_symm_apply] at h1
    rw [h1]; exact Subtype.ext (map_mul σ _ _)
  · rintro i _ ⟨x, hx, rfl⟩ h1
    rw [← Integrable.Bar.eT H hV B, key, mem_tL_bar]; exact hB.B_eT i x hx ((key x).1 h1)
  · rintro i _ ⟨x, hx, rfl⟩ h1
    rw [← Integrable.Bar.fT H hV B, key, mem_tL_bar]; exact hB.B_fT i x hx ((key x).1 h1)
  · rintro i _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h1 h2
    rw [← Integrable.Bar.eT H hV B, ← Integrable.Bar.fT H hV B, keq, keq]; exact hB.B_adj i x hx y hy ((key x).1 h1) ((key y).1 h2)

/-- **The reverse crystal.** The bar image of a crystal base is a crystal base at the opposite point, and
`b ↦ ψ b` is a bijection that commutes with every `ẽ i`, `f̃ i` and preserves weights, so the two crystal graphs are
isomorphic, with the same colours and weights. -/
theorem reverse_crystal {H : Integrable q d α h V E F} {hV : DirectSum.IsInternal V} {t : A} {L : Submodule A M}
    {𝓑 : Set (M ⧸ tL t L)} (hB : IsCrystalBase H hV A t L 𝓑) :
    IsCrystalBase H hV (A.map (σ : R →+* R)) (barElt σ t) (barLat B L) (barQuot B t L '' 𝓑) ∧
    Set.BijOn (barQuot B t L) 𝓑 (barQuot B t L '' 𝓑) ∧
    (∀ i x, barQuot B t L ((tL t L).mkQ (H.eT hV i x)) =
      (tL (barElt σ t) (barLat B L)).mkQ (H.eT hV i (ψ x))) ∧
    (∀ i x, barQuot B t L ((tL t L).mkQ (H.fT hV i x)) =
      (tL (barElt σ t) (barLat B L)).mkQ (H.fT hV i (ψ x))) ∧
    (∀ μ, ∀ x ∈ V μ, ψ x ∈ V μ) :=
  ⟨hB.bar B, (barQuot B t L).injective.injOn.bijOn_image, fun i x => by rw [barQuot_mk, Integrable.Bar.eT H hV B],
    fun i x => by rw [barQuot_mk, Integrable.Bar.fT H hV B], fun _ _ hx => B.mem hx⟩

end Bar

end

end QuantumStrings
