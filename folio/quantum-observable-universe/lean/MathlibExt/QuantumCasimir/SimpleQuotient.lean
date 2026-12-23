import MathlibExt.QuantumCasimir.VermaForm
import MathlibExt.QuantumCasimir.LoweringVanish

/-!
# The operators on the quotient `V / N`, and local nilpotency of the `F_i`

`V` is the free module on words with the operators of `MathlibExt/QuantumCasimir/VermaForm.lean`, and `N` its
largest submodule without the highest-weight vector.

* `VQ`, `qE`, `qF`, `qP`: the quotient and its operators; `qP_mul`, `qE_P`, `qF_P`, `qEF`: the relations;
* `qserre_F`: the quantum Serre relations for the `F_i`;
* `pow_mem_sN`: `F_i^{λ_i + 1} ∅ ∈ N` for `λ_i ≥ 0`;
* `qF_nilpotent`: every vector of `V / N` is killed by a power of `F_i`.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", Prop. 3.5.6
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] {A : Type*} [CommRing A] (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ)
  (lam : I → ℤ)

/-- `V / N`. -/
abbrev VQ : Type _ := (List I →₀ A) ⧸ sN q a d lam

/-- The class of a vector. -/
noncomputable abbrev mkV : (List I →₀ A) →ₗ[A] VQ q a d lam := (sN q a d lam).mkQ

/-- `E_i` on `V / N`. -/
noncomputable def qE (i : I) : Module.End A (VQ q a d lam) :=
  (sN q a d lam).mapQ _ (eV q a d lam i) fun _ hx => eV_mem hx i

/-- `F_i` on `V / N`. -/
noncomputable def qF (i : I) : Module.End A (VQ q a d lam) :=
  (sN q a d lam).mapQ _ (cons i) fun _ hx => cons_mem_sN hx i

/-- The projection of `V / N` to weight `μ`. -/
noncomputable def qP [Fintype I] (μ : I → ℤ) : Module.End A (VQ q a d lam) :=
  (sN q a d lam).mapQ _ (pV A a lam μ) fun _ hx => pV_mem hx μ

variable {q a d lam}

@[simp] lemma qE_mk (i : I) (x : List I →₀ A) :
    qE q a d lam i (mkV q a d lam x) = mkV q a d lam (eV q a d lam i x) := rfl

@[simp] lemma qF_mk (i : I) (x : List I →₀ A) :
    qF q a d lam i (mkV q a d lam x) = mkV q a d lam (cons i x) := rfl

lemma qF_pow_mk (i : I) (n : ℕ) (w : List I) :
    (qF q a d lam i ^ n) (mkV q a d lam (wd A w)) = mkV q a d lam (wd A (List.replicate n i ++ w)) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, qF_mk, cons_wd]; rfl

lemma mk_eq_zero {x : List I →₀ A} : mkV q a d lam x = 0 ↔ x ∈ sN q a d lam :=
  Submodule.Quotient.mk_eq_zero _

/-- Endomorphisms of `V / N` that agree on words agree. -/
lemma vq_ext {S T : Module.End A (VQ q a d lam)}
    (h : ∀ w, S (mkV q a d lam (wd A w)) = T (mkV q a d lam (wd A w))) : S = T :=
  Submodule.linearMap_qext _ (hom_ext h)

section Weights

variable [Fintype I]

@[simp] lemma qP_wd (μ : I → ℤ) (w : List I) : qP q a d lam μ (mkV q a d lam (wd A w)) =
    if lam - rt a w = μ then mkV q a d lam (wd A w) else 0 := by
  change mkV q a d lam (pV A a lam μ (wd A w)) = _
  rw [pV, diag_wd]
  split_ifs
  · rw [one_smul]
  · rw [zero_smul, map_zero]

/-- A vector in the span of the rearrangements of `w` has weight `λ − ∑_{j ∈ w} α_j`. -/
lemma qP_G {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) (μ : I → ℤ) :
    qP q a d lam μ (mkV q a d lam x) = if lam - rt a w = μ then mkV q a d lam x else 0 := by
  have h := eq_of_words (f := qP q a d lam μ ∘ₗ mkV q a d lam)
    (g := (if lam - rt a w = μ then (1 : A) else 0) • mkV q a d lam) (fun u hu => by
      rw [LinearMap.comp_apply, qP_wd, rt_perm a hu, LinearMap.smul_apply]
      split_ifs <;> simp) hx
  rw [LinearMap.comp_apply, LinearMap.smul_apply] at h
  rw [h]; split_ifs <;> simp

