import QOU.Transcendental.MathlibExt.TypeThree.BostConnes
import QOU.Transcendental.MathlibExt.TypeThree.Unique
import QOU.Transcendental.MathlibExt.BostConnes.Theorem5Final

/-!
# Bost–Connes, Theorem 5: the factor for `β ≤ 1` has type `III₁`

`exists_eigen` finds eigenvectors of the modular flow in every corner by a fixed projection, with frequencies near any
given negative number; the adjoints have the opposite frequencies. So the Connes spectrum is `ℝ`. This holds for every
modular flow, because the state determines it on `π(A)` (`flow_eq`). The result is `bostConnesThm5_typeThree`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace TypeThree

open BostConnes Enveloping Env Complex Filter Topology
open scoped InnerProductSpace

section eigen

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A] {f : A →⋆ₐ[ℂ] A} {x y : A} {c d : ℂ}

omit [StarModule ℂ A] in
theorem eigen_mul (hx : f x = c • x) (hy : f y = d • y) : f (x * y) = (c * d) • (x * y) := by
  rw [map_mul, hx, hy, smul_mul_smul_comm]

theorem eigen_star (hx : f x = c • x) : f (star x) = star c • star x := by
  rw [map_star, hx, star_smul]

omit [StarModule ℂ A] in
/-- An eigenvector between fixed elements. -/
theorem eigen_corner {E Q : A} (hE : f E = E) (hQ : f Q = Q) (hx : f x = c • x) :
    f (E * (x * Q) * E) = c • (E * (x * Q) * E) := by
  rw [map_mul, map_mul, map_mul, hE, hQ, hx, smul_mul_assoc, mul_smul_comm, smul_mul_assoc]

/-- The elements that a family of endomorphisms fixes. -/
def fixedAlg {I : Type*} (α : I → A →⋆ₐ[ℂ] A) : Subalgebra ℂ A where
  carrier := {Y | ∀ t, α t Y = Y}
  mul_mem' h h' t := by rw [map_mul, h t, h' t]
  add_mem' h h' t := by rw [map_add, h t, h' t]
  algebraMap_mem' c t := AlgHomClass.commutes (α t) c

theorem star_phase (r : ℝ) : star (cexp (r * I)) = cexp ((-r : ℝ) * I) := by
  show (starRingEnd ℂ) _ = _
  rw [← Complex.exp_conj, map_mul, conj_I, conj_ofReal]
  congr 1; push_cast; ring

theorem phase_mul (r s : ℝ) : cexp (r * I) * cexp (s * I) = cexp ((r + s : ℝ) * I) := by
  rw [← Complex.exp_add]; congr 1; push_cast; ring

theorem eigen_range {r : ℝ} (hx : f x = cexp (r * I) • x) : f (x * star x) = x * star x := by
  have h2 := eigen_mul hx (eigen_star hx)
  rwa [star_phase, phase_mul, add_neg_cancel, ofReal_zero, zero_mul, Complex.exp_zero, one_smul] at h2

omit [StarModule ℂ A] in
theorem eigen_zero (h : f x = x) (t : ℝ) : f x = cexp ((0 * t : ℝ) * I) • x := by
  rw [h, zero_mul, ofReal_zero, zero_mul, Complex.exp_zero, one_smul]

omit [Algebra ℂ A] [StarModule ℂ A] in
theorem star_ne (h : x ≠ 0) : star x ≠ 0 := fun h' => h (star_eq_zero.1 h')

end eigen

/-- The elements that the flow fixes, as operators. -/
noncomputable def fixedOps {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
    {M : VonNeumannAlgebra K} (α : ℝ → Alg M →⋆ₐ[ℂ] Alg M) : Subalgebra ℂ (K →L[ℂ] K) :=
  (fixedAlg α).map M.toStarSubalgebra.subtype.toAlgHom

variable {H : Type} [Ring H] [StarRing H] [Algebra ℚ H] [StarModule ℚ H] {μ : ℕ → H} {e : QmodZ → H}
  {hb : ∀ a : H, IsBdd a} {σ : ℝ → Env hb →⋆ₐ[ℂ] Env hb} {β : ℝ} {φ : Env hb →L[ℂ] ℂ}
  {K : Type*} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [CompleteSpace K]
  {π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)} {ω : K}

/-- `π(μ_n)`. -/
noncomputable def shift (π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)) (μ : ℕ → H) (n : ℕ) : Alg (gen π) := toGen π (ι hb (μ n))

