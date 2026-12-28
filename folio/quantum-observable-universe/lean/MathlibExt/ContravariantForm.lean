import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.Algebra.Algebra.Subalgebra.Lattice
import Mathlib.LinearAlgebra.DFinsupp

/-!
# A decomposition criterion with a contravariant form, over a commutative ring

Let operators `T_k` act on an `R`-module `V`, let `𝒰` be the algebra that they generate, and let
`B` be a symmetric form on `V` for which every `T_k` has an adjoint in `𝒰`. Let `W` be a finitely
generated submodule that every `T_k` maps to itself, and let `v_i` be vectors of `W`. Assume:

* every linear map from `W` to a residue field of `R` is a pairing with a vector of `W`;
* for every maximal ideal `I`, a stable submodule of `W` that is not zero modulo `I` contains some
  `v_i` modulo `I`;
* `v_i` is orthogonal to `𝒰 v_j` for `i ≠ j`, and `B(v_i, v_i)` is a unit.

Then `W` is the sum of the `𝒰 v_i` (`iSup_cyc`), and this sum is direct when `B` is nondegenerate on
`W` (`cyc_independent`). Every `𝒰 v_i` is simple modulo every maximal ideal (`cyc_simple_mod`), so
it is simple when `R` is a field.

The base ring is only a commutative ring. The proof does not count dimensions: a maximal submodule
of `W` that contains all `𝒰 v_i` would give a vector orthogonal to them modulo a maximal ideal, and
then some `v_i` would be orthogonal to itself modulo that ideal.
-/

set_option autoImplicit false

namespace MathlibExt.ContravariantForm

open LinearMap (BilinForm)

variable {R V κ ι : Type*} [CommRing R] [AddCommGroup V] [Module R V] (T : κ → Module.End R V)

/-- A submodule that every `T_k` maps to itself. -/
def Stable (N : Submodule R V) : Prop := ∀ k, ∀ x ∈ N, T k x ∈ N

/-- The submodule `𝒰 v`. -/
def cyc (v : V) : Submodule R V :=
  (Subalgebra.toSubmodule (Algebra.adjoin R (Set.range T))).map (LinearMap.applyₗ v)

variable {T}

theorem mem_cyc {v x : V} : x ∈ cyc T v ↔ ∃ a ∈ Algebra.adjoin R (Set.range T), a v = x :=
  Iff.rfl

theorem self_mem_cyc (v : V) : v ∈ cyc T v := mem_cyc.2 ⟨1, one_mem _, rfl⟩

theorem stable_cyc (v : V) : Stable T (cyc T v) := by
  rintro k _ ⟨a, ha, rfl⟩
  exact mem_cyc.2 ⟨T k * a, mul_mem (Algebra.subset_adjoin ⟨k, rfl⟩) ha, rfl⟩

theorem Stable.apply_mem {N : Submodule R V} (hN : Stable T N) {a : Module.End R V}
    (ha : a ∈ Algebra.adjoin R (Set.range T)) : ∀ x ∈ N, a x ∈ N := by
  induction ha using Algebra.adjoin_induction with
  | mem a ha => obtain ⟨k, rfl⟩ := ha; exact hN k
  | algebraMap r => intro x hx; exact N.smul_mem r hx
  | add a b _ _ ha hb => intro x hx; exact N.add_mem (ha x hx) (hb x hx)
  | mul a b _ _ ha hb => intro x hx; exact ha _ (hb x hx)

theorem Stable.cyc_le {N : Submodule R V} (hN : Stable T N) {v : V} (hv : v ∈ N) : cyc T v ≤ N := by
  rintro _ ⟨a, ha, rfl⟩
  exact hN.apply_mem ha v hv

theorem Stable.iSup {α : Type*} {N : α → Submodule R V} (h : ∀ i, Stable T (N i)) :
    Stable T (⨆ i, N i) := fun k => by
  have : ⨆ i, N i ≤ (⨆ i, N i).comap (T k) :=
    iSup_le fun i x hx => Submodule.mem_iSup_of_mem i (h i k x hx)
  exact this