lemma qP_mul (μ ν : I → ℤ) : qP q a d lam μ * qP q a d lam ν = if μ = ν then qP q a d lam μ else 0 := by
  refine vq_ext fun w => ?_
  rw [Module.End.mul_apply, qP_wd]
  by_cases h : μ = ν
  · subst h
    rw [if_pos rfl, qP_wd]
    split_ifs with h1
    · rw [qP_wd, if_pos h1]
    · rw [map_zero]
  · rw [if_neg h, LinearMap.zero_apply]
    split_ifs with h1
    · rw [qP_wd, if_neg fun h2 => h (h2.symm.trans h1)]
    · rw [map_zero]

lemma qF_P (i : I) (μ : I → ℤ) :
    qF q a d lam i * qP q a d lam μ = qP q a d lam (μ - root a i) * qF q a d lam i := by
  refine vq_ext fun w => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, qF_mk, cons_wd, qP_wd, qP_wd, rt_cons]
  by_cases h : lam - rt a w = μ
  · rw [if_pos h, if_pos (by rw [← h]; abel), qF_mk, cons_wd]
  · rw [if_neg h, if_neg fun h' => h (by rw [← sub_add_cancel μ (root a i), ← h']; abel), map_zero]

lemma qE_P (i : I) (μ : I → ℤ) :
    qE q a d lam i * qP q a d lam μ = qP q a d lam (μ + root a i) * qE q a d lam i := by
  refine vq_ext fun w => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, qE_mk, qP_wd]
  by_cases hi : i ∈ w
  · have h1 := List.perm_cons_erase hi
    have h2 : wd A w ∈ G A (i :: w.erase i) := wd_mem h1
    rw [qP_G (eV_mem_G h2), rt_perm a h1, rt_cons]
    by_cases h : lam - (root a i + rt a (w.erase i)) = μ
    · rw [if_pos h, if_pos (by rw [← h]; abel), qE_mk]
    · rw [if_neg h, if_neg fun h' => h (by rw [← add_sub_cancel_right μ (root a i), ← h']; abel),
        map_zero]
  · have h1 : eV q a d lam i (wd A w) = 0 := eV_eq_zero hi (wd_mem (.refl w))
    split_ifs
    · rw [qE_mk, h1, map_zero, map_zero]
    · rw [h1, map_zero, map_zero, map_zero]

lemma qEF (i j : I) (μ : I → ℤ) :
    (qE q a d lam i * qF q a d lam j - qF q a d lam j * qE q a d lam i) * qP q a d lam μ =
      if i = j then qIntZ (q ^ d i) (μ i) • qP q a d lam μ else 0 := by
  refine vq_ext fun w => ?_
  rw [Module.End.mul_apply, qP_wd]
  by_cases h : lam - rt a w = μ
  · rw [if_pos h, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply, qF_mk, qE_mk, qE_mk,
      qF_mk, eV_cons, map_add, add_sub_cancel_left]
    by_cases hij : i = j
    · rw [if_pos hij, if_pos hij, LinearMap.smul_apply, qP_wd, if_pos h, hV, diag_wd, map_smul, ← h]
      rfl
    · rw [if_neg hij, if_neg hij, map_zero, LinearMap.zero_apply]
  · rw [if_neg h, map_zero]
    split_ifs
    · rw [LinearMap.smul_apply, qP_wd, if_neg h, smul_zero]
    · rfl

end Weights

/-! ### The Serre relations and local nilpotency -/

lemma app_sW (i j : I) (m r : ℕ) (u : List I) :
    mkV q a d lam (app A u (sW A i j m r)) =
      (qF q a d lam i ^ m * qF q a d lam j * qF q a d lam i ^ r) (mkV q a d lam (wd A u)) := by
  rw [Module.End.mul_apply, Module.End.mul_apply, qF_pow_mk, qF_mk, cons_wd, qF_pow_mk, sW, app_wd]
  simp

variable (ha : ∀ i, a i i = 2) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
  (hδ : ∀ i, IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)))
include ha hs hδ

/-- **The quantum Serre relations for the `F_i` hold in `V / N`.** -/
theorem qserre_F {i j : I} (hij : i ≠ j) (hoff : a i j ≤ 0) :
    serre (q ^ d i) (1 - a i j).toNat (qF q a d lam i) (qF q a d lam j) = 0 := by
  refine vq_ext fun u => ?_
  have h := mk_eq_zero.mpr (app_serreW_mem (lam := lam) ha hs hδ hij hoff u)
  rw [serreW, map_sum, map_sum] at h
  rw [LinearMap.zero_apply, serre, LinearMap.sum_apply, ← h]
  exact Finset.sum_congr rfl fun r _ => by rw [LinearMap.smul_apply, map_smul, map_smul, app_sW]

