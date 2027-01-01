import BraidKnotOctonion.MurphyDecomposition
import HeckeTemperleyLieb.HeckeLanglandsDual
import MathlibExt.ModularBranching.Labels

/-!
# Subspaces stable under a Hecke algebra on fewer strands

A linear map between `H_n(q)`-modules that commutes with the generators is linear over `H_n(q)`
(`map_smul_of_gen`), and a subspace stable under the generators is a submodule (`smul_mem_of_gen`).
A subspace of an `H_n(q)`-module that is stable under the first `m` generators is a module over
`H_m(q)`, with the same Jucys–Murphy elements (`exists_lift`). So over a field every simple module
on fewer strands inside an `H_n(q)`-module is a module `D^ν` (`exists_simpleHead_of_simp`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyContents

open ModularBranching ModularBranching.IsHecke
open QOU.Hecke.IwahoriHecke QOU.Hecke
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphyCellular QOU.BraidKnot.MurphyGram QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphySandwich QOU.BraidKnot.MurphyRestricted

section Gen

variable {K : Type*} [CommRing K] {q : K} {n : ℕ}
  {M : Type*} [AddCommGroup M] [Module K M] [Module (IwahoriHecke K q n) M]
  [IsScalarTower K (IwahoriHecke K q n) M]
  {M' : Type*} [AddCommGroup M'] [Module K M'] [Module (IwahoriHecke K q n) M']
  [IsScalarTower K (IwahoriHecke K q n) M']

theorem gen_induction {P : IwahoriHecke K q n → Prop} (h0 : ∀ r : K, P (r • 1))
    (h1 : ∀ j < n, P (gen K q n j)) (h2 : ∀ a b, P a → P b → P (a + b))
    (h3 : ∀ a b, P a → P b → P (a * b)) (a : IwahoriHecke K q n) : P a := by
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective K (HeckeRel K q n) a
  change P (mk K q n x)
  induction x using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]; exact h0 r
  | grade1 i => have := h1 i i.2; rwa [gen_of_lt K q i.2] at this
  | mul a b ha hb => rw [map_mul]; exact h3 _ _ ha hb
  | add a b ha hb => rw [map_add]; exact h2 _ _ ha hb

theorem map_smul_of_gen {f : M →ₗ[K] M'} (h : ∀ j < n, ∀ v, f (gen K q n j • v) = gen K q n j • f v)
    (a : IwahoriHecke K q n) : ∀ v, f (a • v) = a • f v := by
  induction a using gen_induction with
  | h0 r => intro v; simp only [smul_assoc, one_smul, map_smul]
  | h1 j hj => exact h j hj
  | h2 a b ha hb => intro v; rw [add_smul, map_add, ha, hb, add_smul]
  | h3 a b ha hb => intro v; rw [mul_smul, ha, hb, mul_smul]

theorem smul_mem_of_gen {V : Submodule K M} (h : ∀ j < n, ∀ v ∈ V, gen K q n j • v ∈ V)
    (a : IwahoriHecke K q n) : ∀ v ∈ V, a • v ∈ V := by
  induction a using gen_induction with
  | h0 r => intro v hv; rw [smul_assoc, one_smul]; exact V.smul_mem r hv
  | h1 j hj => exact h j hj
  | h2 a b ha hb => intro v hv; rw [add_smul]; exact V.add_mem (ha v hv) (hb v hv)
  | h3 a b ha hb => intro v hv; rw [mul_smul]; exact ha _ (hb v hv)

/-- A subspace stable under the first `m` generators is a module over the smaller algebra. -/
theorem exists_lift_stable {m : ℕ} (hm : m ≤ n) {L : Submodule K M}
    (hL : ∀ j < m, ∀ v ∈ L, gen K q n j • v ∈ L) :
    ∃ ρ : IwahoriHecke K q m →ₐ[K] Module.End K L,
      ∀ j < m, ∀ v : L, ((ρ (gen K q m j) v : L) : M) = gen K q n j • (v : M) := by
  have H := isHecke_gen (n := n) K q
  let s : Fin m → Module.End K L := fun i => (TT K q n M i).restrict fun v hv => hL i i.2 v hv
  have hs : IsHeckeFamily q m s := by
    refine ⟨fun i => ?_, fun i hi => ?_, fun i j hij => ?_⟩ <;>
      refine LinearMap.ext fun v => Subtype.ext ?_
    · show gen K q n i • gen K q n i • (v : M) = (q - 1) • gen K q n i • (v : M) + q • (v : M)
      have := congrArg (· • (v : M)) (H.quad i (by omega))
      simpa only [mul_smul, add_smul, smul_assoc, one_smul] using this
    · have := congrArg (· • (v : M)) (H.braid i (by omega))
      simp only [mul_smul] at this; exact this
    · have := congrArg (· • (v : M)) (H.far j i (by omega) (by omega))
      simp only [mul_smul] at this; exact this.symm
  refine ⟨liftFamily q m s hs, fun j hj v => ?_⟩
  rw [gen_of_lt K q hj, liftFamily_σ]
  rfl

theorem lift_jm [Invertible q] {m : ℕ} {L : Submodule K M}
    {ρ : IwahoriHecke K q m →ₐ[K] Module.End K L}
    (hρ : ∀ j < m, ∀ v : L, ((ρ (gen K q m j) v : L) : M) = gen K q n j • (v : M)) (l : ℕ) :
    l < m + 1 → ∀ v : L, ((ρ (jm (⅟q) (gen K q m) l) v : L) : M)
      = jm (⅟q) (gen K q n) l • (v : M) := by
  induction l with
  | zero => intro _ v; simp [jm]
  | succ l ih =>
    intro hl v
    have h1 := hρ l (by omega)
    simp only [jm, map_smul, map_add, map_mul, LinearMap.smul_apply, LinearMap.add_apply,
      Module.End.mul_apply, Submodule.coe_smul, Submodule.coe_add, h1, ih (by omega), smul_assoc,
      add_smul, mul_smul]

theorem exists_equiv_of_gen (f : M ≃ₗ[K] M')
    (h : ∀ j < n, ∀ v, f.toLinearMap (gen K q n j • v) = gen K q n j • f.toLinearMap v) :
    Nonempty (M ≃ₗ[IwahoriHecke K q n] M') :=
  ⟨{ f with map_smul' := map_smul_of_gen (f := f.toLinearMap) h }⟩

theorem exists_linear_of_equiv (e : M ≃ₗ[IwahoriHecke K q n] M') :
    ∃ f : M →ₗ[K] M', Function.Bijective f ∧ ∀ (a : IwahoriHecke K q n) v, f (a • v) = a • f v :=
  ⟨e.toLinearMap.restrictScalars K, e.bijective, e.map_smul⟩

/-- A simple module of the smaller algebra, mapped onto a stable subspace. -/
theorem exists_eqv_of_lift [Invertible q] {m : ℕ} {L : Submodule K M}
    {ρ : IwahoriHecke K q m →ₐ[K] Module.End K L}
    (hρ : ∀ j < m, ∀ v : L, ((ρ (gen K q m j) v : L) : M) = gen K q n j • (v : M))
    {D : Type*} [AddCommGroup D] [Module K D] [Module (IwahoriHecke K q m) D]
    [IsScalarTower K (IwahoriHecke K q m) D] (f : D →ₗ[K] L) (hf : Function.Bijective f)
    (h : ∀ (a : IwahoriHecke K q m) v, f (a • v) = ρ a (f v)) :
    ∃ g : D →ₗ[K] M, Function.Injective g ∧
      Eqv (m + 1) (TT K q m D) (LL K q m D) (TT K q n M) (LL K q n M) g ∧
      LinearMap.range g = L := by
  refine ⟨L.subtype ∘ₗ f, L.injective_subtype.comp hf.1, ⟨fun j hj v => ?_, fun l hl v => ?_⟩, ?_⟩
  · show ((f (gen K q m j • v) : L) : M) = gen K q n j • (f v : M)
    rw [h]
    exact hρ j (by omega) (f v)
  · show ((f (jm (⅟q) (gen K q m) l • v) : L) : M) = jm (⅟q) (gen K q n) l • (f v : M)
    rw [h]
    exact lift_jm hρ l hl (f v)
  · rw [LinearMap.range_comp, LinearMap.range_eq_top.2 hf.2, Submodule.map_top,
      Submodule.range_subtype]

end Gen

section Field

variable {k : Type*} [Field k] {q : k} [Invertible q] {n : ℕ}

theorem radical_ne_top {p : Nat.Partition (n + 1)} : radical k q p ≠ ⊤ ↔ Restricted q p :=
  radical_ne_top_iff_restricted (fun m _ _ =>
    (eq_or_ne (QOU.BraidKnot.RowWords.qn q m) 0).imp id fun h => IsUnit.mk0 _ h) p

/-- A simple module has no proper stable subspaces. -/
theorem simp_of_isSimpleModule {M : Type*} [AddCommGroup M] [Module k M]
    [Module (IwahoriHecke k q n) M] [IsScalarTower k (IwahoriHecke k q n) M]
    (hs : IsSimpleModule (IwahoriHecke k q n) M) :
    Simp (n + 1) (TT k q n M) (LL k q n M) ⊤ := by
  have hn := IsSimpleModule.nontrivial (IwahoriHecke k q n) M
  refine ⟨stab_top, top_ne_bot, fun V _ hV h0 => ?_⟩
  let V' : Submodule (IwahoriHecke k q n) M :=
    { V with smul_mem' := fun a v hv => smul_mem_of_gen (fun j hj => hV.1 j (by omega)) a v hv }
  rcases eq_bot_or_eq_top V' with h | h
  · refine absurd ((Submodule.eq_bot_iff _).2 fun v hv => ?_) h0
    exact (Submodule.mem_bot _).1 (h ▸ (show v ∈ V' from hv))
  · exact eq_top_iff.2 fun v _ => (show v ∈ V' from h ▸ Submodule.mem_top)

/-- `D^λ` has no proper stable subspaces. -/
theorem simp_simpleHead {p : Nat.Partition (n + 1)} (hp : Restricted q p) :
    Simp (n + 1) (TT k q n (simpleHead k q p)) (LL k q n (simpleHead k q p)) ⊤ :=
  simp_of_isSimpleModule (isSimpleModule_simpleHead k q p
    (gramUnits_of_isField k q (Field.toIsField k) p) (radical_ne_top.2 hp))

/-- The label of `D^λ` is determined by the module. -/
theorem label_simpleHead {p r : Nat.Partition (n + 1)} (hp : Restricted q p) (hr : Restricted q r)
    (h : Nonempty (simpleHead k q p ≃ₗ[IwahoriHecke k q n] simpleHead k q r)) : p = r :=
  let ⟨e⟩ := h
  eq_of_simpleHead_equiv k q (gramUnits_of_isField k q (Field.toIsField k) p)
    (gramUnits_of_isField k q (Field.toIsField k) r) (radical_ne_top.2 hp) (radical_ne_top.2 hr) e

/-- **Simple modules on fewer strands inside a module are modules `D^ν`.** -/
theorem exists_simpleHead_of_simp {M : Type*} [AddCommGroup M] [Module k M]
    [Module (IwahoriHecke k q n) M] [IsScalarTower k (IwahoriHecke k q n) M] {m : ℕ} (hm : m ≤ n)
    {L : Submodule k M} (hL : Simp (m + 1) (TT k q n M) (LL k q n M) L) :
    ∃ ν : Nat.Partition (m + 1), Restricted q ν ∧ ∃ f : simpleHead k q ν →ₗ[k] M,
      Function.Injective f ∧ Eqv (m + 1) (TT k q m _) (LL k q m _) (TT k q n M) (LL k q n M) f ∧
      LinearMap.range f = L := by
  obtain ⟨ρ, hρ⟩ := exists_lift_stable hm fun j hj => hL.stab.1 j (by omega)
  letI : Module (IwahoriHecke k q m) L := Module.compHom L ρ.toRingHom
  haveI : IsScalarTower k (IwahoriHecke k q m) L := ⟨fun r a v => by
    show ρ (r • a) v = r • ρ a v
    rw [map_smul]; rfl⟩
  have hs : IsSimpleModule (IwahoriHecke k q m) L := by
    haveI : Nontrivial L := Submodule.nontrivial_iff_ne_bot.2 hL.ne_bot
    refine isSimpleModule_iff _ _ |>.2 { eq_bot_or_eq_top := fun V => ?_ }
    by_cases h0 : V = ⊥
    · exact .inl h0
    refine .inr (eq_top_iff.2 fun v _ => ?_)
    have h1 := hL.eq ((V.restrictScalars k).map L.subtype) (Submodule.map_subtype_le _ _)
      ⟨fun j hj => ?_, fun l hl => ?_⟩ fun h2 => h0 ?_
    · have h3 : (v : M) ∈ (V.restrictScalars k).map L.subtype := by
        rw [h1]; exact v.2
      obtain ⟨u, hu, h4⟩ := h3
      rwa [← Subtype.ext h4]
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨gen k q m j • u, V.smul_mem _ hu, hρ j (by omega) u⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨jm (⅟q) (gen k q m) l • u, V.smul_mem _ hu, lift_jm hρ l hl u⟩
    · refine (Submodule.eq_bot_iff _).2 fun u hu => Subtype.ext ?_
      exact (Submodule.eq_bot_iff _).1 h2 _ ⟨u, hu, rfl⟩
  obtain ⟨ν, h1, ⟨e⟩⟩ := exists_simpleHead_equiv k q (n := m) (L := L)
    fun p => gramUnits_of_isField k q (Field.toIsField k) p
  obtain ⟨f, h2, h3⟩ := exists_linear_of_equiv e
  exact ⟨ν, radical_ne_top.1 h1, exists_eqv_of_lift hρ f h2 h3⟩

end Field

end QOU.BraidKnot.MurphyContents
