import HeckeTemperleyLieb.HeckeRegularRep

/-!
# QOU.SchurWeyl.HeckeGS — the Gröbner–Shirshov normal words of `H_{m+1}(q)` are a basis

Bean `qou-z2lc`. `prop:shell-closure-normal-form` uses one fact about the type-A
Iwahori–Hecke algebra: with respect to the Gröbner–Shirshov basis of Kang, Lee, Lee and Oh
(quadratic relation, far commutation, and the family `T_{i+1,j}T_{i+1} − T_i T_{i+1,j}`),
the irreducible ("normal") words form a basis, and there are `n!` of them. This file proves
that over **any commutative ring** `K` and any `q, qi`, in the skein convention
`σ² = (q − qi)σ + q·qi` of `QOU.SchurWeyl.Hecke` (at `qi = q⁻¹`: `σ² = (q − q⁻¹)σ + 1`).

## Words and leading words

Letter `i` stands for `σ_i` (`i < m`, the algebra `H_{m+1}(q)`). The leading words are

* `[a, a]` (quadratic), `[a, b]` with `b + 1 < a` (far commutation),
* `x :: v ++ [x]` where `x :: v = [i+1, i, …, j]` is a run descending by one (`IsLead`).

A word is normal (`IsNormal`) if none of its factors is a leading word. The rules hold in the
algebra (`rule_quadratic`, `rule_far`, `rule_run`).

## Normal words are the coset words

`HeckeCoset.cosetWord m p` is the word of the standard monomial
`T_{1,j_1} T_{2,j_2} ⋯ T_{m,j_m}` (each `T_{k,j}` a descending run headed by `k`).

* Coset words are normal (`isNormalWord_cosetWord`): the bottom part has letters `< m`, the
  top run is a descending chain, and every leading word has its first letter as its maximum,
  so no leading word can straddle the two parts (`isNormal_append`).
* Normal words are coset words (`exists_cosetWord_of_isNormalWord`): in a normal word, after
  the first occurrence of the top letter `m` the word can only keep descending by one
  (`run_extends`: a stay is a square, a drop by two is a far commutation, a rise to `c` inside
  the run closes a leading word `c, c−1, …, ℓ, c`); the part before it is normal of rank `m−1`.

So normal words ↔ coset indices ↔ `S_{m+1}` (`normalPermEquiv`), `(m+1)!` of them
(`card_normalWord`), and the `T_w` basis `stdBasisAny` (regular representation, any ring)
reindexes to the normal-word basis `gsBasis`. Every element has a unique normal form
(`existsUnique_normalForm`). Bundled: `normalWords_basis_card`.

This is the "irreducible words are a linear basis" side of the composition–diamond lemma; the
confluence side (every composition resolves) is `heckeCompleted_isGrobnerShirshovBasis` in
`QOU/GrobnerShirshov/HeckeCompletion.lean` (over `ℝ`, for the same three families).

## Base ring (§7c)

Generic `[CommRing K]`, no hypotheses on `q, qi`. Nothing archimedean.

LaTeX label: `prop:shell-closure-normal-form`

-- Ref: [kangleeleeoh2002] https://doi.org/10.1016/S0021-8693(02)00071-6 (§4, Prop. 4.3)
-/

namespace QOU.SchurWeyl.HeckeGS

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset Equiv

/-! ## Words as lists of natural numbers -/

/-- The "descends by one" step relation `a = b + 1`. -/
def Step (a b : ℕ) : Prop := a = b + 1

/-- The descending run `[t, t−1, …, t−k+1]` of `k` letters. -/
def dnat : ℕ → ℕ → List ℕ
  | _, 0 => []
  | t, (k + 1) => t :: dnat (t - 1) k

theorem dnat_length : ∀ (t k : ℕ), (dnat t k).length = k
  | _, 0 => rfl
  | t, (k + 1) => by simp [dnat, dnat_length (t - 1) k]

