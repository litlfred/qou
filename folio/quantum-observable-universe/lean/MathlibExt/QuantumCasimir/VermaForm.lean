import MathlibExt.QuantumCasimir.SerreRadical

/-!
# The simple quotient of the Verma module, on words

Let `λ` be a weight. On the free module `V` on words let `F_i` be `w ↦ i w`, let `w = i_1 ⋯ i_r` have
weight `λ − ∑_s α_{i_s}`, and let `E_i` be the operators with `E_i ∅ = 0` and
`E_i F_j − F_j E_i = δ_{ij} [μ_i]_{q_i}` on weight `μ` (`eV`). This is the Verma module of the quantum group
without Serre relations.

Let `N` be the submodule of all `x` for which no `E_{i_1} ⋯ E_{i_r} x` has a coefficient at `∅` (`sN`). It is
the largest submodule that does not contain `∅`.

* `eV_mem`, `cons_mem_sN`, `pV_mem`: `N` is stable under `E_i`, `F_i` and the weight projections.
* `delta_eV`: `(q_i − q_i⁻¹) E_i x = q_i^{λ_i + 2 − β_i} L_i x − q_i^{−λ_i} R_i x` for `x` of weight `λ − β`.
* `radical_le_sN`: the radical of Lusztig's form is contained in `N`. So the Serre relations hold in `V / N`
  (`app_serreW_mem`).

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §3.4–3.5
-/

namespace QuantumWeight

open WordForm

variable {I : Type*} [DecidableEq I] {A : Type*} [CommRing A] (q : Aˣ) (a : I → I → ℤ) (d : I → ℕ)
  (lam : I → ℤ)

/-- `[μ_i]_{q_i}` for the weight `μ` of the word `w`. -/
def wq (i : I) (w : List I) : A := qIntZ (q ^ d i) (lam i - rt a w i)

/-- `E_i` on words. -/
noncomputable def eW (i : I) : List I → (List I →₀ A)
  | [] => 0
  | j :: w => cons j (eW i w) + if i = j then wq q a d lam i w • wd A w else 0

