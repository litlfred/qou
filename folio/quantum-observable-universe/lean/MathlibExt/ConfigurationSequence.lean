import MathlibExt.AlternatingConfigurations
import MathlibExt.CentralKill

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The long exact sequences of the complex of configurations

Let `X` be a family of configurations in general position for a group `G`, with chains `C_n` and cycles `Z_n`.

* `AlternatingChains.Config.con`: the connecting map `H_{q+1}(G; Z_n) → H_q(G; Z_{n+1})`.
* `exists_of_con_eq_zero`, `exists_of_incl_eq_zero`, `exists_of_toZ_eq_zero`: exactness at the three places.
* `AlternatingChains.Config.unit`: the isomorphism `k ≅ Z_0`.
-/

open CategoryTheory groupHomology KTheory

universe u

namespace AlternatingChains

namespace Config

variable (k : Type u) {G V : Type u} [CommRing k] [Group G] [MulAction G V] {X : Config G V}

noncomputable section

section Sequence

variable (h : X.GeneralPosition) (n q : ℕ)

/-- The connecting map `H_{q+1}(G; Z_n) → H_q(G; Z_{n+1})`. -/
def con : groupHomology (X.Z k n) (q + 1) →ₗ[k] groupHomology (X.Z k (n + 1)) q :=
  (δ (sequence_shortExact k h n) (q + 1) q rfl).hom

theorem con_toZ (c) : con k h n q (hmap (X.toZ k n) (q + 1) c) = 0 :=
  congrArg (fun φ => φ.hom c) (mapShortComplex₃ (sequence_shortExact k h n) (i := q + 1) (j := q) rfl).zero

theorem incl_con (y) : hmap (X.incl k (n + 1)) q (con k h n q y) = 0 :=
  congrArg (fun φ => φ.hom y) (mapShortComplex₁ (sequence_shortExact k h n) (i := q + 1) (j := q) rfl).zero

variable {k n q}

theorem exists_of_con_eq_zero {y} (hy : con k h n q y = 0) : ∃ c, hmap (X.toZ k n) (q + 1) c = y :=
  (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₃_exact (sequence_shortExact k h n)
    (i := q + 1) (j := q) rfl) y hy

theorem exists_of_incl_eq_zero {w} (hw : hmap (X.incl k (n + 1)) q w = 0) : ∃ y, con k h n q y = w :=
  (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₁_exact (sequence_shortExact k h n)
    (i := q + 1) (j := q) rfl) w hw

include h in
theorem exists_of_toZ_eq_zero {c} (hc : hmap (X.toZ k n) q c = 0) : ∃ w, hmap (X.incl k (n + 1)) q w = c :=
  (ShortComplex.moduleCat_exact_iff _).1 (mapShortComplex₂_exact (sequence_shortExact k h n) q) c hc

include h in
theorem toZ_surjective_zero : Function.Surjective (hmap (X.toZ k n) 0) :=
  have := (sequence_shortExact k h n).epi_g
  hmap_zero_surjective _

end Sequence

section Unit

/-- The map `k → Z_0`. -/
def unit {x₀ : Fin 0 → V} (hx₀ : x₀ ∈ X.S 0) : Rep.trivial k G k ⟶ X.Z k 0 :=
  Rep.ofHom ⟨(LinearMap.toSpanSingleton k (X.cycles k 0) ⟨wedge k x₀, wedge_mem k hx₀, by
    change bd k (wedge k x₀) = 0
    rw [wedge_zero, bd_one]⟩), fun g => (LinearMap.ext_ring (Subtype.ext (by
    change (1 : k) • wedge k x₀ = rep k G V g ((1 : k) • wedge k x₀)
    rw [one_smul, rep_wedge, wedge_zero, wedge_zero])))⟩

theorem unit_bijective {x₀ : Fin 0 → V} (hx₀ : x₀ ∈ X.S 0) (q : ℕ) : Function.Bijective (hmap (unit k hx₀) q) := by
  have hb : Function.Bijective (unit k hx₀).hom := by
    constructor
    · intro a b hab
      have h : a • wedge k x₀ = b • wedge k x₀ := congrArg (fun z : X.cycles k 0 => z.1) hab
      rw [wedge_zero, ← Algebra.algebraMap_eq_smul_one, ← Algebra.algebraMap_eq_smul_one] at h
      exact (ExteriorAlgebra.algebraMap_leftInverse (V →₀ k)).injective h
    · rintro ⟨z, hz⟩
      have h : z ∈ Submodule.span k {(1 : Chains k V)} := by
        refine Submodule.span_mono ?_ hz.1
        rintro _ ⟨x, -, rfl⟩
        exact wedge_zero k x
      obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 h
      refine ⟨c, Subtype.ext ?_⟩
      change c • wedge k x₀ = z
      rw [wedge_zero, hc]
  have : IsIso (unit k hx₀) := (ConcreteCategory.isIso_iff_bijective _).2 hb
  exact ConcreteCategory.bijective_of_isIso ((functor k G q).map (unit k hx₀))

end Unit

end

end Config

end AlternatingChains