omit [StarModule ℚ H] in
theorem coe_shift (n : ℕ) : (shift π μ n : K →L[ℂ] K) = π (ι hb (μ n)) := rfl

omit [StarModule ℚ H] in
theorem star_shift (n : ℕ) : star (shift π μ n : K →L[ℂ] K) = π (ι hb (star (μ n))) := by
  rw [coe_shift, ← map_star, ← ι_star]

theorem shift_iso (B : HeckeBasis μ e) {n : ℕ} (hn : 0 < n) :
    star (shift π μ n : K →L[ℂ] K) * (shift π μ n : K →L[ℂ] K) = 1 := by
  rw [star_shift, coe_shift, ← map_mul, ← map_mul, B.rel.isometry n hn, map_one, map_one]

theorem shift_indep (B : HeckeBasis μ e) {n m : ℕ} (hn : 0 < n) (hm : 0 < m) (h : n.Coprime m) :
    Indep (shift π μ n : K →L[ℂ] K) (shift π μ m : K →L[ℂ] K) := by
  constructor
  · exact ((mu_commute B hn hm).map (ι hb)).map π
  · rw [star_shift]
    have h1 : Commute (star (μ n)) (μ m) := (B.rel.commute_coprime m n hm hn h.symm).symm
    exact (h1.map (ι hb)).map π

theorem exp_log_prime (β : ℝ) {p : ℕ} (hp : 0 < p) : Real.exp (-(Real.log ((p : ℕ) / (1 : ℕ)) * β)) = (p : ℝ) ^ (-β) := by
  rw [exp_log_ratio β hp one_pos, Nat.cast_one, div_one]

theorem shift_eig (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hk : IsKMSFor σ β φ)
    (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) {p : ℕ} (hp : 0 < p) :
    Eig (gen π).toStarSubalgebra ω ((p : ℝ) ^ (-β)) (shift π μ p : K →L[ℂ] K) :=
  eig_of hω fun x => by
    have h1 := mon_eigen hσ hβ hk hp one_pos 0 x
    rwa [mon_prime B, exp_log_prime β hp] at h1

/-- The flow on `π(μ_p)`. -/
theorem shift_flow (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)}
    (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x)) {p : ℕ} (hp : 0 < p) (t : ℝ) :
    α t (shift π μ p) = cexp ((-(β * Real.log p) * t : ℝ) * I) • shift π μ p := by
  have h1 := hσ.mon (-(β * t)) p 1 hp one_pos 0
  rw [mon_prime B, Nat.cast_one, div_one] at h1
  rw [shift, hα, h1]
  refine Subtype.ext ?_
  show π (_ • _) = _ • π _
  rw [map_smul]
  congr 2
  push_cast; ring

theorem shift_range_fixed (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ)
    {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)} (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x)) {p : ℕ}
    (hp : 0 < p) : (shift π μ p : K →L[ℂ] K) * star (shift π μ p : K →L[ℂ] K) ∈ fixedOps α := by
  refine ⟨shift π μ p * star (shift π μ p), fun t => ?_, rfl⟩
  exact eigen_range (shift_flow (π := π) B hσ hα hp t)

/-- The flow on `E π(μ_q) π(μ_p)* Q E`. -/
theorem corner_flow (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)}
    (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x)) {p q : ℕ} (hp : 0 < p) (hq : 0 < q)
    {E Q : Alg (gen π)} (hE : ∀ t, α t E = E) (hQ : ∀ t, α t Q = Q) (t : ℝ) :
    α t (E * (shift π μ q * star (shift π μ p) * Q) * E) =
      cexp (((-(β * Real.log q) + β * Real.log p) * t : ℝ) * I) • (E * (shift π μ q * star (shift π μ p) * Q) * E) := by
  have h2 := eigen_mul (shift_flow (π := π) B hσ hα hq t) (eigen_star (shift_flow (π := π) B hσ hα hp t))
  rw [star_phase, phase_mul, show -(β * Real.log q) * t + -(-(β * Real.log p) * t) =
    (-(β * Real.log q) + β * Real.log p) * t by ring] at h2
  exact eigen_corner (hE t) (hQ t) h2