theorem dnat_succ_snoc : ∀ (t k : ℕ), dnat t (k + 1) = dnat t k ++ [t - k]
  | t, 0 => by simp [dnat]
  | t, (k + 1) => by
      show t :: dnat (t - 1) (k + 1) = (t :: dnat (t - 1) k) ++ [t - (k + 1)]
      rw [dnat_succ_snoc (t - 1) k, List.cons_append, Nat.sub_sub, Nat.add_comm 1 k]

theorem dnat_add : ∀ (t i j : ℕ), dnat t (i + j) = dnat t i ++ dnat (t - i) j
  | t, 0, j => by simp [dnat]
  | t, (i + 1), j => by
      rw [show i + 1 + j = (i + j) + 1 by omega]
      show t :: dnat (t - 1) (i + j) = (t :: dnat (t - 1) i) ++ dnat (t - (i + 1)) j
      rw [dnat_add (t - 1) i j, List.cons_append, Nat.sub_sub, Nat.add_comm 1 i]

theorem le_of_mem_dnat : ∀ {t k y : ℕ}, y ∈ dnat t k → y ≤ t
  | _, 0, _, h => by simp [dnat] at h
  | t, (k + 1), y, h => by
      rw [dnat, List.mem_cons] at h
      rcases h with rfl | h
      · exact le_rfl
      · exact (le_of_mem_dnat h).trans (Nat.sub_le _ _)

theorem isChain_dnat : ∀ {t k : ℕ}, k ≤ t + 1 → (dnat t k).IsChain Step
  | _, 0, _ => by simp [dnat]
  | _, 1, _ => by simp [dnat]
  | t, (k + 2), h => by
      have ih : List.IsChain Step ((t - 1) :: dnat (t - 1 - 1) k) :=
        isChain_dnat (t := t - 1) (k := k + 1) (by omega)
      show List.IsChain Step (t :: (t - 1) :: dnat (t - 1 - 1) k)
      rw [List.isChain_cons_cons]
      exact ⟨by unfold Step; omega, ih⟩

/-- In a descending chain every later letter is strictly below the head. -/
theorem lt_of_isChain_cons : ∀ {x : ℕ} {v : List ℕ}, (x :: v).IsChain Step → ∀ y ∈ v, y < x
  | _, [], _, y, hy => by simp at hy
  | x, (z :: v), h, y, hy => by
      rw [List.isChain_cons_cons] at h
      obtain ⟨hxz, h⟩ := h
      unfold Step at hxz
      rw [List.mem_cons] at hy
      rcases hy with rfl | hy
      · omega
      · have := lt_of_isChain_cons h y hy; omega

/-- A descending chain starting at `t` is the run `dnat t _`. -/
theorem eq_dnat_of_isChain : ∀ {t : ℕ} {l : List ℕ}, (t :: l).IsChain Step →
    t :: l = dnat t (l.length + 1) ∧ l.length ≤ t
  | t, [], _ => by simp [dnat]
  | t, (c :: l), h => by
      rw [List.isChain_cons_cons] at h
      obtain ⟨htc, h⟩ := h
      unfold Step at htc
      obtain ⟨ih1, ih2⟩ := eq_dnat_of_isChain h
      refine ⟨?_, by simp; omega⟩
      rw [show (c :: l).length + 1 = (l.length + 1) + 1 by simp, dnat,
        show t - 1 = c by omega, ← ih1]

/-! ## Leading words of the Kang–Lee–Lee–Oh Gröbner–Shirshov basis

With the generators `σ_0 < σ_1 < ⋯` (letter `i` for `σ_i`) and the degree-lexicographic order,
the leading words of the three relation families are

* `[a, a]`                 — the quadratic relation `σ_a² = (q − qi)σ_a + q·qi`;
* `[a, b]` with `b + 1 < a` — far commutation `σ_a σ_b = σ_b σ_a`;
* `x :: v ++ [x]` where `x :: v = [i+1, i, …, j]` (`j ≤ i`) — the family
  `T_{i+1,j} T_{i+1} = T_i T_{i+1,j}`.