/-- `E_i`. -/
noncomputable def eV (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  Finsupp.lift _ A _ (eW q a d lam i)

/-- `[E_i, F_i]`. -/
noncomputable def hV (i : I) : (List I →₀ A) →ₗ[A] (List I →₀ A) := diag (wq q a d lam i)

variable (A) in
/-- The projection to weight `μ`. -/
noncomputable def pV [Fintype I] (μ : I → ℤ) : (List I →₀ A) →ₗ[A] (List I →₀ A) :=
  diag fun w => if lam - rt a w = μ then 1 else 0

@[simp] lemma eV_wd (i : I) (w : List I) : eV q a d lam i (wd A w) = eW q a d lam i w := by
  simp [eV, wd]

/-- `E_i F_j = F_j E_i + δ_{ij} [E_i, F_i]`. -/
lemma eV_cons (i j : I) (x : List I →₀ A) : eV q a d lam i (cons j x) =
    cons j (eV q a d lam i x) + if i = j then hV q a d lam i x else 0 := by
  suffices h : eV q a d lam i ∘ₗ cons j
      = cons j ∘ₗ eV q a d lam i + if i = j then hV q a d lam i else 0 by
    have := LinearMap.congr_fun h x
    split_ifs at this ⊢ <;> simpa using this
  refine hom_ext fun w => ?_
  split_ifs with h <;> simp [eW, h, hV]

/-- `E_{i_r} ⋯ E_{i_1} x` for `u = i_1 ⋯ i_r`. -/
noncomputable def eU : List I → ((List I →₀ A) →ₗ[A] (List I →₀ A))
  | [] => LinearMap.id
  | i :: u => eU u ∘ₗ eV q a d lam i

/-- The largest submodule that does not contain the highest-weight vector. -/
noncomputable def sN : Submodule A (List I →₀ A) :=
  ⨅ u : List I, LinearMap.ker (eps ∘ₗ eU q a d lam u)

variable {q a d lam}

lemma mem_sN {x : List I →₀ A} :
    x ∈ sN q a d lam ↔ ∀ u, eps (eU q a d lam u x) = 0 := by
  simp [sN]

lemma eV_mem {x : List I →₀ A} (hx : x ∈ sN q a d lam) (i : I) :
    eV q a d lam i x ∈ sN q a d lam :=
  mem_sN.mpr fun u => mem_sN.mp hx (i :: u)

/-- `E_i w` is a combination of words with one letter `i` less. -/
lemma eW_supp (i : I) (w : List I) :
    eW q a d lam i w ∈ Finsupp.supported A A {u | (i :: u).Perm w} := by
  induction w with
  | nil => exact Submodule.zero_mem _
  | cons j w ih =>
    refine Submodule.add_mem _ ?_ ?_
    · have h : Finsupp.supported A A {u | (i :: u).Perm w}
          ≤ (Finsupp.supported A A {u | (i :: u).Perm (j :: w)}).comap (cons j) := by
        rw [Finsupp.supported_eq_span_single, Submodule.span_le]
        rintro _ ⟨u, hu, rfl⟩
        change cons j (wd A u) ∈ Finsupp.supported A A {u | (i :: u).Perm (j :: w)}
        rw [cons_wd]
        exact Finsupp.single_mem_supported A 1
          ((List.Perm.swap j i u).trans (List.Perm.cons j hu))
      exact h ih
    · split_ifs with hij
      · subst hij
        exact Submodule.smul_mem _ _ (Finsupp.single_mem_supported A 1 (List.Perm.refl _))
      · exact Submodule.zero_mem _

lemma eV_mem_G {i : I} {w : List I} {x : List I →₀ A} (hx : x ∈ G A (i :: w)) :
    eV q a d lam i x ∈ G A w :=
  mem_of_words _ _ (fun u hu => by
    rw [eV_wd]
    exact Finsupp.supported_mono (fun v hv => (List.perm_cons i).mp (hv.trans hu)) (eW_supp i u)) hx

lemma eV_eq_zero {i : I} {w : List I} (h : i ∉ w) {x : List I →₀ A} (hx : x ∈ G A w) :
    eV q a d lam i x = 0 :=
  eq_of_words (g := 0) (fun u hu => by
    have h1 := eW_supp (q := q) (a := a) (d := d) (lam := lam) i u
    rw [show {v | (i :: v).Perm u} = ∅ from Set.eq_empty_iff_forall_notMem.mpr fun v hv =>
      h (hu.mem_iff.mp ((hv : (i :: v).Perm u).mem_iff.mp List.mem_cons_self)),
      Finsupp.supported_empty, Submodule.mem_bot] at h1
    rw [eV_wd, h1, LinearMap.zero_apply]) hx

/-- The coefficient of `∅` in `E_u w` is `0` unless `u` and `w` have the same weight. -/
lemma eps_eU {u w : List I} (h : rt a w ≠ rt a u) : eps (eU q a d lam u (wd A w)) = 0 := by
  induction u generalizing w with
  | nil =>
    cases w with
    | nil => exact absurd rfl h
    | cons i w => rw [← cons_wd]; exact eps_cons i _
  | cons i u ih =>
    have h1 : Finsupp.supported A A {v | (i :: v).Perm w}
        ≤ LinearMap.ker (eps ∘ₗ eU q a d lam u) := by
      rw [Finsupp.supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨v, hv, rfl⟩
      refine LinearMap.mem_ker.mpr (ih fun h' => h ?_)
      rw [← rt_perm a (show (i :: v).Perm w from hv), rt_cons, rt_cons, h']
    have h2 := h1 (eW_supp (q := q) (a := a) (d := d) (lam := lam) i w)
    rw [eU, LinearMap.comp_apply, eV_wd]
    exact LinearMap.mem_ker.mp h2

/-- A diagonal operator that depends on the weight only preserves `N`. -/
lemma diag_mem {f : List I → A} {g : (I → ℤ) → A} (hf : ∀ w, f w = g (rt a w)) {x : List I →₀ A}
    (hx : x ∈ sN q a d lam) : diag f x ∈ sN q a d lam := by
  refine mem_sN.mpr fun u => ?_
  have h : (eps ∘ₗ eU q a d lam u) ∘ₗ diag f = g (rt a u) • (eps ∘ₗ eU q a d lam u) := by
    refine hom_ext fun w => ?_
    rw [LinearMap.comp_apply, diag_wd, map_smul, LinearMap.smul_apply, hf]
    by_cases h : rt a w = rt a u
    · rw [h]
    · rw [LinearMap.comp_apply, eps_eU h, smul_zero, smul_zero]
  have h1 := LinearMap.congr_fun h x
  rw [LinearMap.smul_apply, LinearMap.comp_apply (eps) , mem_sN.mp hx u, smul_zero] at h1
  exact h1

lemma hV_mem {x : List I →₀ A} (hx : x ∈ sN q a d lam) (i : I) : hV q a d lam i x ∈ sN q a d lam :=
  diag_mem (g := fun β => qIntZ (q ^ d i) (lam i - β i)) (fun _ => rfl) hx

lemma pV_mem [Fintype I] {x : List I →₀ A} (hx : x ∈ sN q a d lam) (μ : I → ℤ) :
    pV A a lam μ x ∈ sN q a d lam :=
  diag_mem (g := fun β => if lam - β = μ then 1 else 0) (fun _ => rfl) hx

/-- `N` is stable under the `F_i`. -/
lemma cons_mem_sN {x : List I →₀ A} (hx : x ∈ sN q a d lam) (i : I) :
    cons i x ∈ sN q a d lam := by
  refine mem_sN.mpr fun u => ?_
  induction u generalizing x with
  | nil => exact eps_cons i x
  | cons j u ih =>
    rw [eU, LinearMap.comp_apply, eV_cons, map_add, map_add, ih (eV_mem hx j), zero_add]
    split_ifs with h
    · exact mem_sN.mp (hV_mem hx j) u
    · rw [map_zero, map_zero]

/-- A vector outside the highest weight whose images under all `E_i` are in `N` is in `N`. -/
lemma mem_sN_of_eV {x : List I →₀ A} (h0 : eps x = 0) (h : ∀ i, eV q a d lam i x ∈ sN q a d lam) :
    x ∈ sN q a d lam :=
  mem_sN.mpr fun u => match u with
    | [] => h0
    | i :: u => mem_sN.mp (h i) u

/-! ### The radical -/

variable (ha : ∀ i, a i i = 2)

include ha in
/-- `(q_i − q_i⁻¹) E_i x = q_i^{λ_i + 2 − β_i} L_i x − q_i^{−λ_i} R_i x`. -/
lemma delta_eV (i : I) {w : List I} {x : List I →₀ A} (hx : x ∈ G A w) :
    (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)) • eV q a d lam i x =
      (((q ^ d i) ^ (lam i + 2 - rt a w i) : Aˣ) : A) • lD (bichar q a d) i x
        - (((q ^ d i) ^ (-lam i) : Aˣ) : A) • rD (bichar q a d) i x := by
  set δ : A := ((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A) with hδ
  refine eq_of_words (f := δ • eV q a d lam i)
    (g := (((q ^ d i) ^ (lam i + 2 - rt a w i) : Aˣ) : A) • lD (bichar q a d) i
      - (((q ^ d i) ^ (-lam i) : Aˣ) : A) • rD (bichar q a d) i) (fun u hu => ?_) hx
  rw [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply, eV_wd,
    lD_wd, rD_wd, ← rt_perm a hu]
  clear hu hx x w
  induction u with
  | nil => simp [eW, lW, rW]
  | cons j u ih =>
    have e1 : (((q ^ d i) ^ (lam i + 2 - (a i j + rt a u i)) : Aˣ) : A) * (bichar q a d i j : A)
        = (((q ^ d i) ^ (lam i + 2 - rt a u i) : Aˣ) : A) := by
      rw [bichar, ← Units.val_mul, ← zpow_add]; congr 2; ring
    rw [eW, smul_add, ← map_smul, ih, lW, rW, rt_cons, Pi.add_apply, root, map_sub, map_smul,
      map_smul]
    by_cases h : i = j
    · subst h
      have e2 := sub_mul_qIntZ (q ^ d i) (lam i - rt a u i)
      rw [← hδ] at e2
      have e3 : (((q ^ d i) ^ (-lam i) : Aˣ) : A) * (chi (bichar q a d) i u : A)
          = (((q ^ d i) ^ (-(lam i - rt a u i)) : Aˣ) : A) := by
        rw [QPre.chi_bichar, ← Units.val_mul, ← zpow_add]; congr 2; ring
      have e4 : lam i + 2 - (a i i + rt a u i) = lam i - rt a u i := by rw [ha]; ring
      rw [if_pos rfl, if_pos rfl, if_pos rfl, smul_smul, wq, e2, smul_add, smul_smul, e1, smul_add,
        smul_smul, e3, e4, sub_smul]
      abel
    · rw [if_neg h, if_neg h, if_neg h, smul_zero, add_zero, zero_add, add_zero, smul_smul, e1]

variable [Fintype I] (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i)
  (hδ : ∀ i, IsUnit (((q ^ d i : Aˣ) : A) - (((q ^ d i)⁻¹ : Aˣ) : A)))

omit [Fintype I]
include ha hs hδ

/-- **The radical of the form is contained in `N`.** -/
theorem radical_le_sN {w : List I} {x : List I →₀ A} (hx : x ∈ G A w)
    (h0 : ∀ z, form (bichar q a d) x z = 0) : x ∈ sN q a d lam := by
  have hχ := bichar_symm q hs
  induction hn : w.length generalizing w x with
  | zero =>
    refine mem_sN_of_eV (by rw [← form_nil_symm (bichar q a d), h0]) fun i => ?_
    have hi : i ∉ w := by rw [List.length_eq_zero_iff.mp hn]; exact List.not_mem_nil
    have h1 := delta_eV (q := q) (d := d) (lam := lam) ha i hx
    rw [lD_eq_zero _ hi hx, rD_eq_zero _ hi hx, smul_zero, smul_zero, sub_zero] at h1
    rw [(hδ i).smul_eq_zero.mp h1]; exact Submodule.zero_mem _
  | succ n ih =>
    refine mem_sN_of_eV (by rw [← form_nil_symm (bichar q a d), h0]) fun i => ?_
    have h1 := delta_eV (q := q) (d := d) (lam := lam) ha i hx
    have h2 : lD (bichar q a d) i x ∈ sN q a d lam ∧ rD (bichar q a d) i x ∈ sN q a d lam := by
      by_cases hi : i ∈ w
      · have h3 := List.perm_cons_erase hi
        have h4 : (w.erase i).length = n := by rw [List.length_erase_of_mem hi, hn]; rfl
        rw [G_perm h3] at hx
        exact ⟨ih (lD_mem _ hx) (fun z => by rw [← form_cons_right _ hχ, h0]) h4,
          ih (rD_mem _ hx) (fun z => by rw [← form_snoc_right _ hχ, h0]) h4⟩
      · rw [lD_eq_zero _ hi hx, rD_eq_zero _ hi hx]
        exact ⟨Submodule.zero_mem _, Submodule.zero_mem _⟩
    have h3 : _ • eV q a d lam i x ∈ sN q a d lam :=
      h1 ▸ Submodule.sub_mem _ (Submodule.smul_mem _ _ h2.1) (Submodule.smul_mem _ _ h2.2)
    obtain ⟨c, hc⟩ := hδ i
    have h4 := Submodule.smul_mem _ ((c⁻¹ : Aˣ) : A) h3
    rwa [← hc, smul_smul, Units.inv_mul, one_smul] at h4

omit ha hs hδ in
/-- `x ↦ x u`. -/
noncomputable def app (A : Type*) [CommRing A] {I : Type*} (u : List I) :
    (List I →₀ A) →ₗ[A] (List I →₀ A) := Finsupp.lmapDomain A A (· ++ u)

omit ha hs hδ [DecidableEq I] in
@[simp] lemma app_wd (u w : List I) : app A u (wd A w) = wd A (w ++ u) := by
  simp [app, wd, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

/-- **The Serre elements vanish in `V / N`**: `s_{ij} u ∈ N` for every word `u`. -/
theorem app_serreW_mem {i j : I} (hij : i ≠ j) (hoff : a i j ≤ 0) (u : List I) :
    app A u (serreW q a d i j) ∈ sN q a d lam := by
  have hχ := bichar_symm q hs
  -- the class of `s_{ij}`
  have hG : serreW q a d i j ∈ G A (List.replicate (1 - a i j).toNat i ++ [j]) := by
    refine Submodule.sum_mem _ fun r hr => Submodule.smul_mem _ _ (wd_mem ?_)
    have hr' : r ≤ (1 - a i j).toNat := by rw [Finset.mem_range] at hr; omega
    refine (List.perm_middle).trans (List.Perm.trans ?_ List.perm_append_comm)
    rw [← List.replicate_add, Nat.sub_add_cancel hr']; rfl
  suffices h : ∀ u : List I, (∃ w, app A u (serreW q a d i j) ∈ G A w) ∧
      ∀ z, form (bichar q a d) (app A u (serreW q a d i j)) z = 0 by
    obtain ⟨⟨w, hw⟩, h0⟩ := h u
    exact radical_le_sN ha hs hδ hw h0
  intro u
  induction u using List.reverseRecOn with
  | nil =>
    have e : app A ([] : List I) = LinearMap.id := hom_ext fun w => by simp
    rw [e]
    exact ⟨⟨_, hG⟩, form_serreW q hs ha hij hoff (hδ i)⟩
  | append_singleton u k ih =>
    have e : app A (u ++ [k]) = snoc k ∘ₗ app A u := hom_ext fun w => by simp
    rw [e]
    obtain ⟨⟨w, hw⟩, h0⟩ := ih
    exact ⟨⟨_, snoc_mem k hw⟩, fun z => by
      rw [LinearMap.comp_apply, form_snoc _ hχ, h0]⟩

end QuantumWeight