theorem corner_idem {A : Type*} [Ring A] {E : A} (h : E * E = E) (x : A) : E * (E * x * E) * E = E * x * E := by
  rw [mul_assoc E x E, ← mul_assoc E E, h, mul_assoc, mul_assoc x, h]

/-- An approximation of an operator at `ω` by a tame element. -/
theorem exists_tame (B : HeckeBasis μ e) {X : K →L[ℂ] K} (hX : X ∈ gen π) (ω : K) {δ : ℝ} (hδ : 0 < δ) :
    ∃ y ∈ tame hb μ, ‖(X - π y) ω‖ < δ := by
  obtain ⟨a, ha⟩ := exists_approx π (mem_gen.1 hX) ω (half_pos hδ)
  obtain ⟨y, hy, hay⟩ := Metric.mem_closure_iff.1 (dense_tame B a) (δ / 2 / (‖ω‖ + 1)) (by positivity)
  rw [dist_eq_norm] at hay
  refine ⟨y, hy, ?_⟩
  have h1 : (X - π y) ω = (X ω - π a ω) + π (a - y) ω := by
    rw [map_sub, ContinuousLinearMap.sub_apply, ContinuousLinearMap.sub_apply]; abel
  have h2 : ‖π (a - y) ω‖ ≤ δ / 2 := by
    refine ((π (a - y)).le_opNorm ω).trans ?_
    refine (mul_le_mul_of_nonneg_right (NonUnitalStarAlgHom.norm_apply_le π _) (norm_nonneg _)).trans ?_
    calc ‖a - y‖ * ‖ω‖ ≤ δ / 2 / (‖ω‖ + 1) * (‖ω‖ + 1) :=
          mul_le_mul hay.le (by linarith) (norm_nonneg _) (by positivity)
      _ = δ / 2 := div_mul_cancel₀ _ (by positivity)
  rw [h1]
  exact (norm_add_le _ _).trans_lt (by linarith)

/-- The family of pairs for `norm_sq_le`. -/
noncomputable def pairList (π : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K)) (μ : ℕ → H) (β : ℝ) (T : Finset (ℕ × ℕ)) :
    List ((K →L[ℂ] K) × (K →L[ℂ] K) × ℝ × ℝ) :=
  T.toList.map fun t => ((shift π μ t.1 : K →L[ℂ] K), (shift π μ t.2 : K →L[ℂ] K), (t.1 : ℝ) ^ (-β), (t.2 : ℝ) ^ (-β))

omit [StarModule ℚ H] in
theorem mem_pairList {T : Finset (ℕ × ℕ)} {x : (K →L[ℂ] K) × (K →L[ℂ] K) × ℝ × ℝ} (hx : x ∈ pairList π μ β T) :
    ∃ t ∈ T, x = ((shift π μ t.1 : K →L[ℂ] K), (shift π μ t.2 : K →L[ℂ] K), (t.1 : ℝ) ^ (-β), (t.2 : ℝ) ^ (-β)) := by
  obtain ⟨t, ht, rfl⟩ := List.mem_map.1 hx
  exact ⟨t, Finset.mem_toList.1 ht, rfl⟩

omit [StarModule ℚ H] in
theorem sum_pairList (T : Finset (ℕ × ℕ)) :
    ((pairList π μ β T).map fun t => t.2.2.1).sum = ∑ t ∈ T, (t.1 : ℝ) ^ (-β) := by
  rw [pairList, List.map_map]; exact Finset.sum_map_toList T fun t => (t.1 : ℝ) ^ (-β)

theorem rpow_le_of_log {β c : ℝ} (hβ : 0 < β) {p q : ℕ} (hp : 0 < p) (hq : 0 < q)
    (h : Real.log q - Real.log p ≤ c) : (p : ℝ) ^ (-β) ≤ Real.exp (β * c) * (q : ℝ) ^ (-β) := by
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  rw [Real.rpow_def_of_pos hp', Real.rpow_def_of_pos hq', ← Real.exp_add]
  exact Real.exp_le_exp.2 (by nlinarith)

