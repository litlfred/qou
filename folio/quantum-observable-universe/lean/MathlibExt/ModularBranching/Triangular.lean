import MathlibExt.ModularBranching.Weights

/-!
# Multiplicities of a triangular basis

When commuting operators are triangular in a basis, with the word `c i` on the diagonal at the basis
vector `b i`, the multiplicity of a word `w` is the length of the ring times the number of the `i`
with `c i = w` (`chS_triangular`). Over a field the length of the ring is `1`.
-/

set_option autoImplicit false

namespace ModularBranching

open Module Polynomial

variable {R : Type*} [CommRing R] [DecidableEq R] {S : Finset R} [Separated S] {N : ℕ}
variable {M : Type*} [AddCommGroup M] [Module R M]

/-- The line of a common eigenvector has the word of its eigenvalues, once. -/
theorem chS_line [IsNoetherian R M] [IsArtinian R M] {x : ℕ → End R M} {n : ℕ} (h : Good S N x n)
    {v : M}
    (hv : ∀ a : R, a • v = 0 → a = 0) {c : ℕ → R} (hcS : ∀ l < n, c l ∈ S)
    (hc : ∀ l < n, x l v = c l • v) (w : ℕ → R) :
    chS S N x n w (R ∙ v) = if ∀ l < n, c l = w l then len (⊤ : Submodule R R) else 0 := by
  have hs : ∀ l < n, ∀ u ∈ (R ∙ v), x l u = c l • u := fun l hl u hu => by
    obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.1 hu
    rw [map_smul, hc l hl, smul_comm]
  split_ifs with hw
  · have h1 : (R ∙ v).map (pr S N x n w) = (R ∙ v) := by
      rw [Submodule.map_span, Set.image_singleton,
        pr_eq_self h.ann (fun l hl => hw l hl ▸ hcS l hl) fun l hl => ⟨1, by simp [hc l hl,
            hw l hl]⟩]
    rw [chS, h1, ← LinearMap.range_toSpanSingleton, ← Submodule.map_top, len_map]
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    exact hv
  · by_contra h0
    refine hw fun l hl => (word_of_scalar h (V := R ∙ v) (fun l hl u hu => ?_) hl
      (Separated.sep _ (hcS l hl)) (hs l hl) h0).symm
    rw [hs l hl u hu]
    exact Submodule.smul_mem _ _ hu

variable {ι : Type*}

