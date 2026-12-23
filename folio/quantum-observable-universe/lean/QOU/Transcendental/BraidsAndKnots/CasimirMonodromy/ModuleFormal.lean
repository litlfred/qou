import MathlibExt.IdempotentRank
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

instance : CharZero KS := charZero_of_injective_ringHom cK.injective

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

omit [DecidableEq ι] in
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
    f (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = rowsMonoK ν j (f v) := by
  let g : (ι → KS) →ₗ[KS] (rowSet m ν → KS) := (rowsCoord KS m ν).toLinearMap ∘ₗ f
  have hf : ∀ w, (rowsCoord KS m ν).symm (g w) = f w := fun w => (rowsCoord KS m ν).symm_apply_apply _
  have hc : ∀ a b, (∀ v, f (mapEnd cK (x a b) v) = rE KS m ν a b (f v)) → g ∘ₗ mapEnd cK (x a b) = mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) ∘ₗ g :=
    fun a b h => by
      rw [← coordE_rE]
      exact (coord_iff (rowsCoord KS m ν) (coordE_apply ν (rE KS m ν a b)) g _).2 fun w => by rw [hf, hf, h]
  have h := formal_intertwine (K := KS) (x := simples x) (y := simples fun a b => coordE ℂ m ν (rE ℂ m ν a b)) (coeff_natural_rows hx ν · · j) (g := g)
    (Sum.rec (fun i => hc _ _ (hE i)) fun i => hc _ _ (hF i))
  have hK : ∀ v, mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)) (rowsCoord KS m ν v) = rowsCoord KS m ν (rowsMonoK ν j v) := fun v => by
    rw [← coordE_apply, rowsMonoK, AlgEquiv.apply_symm_apply]
  have h2 := (coord_iff (rowsCoord KS m ν) hK g _).1 h v
  rwa [hf, hf] at h2

theorem relations_map {A B : Type*} [Ring A] [Ring B] (f : A →+* B) {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x) :
    GLRelations fun a b => f (x a b) := fun i j k l => by
  have h := congrArg f (hx i j k l)
  rw [map_sub, map_mul, map_mul, map_sub] at h
  rw [h]
  split_ifs <;> simp only [map_zero]

/-- Maps between polynomials commute with the formal monodromy. -/
theorem formal_natural_mor (ν ν' : Fin (n + 1) → ℕ) (f : rows KS m ν →ₗ[KS] rows KS m ν') (hf : Intertwines (rowsClassical KS m ν) (rowsClassical KS m ν') f)
    (j : Fin m) (v : rows KS m ν) : f (rowsMonoK ν j v) = rowsMonoK ν' j (f v) := by
  let d := rowsCoord KS m ν
  have hx := relations_map (coordE ℂ m ν : Module.End ℂ (rows ℂ m ν) →+* Module.End ℂ (rowSet m ν → ℂ)) (rE_relations (R := ℂ) (m := m) ν)
  have hE : ∀ (a b : Fin (m + 1)) (w : rowSet m ν → KS), d.symm (mapEnd cK (coordE ℂ m ν (rE ℂ m ν a b)) w) = rE KS m ν a b (d.symm w) := fun a b w => by
    rw [← coordE_rE, d.symm_apply_eq, ← coordE_apply, d.apply_symm_apply]
  have hcoeff : casimirCoeff hx j = rowsCoeff ν j := funext fun k => by
    have h1 := casimirCoeff_natural (rE_relations ν) hx (L := (rowsCoord ℂ m ν).toLinearMap) (fun a b _ => LinearMap.ext fun v => (coordE_apply ν _ v).symm) j k
    refine LinearMap.ext fun w => ?_
    have h2 := LinearMap.congr_fun h1 ((rowsCoord ℂ m ν).symm w)
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply, ← coordE_apply, LinearEquiv.apply_symm_apply] at h2
    exact h2.symm
  have h := formal_natural_rows hx ν' (f ∘ₗ d.symm.toLinearMap) (fun i w => (congrArg f (hE _ _ w)).trans (hf.E i _))
    (fun i w => (congrArg f (hE _ _ w)).trans (hf.F i _)) j (d v)
  rw [hcoeff] at h
  have h3 : mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (rowsCoeff ν j)) (d v) = d (rowsMonoK ν j v) := by
    rw [← coordE_apply, rowsMonoK, AlgEquiv.apply_symm_apply]
  rw [h3] at h
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply] at h
  exact h