theorem isFamily (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hk : IsKMSFor σ β φ)
    (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)}
    (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x)) {y : Env hb} {N m : ℕ}
    (hy : ∀ p : ℕ, p.Prime → (p : ZMod N) = 1 → m < p →
      Commute (ι hb (μ p)) y ∧ Commute (ι hb (star (μ p))) y) {r δ : ℝ} (hr : 0 < r) {T : Finset (ℕ × ℕ)}
    (hT : Tauberian.IsPairs (fun n => Real.log n) N r δ m T) :
    IsFamily (gen π).toStarSubalgebra ω (Real.exp (β * (r + δ))) (π y) (fixedOps α) (pairList π μ β T) where
  pair x hx := by
    obtain ⟨t, ht, rfl⟩ := mem_pairList hx
    obtain ⟨p1, p2⟩ := hT.prime t ht
    have h1 := shift_indep (π := π) B p1.pos p2.pos ((Nat.coprime_primes p1 p2).2 (hT.disj t ht t ht))
    have h2 := abs_lt.1 (hT.ratio t ht)
    have h3 : 0 < δ := (abs_nonneg _).trans_lt (hT.ratio t ht)
    exact ⟨shift_eig B hσ hβ hk hω p1.pos, shift_eig B hσ hβ hk hω p2.pos, shift_iso B p1.pos, shift_iso B p2.pos,
      h1.1, h1.2, Real.rpow_pos_of_pos (by exact_mod_cast p1.pos) _, Real.rpow_pos_of_pos (by exact_mod_cast p2.pos) _,
      rpow_le_of_log hβ p1.pos p2.pos (by linarith), rpow_le_of_log hβ p2.pos p1.pos (by linarith)⟩
  near x hx := by
    obtain ⟨t, ht, rfl⟩ := mem_pairList hx
    have h1 : ∀ p : ℕ, p.Prime → (p : ZMod N) = 1 → m < p → Indep (shift π μ p : K →L[ℂ] K) (π y) := fun p a b c =>
      ⟨(hy p a b c).1.map π, by rw [star_shift]; exact (hy p a b c).2.map π⟩
    exact ⟨h1 _ (hT.prime t ht).1 (hT.one t ht).1 (hT.large t ht).1,
      h1 _ (hT.prime t ht).2 (hT.one t ht).2 (hT.large t ht).2⟩
  fix x hx := by
    obtain ⟨t, ht, rfl⟩ := mem_pairList hx
    exact ⟨shift_range_fixed B hσ hα (hT.prime t ht).1.pos, shift_range_fixed B hσ hα (hT.prime t ht).2.pos⟩
  indep := by
    rw [pairList, List.pairwise_map]
    refine T.nodup_toList.pairwise_of_forall_ne fun t ht t' ht' hne => ?_
    rw [Finset.mem_toList] at ht ht'
    obtain ⟨p1, p2⟩ := hT.prime t ht
    obtain ⟨q1, q2⟩ := hT.prime t' ht'
    have h1 : ∀ {p q : ℕ}, p.Prime → q.Prime → p ≠ q → Indep (shift π μ p : K →L[ℂ] K) (shift π μ q : K →L[ℂ] K) :=
      fun hp hq h => shift_indep B hp.pos hq.pos ((Nat.coprime_primes hp hq).2 h)
    exact ⟨⟨h1 p1 q1 fun h => hne (hT.fst t ht t' ht' h), h1 p1 q2 (hT.disj t ht t' ht')⟩,
      h1 p2 q1 (hT.disj t' ht' t ht).symm, h1 p2 q2 fun h => hne (hT.snd t ht t' ht' h)⟩