-/

/-- `u` is the leading word of one of the relations of the Gröbner–Shirshov basis. -/
def IsLead (u : List ℕ) : Prop :=
  (∃ a, u = [a, a]) ∨ (∃ a b, u = [a, b] ∧ b + 1 < a) ∨
    (∃ x v, u = x :: v ++ [x] ∧ v ≠ [] ∧ (x :: v).IsChain Step)

/-- A word is **normal** (irreducible) if no factor of it is a leading word. -/
def IsNormal (w : List ℕ) : Prop := ∀ u, u <:+: w → ¬ IsLead u

theorem IsNormal.infix {u w : List ℕ} (hw : IsNormal w) (h : u <:+: w) : IsNormal u :=
  fun u' hu' => hw u' (hu'.trans h)

/-- Every letter of a leading word is at most its first letter. -/
theorem le_head_of_isLead {x : ℕ} {u : List ℕ} (h : IsLead (x :: u)) : ∀ y ∈ u, y ≤ x := by
  rcases h with ⟨a, ha⟩ | ⟨a, b, ha, hab⟩ | ⟨z, v, hv, -, hc⟩
  · simp only [List.cons.injEq] at ha
    obtain ⟨rfl, rfl⟩ := ha
    simp
  · simp only [List.cons.injEq] at ha
    obtain ⟨rfl, rfl⟩ := ha
    intro y hy; simp at hy; omega
  · simp only [List.cons_append, List.cons.injEq] at hv
    obtain ⟨rfl, rfl⟩ := hv
    intro y hy
    rw [List.mem_append, List.mem_singleton] at hy
    rcases hy with hy | rfl
    · exact (lt_of_isChain_cons hc y hy).le
    · exact le_rfl

/-- A descending chain contains no leading word. -/
theorem not_isLead_of_isChain {u : List ℕ} (hu : u.IsChain Step) : ¬ IsLead u := by
  rintro (⟨a, rfl⟩ | ⟨a, b, rfl, hab⟩ | ⟨x, v, rfl, -, -⟩)
  · simp [List.isChain_cons_cons, Step] at hu
  · simp [List.isChain_cons_cons, Step] at hu; omega
  · have := lt_of_isChain_cons (x := x) (v := v ++ [x]) (by simpa using hu) x (by simp)
    omega

theorem isNormal_of_isChain {u : List ℕ} (hu : u.IsChain Step) : IsNormal u :=
  fun _ h => not_isLead_of_isChain (hu.infix h)

