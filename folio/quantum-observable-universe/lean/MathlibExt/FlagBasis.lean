import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.RingTheory.LocalRing.ResidueField.Defs
import Mathlib.Logic.Equiv.Fin.Basic
import MathlibExt.CoordinateTransvections

/-!
# Bases adapted to a chain of subspaces, and flags moved by transvections

Over the residue field `k` of a local ring:

* `FlagBasis.exists_adapted`: for a decreasing chain of subspaces, all inside `W`, there is a
  basis `b` of `W` such that every member of the chain is spanned by an initial segment of `b`;
* `FlagBasis.exists_elem_map_chain`: on `Fin n → k`, for any ordering `σ` of the coordinates,
  a product of coordinate transvections carries every member of a chain onto the span of the
  first `d` coordinate vectors `Pi.single (σ t) 1`, `t < d`, for some `d`.
-/

namespace FlagBasis

open Submodule

variable {O : Type*} [CommRing O] [IsLocalRing O]

local notation "k" => IsLocalRing.ResidueField O

/-- The span of an injective linear image of a family. -/
theorem span_range_subtype {X : Type*} [AddCommGroup X] [Module k X] (W : Submodule k X)
    {n : ℕ} (b : Module.Basis (Fin n) k W) :
    span k (Set.range (W.subtype ∘ b)) = W := by
  rw [Set.range_comp, span_image, b.span_eq, Submodule.map_top, Submodule.range_subtype]