/-- If a corner has no eigenvector with a frequency near `-β r`, all the compressions vanish. -/
theorem compress_eq_zero (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β)
    {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)} (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x))
    {E : Alg (gen π)} (hE : IsFixedProj α E) {r δ : ℝ}
    (hcon : ∀ (x : Alg (gen π)) (s : ℝ), x ≠ 0 → E * x * E = x → (∀ t : ℝ, α t x = cexp ((s * t : ℝ) * I) • x) →
      β * δ ≤ |s + β * r|) {N m : ℕ} {T : Finset (ℕ × ℕ)} (hT : Tauberian.IsPairs (fun n => Real.log n) N r δ m T) :
    ∀ x ∈ pairList π μ β T, ∀ Q ∈ fixedOps α,
      (E : K →L[ℂ] K) * (x.2.1 * star x.1 * Q) * (E : K →L[ℂ] K) = 0 := fun x hx Q hQ => by
  obtain ⟨t, ht, rfl⟩ := mem_pairList hx
  obtain ⟨Q', hQ', rfl⟩ := hQ
  obtain ⟨p1, p2⟩ := hT.prime t ht
  by_contra h0
  have h3 := hcon (E * (shift π μ t.2 * star (shift π μ t.1) * Q') * E) _
    (fun h => h0 (congrArg (Subtype.val : Alg (gen π) → (K →L[ℂ] K)) h))
    (corner_idem hE.idem _) (corner_flow B hσ hα p1.pos p2.pos hE.fix hQ')
  have h4 : -(β * Real.log t.2) + β * Real.log t.1 + β * r = -(β * (Real.log t.2 - Real.log t.1 - r)) := by ring
  rw [h4, abs_neg, abs_mul, abs_of_pos hβ] at h3
  exact absurd (hT.ratio t ht) (not_lt.2 (le_of_mul_le_mul_left h3 hβ))

/-- The choice of the constants. -/
theorem exists_constants {η C : ℝ} (hη : 0 < η) (hC : 0 < C) : ∃ δ : ℝ, 0 < δ ∧ ∀ D W : ℝ, ∃ R : ℝ, ∀ a S : ℝ,
    0 ≤ a → a < δ → R ≤ S → (4 * C + 6) * a ^ 2 + 2 * (D ^ 2 * (Real.exp (-S) * W ^ 2)) < η := by
  refine ⟨Real.sqrt (η / (4 * (4 * C + 6))), by positivity, fun D W => ?_⟩
  obtain ⟨R, hR⟩ : ∃ R : ℝ, 2 * (D ^ 2 * (Real.exp (-R) * W ^ 2)) < η / 4 := by
    have h1 : Tendsto (fun R : ℝ => 2 * (D ^ 2 * (Real.exp (-R) * W ^ 2))) atTop
        (𝓝 (2 * (D ^ 2 * (0 * W ^ 2)))) :=
      ((Real.tendsto_exp_neg_atTop_nhds_zero.mul_const _).const_mul _).const_mul _
    rw [zero_mul, mul_zero, mul_zero] at h1
    exact (h1.eventually (gt_mem_nhds (by positivity : (0 : ℝ) < η / 4))).exists
  refine ⟨R, fun a S ha h1 h2 => ?_⟩
  have h5 : a ^ 2 ≤ η / (4 * (4 * C + 6)) := by
    have := pow_le_pow_left₀ ha h1.le 2
    rwa [Real.sq_sqrt (by positivity)] at this
  have h6 : (4 * C + 6) * a ^ 2 ≤ η / 4 := by
    refine (mul_le_mul_of_nonneg_left h5 (by positivity)).trans_eq ?_
    field_simp
  have h7 : 2 * (D ^ 2 * (Real.exp (-S) * W ^ 2)) ≤ 2 * (D ^ 2 * (Real.exp (-R) * W ^ 2)) := by
    have := Real.exp_le_exp.2 (neg_le_neg h2)
    gcongr
  linarith

/-- **Eigenvectors in every corner.** -/
theorem exists_eigen (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hβ1 : β ≤ 1)
    (hk : IsKMSFor σ β φ) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) (hd : Dense (Set.range fun x => π x ω))
    {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)} (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x))
    {E : Alg (gen π)} (hE : IsFixedProj α E) {r δ : ℝ} (hr : 0 < r) (hδ : 0 < δ) :
    ∃ (x : Alg (gen π)) (s : ℝ), x ≠ 0 ∧ E * x * E = x ∧ (∀ t : ℝ, α t x = cexp ((s * t : ℝ) * I) • x) ∧
      |s + β * r| < β * δ := by
  by_contra hcon
  push_neg at hcon
  have hEω : 0 < ‖(E : K →L[ℂ] K) ω‖ := norm_pos_iff.2 fun h =>
    hE.ne (Subtype.ext (separating hσ hβ hk B hω hd E.2 h))
  obtain ⟨δ', hδ', hR⟩ := exists_constants (pow_pos hEω 2) (Real.exp_pos (β * (r + δ)))
  obtain ⟨y, ⟨N, hN, m, hy⟩, hyE⟩ := exists_tame B E.2 ω hδ'
  haveI : NeZero N := ⟨hN.ne'⟩
  obtain ⟨R, hR⟩ := hR ‖π y‖ ‖ω‖
  obtain ⟨T, hT, hTR⟩ := Tauberian.exists_prime_pairs N hr hδ m hβ1 R
  have hproj : IsProj (E : K →L[ℂ] K) := ⟨congrArg Subtype.val hE.sa, congrArg Subtype.val hE.idem⟩
  have h2 := norm_sq_le (Real.exp_pos _) E.2 (map_mem_gen y) hproj (pairList π μ β T)
    (isFamily (π := π) B hσ hβ hk hω hα hy hr hT) (compress_eq_zero B hσ hβ hα hE hcon hT)
  rw [sum_pairList] at h2
  exact absurd h2 (not_le.2 (hR _ _ (norm_nonneg _) hyE hTR))