/-- **Multiplicities of a triangular basis.** -/
theorem chS_triangular [IsNoetherianRing R] [IsArtinianRing R] [Fintype ι] {x : ℕ → End R M}
    {n : ℕ} (h : Good S N x n) (b : Basis ι R M)
    (r : ι → ℕ) (c : ι → ℕ → R) (hcS : ∀ i, ∀ l < n, c i l ∈ S)
    (hb : ∀ i, ∀ l < n, x l (b i) - c i l • b i ∈ Submodule.span R (b '' {j | r j < r i}))
    (w : ℕ → R) :
    chS S N x n w ⊤ =
      (Finset.univ.filter fun i => ∀ l < n, c i l = w l).card * len (⊤ : Submodule R R) := by
  haveI : Module.Finite R M := Module.Finite.of_basis b
  haveI : DecidableEq ι := fun i j => decidable_of_iff
    (Fintype.equivFin ι i = Fintype.equivFin ι j) (Fintype.equivFin ι).injective.eq_iff
  have hst : ∀ s : Finset ι, (∀ i ∈ s, ∀ j, r j < r i → j ∈ s) →
      ∀ l < n, ∀ v ∈ Submodule.span R (b '' (s : Set ι)), x l v ∈ Submodule.span R (b '' s) := by
    intro s hs l hl v hv
    have : Submodule.span R (b '' (s : Set ι)) ≤ (Submodule.span R (b '' (s : Set ι))).comap
        (x l) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, hi, rfl⟩
      have h1 := Submodule.span_mono (Set.image_mono fun j hj => hs i hi j hj) (hb i l hl)
      have h2 := Submodule.smul_mem _ (c i l) (Submodule.subset_span ⟨i, hi, rfl⟩ :
        b i ∈ Submodule.span R (b '' (s : Set ι)))
      simpa using Submodule.add_mem _ h1 h2
    exact this hv
  have key : ∀ (m : ℕ) (s : Finset ι), s.card = m → (∀ i ∈ s, ∀ j, r j < r i → j ∈ s) →
      chS S N x n w (Submodule.span R (b '' (s : Set ι)))
        = (s.filter fun i => ∀ l < n, c i l = w l).card * len (⊤ : Submodule R R) := by
    intro m
    induction m with
    | zero =>
      intro s hs _
      rw [Finset.card_eq_zero.1 hs]
      simp [chS, len_bot]
    | succ m ih =>
      intro s hs hd
      obtain ⟨i, hi, hmax⟩ := s.exists_max_image r (Finset.card_pos.1 (by omega))
      have hd' : ∀ j ∈ s.erase i, ∀ j', r j' < r j → j' ∈ s.erase i := fun j hj j' hj' =>
        Finset.mem_erase.2 ⟨fun e => by
          have := hmax j (Finset.mem_of_mem_erase hj)
          subst e; omega, hd j (Finset.mem_of_mem_erase hj) j' hj'⟩
      have ih := ih (s.erase i) (by rw [Finset.card_erase_of_mem hi, hs]; rfl) hd'
      set V' := Submodule.span R (b '' ((s.erase i : Finset ι) : Set ι)) with hV'
      have hV : Submodule.span R (b '' (s : Set ι)) = (R ∙ b i) ⊔ V' := by
        rw [hV', ← Submodule.span_union, Set.singleton_union, ← Set.image_insert_eq,
          ← Finset.coe_insert, Finset.insert_erase hi]
      have hni : ∀ a : R, a • b i ∈ V' → a = 0 := fun a ha => by
        rw [hV', Basis.mem_span_image] at ha
        by_contra h0
        have h1 := ha (show i ∈ ((b.repr (a • b i)).support : Set ι) by simp [h0])
        simp at h1
      let y : ℕ → End R (M ⧸ V') := fun l =>
        if hl : l < n then V'.mapQ V' (x l) (hst _ hd' l hl) else 0
      have hy : ∀ l < n, ∀ v, V'.mkQ (x l v) = y l (V'.mkQ v) := fun l hl v => by
        simp only [y, dif_pos hl]; rfl
      have hGy : Good S N y n := h.of_surjective V'.mkQ_surjective hy
      have h1 := chS_ker_add h hy w (V := Submodule.span R (b '' (s : Set ι))) (hst s hd)
      have h2 : Submodule.span R (b '' (s : Set ι)) ⊓ LinearMap.ker V'.mkQ = V' := by
        rw [Submodule.ker_mkQ, hV]; exact inf_eq_right.2 le_sup_right
      have h3 : (Submodule.span R (b '' (s : Set ι))).map V'.mkQ = (R ∙ V'.mkQ (b i)) := by
        rw [hV, Submodule.map_sup, Submodule.map_span, Set.image_singleton,
          Submodule.mkQ_map_self, sup_bot_eq]
      have h4 := chS_line hGy (v := V'.mkQ (b i))
        (fun a h0 => hni a ((Submodule.Quotient.mk_eq_zero V').1 h0))
        (c := c i) (hcS i) (fun l hl => by
          rw [← hy l hl, ← map_smul, ← sub_eq_zero, ← map_sub]
          refine (Submodule.Quotient.mk_eq_zero _).2 (Submodule.span_mono (Set.image_mono ?_)
            (hb i l hl))
          intro j hj
          exact Finset.mem_erase.2 ⟨fun e => by
            have hj' : r j < r i := hj
            rw [e] at hj'; exact lt_irrefl _ hj', hd i hi j hj⟩) w
      rw [h1, h2, h3, h4, ih]
      conv_rhs => rw [← Finset.insert_erase hi, Finset.filter_insert]
      split_ifs with hc
      · rw [Finset.card_insert_of_notMem (by simp), add_mul, one_mul]
      · rw [add_zero]
  have := key _ Finset.univ rfl fun _ _ _ _ => Finset.mem_univ _
  rwa [Finset.coe_univ, Set.image_univ, b.span_eq] at this

omit [Separated S] in
/-- Triangular operators with eigenvalues in `S` are killed by `ann S N` for large `N`. -/
theorem ann_triangular {f : End R M} (b : Basis ι R M) (r : ι → ℕ) (c : ι → R)
    (hb : ∀ i, f (b i) - c i • b i ∈ Submodule.span R (b '' {j | r j < r i}))
    (hc : ∀ i, c i ∈ S) (hN : ∀ i, r i < N) : aeval f (ann S N) = 0 := by
  have hst : ∀ m, ∀ v ∈ Submodule.span R (b '' {j | r j < m}),
      f v ∈ Submodule.span R (b '' {j | r j < m}) := by
    intro m v hv
    have : Submodule.span R (b '' {j | r j < m})
        ≤ (Submodule.span R (b '' {j | r j < m})).comap f := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, hi, rfl⟩
      have h1 := Submodule.span_mono (R := R) (Set.image_mono (f := b)
        fun j (hj : r j < r i) => hj.trans (show r i < m from hi)) (hb i)
      have h2 := Submodule.smul_mem _ (c i) (Submodule.subset_span ⟨i, hi, rfl⟩ :
        b i ∈ Submodule.span R (b '' {j | r j < m}))
      (have hsf := Submodule.add_mem _ h1 h2; simp at hsf ⊢; exact hsf)
    exact this hv
  have h1 : ann S N = ann S 1 ^ N := by
    simp only [ann, pow_one, Finset.prod_pow]
  have h2 : ∀ m, ∀ v ∈ Submodule.span R (b '' {j | r j < m + 1}),
      aeval f (ann S 1) v ∈ Submodule.span R (b '' {j | r j < m}) := by
    intro m v hv
    have : Submodule.span R (b '' {j | r j < m + 1})
        ≤ (Submodule.span R (b '' {j | r j < m})).comap (aeval f (ann S 1)) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨i, hi, rfl⟩
      show aeval f (ann S 1) (b i) ∈ Submodule.span R (b '' {j | r j < m})
      rw [ann_eq S 1 (hc i), mul_comm, map_mul, Module.End.mul_apply]
      refine aeval_mem (V := Submodule.span R (b '' {j | r j < m})) (hst m) _ ?_
      have h3 := Submodule.span_mono (R := R) (Set.image_mono (f := b)
        fun j (hj : r j < r i) => lt_of_lt_of_le hj (Nat.lt_succ_iff.1 hi)) (hb i)
      (have hsf := h3; simp [Module.algebraMap_end_apply] at hsf ⊢; exact hsf)
    exact this hv
  have h3 : ∀ m, ∀ v ∈ Submodule.span R (b '' {j | r j < m}), (aeval f (ann S 1) ^ m) v = 0 := by
    intro m
    induction m with
    | zero => intro v hv; simpa using hv
    | succ m ih => intro v hv; rw [pow_succ, Module.End.mul_apply]; exact ih _ (h2 m v hv)
  refine LinearMap.ext fun v => ?_
  rw [h1, map_pow]
  refine h3 N v ?_
  rw [Set.eq_univ_of_forall (s := {j | r j < N}) hN, Set.image_univ, b.span_eq]
  trivial

end ModularBranching
