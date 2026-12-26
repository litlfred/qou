import BraidKnotOctonion.GlWeights
import BraidKnotOctonion.QuantumWeylModule
import MathlibExt.QuantumWeightIntertwiner

/-!
# Submodules of `𝔤𝔩_{m+1}`- and `U_q(𝔰𝔩_{m+1})`-modules, and their weight ranks

`x` satisfies the relations of `𝔤𝔩_{m+1}` on `V`, and `L ⊆ V` is stable under all `x_{ab}`.

* `restrict_relations`: the restrictions of `x_{ab}` to `L` satisfy the relations of `𝔤𝔩_{m+1}`.
* `finrank_restrict`: a linear isomorphism `Θ : V ≅ W` that carries the weight spaces of `V` to those of the module `W` of `U_q(𝔰𝔩_{m+1})`, and `L` to the
  submodule `L'`, gives equal weight ranks for `L` and `L'`.
* `lusztigT_restrict`: Lusztig's operators on a submodule are the restrictions.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MatrixFock

open QOU.BraidsAndKnots.CasimirFlatness QuantumWeight QuantumWeight.QWt

variable {K V W : Type*} [CommRing K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W] {m : ℕ}

/-- The restriction of `x_{ab}` to a stable submodule. -/
def restrictX (x : Fin (m + 1) → Fin (m + 1) → Module.End K V) {L : Submodule K V} (h : ∀ a b, ∀ v ∈ L, x a b v ∈ L) (a b : Fin (m + 1)) : Module.End K L :=
  (x a b).restrict (h a b)

theorem restrict_relations {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} (hx : GLRelations x) {L : Submodule K V} (h : ∀ a b, ∀ v ∈ L, x a b v ∈ L) :
    GLRelations (restrictX x h) := fun i j k l => LinearMap.ext fun v => Subtype.ext (by
  have e := LinearMap.congr_fun (hx i j k l) (v : V)
  split_ifs at e ⊢ <;> exact e)

theorem mem_weightSpace_restrict {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} {L : Submodule K V} (h : ∀ a b, ∀ v ∈ L, x a b v ∈ L) (μ : Fin m → ℤ)
    (v : L) : v ∈ weightSpace (restrictX x h) μ ↔ (v : V) ∈ weightSpace x μ := by
  rw [mem_weightSpace, mem_weightSpace]
  exact forall_congr' fun i => Subtype.ext_iff

variable {q : Kˣ} {a : Fin m → Fin m → ℤ} {d : Fin m → ℕ}

theorem finrank_restrict {x : Fin (m + 1) → Fin (m + 1) → Module.End K V} {L : Submodule K V} (h : ∀ a b, ∀ v ∈ L, x a b v ∈ L)
    (ρ : QWt q a d (Module.End K W)) {L' : Submodule K W} (h' : ρ.Stable L') (Θ : V ≃ₗ[K] W) (hL : ∀ v, v ∈ L ↔ Θ v ∈ L')
    (hΘ : ∀ μ v, v ∈ weightSpace x μ ↔ ρ.P μ (Θ v) = Θ v) (μ : Fin m → ℤ) :
    Module.finrank K (weightSpace (restrictX x h) μ) = Module.finrank K (LinearMap.range ((ρ.restrict h').P μ)) := by
  have hL' : L.map (Θ : V →ₗ[K] W) = L' := by
    ext w
    obtain ⟨v, rfl⟩ := Θ.surjective w
    rw [Submodule.mem_map_equiv, LinearEquiv.symm_apply_apply, hL]
  let e : L ≃ₗ[K] L' := Θ.ofSubmodules L L' hL'
  have he : (weightSpace (restrictX x h) μ).map (e : L →ₗ[K] L') = LinearMap.range ((ρ.restrict h').P μ) := by
    ext w
    obtain ⟨v, rfl⟩ := e.surjective w
    rw [Submodule.mem_map_equiv, LinearEquiv.symm_apply_apply, mem_weightSpace_restrict, hΘ]
    constructor
    · exact fun hv => ⟨e v, Subtype.ext hv⟩
    · rintro ⟨w, hw⟩
      have h1 : ρ.P μ (w : W) = Θ v := congrArg Subtype.val hw
      rw [← h1, ← Module.End.mul_apply, ρ.P_mul, if_pos rfl]
  rw [← he]
  exact (LinearEquiv.finrank_map_eq e _).symm

theorem lusztigT_restrict (ρ : QWt q a d (Module.End K W)) {L : Submodule K W} (h : ρ.Stable L) (N : ℕ) (i : Fin m) (w : L) :
    ((ρ.restrict h).lusztigT N i w : W) = ρ.lusztigT N i w :=
  lusztigT_intertwine (Stable.intertwines h) N i w

end QOU.SchurWeyl.MatrixFock
