import MathlibExt.QuantumCasimir.SimpleQuotient
import MathlibExt.QuantumCasimir.FiniteType
import MathlibExt.QuantumCasimir.RadicalVanish
import MathlibExt.QuantumCasimir.Simplicity

/-!
# A highest-weight module for every dominant weight

Let `a` be a Cartan matrix of finite type, `A` a nonzero commutative ring in which the `q_i − q_i⁻¹` and the
`[m]_{q_i}`, `m ≠ 0`, are units, and `λ` a dominant weight.

**Theorem** (`exists_verma_quotient`). There is a weight module of `U_q(𝔤)` over `A` with finitely many weights and a
highest-weight vector `v ≠ 0` of weight `λ` that generates it.

*Proof.* The module is `V / N`. Let `λ − β` be a weight, `β = ∑_j n_j α_j`. Then `(β, β) ≤ 2 (λ, β)`
(`bil_le_of_weight`), by induction on `∑ n_j`. If `μ = λ − β` is dominant, then `2 (λ, β) − (β, β) = (λ + μ, β) ≥ 0`.
Else `μ_i = −k < 0` for some `i`. Every vector is killed by a power of `F_i`, so `E_i^k` is injective on the
weight space of `μ`, and `s_i μ = μ + k α_i` is a weight, with the same value of `(β, β) − 2 (λ, β)`. The form is
positive definite, so there are finitely many such `β` (`FinType.exists_bound`). Now the radical of Lusztig's
form acts by `0`, so the Serre relations hold for the `E_i` too. ∎

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Prop. 3.5.8, §6.2–6.3
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ} {a : I → I → ℤ}
  {d : I → ℕ} {lam : I → ℤ}

/-- The vector of letter counts of a word. -/
def cnt (w : List I) : I → ℤ := fun j => (w.count j : ℤ)

lemma bil_cnt (w : List I) :
    FinType.bil a d (cnt w) (cnt w) = ∑ i, (d i : ℤ) * (cnt w i * rt a w i) :=
  Finset.sum_congr rfl fun i _ => by rw [rt_eq_sum]; rfl

omit [Fintype I] in
lemma eV_pow_mem {i : I} (k : ℕ) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) :
    ((eV q a d lam i) ^ k) x = 0 ∨
      ∃ w', (List.replicate k i ++ w').Perm w ∧ ((eV q a d lam i) ^ k) x ∈ G A w' := by
  induction k with
  | zero => exact Or.inr ⟨w, .refl _, hx⟩
  | succ k ih =>
    rw [pow_succ', Module.End.mul_apply]
    rcases ih with h | ⟨w', hw, h⟩
    · left; rw [h, map_zero]
    by_cases hi : i ∈ w'
    · have h1 := List.perm_cons_erase hi
      refine Or.inr ⟨w'.erase i, ?_, eV_mem_G (by rwa [← G_perm h1])⟩
      refine List.Perm.trans ?_ hw
      rw [List.replicate_succ', List.append_assoc]
      exact List.Perm.append_left _ h1.symm
    · exact Or.inl (eV_eq_zero hi h)

omit [Fintype I] in
lemma qE_pow_mk (i : I) (n : ℕ) (x : List I →₀ A) :
    (qE q a d lam i ^ n) (mkV q a d lam x) = mkV q a d lam (((eV q a d lam i) ^ n) x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, qE_mk, pow_succ', Module.End.mul_apply]

/-- `z ∈ V / N` has a weight `μ` with `μ_i = m`. -/
def VWt (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ) (lam : I → ℤ) (i : I) (m : ℤ) (z : VQ q a d lam) : Prop :=
  ∃ μ, qP q a d lam μ z = z ∧ μ i = m

section Serre

variable {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔] (ρ : QPre q a d 𝓔) (h : FinType a d)
  (hoff : ∀ i j, i ≠ j → a i j ≤ 0)
  (hδ : ∀ i, IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)))
  (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m))
include h hoff hδ hU

/-- **The Serre relations for the `F_i` follow from the other relations**, for finitely many weights. -/
theorem QPre.serre_F {i j : I} (hij : i ≠ j) :
    serre (q ^ d i) (1 - a i j).toNat (ρ.F i) (ρ.F j) = 0 := by
  obtain ⟨ht, hht⟩ := h.exists_ht
  obtain ⟨N, hN⟩ := ρ.exists_bound hht
  have h1 := ρ.fw_eq_zero h.symm h.diag hU hδ h.exists_pos (fun n hn x hx => (hN n hn x hx).2)
    (fun n hn x hx => (hN n hn x hx).1) (serreW q a d i j)
    (form_serreW q h.symm h.diag hij (hoff i j hij) (hδ i))
  rw [← h1, serreW, map_sum, serre]
  refine Finset.sum_congr rfl fun r _ => ?_
  rw [map_smul, sW, QPre.fw_wd]
  simp [List.prod_replicate, mul_assoc]

