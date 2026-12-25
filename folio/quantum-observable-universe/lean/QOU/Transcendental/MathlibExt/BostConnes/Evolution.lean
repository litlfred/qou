import QOU.Transcendental.MathlibExt.BostConnes.CStar
import QOU.Transcendental.MathlibExt.BostConnes.KMS

/-!
# The C*-algebra of the Hecke algebra, and its time evolution

Every element of the Hecke algebra `HeckeQ` acts by a bounded operator, because the `μ_n` are isometries and
the `e(γ)` unitaries (`HeckeBasis.isBdd`), so it has an enveloping C*-algebra `Env hb`. There are
`*`-homomorphisms `σ_t` of `Env hb`, `t ∈ ℝ`, with `σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`
(`exists_evolution`); they form a one-parameter group (`IsEvolution.add`, `IsEvolution.zero`), which is
strongly continuous (`continuous_evolution` in `Theorem5CStar.lean`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping Env Complex
open scoped ComplexConjugate

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}

theorem HeckeBasis.mem_span (B : HeckeBasis μ e) (x : H) :
    x ∈ Submodule.span ℚ (Set.range (redMon μ e)) := by
  rw [← funext B.basis_apply, B.basis.span_eq]
  trivial

/-- **Every element acts by a bounded operator.** -/
theorem HeckeBasis.isBdd (B : HeckeBasis μ e) (x : H) : IsBdd x := by
  have hμ : ∀ n, 0 < n → IsBdd (μ n) := fun n hn => IsBdd.isometry (B.rel.isometry n hn)
  have he : ∀ γ, IsBdd (e γ) := fun γ => IsBdd.isometry (by
    rw [B.rel.e_star, ← B.rel.e_add, neg_add_cancel, B.rel.e_zero])
  have hx : x ∈ Submodule.span ℚ (Set.range (redMon μ e)) := B.mem_span x
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨⟨⟨a, b⟩, ha, hb, -⟩, γ⟩, rfl⟩ := hx
    exact ((hμ a ha).mul (he γ)).mul (hμ b hb).star
  | zero => simpa using IsBdd.smul 0 (IsBdd.one (H := H))
  | add x y _ _ hx hy => exact hx.add hy
  | smul q x _ hx => exact hx.smul q

/-- `n^{it}`. -/
noncomputable def cis (t : ℝ) (n : ℕ) : ℂ := cexp ((Real.log n : ℝ) * t * I)

theorem conj_cis_mul (t : ℝ) (n : ℕ) : conj (cis t n) * cis t n = 1 := by
  rw [cis, ← Complex.exp_conj, ← Complex.exp_add, map_mul, map_mul, conj_I, conj_ofReal, conj_ofReal,
    mul_neg, neg_add_cancel, Complex.exp_zero]

theorem cis_mul (t : ℝ) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) : cis t (n * m) = cis t n * cis t m := by
  rw [cis, cis, cis, ← Complex.exp_add, Nat.cast_mul,
    Real.log_mul (by exact_mod_cast hn.ne') (by exact_mod_cast hm.ne')]
  congr 1
  push_cast
  ring

/-- The rational structure of a complex algebra. -/
@[reducible] noncomputable def ratAlgebra (A : Type*) [Ring A] [Algebra ℂ A] : Algebra ℚ A :=
  Algebra.compHom A (algebraMap ℚ ℂ)

/-- A character of the multiplicative semigroup `ℕ*` with values of absolute value one. -/
structure IsPhase (u : ℕ → ℂ) : Prop where
  unit : ∀ n, 0 < n → conj (u n) * u n = 1
  mul : ∀ n m, 0 < n → 0 < m → u (n * m) = u n * u m

theorem isPhase_cis (t : ℝ) : IsPhase (cis t) := ⟨fun n _ => conj_cis_mul t n, fun _ _ hn hm => cis_mul t hn hm⟩

omit [StarModule ℚ H] in
/-- **The twisted generators satisfy the relations.** -/
theorem relations_twist {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] [Algebra ℚ A]
    (hR : HeckeRelations H QmodZ μ e) (j : H →+* A) (hj : ∀ a, j (star a) = star (j a))
    {u : ℕ → ℂ} (hu : IsPhase u) : HeckeRelations A QmodZ (fun n => u n • j (μ n)) fun γ => j (e γ) where
  isometry n hn := by
    rw [star_smul, smul_mul_smul_comm, ← hj, ← map_mul, hR.isometry n hn, map_one]
    exact (congrArg (· • (1 : A)) (hu.unit n hn)).trans (one_smul _ _)
  mul n m hn hm := by
    rw [hR.mul n m hn hm, map_mul, smul_mul_smul_comm, hu.mul n m hn hm]
  commute_coprime n m hn hm h := by
    rw [star_smul, smul_mul_smul_comm, smul_mul_smul_comm, ← hj, ← map_mul, ← map_mul,
      hR.commute_coprime n m hn hm h, mul_comm]
  e_zero := by rw [hR.e_zero, map_one]
  e_add γ γ' := by rw [hR.e_add, map_mul]
  e_star γ := by rw [← hj, hR.e_star]
  e_mu n γ hn := by
    rw [mul_smul_comm, ← map_mul, hR.e_mu n γ hn, map_mul, smul_mul_assoc]
  average n γ hn := by
    have hfin := finite_division n hn γ
    rw [smul_mul_assoc, star_smul, smul_mul_smul_comm, ← hj, ← map_mul, ← map_mul,
      hR.average n γ hn, finsum_mem_eq_finite_toFinset_sum _ hfin,
      finsum_mem_eq_finite_toFinset_sum _ hfin, mul_comm]
    refine (congrArg (· • _) (hu.unit n hn)).trans ((one_smul _ _).trans ?_)
    have h1 := map_rat_smul (⟨⟨j, map_zero j⟩, map_add j⟩ : H →+ A) (n : ℚ)⁻¹
      (∑ δ ∈ hfin.toFinset, e δ)
    refine h1.trans (congrArg ((n : ℚ)⁻¹ • ·) ?_)
    exact map_sum j _ _