/-- **Adapted bases.**  A decreasing chain of subspaces inside `W` has a basis of `W` such that
each member of the chain is spanned by an initial segment. -/
theorem exists_adapted {X : Type*} [AddCommGroup X] [Module k X] [FiniteDimensional k X]
    (cs : List (Submodule k X)) (hcs : cs.Pairwise (· ≥ ·)) (W : Submodule k X)
    (hW : ∀ U ∈ cs, U ≤ W) :
    ∃ (n : ℕ) (b : Fin n → X), LinearIndependent k b ∧ span k (Set.range b) = W ∧
      ∀ U ∈ cs, ∃ d ≤ n, span k (b '' {t | (t : ℕ) < d}) = U := by
  induction cs generalizing W with
  | nil =>
    let bW := Module.finBasis k W
    exact ⟨_, W.subtype ∘ bW, bW.linearIndependent.map' _ (ker_subtype W),
      span_range_subtype W bW, fun U hU => absurd hU List.not_mem_nil⟩
  | cons U rest ih =>
    obtain ⟨hU, hrest⟩ := List.pairwise_cons.1 hcs
    obtain ⟨n, b, hli, hspan, hpre⟩ := ih hrest U hU
    have hUW : U ≤ W := hW U List.mem_cons_self
    obtain ⟨C', hC'⟩ := Submodule.exists_isCompl (U.comap W.subtype)
    let bC := Module.finBasis k C'
    let c : Fin (Module.finrank k C') → X := W.subtype ∘ C'.subtype ∘ bC
    have hcli : LinearIndependent k c :=
      (bC.linearIndependent.map' _ (ker_subtype C')).map' _ (ker_subtype W)
    have hcspan : span k (Set.range c) = C'.map W.subtype := by
      change span k (Set.range (W.subtype ∘ (C'.subtype ∘ bC))) = _
      rw [Set.range_comp, span_image, Set.range_comp, span_image, bC.span_eq, Submodule.map_top,
        Submodule.range_subtype]
    have hmapU : (U.comap W.subtype).map W.subtype = U := by
      rw [Submodule.map_comap_eq, Submodule.range_subtype]; exact inf_eq_right.2 hUW
    have hdisj : Disjoint (span k (Set.range b)) (span k (Set.range c)) := by
      rw [hspan, hcspan, ← hmapU]
      rw [Submodule.disjoint_def]
      rintro _ ⟨a, ha, rfl⟩ ⟨c', hc', hc'e⟩
      have : c' = a := Subtype.ext hc'e
      subst this
      have := (Submodule.disjoint_def.1 hC'.disjoint) c' ha hc'
      simp [this]
    have hsup : span k (Set.range b) ⊔ span k (Set.range c) = W := by
      rw [hspan, hcspan, ← hmapU, ← Submodule.map_sup, hC'.sup_eq_top, Submodule.map_top,
        Submodule.range_subtype]
    let b' : Fin (n + Module.finrank k C') → X := Sum.elim b c ∘ finSumFinEquiv.symm
    have hb' : ∀ t : Fin n, b' (Fin.castAdd _ t) = b t := fun t => by
      simp [b', finSumFinEquiv_symm_apply_castAdd]
    have himg : ∀ d ≤ n, b' '' {t | (t : ℕ) < d} = b '' {t | (t : ℕ) < d} := by
      intro d hd
      ext x
      constructor
      · rintro ⟨t, ht, rfl⟩
        refine ⟨⟨t, by simp at ht; omega⟩, ht, ?_⟩
        rw [← hb']; rfl
      · rintro ⟨t, ht, rfl⟩
        exact ⟨Fin.castAdd _ t, ht, hb' t⟩
    refine ⟨_, b', ?_, ?_, ?_⟩
    · exact (hli.sum_type hcli hdisj).comp _ finSumFinEquiv.symm.injective
    · rw [show b' = Sum.elim b c ∘ finSumFinEquiv.symm from rfl, Set.range_comp,
        Equiv.range_eq_univ, Set.image_univ, Set.Sum.elim_range, span_union, hsup]
    · intro V hV
      rcases List.mem_cons.1 hV with rfl | hV
      · refine ⟨n, by omega, ?_⟩
        rw [himg n le_rfl, ← hspan]
        congr 1
        ext x; simp
      · obtain ⟨d, hd, hdV⟩ := hpre V hV
        exact ⟨d, by omega, by rw [himg d hd, hdV]⟩

/-- The span of unit multiples of a family is the span of the family. -/
theorem span_image_units_smul {M : Type*} [AddCommGroup M] [Module k M] {ι : Type*}
    (v : ι → M) (c : ι → kˣ) (s : Set ι) :
    span k ((fun t => (c t : k) • v t) '' s) = span k (v '' s) := by
  apply le_antisymm
  · rw [span_le]
    rintro _ ⟨t, ht, rfl⟩
    exact Submodule.smul_mem _ _ (subset_span ⟨t, ht, rfl⟩)
  · rw [span_le]
    rintro _ ⟨t, ht, rfl⟩
    have : v t = ((c t)⁻¹ : kˣ).val • ((c t : k) • v t) := by
      rw [smul_smul, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_smul]
    rw [this]
    exact Submodule.smul_mem _ _ (subset_span ⟨t, ht, rfl⟩)

/-- **Flags are moved to coordinate flags by transvections.**  For any ordering `σ` of the
coordinates and any decreasing chain of subspaces of `Fin n → k`, a product of coordinate
transvections carries each member onto the span of `Pi.single (σ t) 1`, `t < d`, for some `d`. -/
theorem exists_elem_map_chain {n : ℕ} (σ : Fin n ≃ Fin n)
    (cs : List (Submodule k (Fin n → k))) (hcs : cs.Pairwise (· ≥ ·)) :
    ∃ e ∈ CoordTransvection.elem k n, ∀ U ∈ cs, ∃ d ≤ n,
      U.map (e : (Fin n → k) →ₗ[k] (Fin n → k)) =
        span k ((fun t => (Pi.single (σ t) 1 : Fin n → k)) '' {t | (t : ℕ) < d}) := by
  obtain ⟨m, β, hli, hspan, hpre⟩ := exists_adapted cs hcs ⊤ (fun _ _ => le_top)
  let B₀ := Module.Basis.mk hli (by rw [hspan])
  have hm : m = n := by
    have h1 := Fintype.card_congr (B₀.indexEquiv (Pi.basisFun k (Fin n)))
    simpa using h1
  subst hm
  let B := B₀.reindex σ
  have hB : ∀ t, B (σ t) = β t := fun t => by simp [B, B₀]
  obtain ⟨e, he, c, hc⟩ := CoordTransvection.exists_mem_elem B
  refine ⟨e, he, fun U hU => ?_⟩
  obtain ⟨d, hd, rfl⟩ := hpre U hU
  refine ⟨d, hd, ?_⟩
  rw [Submodule.map_span, ← Set.image_comp]
  have : (⇑(e : (Fin m → k) →ₗ[k] (Fin m → k)) ∘ β) =
      fun t => ((c (σ t) : kˣ) : k) • (Pi.single (σ t) 1 : Fin m → k) := by
    funext t
    simp only [Function.comp_apply, LinearEquiv.coe_coe, ← hB, hc, ← Pi.single_smul, smul_eq_mul,
      mul_one]
  rw [this]
  exact span_image_units_smul (fun t => (Pi.single (σ t) 1 : Fin m → k)) (fun t => c (σ t)) _

end FlagBasis