/-- The vectors that are orthogonal to `N` modulo the ideal `I`. -/
def orth (B : BilinForm R V) (I : Ideal R) (N : Submodule R V) : Submodule R V where
  carrier := {y | ∀ x ∈ N, B x y ∈ I}
  add_mem' h h' x hx := by rw [map_add]; exact I.add_mem (h x hx) (h' x hx)
  zero_mem' x _ := by rw [map_zero]; exact I.zero_mem
  smul_mem' r y h x hx := by rw [map_smul]; exact I.mul_mem_left r (h x hx)

theorem mem_orth {B : BilinForm R V} {I : Ideal R} {N : Submodule R V} {y : V} :
    y ∈ orth B I N ↔ ∀ x ∈ N, B x y ∈ I := Iff.rfl

variable {B : BilinForm R V}

theorem Stable.orth (hB : B.IsSymm)
    (hadj : ∀ k, ∃ S ∈ Algebra.adjoin R (Set.range T), ∀ x y, B (T k x) y = B x (S y))
    {N : Submodule R V} (hN : Stable T N) (I : Ideal R) : Stable T (orth B I N) := by
  intro k x hx y hy
  obtain ⟨S, hS, h⟩ := hadj k
  rw [← hB.eq, h, ← hB.eq]
  exact hx _ (hN.apply_mem hS y hy)

section

variable (hB : B.IsSymm)
  (hadj : ∀ k, ∃ S ∈ Algebra.adjoin R (Set.range T), ∀ x y, B (T k x) y = B x (S y))
  {W : Submodule R V} (hW : Stable T W) {v : ι → V} (hv : ∀ i, v i ∈ W)
  (hnd : ∀ x ∈ W, (∀ y ∈ W, B y x = 0) → x = 0)
  (hperf : ∀ (I : Ideal R) (φ : W →ₗ[R] R ⧸ I), ∃ y ∈ W, ∀ x : W, φ x = Ideal.Quotient.mk I (B x y))
  (ha : ∀ I : Ideal R, I.IsMaximal → ∀ N ≤ W, Stable T N → (∃ y ∈ N, ∃ x ∈ W, B x y ∉ I) →
    ∃ i, ∃ y ∈ N, ∀ x ∈ W, B x (v i - y) ∈ I)
  (hb : ∀ i j, i ≠ j → ∀ a ∈ Algebra.adjoin R (Set.range T), B (v i) (a (v j)) = 0)
  (hc : ∀ i, IsUnit (B (v i) (v i)))

include hB hadj hb in
theorem orthogonal_cyc {i j : ι} (hij : i ≠ j) {x y : V} (hx : x ∈ cyc T (v i))
    (hy : y ∈ cyc T (v j)) : B x y = 0 := by
  have h : cyc T (v i) ≤ orth B ⊥ (cyc T (v j)) := by
    refine ((stable_cyc _).orth hB hadj ⊥).cyc_le ?_
    rintro _ ⟨a, ha', rfl⟩
    change B (a (v j)) (v i) = 0
    rw [← hB.eq]
    exact hb i j hij a ha'
  rw [← hB.eq]
  exact h hx y hy

include hB hadj hW hv hperf ha hc in
/-- **The `𝒰 v_i` span `W`.** -/
theorem iSup_cyc (hfin : W.FG) : ⨆ i, cyc T (v i) = W := by
  set N := ⨆ i, cyc T (v i) with hNdef
  have hle : N ≤ W := iSup_le fun i => hW.cyc_le (hv i)
  have hN : Stable T N := Stable.iSup fun i => stable_cyc _
  haveI : Module.Finite R W := Module.Finite.iff_fg.2 hfin
  by_contra hne
  have h1 : N.comap W.subtype ≠ ⊤ := fun h => hne (le_antisymm hle fun x hx => by
    have : (⟨x, hx⟩ : W) ∈ N.comap W.subtype := h ▸ Submodule.mem_top
    exact this)
  obtain ⟨M, hM, hNM⟩ := (eq_top_or_exists_le_coatom (N.comap W.subtype)).resolve_left h1
  obtain ⟨I, hI, ⟨e⟩⟩ := isSimpleModule_iff_quot_maximal.1 (isSimpleModule_iff_isCoatom.2 hM)
  obtain ⟨y, hyW, hy⟩ := hperf I (e.toLinearMap ∘ₗ M.mkQ)
  have hyN : y ∈ orth B I N := fun x hx => by
    rw [← Ideal.Quotient.eq_zero_iff_mem, ← hy ⟨x, hle hx⟩, LinearMap.comp_apply,
      Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero M).2 (hNM hx), map_zero]
  obtain ⟨x, hx⟩ : ∃ x : W, x ∉ M := by
    by_contra h; push_neg at h; exact hM.1 (eq_top_iff.2 fun x _ => h x)
  have hxy : B x y ∉ I := fun h => hx (by
    rwa [← Ideal.Quotient.eq_zero_iff_mem, ← hy x, LinearMap.comp_apply, Submodule.mkQ_apply,
      LinearEquiv.coe_coe, LinearEquiv.map_eq_zero_iff, Submodule.Quotient.mk_eq_zero] at h)
  obtain ⟨i, z, hz, h⟩ := ha I hI (orth B I N ⊓ W) inf_le_right
    (fun k x hx => ⟨hN.orth hB hadj I k x hx.1, hW k x hx.2⟩) ⟨y, ⟨hyN, hyW⟩, x, x.2, hxy⟩
  refine hI.ne_top (I.eq_top_of_isUnit_mem ?_ (hc i))
  have h2 := I.add_mem (h (v i) (hv i))
    (hz.1 (v i) (Submodule.mem_iSup_of_mem i (self_mem_cyc _)))
  rwa [map_sub, sub_add_cancel] at h2