/-- **The Connes spectrum is `ℝ`.** -/
theorem connesSpectrum_eq (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hβ1 : β ≤ 1)
    (hk : IsKMSFor σ β φ) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) (hd : Dense (Set.range fun x => π x ω))
    {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)} (hα : ∀ t x, α t (toGen π x) = toGen π (σ (-(β * t)) x)) :
    connesSpectrum α = Set.univ := by
  refine Set.eq_univ_of_forall fun s E hE => ?_
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · refine mem_spectrumOn_of_approx fun ε hε => ?_
    obtain ⟨x, s', h1, h2, h3, h4⟩ := exists_eigen B hσ hβ hβ1 hk hω hd hα hE (r := -s / β) (δ := ε / β)
      (div_pos (by linarith) hβ) (by positivity)
    refine ⟨s', mem_spectrumOn (S := {x | E * x * E = x}) h2 h1 h3, ?_⟩
    rwa [mul_div_cancel₀ _ hβ.ne', mul_div_cancel₀ _ hβ.ne', ← sub_eq_add_neg] at h4
  · refine mem_spectrumOn (S := {x | E * x * E = x}) (x := E) ?_ hE.ne fun t => eigen_zero (hE.fix t) t
    show E * E * E = E
    rw [hE.idem, hE.idem]
  · refine mem_spectrumOn_of_approx fun ε hε => ?_
    obtain ⟨x, s', h1, h2, h3, h4⟩ := exists_eigen B hσ hβ hβ1 hk hω hd hα hE (r := s / β) (δ := ε / β)
      (div_pos hs hβ) (by positivity)
    refine ⟨-s', mem_spectrumOn (S := {x | E * x * E = x}) (x := star x) ?_ (star_ne h1) fun t => ?_, ?_⟩
    · have h5 := congrArg star h2
      rw [star_mul, star_mul, hE.sa, ← mul_assoc] at h5
      exact h5
    · have h5 := eigen_star (h3 t)
      rwa [star_phase, ← neg_mul] at h5
    · rw [mul_div_cancel₀ _ hβ.ne', mul_div_cancel₀ _ hβ.ne'] at h4
      rwa [show -s' - s = -(s' + s) by ring, abs_neg]

