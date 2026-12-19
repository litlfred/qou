import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# The weighted trace of the KZ holonomy is the weighted trace of Jimbo's R-matrix action

`QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex` gives an invertible `U` with
`U · KZ(h) = Jimbo(h) · U`. An arbitrary `U` does not transport a *weighted* trace
`Tr(D · X)`, `D = K^{⊗n}`. This file supplies the missing step, which is what the mass identity
(`QOU.Torsion.MassTraceMarkov`, PR #7632) consumes.

* **Both families preserve total weight.** The weight of a basis vector `a : Fin N → Fin 2` of
  `V^{⊗N}` is `cnt a = Σ_s a_s`. The permutation action preserves it, hence so does every KZ
  coefficient and, by uniqueness for the transport ODE, every KZ transport
  (`commute_kzBraidRep`: anything commuting with `ρ(S_N)` commutes with the KZ holonomy). The
  Jimbo `Ř` preserves it entrywise (`cnt_eq_of_embedPair_ne_zero`).
* **Rigidity runs on each weight space separately** (`resHom`, `trace_res_kz_eq_jimbo`): the
  restrictions to `V_k = span{a : cnt a = k}` are again two continuous families of
  representations of `H_{N}(q)`, equal at `κ = 0`, hence conjugate at every `κ` with `q` not a
  root of unity; so their traces agree.
* **Weighted traces agree** (`weighted_trace_kz_eq_jimbo`): for every `D = diag(f(cnt a))`,
  `Tr(D · KZ(h)) = Tr(D · Jimbo(h))`. The site weight `K^{⊗N}`, `K = diag(w₀, w₁)`, is such a
  `D` (`siteWeight_eq_diag_cnt`).
* **The mass identity on the KZ side** (`braidTrace_eq_kz`): the normalised Markov trace of a
  braid (`QOU.IwahoriHecke.BraidGroup.braidTrace`, the left side of
  `MassTraceMarkov.braidTrace_wordBraid`) equals `wi^{m+1} · Tr(K^{⊗(m+1)} · KZ(x_β))`, where
  `x_β ∈ H_{m+1}(q)` is the braid's image and `KZ` the continuous KZ holonomy representation.

The weight calculus (`cnt`, `WP`, `wpSub`, `wproj`, `wdiag`, `res`, `resHom`, `trace_diag_mul`,
`trace_eq_of_conj`, `hecke_mem`, `prod_weight_eq`, `siteWeight_eq_diag_cnt`, ...) lives in
`QOU.Core.KohnoWeighted`, same namespace, same names, over a commutative ring.

**Operators, not matrices** (`skills/local/matrix-to-end.md`). Every statement here is about
operators in `Module.End ℂ (V^{⊗(m+1)})`: `kzEnd` and `jimboEnd` are the KZ and Jimbo
representations read through `toEnd` (their generators are defined upstream by entries on the
basis `a ↦ Pi.single a 1`), weight spaces are compressions, traces are `LinearMap.trace`. The
rigidity step (`conj_of_eq_at_zero`) takes operator families continuous on every vector and
reaches the coordinate rigidity theorem through `LinearMap.toMatrixAlgEquiv'`.

Scope: every complex coupling `κ` with `q = e^{2πiκ}` not a root of unity, every weight `w`.
-/

namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

/-! ## KZ equivariance -/

section Equivariance

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem commute_kzForm {n : ℕ} (ρ : Equiv.Perm (Fin n) →* A) (κ c : ℂ) {Z : A}
    (hZ : ∀ σ, Commute Z (ρ σ)) (z u : Fin n → ℂ) : Commute Z (kzForm ρ κ c z u) := by
  rw [kzForm_apply, kzOp]
  refine Commute.smul_right ?_ κ
  refine Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ => ?_
  exact ((hZ _).sub_right (Algebra.commute_algebraMap_right c Z)).smul_right _

variable {m : ℕ} (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

/-- Anything commuting with the permutation action commutes with every KZ transport: both
`Z U(t)` and `U(t) Z` solve the transport equation with initial value `Z`. -/
theorem commute_genFund {Z : A} (hZ : ∀ σ, Commute Z (ρ σ)) (j : Fin m) {t : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) : Commute Z (genFund ρ κ c j t) := by
  have hU := genFund_spec ρ κ c j
  unfold IsTransport IsFundSol at hU
  have hX := continuousOn_genCoeff ρ κ c j
  have h := linear_eqOn_of_hasDerivWithinAt hX
    (W := fun t => Z * genFund ρ κ c j t) (W' := fun t => genFund ρ κ c j t * Z)
    (fun t ht => by
      have := (hU.2 t ht).const_mul Z
      convert this using 1
      rw [← mul_assoc, ← mul_assoc, (commute_kzForm ρ κ c hZ _ _).eq])
    (fun t ht => by
      have := (hU.2 t ht).mul_const Z
      convert this using 1
      rw [mul_assoc])
    (by simp [hU.1])
  exact h ht

/-- **KZ equivariance.** Anything commuting with `ρ(S_{m+1})` commutes with the whole KZ
holonomy representation. -/
theorem commute_kzBraidRep {Z : A} (hZ : ∀ σ, Commute Z (ρ σ)) (b : BraidGroup m) :
    Commute Z (kzBraidRep ρ κ c b : A) := by
  let H : Subgroup (BraidGroup m) :=
    { carrier := {b | Commute Z (kzBraidRep ρ κ c b : A)}
      mul_mem' := fun {a b} ha hb => by
        simpa only [Set.mem_setOf_eq, map_mul, Units.val_mul] using ha.mul_right hb
      one_mem' := by simp
      inv_mem' := fun {a} ha => by
        simpa only [Set.mem_setOf_eq, map_inv] using ha.units_inv_right }
  have hgen : ∀ j : Fin m, PresentedGroup.of j ∈ H := fun j => by
    show Commute Z (kzBraidRep ρ κ c (σ j) : A)
    rw [kzBraidRep_σ]
    exact (hZ _).mul_right (commute_genFund ρ κ c hZ j ⟨zero_le_one, le_rfl⟩)
  exact PresentedGroup.generated_by _ H hgen b

end Equivariance

/-! ## The KZ and Jimbo representations as operators -/

section Operators

variable {m : ℕ}

/-- The KZ holonomy representation of `H_{m+1}(q)` as operators on `V^{⊗(m+1)}`. -/
noncomputable def kzEnd (m : ℕ) (c κ : ℂ) :
    Hecke ℂ (qC κ) (qC κ)⁻¹ m →ₐ[ℂ] Module.End ℂ (Vt ℂ (m + 1)) :=
  (toEnd (R := ℂ) (N := m + 1)).toAlgHom.comp (kzHeckeC m c κ)

/-- Jimbo's R-matrix representation of `H_{m+1}(q)` as operators on `V^{⊗(m+1)}`. -/
noncomputable def jimboEnd (q : ℂ) (hq : q ≠ 0) (m : ℕ) :
    Hecke ℂ q q⁻¹ m →ₐ[ℂ] Module.End ℂ (Vt ℂ (m + 1)) :=
  (toEnd (R := ℂ) (N := m + 1)).toAlgHom.comp (jimboRep q hq m)

end Operators

/-! ## Restriction to a weight space -/

section Restrict

variable {N : ℕ} (k : ℕ)

/-- The restriction to `V_k` of a continuous family of entry tables acts continuously on every
vector. -/
theorem continuous_res_apply {X : Type*} [TopologicalSpace X]
    {F : X → Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ} (hF : Continuous F) (v : Wt N k → ℂ) :
    Continuous fun x => res k (toEnd (F x)) v :=
  continuous_pi fun b => (continuous_apply b.1).comp (hF.matrix_mulVec continuous_const)

end Restrict

/-! ## Rigidity for two families over the complex coupling plane -/

section Rigid

variable {n : ℕ} {M : Type*} [Fintype M] [DecidableEq M]

/-- Two families of representations of `H_{n+1}(q(κ))` by operators on `ℂ^M`, whose generator
images act continuously in `κ` on every vector and agree at `κ = 0`, are conjugate at every `κ`
with `q(κ)` not a root of unity. (The argument of `kz_conj_jimbo_complex`, for arbitrary
families.) -/
theorem conj_of_eq_at_zero
    (ρ ρ' : ∀ κ : ℂ, Hecke ℂ (qC κ) (qC κ)⁻¹ n →ₐ[ℂ] Module.End ℂ (M → ℂ))
    (hρ : ∀ j v, Continuous fun κ => ρ κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ n j) v)
    (hρ' : ∀ j v, Continuous fun κ => ρ' κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ n j) v)
    (h0 : ∀ j, ρ 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ n j) = ρ' 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ n j))
    {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (Module.End ℂ (M → ℂ))ˣ, ∀ h, (U : Module.End ℂ (M → ℂ)) * ρ κ h = ρ' κ h * U := by
  -- the coordinate rigidity theorem, reached through the basis `j ↦ Pi.single j 1`
  set e := LinearMap.toMatrixAlgEquiv' (R := ℂ) (n := M)
  have hcont : ∀ (σ : ∀ κ : ℂ, Module.End ℂ (M → ℂ)), (∀ v, Continuous fun κ => σ κ v) →
      Continuous fun κ => e (σ κ) := fun σ hσ =>
    continuous_pi fun i => continuous_pi fun j => by
      simp only [e, LinearMap.toMatrixAlgEquiv'_apply]
      exact (continuous_apply i).comp (hσ _)
  set G : Set ℂ := {κ : ℂ | ¬ GenericParameter.NotRootOfUnity (qC κ)}
  set S : Set ℂ := {κ : ℂ | Set.InjOn (JMProjector.qInt2 (qC κ)) {d | d ∈ JMProjector.contentRange n}}
  have hGc : G.Countable := countable_rootOfUnity_couplings
  have hrank : (1 : Cardinal) < Module.rank ℝ ℂ := by
    rw [Complex.rank_real_complex]; norm_num
  have hGcS : Gᶜ ⊆ S := fun x hx =>
    (JMProjector.qInt2_injective (qC x) (qC_ne_zero x) (by simpa [G] using hx)).injOn
  have hcl : closure Gᶜ = Set.univ := (hGc.dense_compl ℂ).closure_eq
  have hS : IsPreconnected S :=
    (hGc.isPathConnected_compl_of_one_lt_rank hrank).isConnected.isPreconnected.subset_closure
      hGcS (by rw [hcl]; exact Set.subset_univ _)
  have hdense : S ⊆ closure (S ∩ {x | GenericParameter.NotRootOfUnity (qC x)}) := by
    have : Gᶜ ⊆ S ∩ {x | GenericParameter.NotRootOfUnity (qC x)} := fun x hx =>
      ⟨hGcS hx, by simpa [G] using hx⟩
    calc S ⊆ closure Gᶜ := by rw [hcl]; exact Set.subset_univ _
      _ ⊆ _ := closure_mono this
  have hz : (0 : ℂ) ∈ S := by
    show Set.InjOn (JMProjector.qInt2 (qC 0)) _
    rw [qC_zero]
    exact (JMProjector.qInt2_one_injective (K := ℂ)).injOn
  have hκS : κ ∈ S := hGcS (by simpa [G] using hκ)
  obtain ⟨U, hU⟩ := conj_of_isPreconnected_hecke hS continuous_qC.continuousOn
    (fun x _ => qC_ne_zero x) (fun x hx => hx) hdense
    (fun κ => e.toAlgHom.comp (ρ κ)) (fun κ => e.toAlgHom.comp (ρ' κ))
    (fun j => (hcont _ (hρ j)).continuousOn) (fun j => (hcont _ (hρ' j)).continuousOn)
    (fun _ => Classical.arbitrary _) (x₀ := 0) hz 1
    (fun j => by simp [h0 j]) hκS hκ
  refine ⟨Units.map e.symm.toMonoidHom U, fun h => ?_⟩
  have := congrArg e.symm (hU h)
  simpa [map_mul] using this

end Rigid

/-! ## The weighted trace identity -/

section Main

variable {m : ℕ}

section Perm

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

theorem WP_kzBraidRep (κ c : ℂ) (b : BraidGroup m) :
    WP (toEnd (R := ℂ) (N := m + 1) ((kzBraidRep (permRep (R := ℂ) (k := m + 1)) κ c b :
      (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) := fun k => by
  have h := commute_kzBraidRep (permRep (R := ℂ) (k := m + 1)) κ c
    (Z := toEnd.symm (wproj (R := ℂ) (m + 1) k))
    (fun σ => by simpa using (WP_permRep (R := ℂ) σ k).map toEnd.symm) b
  simpa using h.map toEnd

end Perm

theorem WP_kzHeckeC (c κ : ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) : WP (kzEnd m c κ x) :=
  hecke_mem (kzEnd m c κ) (wpSub (m + 1)) (fun j => by
    simp only [kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    rw [kzHeckeC_σ, map_smul]
    exact (wpSub (m + 1)).smul_mem (WP_kzBraidRep κ c (σ j)) _) x

theorem WP_jimboRep (q : ℂ) (hq : q ≠ 0) (x : Hecke ℂ q q⁻¹ m) : WP (jimboEnd q hq m x) :=
  hecke_mem (jimboEnd q hq m) (wpSub (m + 1)) (fun j => by
    simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    rw [jimboRep_σ]; exact WP_strandBraid q q⁻¹ j) x

/-- **On each weight space the KZ and Jimbo representations have the same trace**, at every
complex coupling with `q` not a root of unity. -/
theorem trace_res_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) (k : ℕ)
    (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (res k (kzEnd m c κ x)) =
      LinearMap.trace ℂ _ (res k (jimboEnd (qC κ) (qC_ne_zero κ) m x)) := by
  obtain ⟨U, hU⟩ := conj_of_eq_at_zero (n := m) (M := Wt (m + 1) k)
    (fun κ => resHom k (kzEnd m c κ) (WP_kzHeckeC c κ))
    (fun κ => resHom k (jimboEnd (qC κ) (qC_ne_zero κ) m) (WP_jimboRep _ _))
    (fun j v => by
      simp only [resHom_apply, kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
      exact continuous_res_apply k (continuous_kzHeckeC_σ c j) v)
    (fun j v => by
      simp only [resHom_apply, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
      exact continuous_res_apply k (continuous_jimboRepC_σ j) v)
    (fun j => by simp only [resHom_apply, kzEnd, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, kzHeckeC_zero_σ c j]) hκ
  exact trace_eq_of_conj U (hU x)

/-- **The weighted-trace identity.** For every complex coupling `κ` with `q = e^{2πiκ}` not a
root of unity, every `h ∈ H_{m+1}(q)` and every operator `D` acting by a scalar `f(k)` on each
weight space, `Tr(D · KZ(h)) = Tr(D · Jimbo(h))`. -/
theorem weighted_trace_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (f : ℕ → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (wdiag f * kzEnd m c κ x) =
      LinearMap.trace ℂ _ (wdiag f * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [trace_diag_mul, trace_diag_mul]
  exact Finset.sum_congr rfl fun k _ => by rw [trace_res_kz_eq_jimbo c κ hκ k x]

/-! ## Matching the mass identity of `MassTraceMarkov` -/

/-- **The site-weighted trace of the KZ holonomy is that of Jimbo's R-matrix action.** -/
theorem siteWeight_trace_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * kzEnd m c κ x) =
      LinearMap.trace ℂ _
        (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) * jimboEnd (qC κ) (qC_ne_zero κ) m x) := by
  rw [siteWeight_eq_diag_cnt (N := m + 1)]
  exact weighted_trace_kz_eq_jimbo c κ hκ (fun k => w 0 ^ (m + 1 - k) * w 1 ^ k) x

open QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.BraidGroup in
/-- **The mass identity on the KZ side.** The normalised Markov trace of a braid `β`
(`braidTrace`, the left side of `MassTraceMarkov.braidTrace_wordBraid`) is the site-weighted
trace of the continuous KZ holonomy representation on `β`'s image in `H_{m+1}(q)`:
`tr_M(β) = wi^{m+1} · Tr(K^{⊗(m+1)} · KZ(x_β))`. -/
theorem braidTrace_eq_kz (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (β : BraidGroupN m) :
    braidTrace (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ)) w wi β =
      wi ^ (m + 1) * LinearMap.trace ℂ _ (toEnd (QOU.IwahoriHecke.QuantumTrace.siteWeight w) *
        kzEnd m c κ ((JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
          ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm β :
            (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)))) := by
  rw [siteWeight_trace_kz_eq_jimbo c κ hκ]
  simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
  rw [← map_mul, trace_toEnd, jimboRep_eq_jimbo, JimboActionKernel.jimbo_apply,
    AlgEquiv.apply_symm_apply, braidTrace, QOU.IwahoriHecke.MarkovNormalized.markovTr,
    QOU.IwahoriHecke.QuantumTrace.qTrace]

end Main

end QOU.Mass.KohnoWeighted