omit ha hs hδ in
lemma gs_succ (x : A) (m : ℕ) : gs x (m + 1) = gs x m + x ^ m := by
  induction m with
  | zero => simp [gs]
  | succ m ih =>
    change 1 + x * gs x (m + 1) = 1 + x * gs x m + x ^ (m + 1)
    rw [ih]; ring

omit ha hs hδ in
lemma rD_replicate (χ : I → I → Aˣ) (i : I) (r : ℕ) :
    rD χ i (wd A (List.replicate r i)) = gs (χ i i : A) r • wd A (List.replicate (r - 1) i) := by
  induction r with
  | zero => simp [rW, gs]
  | succ r ih =>
    have h1 : (chi χ i (List.replicate r i) : A) = (χ i i : A) ^ r := by simp [chi]
    rw [List.replicate_succ, ← cons_wd, rD_cons_wd, if_pos rfl, ih, map_smul, cons_wd, h1, gs_succ,
      Nat.add_sub_cancel, add_smul]
    rcases r with _ | r
    · simp [gs]
    · rw [← List.replicate_succ, Nat.add_sub_cancel]

omit hs in
/-- `F_i^{λ_i + 1} ∅ ∈ N`. -/
theorem pow_mem_sN {i : I} {n : ℕ} (hn : lam i = n) :
    wd A (List.replicate (n + 1) i) ∈ sN q a d lam := by
  refine mem_sN_of_eV (by rw [List.replicate_succ, ← cons_wd, eps_cons]) fun j => ?_
  by_cases hij : j = i
  · subst hij
    have h1 := delta_eV (q := q) (d := d) (lam := lam) ha j (wd_mem (A := A) (.refl
      (List.replicate (n + 1) j)))
    have h2 : rt a (List.replicate (n + 1) j) j = 2 * (n + 1) := by simp [rt, ha]; ring
    rw [lD_replicate, rD_replicate, h2, hn, show (n : ℤ) + 2 - 2 * (n + 1) = -n by ring,
      sub_self] at h1
    rw [(hδ j).smul_eq_zero.mp h1]; exact Submodule.zero_mem _
  · rw [eV_eq_zero (fun h => hij (List.eq_of_mem_replicate h)) (wd_mem (.refl _))]
    exact Submodule.zero_mem _

/-- **Every vector of `V / N` is killed by a power of `F_i`.** -/
theorem qF_nilpotent (hoff : ∀ i j, i ≠ j → a i j ≤ 0) {i : I} {n : ℕ} (hn : lam i = n)
    (z : VQ q a d lam) : ∃ s, (qF q a d lam i ^ s) z = 0 := by
  obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective _ z
  have hmono : ∀ {s t : ℕ} (z : VQ q a d lam), s ≤ t → (qF q a d lam i ^ s) z = 0 →
      (qF q a d lam i ^ t) z = 0 := fun {s t} z hst h => by
    rw [← Nat.sub_add_cancel hst, pow_add, Module.End.mul_apply, h, map_zero]
  induction x using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add x y hx hy =>
    obtain ⟨s, hs'⟩ := hx
    obtain ⟨t, ht⟩ := hy
    refine ⟨max s t, ?_⟩
    rw [map_add, map_add, hmono _ (le_max_left s t) hs', hmono _ (le_max_right s t) ht, add_zero]
  | single w c =>
    have h1 : (Finsupp.single w c : List I →₀ A) = c • wd A w := by simp [wd]
    rw [h1]
    suffices h : ∃ s, (qF q a d lam i ^ s) (mkV q a d lam (wd A w)) = 0 by
      obtain ⟨s, h⟩ := h
      exact ⟨s, by rw [map_smul, map_smul, h, smul_zero]⟩
    clear h1
    induction w with
    | nil =>
      exact ⟨n + 1, by rw [qF_pow_mk, List.append_nil]; exact mk_eq_zero.mpr (pow_mem_sN ha hδ hn)⟩
    | cons j w ih =>
      obtain ⟨s, h⟩ := ih
      rw [← cons_wd, ← qF_mk]
      by_cases hij : i = j
      · subst hij
        exact ⟨s, by rw [← Module.End.mul_apply, ← pow_succ, pow_succ', Module.End.mul_apply, h,
          map_zero]⟩
      · obtain ⟨m, hm⟩ : ∃ m, (1 - a i j).toNat = m + 1 :=
          ⟨(-a i j).toNat, by have := hoff i j hij; omega⟩
        have h2 := qserre_F (lam := lam) ha hs hδ hij (hoff i j hij)
        rw [hm] at h2
        exact ⟨m + s, serre_nilpotent h2 h⟩

end QuantumWeight