/-- **Every modular flow is `π(x) ↦ π(σ_{-βt}(x))` on `π(A)`.** -/
theorem flow_eq (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hk : IsKMSFor σ β φ)
    (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ) (hd : Dense (Set.range fun x => π x ω))
    {α : ℝ → Alg (gen π) →⋆ₐ[ℂ] Alg (gen π)} (hα : IsModularFlow (gen π) ω α) (t : ℝ) (x : Env hb) :
    α t (toGen π x) = toGen π (σ (-(β * t)) x) := by
  have hc : Dense {v | ∃ x ∈ gen π, x ω = v} :=
    hd.mono (by rintro _ ⟨x, rfl⟩; exact ⟨π x, map_mem_gen x, rfl⟩)
  let ρ : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K) := (gen π).toStarSubalgebra.subtype.comp
    ((α t).comp (π.codRestrict (gen π).toStarSubalgebra map_mem_gen))
  let ρ' : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K) := π.comp (σ (-(β * t)))
  have hcont : ∀ f : Env hb →⋆ₐ[ℂ] (K →L[ℂ] K), Continuous f := fun f =>
    AddMonoidHomClass.continuous_of_bound f 1 fun y => by
      rw [one_mul]; exact NonUnitalStarAlgHom.norm_apply_le f y
  have h1 : (⟨ρ.toAlgHom.toLinearMap, hcont ρ⟩ : Env hb →L[ℂ] (K →L[ℂ] K)) = ⟨ρ'.toAlgHom.toLinearMap, hcont ρ'⟩ :=
    ext_mon hb B fun a b ha hb' γ => by
      have h2 := hα.apply_eig hc (fun X hX h0 => separating hσ hβ hk B hω hd hX h0)
        (m := toGen π (ι hb (mon μ e a b γ))) (eig_of hω (mon_eigen hσ hβ hk ha hb' γ)) t
      refine h2.trans ?_
      show _ • π _ = π (σ _ _)
      rw [hσ.mon _ a b ha hb', map_smul]
      congr 2
      push_cast; ring
  exact Subtype.ext (DFunLike.congr_fun h1 x)

/-- **A unique KMS state with `β ≤ 1` generates a factor of type `III₁`.** -/
theorem isTypeThreeOne (B : HeckeBasis μ e) (hσ : IsEvolution hb μ e σ) (hβ : 0 < β) (hβ1 : β ≤ 1)
    (hφ : φ ∈ kmsStatesCStar σ β) (hu : ∀ ψ ∈ kmsStatesCStar σ β, ψ = φ) (hω : ∀ x, φ x = ⟪ω, π x ω⟫_ℂ)
    (hd : Dense (Set.range fun x => π x ω)) : IsTypeThreeOne (gen π) ω where
  ne := by
    rintro rfl
    have h1 := hω 1
    rw [hφ.1, inner_zero_left] at h1
    exact one_ne_zero h1
  factor z hz hz' := by
    have h2 := centre_of_unique hσ B hβ hφ hu hω hd
    have h3 : z ∈ (Set.range π).centralizer.centralizer ∩ (Set.range π).centralizer := by
      refine ⟨coe_gen (π := π) ▸ hz, ?_⟩
      rintro _ ⟨a, rfl⟩
      exact VonNeumannAlgebra.mem_commutant_iff.1 hz' _ (map_mem_gen a)
    rw [h2] at h3
    exact h3.imp fun _ h => h.symm
  cyclic := hd.mono (by rintro _ ⟨x, rfl⟩; exact ⟨π x, map_mem_gen x, rfl⟩)
  separating _ hx hx0 := separating hσ hβ hφ.2.2 B hω hd hx hx0
  exists_modular := by
    have a1 : ∀ x, σ 0 x = x := hσ.zero B
    have a2 : ∀ s t x, σ (s + t) x = σ s (σ t x) := hσ.add B
    have a3 : ∀ x, Continuous fun t => σ t x := continuous_evolution hσ B
    have a4 : ∀ t x, φ (σ t x) = φ x := state_inv hσ hβ hφ.2.2 B
    obtain ⟨α, h2, -⟩ := exists_modularFlow (φ := φ) (σ := σ) (π := π) hβ a1 a2 a3 hω hd a4 hφ.2.2
    exact ⟨α, h2⟩
  spectrum _ hα := connesSpectrum_eq B hσ hβ hβ1 hφ.2.2 hω hd (flow_eq B hσ hβ hφ.2.2 hω hd hα)

/-- **Bost–Connes, Theorem 5, the type of the factor for `β ≤ 1`.** Let `0 < β ≤ 1`, let `φ` be the KMS_β state and
`(π, ω)` a cyclic representation with `φ(x) = ⟨ω, π(x) ω⟩`. Such a representation exists (`bostConnesThm5_factor`). The von
Neumann algebra `π(A)''` is a factor of type `III₁`. -/
theorem bostConnesThm5_typeThree {σ : ℝ → CHecke →⋆ₐ[ℂ] CHecke} (hσ : IsEvolution heckeBasis.isBdd muH eH σ) {β : ℝ}
    (h0 : 0 < β) (h1 : β ≤ 1) {φ : CHecke →L[ℂ] ℂ} (hφ : φ ∈ kmsStatesCStar σ β) {K : Type*} [NormedAddCommGroup K]
    [InnerProductSpace ℂ K] [CompleteSpace K] (π : CHecke →⋆ₐ[ℂ] (K →L[ℂ] K)) (ω : K)
    (hω : ∀ x, φ x = inner ℂ ω (π x ω)) (hd : Dense (Set.range fun x => π x ω)) :
    IsTypeThreeOne (gen π) ω :=
  isTypeThreeOne heckeBasis hσ h0 h1 hφ
    (fun _ hψ => (existsUnique_kmsCStar hσ heckeBasis h0 (bostConnesThm5.1 β h0 h1)).unique hψ hφ) hω hd

end TypeThree