/-- Gluing a normal word with letters `< m` to a descending run headed by `m`. -/
theorem isNormal_append {A B : List ℕ} {m : ℕ} (hA : IsNormal A) (hAm : ∀ y ∈ A, y < m)
    (hB : B.IsChain Step) (hBh : ∀ y ∈ B.head?, y = m) : IsNormal (A ++ B) := by
  rintro u ⟨s, t, h⟩ hu
  rw [List.append_assoc] at h
  rcases List.append_eq_append_iff.1 h with ⟨a', hA', hut⟩ | ⟨c', -, hB'⟩
  · rcases List.append_eq_append_iff.1 hut with ⟨a'', ha', -⟩ | ⟨c'', hu', hBc⟩
    · exact hA u ⟨s, a'', by rw [hA', ha']; simp⟩ hu
    · -- `u = a' ++ c''`, `a'` a suffix of `A`, `c''` a prefix of `B`
      clear hut
      rcases a' with _ | ⟨y, a'⟩
      · simp only [List.nil_append] at hu'
        exact not_isLead_of_isChain (hB.infix ⟨[], t, by rw [hBc, hu']; simp⟩) hu
      rcases c'' with _ | ⟨z, c''⟩
      · simp only [List.append_nil] at hu'
        exact hA u ⟨s, [], by rw [hA', hu']; simp⟩ hu
      have hz : z = m := hBh z (by rw [hBc]; simp)
      have hy : y < m := hAm y (by rw [hA']; simp)
      rw [hu'] at hu
      have := le_head_of_isLead (by simpa using hu) z (by simp)
      omega
  · exact not_isLead_of_isChain (hB.infix ⟨c', t, by rw [hB']; simp⟩) hu

/-- **The run lemma.** In a normal word whose letters are `≤ h`, a descending run headed by
`h` can only continue by descending: the whole tail is part of the run. -/
theorem run_extends (h : ℕ) : ∀ (b : List ℕ) (k : ℕ), IsNormal (dnat h k ++ b) → 1 ≤ k →
    k ≤ h + 1 → (∀ y ∈ b, y ≤ h) →
    dnat h k ++ b = dnat h (k + b.length) ∧ k + b.length ≤ h + 1
  | [], k, _, _, hk2, _ => by simp [hk2]
  | (c :: b), k, hN, hk1, hk2, hb => by
      -- `ℓ = h − (k − 1)` is the last letter of the run
      have hsplit : dnat h k = dnat h (k - 1) ++ [h - (k - 1)] := by
        have := dnat_succ_snoc h (k - 1); rwa [Nat.sub_add_cancel hk1] at this
      have hpair : ¬ IsLead [h - (k - 1), c] := hN _ ⟨dnat h (k - 1), b, by rw [hsplit]; simp⟩
      have hc_ne : c ≠ h - (k - 1) := fun hc => hpair (Or.inl ⟨c, by rw [hc]⟩)
      have hc_ge : ¬ c + 1 < h - (k - 1) := fun hc => hpair (Or.inr (Or.inl ⟨_, _, rfl, hc⟩))
      have hch : c ≤ h := hb c (by simp)
      -- `c` cannot lie strictly above the end of the run
      have hc_le : ¬ h - (k - 1) < c := by
        intro hlt
        set i := h - c with hi
        set n := k - i with hn
        have hn2 : 2 ≤ n := by omega
        have hrun : dnat h k = dnat h i ++ dnat c n := by
          rw [show k = i + n by omega, dnat_add, show h - i = c by omega]
        have hcn : dnat c n = c :: dnat (c - 1) (n - 1) := by
          rw [show n = (n - 1) + 1 by omega, dnat]; simp
        apply hN (c :: dnat (c - 1) (n - 1) ++ [c]) ⟨dnat h i, b, by rw [hrun, hcn]; simp⟩
        refine Or.inr (Or.inr ⟨c, dnat (c - 1) (n - 1), rfl, ?_, ?_⟩)
        · rw [← List.length_pos_iff_ne_nil, dnat_length]; omega
        · rw [← hcn]; exact isChain_dnat (by omega)
      have hstep : c + 1 = h - (k - 1) := by omega
      have hk : k ≤ h := by omega
      have hsnoc : dnat h k ++ [c] = dnat h (k + 1) := by
        rw [dnat_succ_snoc]; congr 2; omega
      have hN' : IsNormal (dnat h (k + 1) ++ b) := by
        rw [← hsnoc]; simpa using hN
      obtain ⟨e1, e2⟩ := run_extends h b (k + 1) hN' (by omega) (by omega)
        (fun y hy => hb y (by simp [hy]))
      refine ⟨?_, by simp; omega⟩
      rw [show k + (c :: b).length = k + 1 + b.length by simp; omega, ← e1, ← hsnoc]
      simp


/-! ## Normal words over `Fin m` are exactly the coset words -/

/-- A word in the generators `σ_0, …, σ_{m−1}` of `H_{m+1}(q)` is normal if its letter list is. -/
def IsNormalWord {m : ℕ} (w : List (Fin m)) : Prop := IsNormal (w.map Fin.val)

theorem descWord_val (m : ℕ) : ∀ j, j ≤ m + 1 → (descWord m j).map Fin.val = dnat m j
  | 0, _ => rfl
  | (j + 1), hj => by
      rw [descWord, List.map_append, descWord_val m j (by omega), dnat_succ_snoc]
      rfl

/-- Every coset word is normal. -/
theorem isNormalWord_cosetWord : ∀ (m : ℕ) (p : cosetIndex m), IsNormalWord (cosetWord m p)
  | 0, _ => fun _ _ h => by
      simp only [cosetWord, List.map_nil, List.infix_nil] at *
      subst_vars
      rcases h with ⟨a, ha⟩ | ⟨a, b, ha, -⟩ | ⟨x, v, ha, -, -⟩ <;> simp at ha
  | (m + 1), p => by
      unfold IsNormalWord
      rw [cosetWord, List.map_append, List.map_map,
        descWord_val m p.2.val (by have := p.2.isLt; omega)]
      have hA := isNormalWord_cosetWord m p.1
      unfold IsNormalWord at hA
      refine isNormal_append (m := m) (by simpa [Function.comp_def] using hA) ?_
        (isChain_dnat (by have := p.2.isLt; omega)) ?_
      · intro y hy
        simp only [List.mem_map, Function.comp_apply, Fin.coe_castSucc] at hy
        obtain ⟨x, -, rfl⟩ := hy
        exact x.isLt
      · intro y hy
        rcases hj : p.2.val with _ | j
        · rw [hj] at hy; simp [dnat] at hy
        · rw [hj] at hy; simp [dnat] at hy; omega

/-- Split at the first occurrence of a letter. -/
theorem exists_split_first {α : Type*} [DecidableEq α] (x : α) :
    ∀ w : List α, x ∈ w → ∃ a b, w = a ++ x :: b ∧ x ∉ a
  | [], h => by simp at h
  | (y :: w), h => by
      by_cases hy : y = x
      · exact ⟨[], w, by simp [hy], by simp⟩
      · obtain ⟨a, b, rfl, ha⟩ := exists_split_first x w (by simpa [Ne.symm hy] using h)
        exact ⟨y :: a, b, rfl, by simp [Ne.symm hy, ha]⟩

/-- Every normal word is a coset word. -/
theorem exists_cosetWord_of_isNormalWord :
    ∀ (m : ℕ) (w : List (Fin m)), IsNormalWord w → ∃ p, cosetWord m p = w
  | 0, [], _ => ⟨(), rfl⟩
  | 0, (i :: _), _ => i.elim0
  | (m + 1), w, hw => by
      -- split `w = a ++ c` with no top letter in `a` and `c` empty or a run headed by the top letter
      obtain ⟨a, c, rfl, ha, hc, hcl⟩ : ∃ a c : List (Fin (m + 1)), w = a ++ c ∧
          Fin.last m ∉ a ∧ c.map Fin.val = dnat m c.length ∧ c.length ≤ m + 1 := by
        by_cases hl : Fin.last m ∈ w
        · obtain ⟨a, b, rfl, ha⟩ := exists_split_first _ w hl
          refine ⟨a, Fin.last m :: b, rfl, ha, ?_⟩
          have hN : IsNormal (dnat m 1 ++ b.map Fin.val) := by
            refine IsNormal.infix hw ⟨a.map Fin.val, [], ?_⟩
            simp [dnat]
          obtain ⟨e1, e2⟩ := run_extends m (b.map Fin.val) 1 hN le_rfl (by omega)
            (fun y hy => by
              simp only [List.mem_map] at hy
              obtain ⟨x, -, rfl⟩ := hy
              exact Nat.lt_succ_iff.mp x.isLt)
          refine ⟨?_, by simp at e2 ⊢; omega⟩
          simp only [List.length_map] at e1 e2
          rw [List.map_cons, Fin.val_last, List.length_cons, Nat.add_comm b.length 1, ← e1]
          simp [dnat]
        · exact ⟨w, [], by simp, hl, by simp [dnat], by simp⟩
      -- the bottom part is a coset word of rank `m`
      have hlt : ∀ x ∈ a, x ≠ Fin.last m := fun x hx h => ha (h ▸ hx)
      set a' : List (Fin m) := a.pmap (fun x hx => x.castPred hx) hlt with ha'
      have hmap : a'.map Fin.castSucc = a := by
        rw [ha', List.map_pmap]
        simp
      have hNa : IsNormalWord a' := by
        unfold IsNormalWord
        have : a'.map Fin.val = a.map Fin.val := by
          rw [← hmap, List.map_map]; rfl
        rw [this]
        exact IsNormal.infix hw ⟨[], c.map Fin.val, by simp⟩
      obtain ⟨p', hp'⟩ := exists_cosetWord_of_isNormalWord m a' hNa
      refine ⟨(p', ⟨c.length, by omega⟩), ?_⟩
      change (cosetWord m p').map Fin.castSucc ++ descWord m c.length = _; rw [hp', hmap]
      congr 1
      apply List.map_injective_iff.mpr Fin.val_injective
      rw [descWord_val m _ hcl, hc]

/-- Coset words are pairwise distinct: they multiply out to distinct permutations. -/
theorem cosetWord_injective (m : ℕ) : Function.Injective (cosetWord m) := by
  intro p p' h
  apply permOf_injective m
  rw [permOf_eq_prod_word, permOf_eq_prod_word, h]

/-- The normal words of rank `m` (generators `σ_0, …, σ_{m−1}`, the algebra `H_{m+1}(q)`). -/
def NormalWord (m : ℕ) : Type := {w : List (Fin m) // IsNormalWord w}

/-- **Normal words ↔ coset indices** (Kang–Lee–Lee–Oh standard monomials). -/
noncomputable def cosetNormalEquiv (m : ℕ) : cosetIndex m ≃ NormalWord m :=
  Equiv.ofBijective (fun p => ⟨cosetWord m p, isNormalWord_cosetWord m p⟩)
    ⟨fun p p' h => cosetWord_injective m (congrArg Subtype.val h),
     fun w => by
       obtain ⟨p, hp⟩ := exists_cosetWord_of_isNormalWord m w.1 w.2
       exact ⟨p, Subtype.ext hp⟩⟩

/-- **Normal words ↔ permutations**: a normal word is sent to its product in `S_{m+1}`. -/
noncomputable def normalPermEquiv (m : ℕ) : NormalWord m ≃ Perm (Fin (m + 1)) :=
  (cosetNormalEquiv m).symm.trans (permOfEquiv m)

theorem normalPermEquiv_apply (m : ℕ) (w : NormalWord m) :
    normalPermEquiv m w = (w.1.map adjT).prod := by
  obtain ⟨p, rfl⟩ := (cosetNormalEquiv m).surjective w
  simp only [normalPermEquiv, Equiv.trans_apply, Equiv.symm_apply_apply]
  exact permOf_eq_prod_word m p

noncomputable instance instFintypeNormalWord (m : ℕ) : Fintype (NormalWord m) :=
  Fintype.ofEquiv _ (normalPermEquiv m).symm

/-- **There are exactly `(m+1)!` normal words.** -/
theorem card_normalWord (m : ℕ) : Nat.card (NormalWord m) = (m + 1).factorial := by
  rw [Nat.card_congr (normalPermEquiv m), Nat.card_eq_fintype_card, Fintype.card_perm,
    Fintype.card_fin]

/-! ## The normal words are a basis of `H_{m+1}(q)` over any commutative ring -/

variable {K : Type*} [CommRing K] (q qi : K)

/-- The image of a word in `H_{m+1}(q)`. -/
noncomputable def wordElt {m : ℕ} (w : List (Fin m)) : Hecke K q qi m :=
  (w.map (σ K q qi m)).prod

/-- **The Gröbner–Shirshov normal-word basis** of `H_{m+1}(q)`, over any commutative ring
`K` and any `q, qi`. -/
noncomputable def gsBasis (m : ℕ) : Module.Basis (NormalWord m) K (Hecke K q qi m) :=
  (stdBasisAny q qi m).reindex (normalPermEquiv m).symm

theorem gsBasis_apply (m : ℕ) (w : NormalWord m) : gsBasis q qi m w = wordElt q qi w.1 := by
  obtain ⟨p, rfl⟩ := (cosetNormalEquiv m).surjective w
  simp only [gsBasis, Module.Basis.reindex_apply, Equiv.symm_symm, stdBasisAny_apply, stdElt,
    normalPermEquiv, Equiv.trans_apply, Equiv.symm_apply_apply]
  rw [cosetFam_eq_prod_word]
  rfl

/-- **Unique normal form.** Every element of `H_{m+1}(q)` is a combination of normal words
in exactly one way. -/
theorem existsUnique_normalForm (m : ℕ) (x : Hecke K q qi m) :
    ∃! c : NormalWord m →₀ K,
      Finsupp.linearCombination K (fun w : NormalWord m => wordElt q qi w.1) c = x := by
  have hb : (fun w : NormalWord m => wordElt q qi w.1) = ⇑(gsBasis q qi m) := by
    funext w; rw [gsBasis_apply]
  rw [hb]
  refine ⟨(gsBasis q qi m).repr x, (gsBasis q qi m).linearCombination_repr x, ?_⟩
  rintro c rfl
  exact ((gsBasis q qi m).repr_linearCombination c).symm


/-! ## The rewriting rules hold in `H_{m+1}(q)`

Each leading word equals, in the algebra, the right-hand side of its rule. -/

theorem wordElt_append {m : ℕ} (u v : List (Fin m)) :
    wordElt q qi (u ++ v) = wordElt q qi u * wordElt q qi v := by
  simp [wordElt, List.map_append, List.prod_append]

/-- Quadratic rule: `σ_a σ_a ⟶ (q − qi) σ_a + q·qi`. -/
theorem rule_quadratic {m : ℕ} (a : Fin m) :
    wordElt q qi [a, a] = (q - qi) • wordElt q qi [a] + (q * qi) • wordElt q qi [] := by
  simpa [wordElt] using σ_quadratic K q qi m a

/-- Far-commutation rule: `σ_a σ_b ⟶ σ_b σ_a` for `b + 1 < a`. -/
theorem rule_far {m : ℕ} (a b : Fin m) (h : (b : ℕ) + 1 < a) :
    wordElt q qi [a, b] = wordElt q qi [b, a] := by
  simpa [wordElt] using σ_commute K q qi m a b (by omega)

theorem prod_comm_σ {m : ℕ} (x : Fin m) :
    ∀ r : List (Fin m), (∀ z ∈ r, (z : ℕ) + 2 ≤ x) →
      wordElt q qi r * σ K q qi m x = σ K q qi m x * wordElt q qi r
  | [], _ => by simp [wordElt]
  | (z :: r), h => by
      have ih := prod_comm_σ x r (fun z' hz' => h z' (by simp [hz']))
      have hz := σ_commute K q qi m x z (h z (by simp))
      simp only [wordElt, List.map_cons, List.prod_cons] at ih ⊢
      rw [mul_assoc, ih, ← mul_assoc, ← hz, mul_assoc]

/-- The third rule, `T_{i+1,j} T_{i+1} ⟶ T_i T_{i+1,j}`: for a descending run
`w = [i+1, i, …, j]`, `w · σ_{i+1} = σ_i · w` in `H_{m+1}(q)`. -/
theorem rule_run {m : ℕ} (x y : Fin m) (r : List (Fin m)) (hxy : (x : ℕ) = y + 1)
    (hr : ∀ z ∈ r, (z : ℕ) < y) :
    wordElt q qi (x :: y :: r ++ [x]) = σ K q qi m y * wordElt q qi (x :: y :: r) := by
  have hc := prod_comm_σ q qi x r (fun z hz => by have := hr z hz; omega)
  have hb := σ_braid K q qi m y (by omega)
  have hx : (⟨(y : ℕ) + 1, by omega⟩ : Fin m) = x := Fin.ext hxy.symm
  rw [hx] at hb
  rw [wordElt_append]
  simp only [wordElt, List.map_cons, List.prod_cons, List.map_nil, List.prod_nil,
    mul_one] at hc ⊢
  rw [mul_assoc, mul_assoc, hc, ← mul_assoc, ← mul_assoc, ← mul_assoc, ← hb]
  simp only [mul_assoc]

/-- The third rule in the form of `IsLead`: a leading word `x :: v ++ [x]` of the third
family is a descending run `[i+1, i, …]` followed by `i+1`. -/
theorem rule_run_of_isChain {m : ℕ} (x : Fin m) (v : List (Fin m)) (hv : v ≠ [])
    (hc : ((x :: v).map Fin.val).IsChain Step) :
    ∃ y : Fin m, (x : ℕ) = y + 1 ∧
      wordElt q qi (x :: v ++ [x]) = σ K q qi m y * wordElt q qi (x :: v) := by
  obtain ⟨y, r, rfl⟩ := List.exists_cons_of_ne_nil hv
  have hxy : (x : ℕ) = y + 1 := by
    simp only [List.map_cons, List.isChain_cons_cons] at hc; exact hc.1
  refine ⟨y, hxy, rule_run q qi x y r hxy ?_⟩
  intro z hz
  simp only [List.map_cons] at hc
  rw [List.isChain_cons_cons] at hc
  exact lt_of_isChain_cons hc.2 z (List.mem_map_of_mem hz)


/-! ## The statement used by `prop:shell-closure-normal-form` -/

/-- **Kang–Lee–Lee–Oh standard monomials, over any commutative ring.** For the rewriting
system whose leading words are `σ_aσ_a`, `σ_aσ_b` (`b + 1 < a`) and
`σ_{i+1}σ_i⋯σ_jσ_{i+1}` (`j ≤ i`):

1. the normal words (no factor is a leading word) are exactly `(m+1)!` in number, and
   multiplying out in `S_{m+1}` is a bijection onto the permutations;
2. every element of `H_{m+1}(q)` is a `K`-combination of normal words in exactly one way;
3. so every normal form has at most `(m+1)!` terms. -/
theorem normalWords_basis_card (m : ℕ) :
    Nat.card (NormalWord m) = (m + 1).factorial ∧
    Function.Bijective (fun w : NormalWord m => (w.1.map adjT).prod) ∧
    (∀ x : Hecke K q qi m, ∃! c : NormalWord m →₀ K,
      Finsupp.linearCombination K (fun w : NormalWord m => wordElt q qi w.1) c = x) ∧
    (∀ x : Hecke K q qi m, ((gsBasis q qi m).repr x).support.card ≤ (m + 1).factorial) := by
  refine ⟨card_normalWord m, ?_, existsUnique_normalForm q qi m, fun x => ?_⟩
  · have : (fun w : NormalWord m => (w.1.map adjT).prod) = normalPermEquiv m := by
      funext w; rw [normalPermEquiv_apply]
    rw [this]; exact (normalPermEquiv m).bijective
  · calc ((gsBasis q qi m).repr x).support.card ≤ Fintype.card (NormalWord m) :=
          Finset.card_le_univ _
      _ = (m + 1).factorial := by rw [← Nat.card_eq_fintype_card, card_normalWord]

end QOU.SchurWeyl.HeckeGS