variable (hb : ∀ a : H, IsBdd a)

/-- Continuous linear maps on the C*-algebra are determined by their values on the monomials. -/
theorem ext_mon (B : HeckeBasis μ e) {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {f g : Env hb →L[ℂ] F}
    (h : ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
      f (ι hb (mon μ e a b γ)) = g (ι hb (mon μ e a b γ))) : f = g := by
  refine ext_of_ι hb fun x => ?_
  have hx : x ∈ Submodule.span ℚ (Set.range (redMon μ e)) := B.mem_span x
  have hq : ∀ (f : Env hb →L[ℂ] F) (q : ℚ) (x : H), f (ι hb (q • x)) = (q : ℂ) • f (ι hb x) :=
    fun f q x => by
      letI : Module ℚ F := Module.compHom F (algebraMap ℚ ℂ)
      exact map_rat_smul (f.toLinearMap.toAddMonoidHom.comp (ι hb).toAddMonoidHom) q x
  induction hx using Submodule.span_induction with
  | mem x hx => obtain ⟨⟨⟨⟨a, b⟩, ha, hb, -⟩, γ⟩, rfl⟩ := hx; exact h a b ha hb γ
  | zero => rw [map_zero, map_zero, map_zero]
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]
  | smul q x _ hx => rw [hq, hq, hx]

/-- **The time evolution**: `*`-homomorphisms `σ_t` with `σ_t (μ_a e(γ) μ_b*) = (a/b)^{it} μ_a e(γ) μ_b*`. This determines
`σ` (`IsEvolution.unique`), and the group law (`IsEvolution.add`, `IsEvolution.zero`), with it that every `σ_t` is an
automorphism, and strong continuity (`continuous_evolution`) follow. -/
structure IsEvolution (μ : ℕ → H) (e : QmodZ → H) (σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb) : Prop where
  cont : ∀ t, Continuous (σ t)
  mon : ∀ (t : ℝ) (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
    σ t (ι hb (mon μ e a b γ)) = cexp ((Real.log (a / b) : ℝ) * t * I) • ι hb (mon μ e a b γ)

theorem cis_div (t : ℝ) {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    cis t a * conj (cis t b) = cexp ((Real.log (a / b) : ℝ) * t * I) := by
  rw [cis, cis, ← Complex.exp_conj, ← Complex.exp_add, map_mul, map_mul, conj_I, conj_ofReal, conj_ofReal,
    Real.log_div (by exact_mod_cast ha.ne') (by exact_mod_cast hb.ne')]
  congr 1
  push_cast
  ring

omit [StarModule ℚ H] in
/-- **A `*`-homomorphism from the Hecke algebra to its C*-algebra extends to the C*-algebra.** -/
theorem exists_hom (f : H →+* Env hb) (hf : ∀ x, f (star x) = star (f x)) :
    ∃ s : Env hb →⋆ₐ[ℂ] Env hb, Continuous s ∧ ∀ x, s (ι hb x) = f x := by
  let π : H →+* (Hil H →L[ℂ] Hil H) :=
    (StarSubalgebra.subtype (Env hb) : Env hb →⋆ₐ[ℂ] _).toAlgHom.toRingHom.comp f
  have hπ : ∀ x, π x = (f x : Hil H →L[ℂ] Hil H) := fun _ => rfl
  obtain ⟨g, hg, hgι⟩ := exists_extension hb π fun x => by rw [hπ, hπ, hf]; rfl
  have hmem : ∀ x, g x ∈ Env hb := fun x => by
    refine (denseRange_lin hb).induction_on (p := fun x => g x ∈ Env hb) x
      (IsClosed.preimage hg (inferInstance : IsClosed (Env hb : Set (Hil H →L[ℂ] Hil H)))) fun w => ?_
    beta_reduce
    induction w using Finsupp.induction_linear with
    | zero => rw [map_zero, map_zero]; exact zero_mem _
    | add v w hv hw => rw [map_add, map_add]; exact add_mem hv hw
    | single x c => rw [lin_single, map_smul, hgι]; exact SMulMemClass.smul_mem c (f x).2
  exact ⟨g.codRestrict (Env hb) hmem, hg.subtype_mk _, fun x => Subtype.ext (hgι x)⟩

/-- **The automorphism of a phase**: `μ_a e(γ) μ_b* ↦ u(a) ū(b) μ_a e(γ) μ_b*`. -/
theorem exists_twist (h18 : BostConnesProp18 H μ e) {u : ℕ → ℂ} (hu : IsPhase u) : ∃ s : Env hb →⋆ₐ[ℂ] Env hb, Continuous s ∧
    ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
      s (ι hb (BostConnes.mon μ e a b γ)) =
        (u a * conj (u b)) • ι hb (BostConnes.mon μ e a b γ) := by
  letI : Algebra ℚ (Env hb) := ratAlgebra (Env hb)
  have hq : ∀ (q : ℚ) (x : Env hb), q • x = (q : ℂ) • x := fun _ _ => rfl
  haveI : StarModule ℚ (Env hb) := ⟨fun q x => by
    rw [hq, hq, star_trivial q]
    exact (star_smul (q : ℂ) x).trans (congrArg (· • star x) (map_ratCast (starRingEnd ℂ) q))⟩
  obtain ⟨f, ⟨hf1, hf2⟩, -⟩ := h18.2 (Env hb) _ _
    (relations_twist h18.1 (ι hb) (ι_star hb) hu)
  have hfm : ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ), f (BostConnes.mon μ e a b γ) =
      (u a * conj (u b)) • ι hb (BostConnes.mon μ e a b γ) := fun a b ha hb' γ => by
    rw [BostConnes.mon, map_mul, map_mul, map_star, hf1 a ha, hf1 b hb', hf2, star_smul, smul_mul_assoc,
      smul_mul_smul_comm, ← ι_star, ← map_mul, ← map_mul]
    rfl
  obtain ⟨g, hg, hgι⟩ := exists_hom hb (f : H →ₐ[ℚ] Env hb).toRingHom fun x => map_star f x
  exact ⟨g, hg, fun a b ha hb' γ => (hgι _).trans (hfm a b ha hb' γ)⟩