include hB hadj hW hv hnd hperf ha hb hc in
/-- **The sum of the `𝒰 v_i` is direct.** -/
theorem cyc_independent (hfin : W.FG) : iSupIndep fun i => cyc T (v i) := fun i => by
  rw [Submodule.disjoint_def]
  intro x hx hx'
  have h1 : ⨆ j, cyc T (v j) ≤ orth B ⊥ (R ∙ x) := by
    refine iSup_le fun j y hy z hz => ?_
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.1 hz
    rw [Ideal.mem_bot, map_smul, LinearMap.smul_apply]
    by_cases hij : i = j
    · subst hij
      have h2 : ⨆ j, ⨆ (_ : j ≠ i), cyc T (v j) ≤ orth B ⊥ (cyc T (v i)) :=
        iSup₂_le fun j hj w hw u hu => orthogonal_cyc hB hadj hb hj.symm hu hw
      rw [← hB.eq, show B y x = 0 from h2 hx' y hy, smul_zero]
    · rw [orthogonal_cyc hB hadj hb hij hx hy, smul_zero]
  rw [iSup_cyc hB hadj hW hv hperf ha hc hfin] at h1
  refine hnd x (hW.cyc_le (hv i) hx) fun y hy => ?_
  rw [← hB.eq]
  exact h1 hy x (Submodule.mem_span_singleton_self x)

include hB hadj hW hv hnd hperf ha hb hc in
/-- `I W` meets `𝒰 v_i` in `I 𝒰 v_i`. -/
theorem smul_inf_cyc (hfin : W.FG) (I : Ideal R) (i : ι) {x : V} (hx : x ∈ cyc T (v i))
    (hxI : x ∈ I • W) : x ∈ I • cyc T (v i) := by
  have hind := cyc_independent hB hadj hW hv hnd hperf ha hb hc hfin
  have hxI' : x ∈ ⨆ j, I • cyc T (v j) := by
    rw [← Submodule.smul_iSup, iSup_cyc hB hadj hW hv hperf ha hc hfin]; exact hxI
  have h1 : ⨆ j, I • cyc T (v j) ≤ I • cyc T (v i) ⊔ ⨆ j, ⨆ (_ : j ≠ i), cyc T (v j) :=
    iSup_le fun j => by
      by_cases h : j = i
      · subst h; exact le_sup_left
      · have h2 : cyc T (v j) ≤ ⨆ j, ⨆ (_ : j ≠ i), cyc T (v j) :=
          le_iSup₂ (f := fun j (_ : j ≠ i) => cyc T (v j)) j h
        exact (Submodule.smul_le_right.trans h2).trans le_sup_right
  obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 (h1 hxI')
  have h2 : z ∈ cyc T (v i) := by
    have := (cyc T (v i)).sub_mem hx (Submodule.smul_le_right hy)
    rwa [add_sub_cancel_left] at this
  rw [Submodule.disjoint_def.1 (hind i) z h2 hz, add_zero]
  exact hy

include hB hadj hW hv hnd hperf ha hb hc in
/-- **Modulo every maximal ideal `I`, the module `𝒰 v_i` is simple**: a stable submodule is
contained in `I 𝒰 v_i`, or together with `I 𝒰 v_i` it is all of `𝒰 v_i`. -/
theorem cyc_simple_mod (hfin : W.FG)
    (hndI : ∀ (I : Ideal R), ∀ x ∈ W, (∀ y ∈ W, B y x ∈ I) → x ∈ I • W)
    {I : Ideal R} (hI : I.IsMaximal) (i : ι) {N : Submodule R V} (hN : Stable T N)
    (hle : N ≤ cyc T (v i)) : N ≤ I • cyc T (v i) ∨ N ⊔ I • cyc T (v i) = cyc T (v i) := by
  have hUW := hW.cyc_le (hv i)
  have hNW : N ≤ W := hle.trans hUW
  by_cases h : ∃ y ∈ N, ∃ x ∈ W, B x y ∉ I
  · refine Or.inr (le_antisymm (sup_le hle Submodule.smul_le_right) ?_)
    obtain ⟨j, z, hz, h2⟩ := ha I hI N hNW hN h
    by_cases hij : j = i
    · subst hij
      have hst : Stable T (N ⊔ I • cyc T (v j)) := fun k x hx => by
        obtain ⟨y, hy, z, hz, rfl⟩ := Submodule.mem_sup.1 hx
        rw [map_add]
        refine Submodule.add_mem_sup (hN k y hy) ?_
        have h3 : I • cyc T (v j) ≤ (I • cyc T (v j)).comap (T k) := Submodule.smul_le.2
          fun r hr w hw => by
            change T k (r • w) ∈ I • cyc T (v j)
            rw [map_smul]; exact Submodule.smul_mem_smul hr (stable_cyc _ k w hw)
        exact h3 hz
      refine hst.cyc_le ?_
      have h4 := Submodule.add_mem_sup hz (smul_inf_cyc hB hadj hW hv hnd hperf ha hb hc hfin I j
        (Submodule.sub_mem _ (self_mem_cyc _) (hle hz))
        (hndI I _ (W.sub_mem (hv j) (hNW hz)) h2))
      rwa [add_sub_cancel] at h4
    · refine absurd (I.eq_top_of_isUnit_mem ?_ (hc j)) hI.ne_top
      have h3 := h2 (v j) (hv j)
      rwa [map_sub, orthogonal_cyc hB hadj hb hij (self_mem_cyc _) (hle hz), sub_zero] at h3
  · push_neg at h
    exact Or.inl fun y hy => smul_inf_cyc hB hadj hW hv hnd hperf ha hb hc hfin I i (hle hy)
      (hndI I y (hNW hy) (h y hy))

end

end MathlibExt.ContravariantForm