/-- **The Serre relations for the `E_i` follow from the other relations**, for finitely many weights. -/
theorem QPre.serre_E {i j : I} (hij : i ≠ j) :
    serre (q ^ d i) (1 - a i j).toNat (ρ.E i) (ρ.E j) = 0 := by
  have h1 := ρ.flip.serre_F h hoff hδ hU hij
  exact h1

end Serre

variable (h : FinType a d) (hoff : ∀ i j, i ≠ j → a i j ≤ 0)
  (hδ : ∀ i, IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)))
  (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m))
  (hlam : ∀ i, 0 ≤ lam i)
include h hoff hδ hU hlam

/-- `E_i^k` is injective on the weights with `μ_i = −k`. -/
lemma qE_pow_cancel {i : I} {k : ℕ} {μ : I → ℤ} (hk : μ i = -k) {z : VQ q a d lam}
    (hz : qP q a d lam μ z = z) (h0 : (qE q a d lam i ^ k) z = 0) : z = 0 := by
  obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (hlam i)
  obtain ⟨s, hs⟩ := qF_nilpotent h.diag h.symm hδ hoff hn z
  refine sl2_cancel' (H := VWt q a d lam i) (hU i) ?_ ?_ ?_ (show (k : ℤ) ≤ -(-k) by simp)
    ⟨μ, hz, hk⟩ h0 hs
  · rintro m z ⟨ν, hz, rfl⟩
    refine ⟨ν + root a i, ?_, by simp [root, h.diag]⟩
    rw [← Module.End.mul_apply, ← qE_P, Module.End.mul_apply, hz]
  · rintro m z ⟨ν, hz, rfl⟩
    refine ⟨ν - root a i, ?_, by simp [root, h.diag]⟩
    rw [← Module.End.mul_apply, ← qF_P, Module.End.mul_apply, hz]
  · rintro m z ⟨ν, hz, rfl⟩
    have h1 := LinearMap.congr_fun (qEF (q := q) (a := a) (d := d) (lam := lam) i i ν) z
    rw [if_pos rfl, Module.End.mul_apply, LinearMap.smul_apply, hz, LinearMap.sub_apply,
      sub_eq_iff_eq_add, add_comm] at h1
    exact h1