/-- One automorphism of the evolution. -/
theorem exists_evolution_at (h18 : BostConnesProp18 H μ e) (t : ℝ) : ∃ s : Env hb →⋆ₐ[ℂ] Env hb, Continuous s ∧
    ∀ (a b : ℕ) (_ : 0 < a) (_ : 0 < b) (γ : QmodZ),
      s (ι hb (BostConnes.mon μ e a b γ)) =
        cexp ((Real.log (a / b) : ℝ) * t * I) • ι hb (BostConnes.mon μ e a b γ) := by
  obtain ⟨s, h1, h2⟩ := exists_twist hb h18 (isPhase_cis t)
  exact ⟨s, h1, fun a b ha hb' γ => (h2 a b ha hb' γ).trans (congrArg (· • _) (cis_div t ha hb'))⟩

/-- **The time evolution exists.** -/
theorem exists_evolution (h18 : BostConnesProp18 H μ e) : ∃ σ, IsEvolution hb μ e σ := by
  choose σ h1 h2 using exists_evolution_at hb h18
  exact ⟨σ, h1, h2⟩

namespace IsEvolution

variable {hb} {σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb} (B : HeckeBasis μ e) (h : IsEvolution hb μ e σ)
include B h

omit B in
/-- `σ_t` as a continuous linear map. -/
noncomputable def clm (t : ℝ) : Env hb →L[ℂ] Env hb := ⟨(σ t).toAlgHom.toLinearMap, h.cont t⟩

/-- There is only one evolution. -/
theorem unique {σ' : ℝ → Env hb →⋆ₐ[ℂ] Env hb} (h' : IsEvolution hb μ e σ') : σ = σ' := funext fun t => by
  have h1 : h.clm t = h'.clm t := ext_mon hb B fun a b ha hb γ => (h.mon t a b ha hb γ).trans (h'.mon t a b ha hb γ).symm
  exact StarAlgHom.ext fun x => DFunLike.congr_fun h1 x

theorem zero (x : Env hb) : σ 0 x = x := by
  have h1 : h.clm 0 = ContinuousLinearMap.id ℂ _ := ext_mon hb B fun a b ha hb γ => by
    refine (h.mon 0 a b ha hb γ).trans ?_
    rw [ofReal_zero, mul_zero, zero_mul, Complex.exp_zero, one_smul]; rfl
  exact DFunLike.congr_fun h1 x

theorem add (s t : ℝ) (x : Env hb) : σ (s + t) x = σ s (σ t x) := by
  have h1 : h.clm (s + t) = (h.clm s).comp (h.clm t) := ext_mon hb B fun a b ha hb γ => by
    refine (h.mon (s + t) a b ha hb γ).trans ?_
    show _ = σ s (σ t _)
    rw [h.mon t a b ha hb, map_smul, h.mon s a b ha hb, smul_smul, ← Complex.exp_add]
    congr 2
    push_cast
    ring
  exact DFunLike.congr_fun h1 x

end IsEvolution

end BostConnes