/-- `q = e^{4πih}` as a unit of `K`. -/
noncomputable def qK : KSˣ := sqU sK_mul

theorem rows_match_formal (ν : Fin (n + 1) → ℕ) :
    ∃ (σ' : QWt qK (cartanA m) (fun _ => 1) (Module.End KS (rows KS m ν))) (s : Fin m → Module.End KS (rows KS m ν)),
      (lusztigSystem qK (cartanA m) fun _ => 1).T σ' s ∧ (∀ μ, σ'.P μ = (rowsClassical KS m ν).P μ) ∧ Conj (rowsMonoK ν) s := by
  obtain ⟨ht, hht⟩ := (finType_cartanA m).exists_ht
  obtain ⟨N, hN⟩ := exists_pow_E_weights hht (rowWts m ν)
  obtain ⟨U, hU⟩ := polynomial_formal (m := m) ν (N := N) fun hκ => hN (rowsC m hκ ν) rfl
  exact ⟨rowsF sK_mul sK_notRoot ν, (rowsF sK_mul sK_notRoot ν).lusztigT N, ⟨N, fun N' h j => (lusztigT_stable _ (hN _ rfl j) h).symm⟩, fun μ => rfl,
    LinearEquiv.ofBijective U.1 ((Module.End.isUnit_iff _).1 U.isUnit), fun j v => LinearMap.congr_fun (hU j) v⟩

theorem finite_coord (A ι : Type*) [Field A] [Finite ι] : Module.Finite A (ι → A) := inferInstance

theorem module_formal {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc)
    {W : Type} [AddCommGroup W] [Module KS W] [FiniteDimensional KS W] (σ' : QWt qK (cartanA m) (fun _ => 1) (Module.End KS W))
    (hwt : ∀ μ, Module.finrank ℂ (LinearMap.range (ρ.P μ)) = Module.finrank KS (LinearMap.range (σ'.P μ))) {N : ℕ} (hN : ∀ j, σ'.E j ^ N = 0) :
    ∃ U : (ι → KS) ≃ₗ[KS] W, ∀ (j : Fin m) (v : ι → KS),
      U (mapEnd (algebraMap ℂ⟦X⟧ KS) (expand (casimirCoeff hx j)) v) = σ'.lusztigT N j (U v) := by
  have h4 : (lusztigSystem qK (cartanA m) fun _ => 1).T σ' (σ'.lusztigT N) := ⟨N, fun N' hN' j => (lusztigT_stable σ' (hN j) hN').symm⟩
  obtain ⟨e1, e2, e3⟩ := cast_fields (map_one (Units.map cK.toMonoidHom)) (ρ.map cK (mapEnd cK) (mapEnd_smul cK))
  haveI := finite_coord KS ι
  have hinj : Function.Injective cK := cK.injective
  have hid : ∀ T : Module.End ℂ (ι → ℂ), mapEnd (RingHom.id ℂ) T = T := fun T => ext_ent fun a b => ent_mapEnd _ _ _ _
  refine conj_all (q := qK) (ρ := oneMap cK (mapEnd cK) (mapEnd_smul cK) ρ) (Or.inr sK_notRoot) (M := fun ν => rowsMonoK ν)
    (fun f hf j v => formal_natural_mor _ _ f hf j v) _ rows_match_formal (fun μ => ?_) (fun ν f hf j v => ?_) h4
  · rw [← hwt μ, oneMap, e3]
    have hP : ρ.P μ * ρ.P μ = ρ.P μ := by rw [ρ.P_mul, if_pos rfl]
    exact (finrank_range_eq hinj (RingHom.id ℂ) hP).trans (by rw [hid])
  · refine formal_natural_rows hx ν f (fun i v => ?_) (fun i v => ?_) j v
    · have := hf.E i v
      rw [oneMap, e1] at this
      rw [← hE]; exact this
    · have := hf.F i v
      rw [oneMap, e2] at this
      rw [← hF]; exact this

end KZHolonomy