/-- **`(β, β) ≤ 2 (λ, β)` for every weight `λ − β` of `V / N`.** -/
theorem bil_le_of_weight {w : List I} {x : List I →₀ A} (hx : x ∈ G A w)
    (h0 : x ∉ sN q a d lam) :
    FinType.bil a d (cnt w) (cnt w) ≤ 2 * ∑ i, (d i : ℤ) * lam i * cnt w i := by
  induction hn : w.length using Nat.strong_induction_on generalizing w x with
  | _ n ih =>
    by_cases hdom : ∀ i, 0 ≤ lam i - rt a w i
    · rw [bil_cnt, Finset.mul_sum]
      refine Finset.sum_le_sum fun i _ => ?_
      have h1 : (0 : ℤ) ≤ (d i : ℤ) * cnt w i := mul_nonneg (Int.natCast_nonneg _) (Int.natCast_nonneg _)
      nlinarith [mul_nonneg h1 (hdom i), mul_nonneg h1 (hlam i)]
    · push_neg at hdom
      obtain ⟨i, hi⟩ := hdom
      obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -(lam i - rt a w i) by omega)
      have hk0 : 0 < k := by omega
      have h2 : ((eV q a d lam i) ^ k) x ∉ sN q a d lam := fun h2 => h0 (mk_eq_zero.mp (by
        refine qE_pow_cancel h hoff hδ hU hlam (i := i) (k := k) (μ := lam - rt a w)
          (by rw [Pi.sub_apply]; omega) (by rw [qP_G hx, if_pos rfl]) ?_
        rw [qE_pow_mk]; exact mk_eq_zero.mpr h2))
      rcases eV_pow_mem (q := q) (a := a) (d := d) (lam := lam) (i := i) k hx with h3 | ⟨w', hw, h3⟩
      · exact absurd (h3 ▸ Submodule.zero_mem _) h2
      have hlen : w'.length < n := by
        rw [← hn, ← hw.length_eq, List.length_append, List.length_replicate]; omega
      have h4 := ih _ hlen h3 h2 rfl
      have hc : cnt w = (1 : ℤ) • cnt w' + (k : ℤ) • Pi.single i 1 := by
        funext j
        rw [cnt, ← hw.count_eq, List.count_append, List.count_replicate]
        by_cases hij : i = j
        · subst hij; simp [cnt]; ring
        · simp [cnt, hij, Ne.symm hij]
      have hr : rt a w i = rt a w' i + 2 * k := by
        rw [rt_eq_sum, rt_eq_sum]
        have : ∀ j, (w.count j : ℤ) = w'.count j + k * (Pi.single i 1 : I → ℤ) j := fun j => by
          have := congrFun hc j; simpa [cnt] using this
        simp only [this, mul_add, Finset.sum_add_distrib]
        congr 1
        rw [Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
        simp [h.diag]
      have hs1 : FinType.bil a d (cnt w') (Pi.single i 1) = d i * rt a w' i := by
        rw [h.bil_symm, FinType.bil, Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp),
          rt_eq_sum]
        simp [cnt]
      have hs2 : FinType.bil a d (Pi.single i 1) (Pi.single i 1) = d i * 2 := by
        rw [FinType.bil, Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp),
          Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
        simp [h.diag]
      have hb : FinType.bil a d (cnt w) (cnt w)
          = FinType.bil a d (cnt w') (cnt w') + 2 * k * (d i * rt a w' i) + k * k * (d i * 2) := by
        rw [hc, FinType.bil_comb, h.bil_symm (_ + _), h.bil_symm (_ + _), FinType.bil_comb,
          FinType.bil_comb, h.bil_symm (Pi.single i 1) (cnt w'), hs1, hs2]
        ring
      have hl : ∑ j, (d j : ℤ) * lam j * cnt w j = ∑ j, (d j : ℤ) * lam j * cnt w' j + d i * lam i * k := by
        rw [hc]
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_mul, mul_add, Finset.sum_add_distrib]
        congr 1
        rw [Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
        simp
      rw [hb, hl]
      have hk' : (k : ℤ) = rt a w' i + 2 * k - lam i := by rw [← hr]; omega
      linear_combination h4 - 2 * k * (d i : ℤ) * hk'

/-- `V / N` as a weight module, without the Serre relations of the `E_i`. -/
theorem exists_preModule : ∃ ρ : QPre q a d (Module.End A (VQ q a d lam)),
    ρ.E = qE q a d lam ∧ ρ.F = qF q a d lam ∧ ρ.P = qP q a d lam := by
  obtain ⟨B, hB⟩ := h.exists_bound lam
  let S : Finset (I → ℤ) := (Fintype.piFinset fun _ : I => Finset.range (B + 1)).image
    fun n i => lam i - ∑ j, a i j * (n j : ℤ)
  refine ⟨{ E := qE q a d lam, F := qF q a d lam, S := S, P := qP q a d lam, P_mul := qP_mul,
            P_sum := vq_ext fun w => ?_, E_P := qE_P, F_P := qF_P, EF := qEF }, rfl, rfl, rfl⟩
  rw [LinearMap.sum_apply, Module.End.one_apply]
  by_cases hw : wd A w ∈ sN q a d lam
  · rw [mk_eq_zero.mpr hw]
    exact Finset.sum_eq_zero fun μ _ => map_zero _
  · have h1 := bil_le_of_weight h hoff hδ hU hlam (wd_mem (A := A) (.refl w)) hw
    have h2 := hB (fun i => w.count i) h1
    have h3 : lam - rt a w ∈ S := Finset.mem_image.mpr ⟨fun i => w.count i,
      Fintype.mem_piFinset.mpr fun i => Finset.mem_range.mpr (Nat.lt_succ_of_le (h2 i)),
      funext fun i => by rw [Pi.sub_apply, rt_eq_sum]⟩
    simp only [qP_wd]
    rw [Finset.sum_ite_eq, if_pos h3]

/-- **A highest-weight module for every dominant weight**: `V / N`, with the vector `∅`. -/
theorem exists_verma_quotient [Nontrivial A] :
    ∃ (ρ : QWt q a d (Module.End A (VQ q a d lam))) (v : VQ q a d lam), v ≠ 0 ∧ ρ.IsHighest lam v ∧
      ρ.P = qP q a d lam := by
  obtain ⟨ρ, hE, hF, hP⟩ := exists_preModule h hoff hδ hU hlam
  let ρ' : QWt q a d (Module.End A (VQ q a d lam)) :=
    { ρ with
      serre_E := fun i j hij => ρ.serre_E h hoff hδ hU hij
      serre_F := fun i j hij => by rw [hF]; exact qserre_F h.diag h.symm hδ hij (hoff i j hij) }
  have hword : ∀ w, ρ'.word (mkV q a d lam (wd A [])) w = mkV q a d lam (wd A w) := fun w => by
    induction w with
    | nil => rfl
    | cons i w ih =>
      rw [QWt.word, ih]
      change ρ.F i _ = _
      rw [hF, qF_mk, cons_wd]
  refine ⟨ρ', mkV q a d lam (wd A []), fun h0 => ?_, ⟨?_, fun i => ?_, ?_⟩, hP⟩
  · have h1 := mem_sN.mp (mk_eq_zero.mp h0) []
    rw [eU, LinearMap.id_apply, eps_nil] at h1
    exact one_ne_zero h1
  · change ρ.P lam _ = _
    rw [hP, qP_wd, if_pos (by simp)]
  · change ρ.E i _ = _
    rw [hE, qE_mk, eV_wd, eW, map_zero]
  · rw [eq_top_iff]
    intro z _
    obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective _ z
    induction x using Finsupp.induction_linear with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y hx hy =>
      rw [map_add]; exact Submodule.add_mem _ (hx trivial) (hy trivial)
    | single w c =>
      rw [show (Finsupp.single w c : List I →₀ A) = c • wd A w by simp [wd], map_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨w, hword w⟩)

end QuantumWeight
