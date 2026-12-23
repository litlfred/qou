import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.PolynomialFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffIntertwine
import BraidKnotOctonion.RowsComparison

/-!
# Toledano Laredo's theorem for every module, over the fractions of power series

Let `K` be the field of fractions of `ℂ⟦h⟧` and `q = e^{4πih} ∈ K`.

**`module_formal`**: let `𝔰𝔩_{m+1}` act on `ℂ^ι`, and `U_q(𝔰𝔩_{m+1})` on a finite-dimensional space `W` over `K`, with the same weight multiplicities. One linear isomorphism
`K^ι ≅ W` carries the formal monodromy of the Casimir connection to Lusztig's operators `T_j`.

*Proof.* Every coefficient of the formal monodromy commutes with the maps of modules (`casimirCoeff_natural`), so the formal monodromy commutes with the maps of
modules over `K` (`formal_intertwine`). On polynomials the statement is `polynomial_formal`. The general case follows by `conj_all`. ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `module_formal`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl
open ConvergentSeries GenericSolution PowerSeries QOU.Mass.QuantumSl2 QOU.BraidsAndKnots.CasimirFlatness

/-- The inclusion of the constants. -/
noncomputable def cK : ℂ →+* KS := (algebraMap ℂ⟦X⟧ KS).comp C

variable {m : ℕ}

/-- A module of `𝔰𝔩_{m+1}` over a ring, as a module over another ring. -/
def oneMap {A B 𝓔 𝓔' : Type*} [CommRing A] [CommRing B] [Ring 𝓔] [Algebra A 𝓔] [Ring 𝓔'] [Algebra B 𝓔'] (φ : A →+* B) (f : 𝓔 →+* 𝓔')
    (hf : ∀ (c : A) x, f (c • x) = φ c • f x) (ρ : QWt (1 : Aˣ) (cartanA m) (fun _ => 1) 𝓔) : QWt (1 : Bˣ) (cartanA m) (fun _ => 1) 𝓔' :=
  map_one (Units.map φ.toMonoidHom) ▸ ρ.map φ f hf

theorem cast_fields {A 𝓔 : Type*} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] {q q' : Aˣ} (h : q = q') (ρ : QWt q (cartanA m) (fun _ => 1) 𝓔) :
    (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).E = ρ.E ∧ (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).F = ρ.F ∧
      (h ▸ ρ : QWt q' (cartanA m) (fun _ => 1) 𝓔).P = ρ.P := by subst h; exact ⟨rfl, rfl, rfl⟩

theorem coordE_rE {n : ℕ} (ν : Fin (n + 1) → ℕ) (a b : Fin (m + 1)) : coordE KS m ν (rE KS m ν a b) = mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) := by
  rw [← coordE_rowsMap]; exact congrArg _ (rowsMap_restrict (compat_mE cK a b) _ _).symm

/-- The simple raising and lowering operators, as one family. -/
def simples {A : Type*} (x : Fin (m + 1) → Fin (m + 1) → A) : Fin m ⊕ Fin m → A := Sum.elim (fun i => x i.castSucc i.succ) fun i => x i.succ i.castSucc

/-- An intertwiner in coordinates `d`. -/
theorem coord_iff {A M P Q : Type*} [CommRing A] [AddCommGroup M] [Module A M] [AddCommGroup P] [Module A P] [AddCommGroup Q] [Module A Q] (d : P ≃ₗ[A] Q)
    {T : Module.End A P} {S : Module.End A Q} (h : ∀ v, S (d v) = d (T v)) (G : M →ₗ[A] Q) (X : Module.End A M) :
    G ∘ₗ X = S ∘ₗ G ↔ ∀ w, d.symm (G (X w)) = T (d.symm (G w)) := by
  have h1 : ∀ w, S (G w) = d (T (d.symm (G w))) := fun w => by rw [← h, d.apply_symm_apply]
  refine ⟨fun e w => ?_, fun e => LinearMap.ext fun w => ?_⟩
  · rw [d.symm_apply_eq, ← h1]; exact LinearMap.congr_fun e w
  · rw [LinearMap.comp_apply, LinearMap.comp_apply, h1, ← e, d.apply_symm_apply]

variable {n : ℕ} {ι : Type*} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

/-- Over `ℂ`: maps from a module to polynomials, in the basis of monomials, commute with the coefficients. -/
theorem coeff_natural_rows (hx : GLRelations x) (ν : Fin (n + 1) → ℕ) (G : (ι → ℂ) →ₗ[ℂ] (rowSet m ν → ℂ))
    (hG : ∀ i, G ∘ₗ simples x i = simples (fun a b => coordE ℂ m ν (rE ℂ m ν a b)) i ∘ₗ G) (j : Fin m) (k : ℕ) :
    G ∘ₗ casimirCoeff hx j k = rowsCoeff ν j k ∘ₗ G := by
  have hc := fun a b => (coord_iff (rowsCoord ℂ m ν) (coordE_apply ν (rE ℂ m ν a b)) G (x a b)).1
  have h1 := casimirCoeff_natural hx (rE_relations ν) (L := (rowsCoord ℂ m ν).symm.toLinearMap ∘ₗ G) (offdiag_of_simple hx (rE_relations ν)
    (fun i w => hc _ _ (hG (Sum.inl i)) w) fun i w => hc _ _ (hG (Sum.inr i)) w) j k
  exact (coord_iff (rowsCoord ℂ m ν) (coordE_apply ν _) G _).2 fun w => LinearMap.congr_fun h1 w

/-- Maps from a module to polynomials commute with the formal monodromy. -/
theorem formal_natural_rows (hx : GLRelations x)
    (ν : Fin (n + 1) → ℕ) (f : (ι → KS) →ₗ[KS] rows KS m ν) (hE : ∀ (i : Fin m) v, f (mapEnd cK (x i.castSucc i.succ) v) = rE KS m ν i.castSucc i.succ (f v))
    (hF : ∀ (i : Fin m) v, f (mapEnd cK (x i.succ i.castSucc) v) = rE KS m ν i.succ i.castSucc (f v)) (j : Fin m) (v : ι → KS) :
    f (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = casimirK ν j (f v) := by
  let g : (ι → KS) →ₗ[KS] (rowSet m ν → KS) := (rowsCoord KS m ν).toLinearMap ∘ₗ f
  have hf : ∀ w, (rowsCoord KS m ν).symm (g w) = f w := fun w => (rowsCoord KS m ν).symm_apply_apply _
  have hc : ∀ a b, (∀ v, f (mapEnd cK (x a b) v) = rE KS m ν a b (f v)) → g ∘ₗ mapEnd cK (x a b) = mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) ∘ₗ g :=
    fun a b h => by
      rw [← coordE_rE]
      exact (coord_iff (rowsCoord KS m ν) (coordE_apply ν (rE KS m ν a b)) g _).2 fun w => by rw [hf, hf, h]
  have h := formal_intertwine (K := KS) (x := simples x) (y := simples fun a b => coordE ℂ m ν (rE ℂ m ν a b)) (coeff_natural_rows hx ν · · j) (g := g)
    (Sum.rec (fun i => hc _ _ (hE i)) fun i => hc _ _ (hF i))
  have hK : ∀ v, mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)) (rowsCoord KS m ν v) = rowsCoord KS m ν (casimirK ν j v) := fun v => by
    rw [← coordE_apply, casimirK, AlgEquiv.apply_symm_apply]
  have h2 := (coord_iff (rowsCoord KS m ν) hK g _).1 h v
  rwa [hf, hf] at h2

end KZHolonomy
