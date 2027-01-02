/-
Copyright (c) 2026 QOU contributors.
-/
import BraidKnotOctonion.QSchurUpperBound
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Data.Sym.Card

/-!
# The standard basis of the q-Schur algebra, over any commutative ring

Let `R` be a commutative ring, `q · qi = 1`, `V = R^d`, and let `T_a` be Jimbo's braiding of the
strands `a, a + 1` on `V^{⊗(m+1)}` (`strandBraid`). `QSchurUpperBound` shows that an operator `X`
that commutes with every `T_a` is determined by its entries `X c u`, `u` weakly increasing and `c`
weakly decreasing on the blocks of `u`. Here we prove that **these entries can be prescribed
freely**. So the commuting operators form a free module, with the basis dual to these entries.

* `exists_family`: in a module with operators `S_a` that satisfy the braid relations, a vector `v`
  for each sorted word, with `S_a v = p v` when the word is constant at `a`, extends to a family
  `x_b` over all words with `x_{b s_a} = S_a x_b` at every ascent. This is the universal property
  of the permutation modules of the Hecke algebra.
* `blockVec`: the `q`-eigenvectors of the `T_a` inside the blocks of `u`.
* `exists_commuting`, `entries_surjective`: a commuting operator with prescribed entries.
* `qSchur_standard_basis` (`standardBasis`, `card_idx`): the basis, and the rank
  `C(d² + m, m + 1)`; `standardBasis_map`: it is compatible with every change of the ring.

No quantum integer has to be a unit, or even nonzero.

-- Ref: R. Dipper, G. James, *Representations of Hecke algebras of general linear groups*, Proc. LMS
-- 52 (1986) 20–52, Theorem 3.4; *The q-Schur algebra*, Proc. LMS 59 (1989) 23–50; *q-tensor space
-- and q-Weyl modules*, Trans. AMS 327 (1991) 251–282, Theorem 1.4: the standard basis.
-/

namespace QOU.SchurWeyl.QSchurStandardBasis

open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QSchurUpperBound

/-! ### Words and adjacent swaps -/

section Words

variable {d m : ℕ}

theorem swapAt_apply (a : Fin m) (b : Fin (m + 1) → Fin d) (k : Fin (m + 1)) :
    swapAt a b k = if k = a.castSucc then b a.succ else if k = a.succ then b a.castSucc
      else b k := by
  split_ifs with h1 h2
  · rw [h1, swapAt_castSucc]
  · rw [h2, swapAt_succ]
  · exact swapAt_of_ne a b h1 h2

/-- Far swaps commute. -/
theorem swapAt_comm {a a' : Fin m} (h : (a : ℕ) + 1 < a') (b : Fin (m + 1) → Fin d) :
    swapAt a (swapAt a' b) = swapAt a' (swapAt a b) := by
  funext k
  have h1 : a.castSucc ≠ a'.castSucc := by simp [Fin.ext_iff]; omega
  have h2 : a.castSucc ≠ a'.succ := by simp [Fin.ext_iff]; omega
  have h3 : a.succ ≠ a'.castSucc := by simp [Fin.ext_iff]; omega
  have h4 : a.succ ≠ a'.succ := by simp [Fin.ext_iff]; omega
  simp only [swapAt_apply]
  by_cases e1 : k = a.castSucc
  · subst e1; simp [h1, h2, h3, h4]
  by_cases e2 : k = a.succ
  · subst e2; simp [h1, h2, h3, h4, (castSucc_ne_succ a).symm]
  by_cases e3 : k = a'.castSucc
  · subst e3; simp [h1.symm, h2.symm, h3.symm, h4.symm]
  by_cases e4 : k = a'.succ
  · subst e4; simp [h1.symm, h2.symm, h3.symm, h4.symm, (castSucc_ne_succ a').symm]
  simp [e1, e2, e3, e4]

/-- Three consecutive positions: `a'` is the strand after `a`. -/
theorem swapAt_three {a a' : Fin m} (h : a'.castSucc = a.succ) (b : Fin (m + 1) → Fin d) :
    swapAt a b a'.succ = b a'.succ ∧ swapAt a b a'.castSucc = b a.castSucc ∧
      swapAt a' b a.castSucc = b a.castSucc ∧ swapAt a' b a.succ = b a'.succ := by
  have hv : (a' : ℕ) = a + 1 := by simpa [Fin.ext_iff] using h
  have h2 : a'.succ ≠ a.castSucc := by simp [Fin.ext_iff]; omega
  have h3 : a'.succ ≠ a.succ := by simp [Fin.ext_iff]; omega
  have h4 : a.castSucc ≠ a'.castSucc := by simp [Fin.ext_iff]; omega
  refine ⟨swapAt_of_ne a b h2 h3, ?_, swapAt_of_ne a' b h4 h2.symm, ?_⟩
  · rw [h, swapAt_succ]
  · rw [← h, swapAt_castSucc]

theorem swapAt_braid {a a' : Fin m} (h : a'.castSucc = a.succ) (b : Fin (m + 1) → Fin d) :
    swapAt a (swapAt a' (swapAt a b)) = swapAt a' (swapAt a (swapAt a' b)) := by
  have hv : (a' : ℕ) = a + 1 := by simpa [Fin.ext_iff] using h
  have h2 : a'.succ ≠ a.castSucc := by simp [Fin.ext_iff]; omega
  have h3 : a'.succ ≠ a.succ := by simp [Fin.ext_iff]; omega
  have h4 : a.castSucc ≠ a.succ := castSucc_ne_succ a
  funext k
  simp only [swapAt_apply, h]
  by_cases e1 : k = a.castSucc
  · subst e1; simp [h2, h2.symm, h3, h3.symm, h4, h4.symm]
  by_cases e2 : k = a.succ
  · subst e2; simp [h2, h2.symm, h3, h3.symm, h4, h4.symm]
  by_cases e3 : k = a'.succ
  · subst e3; simp [h2, h2.symm, h3, h3.symm, h4, h4.symm]
  simp [e1, e2, e3]

theorem monotone_iff (b : Fin (m + 1) → Fin d) :
    Monotone b ↔ ∀ a : Fin m, b a.castSucc ≤ b a.succ := Fin.monotone_iff_le_succ

end Words

/-! ### The universal property of the permutation modules -/

section Family

variable {d m : ℕ} {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The family over all words, built from the sorted words by the operators `S_a`. -/
noncomputable def fam (S : Fin m → Module.End R M) (v : (Fin (m + 1) → Fin d) → M)
    (b : Fin (m + 1) → Fin d) : M :=
  if h : ∃ a : Fin m, b a.succ < b a.castSucc then
    S h.choose (fam S v (swapAt h.choose b))
  else v b
termination_by pot (fun p => m - (p : ℕ)) b
decreasing_by exact pot_bwd_lt _ h.choose_spec

variable {S : Fin m → Module.End R M} {v : (Fin (m + 1) → Fin d) → M} {p : R}

theorem fam_sorted {b : Fin (m + 1) → Fin d} (hb : Monotone b) : fam S v b = v b := by
  rw [fam, dite_eq_right]
  rintro ⟨a, ha⟩
  exact absurd ((monotone_iff b).1 hb a) (not_le.2 ha)

/-- The two properties of the family, proved together by induction on the potential. -/
theorem fam_spec
    (hfar : ∀ a a' : Fin m, (a : ℕ) + 1 < a' → ∀ x, S a (S a' x) = S a' (S a x))
    (hbr : ∀ a a' : Fin m, a'.castSucc = a.succ →
      ∀ x, S a (S a' (S a x)) = S a' (S a (S a' x)))
    (hv : ∀ b, Monotone b → ∀ a : Fin m, b a.castSucc = b a.succ → S a (v b) = p • v b)
    (b : Fin (m + 1) → Fin d) (a : Fin m) :
    (b a.succ < b a.castSucc → fam S v b = S a (fam S v (swapAt a b))) ∧
      (b a.castSucc = b a.succ → S a (fam S v b) = p • fam S v b) := by
  induction hP : pot (fun p => m - (p : ℕ)) b using Nat.strong_induction_on generalizing b a with
  | _ n ih =>
  have ih' : ∀ c : Fin (m + 1) → Fin d,
      pot (fun p => m - (p : ℕ)) c < pot (fun p => m - (p : ℕ)) b → ∀ a : Fin m,
      (c a.succ < c a.castSucc → fam S v c = S a (fam S v (swapAt a c))) ∧
        (c a.castSucc = c a.succ → S a (fam S v c) = p • fam S v c) :=
    fun c hc a => ih _ (hP ▸ hc) c a rfl
  by_cases h : ∃ a : Fin m, b a.succ < b a.castSucc
  swap
  · have hm : Monotone b := (monotone_iff b).2 fun a => not_lt.1 fun ha => h ⟨a, ha⟩
    refine ⟨fun ha => absurd ⟨a, ha⟩ h, fun ha => ?_⟩
    rw [fam_sorted hm]
    exact hv b hm a ha
  obtain ⟨a', ha', hx⟩ : ∃ a' : Fin m, b a'.succ < b a'.castSucc ∧
      fam S v b = S a' (fam S v (swapAt a' b)) :=
    ⟨h.choose, h.choose_spec, by rw [fam, dite_eq_left h]⟩
  have hlt := pot_bwd_lt a' ha'
  have ne : ∀ i j : Fin m, (i : ℕ) + 1 < j → i.castSucc ≠ j.castSucc ∧ i.castSucc ≠ j.succ ∧
      i.succ ≠ j.castSucc ∧ i.succ ≠ j.succ := by
    intro i j hij
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [Fin.ext_iff] <;> omega
  rcases lt_trichotomy (a : ℕ) a' with hlt1 | heq | hgt
  · by_cases hadj : (a : ℕ) + 1 < a'
    · -- far, `a` before `a'`
      obtain ⟨n1, n2, n3, n4⟩ := ne a a' hadj
      have e1 : swapAt a' b a.castSucc = b a.castSucc := swapAt_of_ne _ _ n1 n2
      have e2 : swapAt a' b a.succ = b a.succ := swapAt_of_ne _ _ n3 n4
      constructor
      · intro ha
        have e3 : swapAt a b a'.castSucc = b a'.castSucc := swapAt_of_ne _ _ n1.symm n3.symm
        have e4 : swapAt a b a'.succ = b a'.succ := swapAt_of_ne _ _ n2.symm n4.symm
        rw [hx, (ih' _ hlt a).1 (by rwa [e1, e2]),
          (ih' _ (pot_bwd_lt a ha) a').1 (by rwa [e3, e4]), hfar a a' hadj,
          swapAt_comm hadj]
      · intro ha
        rw [hx, hfar a a' hadj, (ih' _ hlt a).2 (by rwa [e1, e2]), map_smul]
    · -- `a' = a + 1`
      have hc : a'.castSucc = a.succ := by simp [Fin.ext_iff]; omega
      obtain ⟨t1, t2, t3, t4⟩ := swapAt_three hc b
      rw [hc] at ha'
      constructor
      · intro ha
        have l1 := pot_bwd_lt a ha
        have d1 : swapAt a' b a.succ < swapAt a' b a.castSucc := by
          rw [t3, t4]; exact ha'.trans ha
        have d2 : swapAt a b a'.succ < swapAt a b a'.castSucc := by
          rw [t1, t2]; exact ha'.trans ha
        have l2 := pot_bwd_lt a d1
        have l3 := pot_bwd_lt a' d2
        obtain ⟨s1, s2, -, -⟩ := swapAt_three hc (swapAt a' b)
        obtain ⟨-, -, s3, s4⟩ := swapAt_three hc (swapAt a b)
        rw [hx, (ih' _ hlt a).1 d1, (ih' _ l1 a').1 d2,
          (ih' _ (l2.trans hlt) a').1 (by rw [s1, s2, swapAt_succ, t3, hc]; exact ha),
          (ih' _ (l3.trans l1) a).1 (by rw [s3, s4, swapAt_castSucc, t1]; exact ha'),
          hbr a a' hc, swapAt_braid hc]
      · intro ha
        have d1 : swapAt a' b a.succ < swapAt a' b a.castSucc := by rw [t3, t4, ha]; exact ha'
        have l2 := pot_bwd_lt a d1
        obtain ⟨s1, s2, -, -⟩ := swapAt_three hc (swapAt a' b)
        rw [hx, (ih' _ hlt a).1 d1, hbr a a' hc,
          (ih' _ (l2.trans hlt) a').2 (by rw [s1, s2, swapAt_succ, t3, hc]; exact ha), map_smul,
          map_smul]
  · have : a = a' := Fin.ext heq
    subst this
    exact ⟨fun _ => hx, fun h => absurd h (ne_of_gt ha')⟩
  · by_cases hadj : (a' : ℕ) + 1 < a
    · obtain ⟨n1, n2, n3, n4⟩ := ne a' a hadj
      have e1 : swapAt a' b a.castSucc = b a.castSucc := swapAt_of_ne _ _ n1.symm n3.symm
      have e2 : swapAt a' b a.succ = b a.succ := swapAt_of_ne _ _ n2.symm n4.symm
      constructor
      · intro ha
        have e3 : swapAt a b a'.castSucc = b a'.castSucc := swapAt_of_ne _ _ n1 n2
        have e4 : swapAt a b a'.succ = b a'.succ := swapAt_of_ne _ _ n3 n4
        rw [hx, (ih' _ hlt a).1 (by rwa [e1, e2]),
          (ih' _ (pot_bwd_lt a ha) a').1 (by rwa [e3, e4]), hfar a' a hadj,
          swapAt_comm hadj]
      · intro ha
        rw [hx, ← hfar a' a hadj, (ih' _ hlt a).2 (by rwa [e1, e2]), map_smul]
    · -- `a = a' + 1`
      have hc : a.castSucc = a'.succ := by simp [Fin.ext_iff]; omega
      obtain ⟨t1, t2, t3, t4⟩ := swapAt_three hc b
      constructor
      · intro ha
        have ha2 : b a.succ < b a'.succ := by rw [← hc]; exact ha
        have l1 := pot_bwd_lt a ha
        have d1 : swapAt a' b a.succ < swapAt a' b a.castSucc := by
          rw [t1, t2]; exact ha2.trans ha'
        have d2 : swapAt a b a'.succ < swapAt a b a'.castSucc := by
          rw [t3, t4]; exact ha2.trans ha'
        have l2 := pot_bwd_lt a d1
        have l3 := pot_bwd_lt a' d2
        obtain ⟨-, -, s3, s4⟩ := swapAt_three hc (swapAt a' b)
        obtain ⟨s1, s2, -, -⟩ := swapAt_three hc (swapAt a b)
        rw [hx, (ih' _ hlt a).1 d1, (ih' _ l1 a').1 d2,
          (ih' _ (l2.trans hlt) a').1 (by rw [s3, s4, swapAt_castSucc, t1]; exact ha2),
          (ih' _ (l3.trans l1) a).1 (by rw [s1, s2, swapAt_succ, t3, hc]; exact ha'),
          hbr a' a hc, swapAt_braid hc]
      · intro ha
        have ha2 : b a'.succ = b a.succ := by rw [← hc]; exact ha
        have d1 : swapAt a' b a.succ < swapAt a' b a.castSucc := by rw [t1, t2, ← ha2]; exact ha'
        have l2 := pot_bwd_lt a d1
        obtain ⟨-, -, s3, s4⟩ := swapAt_three hc (swapAt a' b)
        rw [hx, (ih' _ hlt a).1 d1, ← hbr a' a hc,
          (ih' _ (l2.trans hlt) a').2 (by rw [s3, s4, swapAt_castSucc, t1]; exact ha2), map_smul,
          map_smul]

/-- **The universal property of the permutation modules.** -/
theorem exists_family
    (hfar : ∀ a a' : Fin m, (a : ℕ) + 1 < a' → ∀ x, S a (S a' x) = S a' (S a x))
    (hbr : ∀ a a' : Fin m, a'.castSucc = a.succ →
      ∀ x, S a (S a' (S a x)) = S a' (S a (S a' x)))
    (hv : ∀ b, Monotone b → ∀ a : Fin m, b a.castSucc = b a.succ → S a (v b) = p • v b) :
    ∃ x : (Fin (m + 1) → Fin d) → M, (∀ b, Monotone b → x b = v b) ∧
      (∀ b (a : Fin m), b a.castSucc < b a.succ → x (swapAt a b) = S a (x b)) ∧
      ∀ b (a : Fin m), b a.castSucc = b a.succ → S a (x b) = p • x b := by
  refine ⟨fam S v, fun b => fam_sorted, fun b a h => ?_, fun b a => (fam_spec hfar hbr hv b a).2⟩
  have := (fam_spec hfar hbr hv (swapAt a b) a).1 (by simpa using h)
  rwa [swapAt_swapAt] at this

end Family

/-! ### Eigenvectors inside the blocks of a sorted word -/

section Block

variable {d m : ℕ} {R : Type*} [CommRing R]

/-- The number of ascending pairs of `c` inside the blocks of `u`. -/
def asc (u c : Fin (m + 1) → Fin d) : ℕ :=
  (Finset.univ.filter fun x : Fin (m + 1) × Fin (m + 1) =>
    x.1 < x.2 ∧ u x.1 = u x.2 ∧ c x.1 < c x.2).card

/-- `c'` is a rearrangement of `c` inside the blocks of `u`. -/
def SameCells (u c c' : Fin (m + 1) → Fin d) : Prop :=
  ∃ σ : Equiv.Perm (Fin (m + 1)), u ∘ σ = u ∧ c' = c ∘ σ

theorem swapAt_eq_self {u : Fin (m + 1) → Fin d} {a : Fin m} (h : u a.castSucc = u a.succ) :
    u ∘ Equiv.swap a.castSucc a.succ = u := by
  funext k
  change swapAt a u k = u k
  rw [swapAt_apply]
  split_ifs with h1 h2
  · rw [h1, h]
  · rw [h2, h]
  · rfl

theorem sameCells_swapAt {u c c' : Fin (m + 1) → Fin d} {a : Fin m}
    (h : u a.castSucc = u a.succ) : SameCells u c (swapAt a c') ↔ SameCells u c c' := by
  have key : ∀ c', SameCells u c c' → SameCells u c (swapAt a c') := by
    rintro _ ⟨σ, h1, rfl⟩
    refine ⟨σ * Equiv.swap a.castSucc a.succ, ?_, rfl⟩
    rw [Equiv.Perm.coe_mul, ← Function.comp_assoc, h1, swapAt_eq_self h]
  exact ⟨fun hc => by simpa using key _ hc, key _⟩

/-- An adjacent swap changes the order of no other pair. -/
theorem swap_lt_iff (a : Fin m) {i j : Fin (m + 1)} (h1 : ¬ (i = a.castSucc ∧ j = a.succ))
    (h2 : ¬ (i = a.succ ∧ j = a.castSucc)) :
    Equiv.swap a.castSucc a.succ i < Equiv.swap a.castSucc a.succ j ↔ i < j := by
  simp only [Equiv.swap_apply_def]
  simp only [Fin.ext_iff, Fin.val_castSucc, Fin.val_succ] at h1 h2 ⊢
  split_ifs <;> simp only [Fin.lt_def, Fin.val_castSucc, Fin.val_succ] <;> omega

theorem asc_swapAt {u c : Fin (m + 1) → Fin d} {a : Fin m} (hu : u a.castSucc = u a.succ)
    (hc : c a.castSucc < c a.succ) : asc u c = asc u (swapAt a c) + 1 := by
  set σ := Equiv.swap a.castSucc a.succ with hσ
  have hus : ∀ k, u (σ k) = u k := fun k => congrFun (swapAt_eq_self hu) k
  set B : Finset (Fin (m + 1) × Fin (m + 1)) := Finset.univ.filter fun x =>
    σ x.1 < σ x.2 ∧ u x.1 = u x.2 ∧ c x.1 < c x.2 with hB
  have e1 : asc u (swapAt a c) = B.card := by
    unfold asc
    refine Finset.card_bij' (fun x _ => (σ x.1, σ x.2)) (fun x _ => (σ x.1, σ x.2)) ?_ ?_ ?_ ?_
    · intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, hB] at hx ⊢
      refine ⟨by simpa [hσ] using hx.1, by rw [hus, hus]; exact hx.2.1, hx.2.2⟩
    · intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, hB] at hx ⊢
      refine ⟨hx.1, by rw [hus, hus]; exact hx.2.1, ?_⟩
      simpa [swapAt, hσ] using hx.2.2
    · intro x _; simp [hσ]
    · intro x _; simp [hσ]
  have hnot : (a.castSucc, a.succ) ∉ B := by
    simp only [hB, Finset.mem_filter, Finset.mem_univ, true_and, not_and]
    intro h
    simp only [hσ, Equiv.swap_apply_left, Equiv.swap_apply_right] at h
    exact absurd h (not_lt.2 (Fin.castSucc_lt_succ).le)
  rw [e1, ← Finset.card_insert_of_notMem hnot]
  unfold asc
  congr 1
  ext ⟨i, j⟩
  simp only [hB, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Prod.mk.injEq]
  by_cases h1 : i = a.castSucc ∧ j = a.succ
  · obtain ⟨rfl, rfl⟩ := h1
    simp [hu, hc, Fin.castSucc_lt_succ]
  by_cases h2 : i = a.succ ∧ j = a.castSucc
  · obtain ⟨rfl, rfl⟩ := h2
    simp [hc.le, not_lt.2 hc.le, (castSucc_ne_succ a).symm]
  rw [swap_lt_iff a h1 h2]
  simp [h1]

instance (u c c' : Fin (m + 1) → Fin d) : Decidable (SameCells u c c') := by
  unfold SameCells; infer_instance

/-- The eigenvector: `q^{asc}` on the rearrangements of `c` inside the blocks of `u`. -/
noncomputable def blockVec (q : R) (u c : Fin (m + 1) → Fin d) : (Fin (m + 1) → Fin d) → R :=
  fun c' => if SameCells u c c' then q ^ asc u c' else 0

/-- Column `b` of `T_a` at a descent. -/
theorem strandBraid_col_desc (q qi : R) (a : Fin m) {b : Fin (m + 1) → Fin d}
    (hb : b a.succ < b a.castSucc) (c : Fin (m + 1) → Fin d) :
    strandBraid (d := d) q qi a c b = if c = swapAt a b then 1 else 0 := by
  by_cases hc : c a.succ < c a.castSucc
  · rw [strandBraid_row_desc q qi a hc]
    by_cases h : b = swapAt a c
    · rw [ite_eq_left h, ite_eq_left (by rw [h, swapAt_swapAt])]
    · rw [ite_eq_right h, ite_eq_right fun h' => h (by rw [h', swapAt_swapAt])]
  · rw [strandBraid_apply, rCheckN_apply]
    have hne : b a.castSucc ≠ b a.succ := ne_of_gt hb
    by_cases hag : ∀ k, k ≠ a.castSucc → k ≠ a.succ → c k = b k
    · rw [ite_eq_left hag]
      have h1 : ¬ (c a.castSucc, c a.succ) = (b a.castSucc, b a.succ) := by
        intro h
        simp only [Prod.ext_iff] at h
        exact hc (by rw [h.1, h.2]; exact hb)
      rw [ite_eq_right h1]
      by_cases h4 : (c a.castSucc, c a.succ) = (b a.succ, b a.castSucc)
      · rw [ite_eq_left h4, ite_eq_left]
        simp only [Prod.ext_iff] at h4
        exact (eq_swapAt_iff a c b).1 ⟨hag, h4.1, h4.2⟩
      · rw [ite_eq_right h4, ite_eq_right]
        rintro rfl
        exact h4 (by simp)
    · rw [ite_eq_right hag, ite_eq_right]
      rintro rfl
      exact hag fun k h1 h2 => swapAt_of_ne a b h1 h2

/-- `T_a` on a vector, entry by entry. -/
theorem strandBraid_mulVec (q qi : R) (a : Fin m) (f : (Fin (m + 1) → Fin d) → R)
    (c : Fin (m + 1) → Fin d) :
    (strandBraid (d := d) q qi a).mulVecLin f c =
      if c a.succ < c a.castSucc then f (swapAt a c)
      else if c a.castSucc = c a.succ then q * f c
      else (q - qi) * f c + f (swapAt a c) := by
  have hsym : ∀ b, strandBraid (d := d) q qi a c b = strandBraid (d := d) q qi a b c := by
    intro b
    have hT := congrFun (congrFun (JimboGL.embedPair_transpose (K := R) a.castSucc a.succ
      (rCheckN (d := d) q qi)) b) c
    rw [JimboGL.rCheckN_transpose] at hT
    exact hT
  have hsum : ∀ b, strandBraid (d := d) q qi a c b * f b
      = f b * strandBraid (d := d) q qi a b c := fun b => by rw [hsym, mul_comm]
  change ∑ b, strandBraid (d := d) q qi a c b * f b = _
  simp only [hsum]
  split_ifs with h1 h2
  · simp [strandBraid_col_desc q qi a h1]
  · simp [strandBraid_col_eq q qi a h2, mul_comm]
  · have h3 : c a.castSucc < c a.succ := lt_of_le_of_ne (not_lt.1 h1) h2
    simp only [strandBraid_col_asc q qi a h3, mul_add, mul_ite, mul_one, mul_zero,
      Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    ring

theorem strandBraid_blockVec {q qi : R} (hqi : q * qi = 1) {u : Fin (m + 1) → Fin d}
    (c : Fin (m + 1) → Fin d) {a : Fin m} (hu : u a.castSucc = u a.succ) :
    (strandBraid (d := d) q qi a).mulVecLin (blockVec q u c) = q • blockVec q u c := by
  funext c'
  rw [strandBraid_mulVec, Pi.smul_apply, smul_eq_mul]
  unfold blockVec
  simp only [sameCells_swapAt hu]
  by_cases hs : SameCells u c c'
  swap
  · simp [hs]
  simp only [ite_eq_left hs]
  split_ifs with h1 h2
  · have := asc_swapAt hu (c := swapAt a c') (by simpa using h1)
    rw [swapAt_swapAt] at this
    rw [this, pow_succ, mul_comm]
  · rfl
  · rw [asc_swapAt hu (lt_of_le_of_ne (not_lt.1 h1) h2), pow_succ]
    linear_combination (-(q ^ asc u (swapAt a c'))) * hqi

/-- The sorted word with its block-decreasing partner, as one monotone map. -/
theorem monotone_pair {u c : Fin (m + 1) → Fin d} (hu : Monotone u) (hc : BlockDec u c) :
    Monotone fun k => toLex (u k, OrderDual.toDual (c k)) := by
  rw [Fin.monotone_iff_le_succ]
  intro a
  rw [Prod.Lex.le_iff]
  rcases (hu (Fin.castSucc_lt_succ (i := a)).le).lt_or_eq with h | h
  · exact Or.inl h
  · exact Or.inr ⟨h, hc a h⟩

/-- Two monotone maps that differ by a permutation are equal. -/
theorem eq_of_monotone_comp {α : Type*} [LinearOrder α] {n : ℕ} {f : Fin n → α}
    {σ : Equiv.Perm (Fin n)} (hf : Monotone f) (hs : Monotone (f ∘ σ)) : f ∘ σ = f := by
  have h1 : Tuple.sort f = Equiv.refl _ := Tuple.sort_eq_refl_iff_monotone.2 hf
  have h2 : Tuple.sort (f ∘ σ) = Equiv.refl _ := Tuple.sort_eq_refl_iff_monotone.2 hs
  have h3 := Tuple.comp_perm_comp_sort_eq_comp_sort (f := f) (σ := σ)
  rw [h1, h2] at h3
  simpa using h3

theorem eq_of_sameCells {u c c' : Fin (m + 1) → Fin d} (hu : Monotone u) (hc : BlockDec u c)
    (hc' : BlockDec u c') (h : SameCells u c c') : c' = c := by
  obtain ⟨σ, h1, rfl⟩ := h
  have hm := monotone_pair hu hc
  have hm' := monotone_pair hu hc'
  have e : (fun k => toLex (u k, OrderDual.toDual ((c ∘ σ) k))) =
      (fun k => toLex (u k, OrderDual.toDual (c k))) ∘ σ := by
    funext k
    have := congrFun h1 k
    simp only [Function.comp_apply] at this ⊢
    rw [this]
  rw [e] at hm'
  have h2 := eq_of_monotone_comp hm hm'
  rw [← e] at h2
  funext k
  have := congrFun h2 k
  simpa using this

theorem asc_eq_zero {u c : Fin (m + 1) → Fin d} (hu : Monotone u) (hc : BlockDec u c) :
    asc u c = 0 := by
  unfold asc
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  rintro ⟨i, j⟩ - ⟨h1, h2, h3⟩
  have := monotone_pair hu hc h1.le
  rw [Prod.Lex.le_iff] at this
  rcases this with h | h
  · exact absurd h2 (ne_of_lt h)
  · exact absurd h3 (not_lt.2 h.2)

theorem blockVec_apply {q : R} {u c c' : Fin (m + 1) → Fin d} (hu : Monotone u)
    (hc : BlockDec u c) (hc' : BlockDec u c') :
    blockVec q u c c' = if c' = c then 1 else 0 := by
  unfold blockVec
  by_cases h : c' = c
  · subst h
    rw [ite_eq_left ⟨Equiv.refl _, rfl, rfl⟩, ite_eq_left rfl, asc_eq_zero hu hc, pow_zero]
  · rw [ite_eq_right fun hs => h (eq_of_sameCells hu hc hc' hs), ite_eq_right h]

end Block

/-! ### The dual operators and the basis -/

section Basis

variable {d m : ℕ} {R : Type*} [CommRing R] {q qi : R}

variable (d q qi) in
/-- The crossing of the strands `a, a + 1`, as an operator on functions of words. -/
noncomputable def crossing (a : Fin m) : Module.End R ((Fin (m + 1) → Fin d) → R) :=
  (strandBraid (d := d) q qi a).mulVecLin

/-- The crossing, entry by entry. -/
theorem crossing_apply (a : Fin m) (f : (Fin (m + 1) → Fin d) → R) (c : Fin (m + 1) → Fin d) :
    crossing d q qi a f c =
      if c a.succ < c a.castSucc then f (swapAt a c)
      else if c a.castSucc = c a.succ then q * f c
      else (q - qi) * f c + f (swapAt a c) := strandBraid_mulVec q qi a f c

/-- The crossing on a basis vector. -/
theorem crossing_single (a : Fin m) (b : Fin (m + 1) → Fin d) :
    crossing d q qi a (Pi.single b 1) =
      if b a.succ < b a.castSucc then Pi.single (swapAt a b) 1
      else if b a.castSucc = b a.succ then q • Pi.single b 1
      else Pi.single (swapAt a b) 1 + (q - qi) • Pi.single b 1 := by
  have h0 : crossing d q qi a (Pi.single b 1) = fun c => strandBraid (d := d) q qi a c b := by
    funext c
    change ∑ b', strandBraid (d := d) q qi a c b' * (Pi.single b (1 : R) : _ → R) b' = _
    simp [Pi.single_apply]
  rw [h0]
  funext c
  split_ifs with h1 h2
  · rw [strandBraid_col_desc q qi a h1, Pi.single_apply]
  · rw [strandBraid_col_eq q qi a h2, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite,
      mul_one, mul_zero]
  · rw [strandBraid_col_asc q qi a (lt_of_le_of_ne (not_lt.1 h1) h2), Pi.add_apply, Pi.smul_apply,
      Pi.single_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]

variable (d q qi) in
/-- The inverse crossing `T_a⁻¹ = T_a − (q − qi)`. -/
noncomputable def invCrossing (a : Fin m) : Module.End R ((Fin (m + 1) → Fin d) → R) :=
  crossing d q qi a - algebraMap R _ (q - qi)

theorem crossing_quad (hqi : q * qi = 1) (a : Fin m) (f : (Fin (m + 1) → Fin d) → R) :
    crossing d q qi a (crossing d q qi a f) = (q - qi) • crossing d q qi a f + f := by
  funext c
  rw [Pi.add_apply, Pi.smul_apply, smul_eq_mul, crossing_apply a (crossing d q qi a f)]
  rcases lt_trichotomy (c a.castSucc) (c a.succ) with h | h | h
  · rw [ite_eq_right (not_lt.2 h.le), ite_eq_right h.ne, crossing_apply a f (swapAt a c),
    swapAt_castSucc,
      swapAt_succ, ite_eq_left h, swapAt_swapAt]
  · rw [ite_eq_right (not_lt.2 h.le), ite_eq_left h, crossing_apply a f c,
    ite_eq_right (not_lt.2 h.le), ite_eq_left h]
    linear_combination f c * hqi
  · rw [ite_eq_left h, crossing_apply a f (swapAt a c), crossing_apply a f c, swapAt_castSucc,
      swapAt_succ, ite_eq_right (not_lt.2 h.le), ite_eq_right h.ne, ite_eq_left h, swapAt_swapAt]

theorem crossing_mul_inv (hqi : q * qi = 1) (a : Fin m) :
    crossing d q qi a * invCrossing d q qi a = 1 := by
  refine LinearMap.ext fun f => ?_
  rw [invCrossing, mul_sub, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply,
    Module.algebraMap_end_apply, map_smul, crossing_quad hqi, Module.End.one_apply]
  abel

theorem inv_mul_crossing (hqi : q * qi = 1) (a : Fin m) :
    invCrossing d q qi a * crossing d q qi a = 1 := by
  rw [← crossing_mul_inv (d := d) hqi a, invCrossing, sub_mul, mul_sub, Algebra.commutes]

theorem crossing_comm {a a' : Fin m} (h : (a : ℕ) + 1 < a') :
    crossing d q qi a * crossing d q qi a' = crossing d q qi a' * crossing d q qi a := by
  have := braidAt_commute (d := d) q qi (castSucc_ne_succ a) (castSucc_ne_succ a')
    (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
    (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)
  have h2 := congrArg LinearMap.toMatrixAlgEquiv'.symm this
  rw [map_mul, map_mul] at h2
  exact h2

theorem crossing_braid (hqi : q * qi = 1) {a a' : Fin m} (h : a'.castSucc = a.succ) :
    crossing d q qi a * crossing d q qi a' * crossing d q qi a =
      crossing d q qi a' * crossing d q qi a * crossing d q qi a' := by
  have hv : (a' : ℕ) = a + 1 := by simpa [Fin.ext_iff] using h
  have := braidAt_braid (d := d) q qi (i := a.castSucc) (j := a.succ) (k := a'.succ)
    (castSucc_ne_succ a) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) hqi
  rw [← h] at this
  have e : braidAt (d := d) q qi a.castSucc a'.castSucc = strandBraid q qi a := by rw [h]; rfl
  rw [e] at this
  have h2 := congrArg LinearMap.toMatrixAlgEquiv'.symm this
  rw [map_mul, map_mul, map_mul, map_mul] at h2
  exact h2

/-- **Columns extend to a commuting operator.** For vectors `v u`, one for each
sorted word `u`, that are `q`-eigenvectors inside the blocks of `u`, there is an operator that
commutes with every crossing and sends the basis vector of `u` to `v u`. -/
theorem exists_commuting (hqi : q * qi = 1) (v : (Fin (m + 1) → Fin d) → (Fin (m + 1) → Fin d) → R)
    (hv : ∀ b, Monotone b → ∀ a : Fin m, b a.castSucc = b a.succ →
      crossing d q qi a (v b) = q • v b) :
    ∃ X : Module.End R ((Fin (m + 1) → Fin d) → R),
      (∀ a, X * crossing d q qi a = crossing d q qi a * X) ∧
      ∀ b, Monotone b → X (Pi.single b 1) = v b := by
  set T := fun a : Fin m => crossing d q qi a with hT
  set U := fun a : Fin m => invCrossing d q qi a with hU
  have hTU : ∀ a, T a * U a = 1 := crossing_mul_inv hqi
  have hUT : ∀ a, U a * T a = 1 := inv_mul_crossing hqi
  have hUcomm : ∀ a a' : Fin m, (a : ℕ) + 1 < a' → U a * U a' = U a' * U a := by
    intro a a' h
    have hc : T a * T a' = T a' * T a := crossing_comm h
    change (T a - algebraMap R _ (q - qi)) * (T a' - algebraMap R _ (q - qi)) =
      (T a' - algebraMap R _ (q - qi)) * (T a - algebraMap R _ (q - qi))
    simp only [sub_mul, mul_sub, hc]
    rw [(Algebra.commutes (q - qi) (T a)), (Algebra.commutes (q - qi) (T a'))]
    abel
  have hUbraid : ∀ a a' : Fin m, a'.castSucc = a.succ → U a * U a' * U a = U a' * U a * U a' := by
    intro a a' h
    have hb : T a * T a' * T a = T a' * T a * T a' := crossing_braid hqi h
    have e1 : (T a * T a' * T a) * (U a * U a' * U a) = 1 := by
      calc _ = T a * (T a' * (T a * U a) * U a') * U a := by simp only [mul_assoc]
        _ = 1 := by rw [hTU, mul_one, hTU, mul_one, hTU]
    have e2 : (U a' * U a * U a') * (T a' * T a * T a') = 1 := by
      calc _ = U a' * (U a * (U a' * T a') * T a) * T a' := by simp only [mul_assoc]
        _ = 1 := by rw [hUT, mul_one, hUT, mul_one, hUT]
    rw [hb] at e1
    calc _ = (U a' * U a * U a') * (T a' * T a * T a') * (U a * U a' * U a) := by
          rw [e2, one_mul]
      _ = U a' * U a * U a' := by rw [mul_assoc (U a' * U a * U a'), e1, mul_one]
  have hUTx : ∀ a y, U a (T a y) = y := fun a y => LinearMap.congr_fun (hUT a) y
  have hTUx : ∀ a y, T a (U a y) = y := fun a y => LinearMap.congr_fun (hTU a) y
  obtain ⟨x, hx1, hx2, hx3⟩ := exists_family (S := U) (v := v) (p := qi)
    (fun a a' h x => LinearMap.congr_fun (hUcomm a a' h) x)
    (fun a a' h x => LinearMap.congr_fun (hUbraid a a' h) x)
    (fun b hb a ha => by
      have h2 := hUTx a (v b)
      have h3 : T a (v b) = q • v b := hv b hb a ha
      rw [h3, map_smul] at h2
      calc U a (v b) = qi • (q • (U a (v b))) := by rw [smul_smul, mul_comm qi, hqi, one_smul]
        _ = _ := by rw [h2])
  have hT' : ∀ a y, T a y = U a y + (q - qi) • y := fun a y => by
    change T a y = (T a - algebraMap R _ (q - qi)) y + (q - qi) • y
    rw [LinearMap.sub_apply, Module.algebraMap_end_apply, sub_add_cancel]
  set X := (Pi.basisFun R (Fin (m + 1) → Fin d)).constr R x with hXdef
  have hX : ∀ b, X (Pi.single b 1) = x b := fun b => by
    have := (Pi.basisFun R (Fin (m + 1) → Fin d)).constr_basis R x b
    rwa [Pi.basisFun_apply] at this
  refine ⟨X, fun a => (Pi.basisFun R _).ext fun b => ?_, fun b hb => by rw [hX, hx1 b hb]⟩
  rw [Pi.basisFun_apply, Module.End.mul_apply, Module.End.mul_apply, hX, crossing_single]
  change _ = T a (x b)
  split_ifs with h1 h2
  · have h3 := hx2 (swapAt a b) a (by simpa using h1)
    rw [swapAt_swapAt] at h3
    rw [hX, h3, hTUx]
  · have h3 := hTUx a (x b)
    rw [hx3 b a h2, map_smul] at h3
    rw [map_smul, hX]
    calc q • x b = q • (qi • T a (x b)) := by rw [h3]
      _ = _ := by rw [smul_smul, hqi, one_smul]
  · rw [map_add, map_smul, hX, hX, hx2 b a (lt_of_le_of_ne (not_lt.1 h1) h2), hT']

variable (d m q qi) in
/-- The q-Schur algebra: the operators that commute with every crossing. -/
noncomputable def commutant : Subalgebra R (Module.End R ((Fin (m + 1) → Fin d) → R)) :=
  Subalgebra.centralizer R (Set.range (crossing (m := m) d q qi))

theorem mem_commutant {X : Module.End R ((Fin (m + 1) → Fin d) → R)} :
    X ∈ commutant d m q qi ↔ ∀ a, X * crossing d q qi a = crossing d q qi a * X := by
  simp only [commutant, Subalgebra.mem_centralizer_iff, Set.forall_mem_range]
  exact ⟨fun h a => (h a).symm, fun h a => (h a).symm⟩

theorem toMatrix'_commutesAll {X : Module.End R ((Fin (m + 1) → Fin d) → R)}
    (hX : ∀ a, X * crossing d q qi a = crossing d q qi a * X) :
    CommutesAll q qi (LinearMap.toMatrix' X) := by
  intro a
  have e : LinearMap.toMatrix' (crossing d q qi a) = strandBraid (d := d) q qi a :=
    LinearMap.toMatrix'_toLin' _
  rw [← e, ← LinearMap.toMatrix'_mul, ← LinearMap.toMatrix'_mul, hX a]

/-- The determining entries of an operator of the q-Schur algebra. -/
noncomputable def entries : commutant d m q qi →ₗ[R] (Idx d m → R) where
  toFun X p := X.1 (Pi.single p.1.1 1) p.1.2
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem entries_injective : Function.Injective (entries (d := d) (m := m) (q := q) (qi := qi)) := by
  refine (injective_iff_map_eq_zero _).2 fun X hX => ?_
  have h := eq_zero_of_coeffs (toMatrix'_commutesAll (mem_commutant.1 X.2)) fun u c hu hc => by
    rw [LinearMap.toMatrix'_apply]
    exact congrFun hX ⟨(u, c), hu, hc⟩
  exact Subtype.ext (LinearMap.toMatrix'.injective (h.trans (map_zero _).symm))

/-- **The entries at the pairs (sorted word, block-decreasing word) can be prescribed freely.** -/
theorem entries_surjective (hqi : q * qi = 1) :
    Function.Surjective (entries (d := d) (m := m) (q := q) (qi := qi)) := by
  intro f
  obtain ⟨X, hX, hv⟩ := exists_commuting (d := d) (m := m) hqi
    (fun u => ∑ p : Idx d m, if p.1.1 = u then f p • blockVec q u p.1.2 else 0) (by
      intro b hb a ha
      rw [map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl fun p _ => ?_
      split_ifs
      · rw [map_smul, crossing, strandBraid_blockVec hqi _ ha, smul_comm]
      · rw [map_zero, smul_zero])
  refine ⟨⟨X, mem_commutant.2 hX⟩, ?_⟩
  funext r
  change X (Pi.single r.1.1 1) r.1.2 = f r
  rw [hv _ r.2.1, Finset.sum_apply, Finset.sum_eq_single r]
  · rw [ite_eq_left rfl, Pi.smul_apply, blockVec_apply r.2.1 r.2.2 r.2.2, ite_eq_left rfl,
    smul_eq_mul,
      mul_one]
  · intro p _ hp
    split_ifs with h
    · rw [Pi.smul_apply, blockVec_apply r.2.1 (h ▸ p.2.2) r.2.2, ite_eq_right, smul_zero]
      intro h2
      exact hp (Subtype.ext (Prod.ext h h2.symm))
    · rfl
  · intro h; exact absurd (Finset.mem_univ r) h

/-- **The standard basis** of the q-Schur algebra, dual to the determining entries. -/
noncomputable def standardBasis (d m : ℕ) (hqi : q * qi = 1) :
    Module.Basis (Idx d m) R (commutant d m q qi) :=
  Module.Basis.ofEquivFun (LinearEquiv.ofBijective entries ⟨entries_injective,
    entries_surjective hqi⟩)

theorem standardBasis_entry [DecidableEq (Idx d m)] (hqi : q * qi = 1) (r s : Idx d m) :
    (standardBasis d m hqi r).1 (Pi.single s.1.1 1) s.1.2 = if s = r then 1 else 0 := by
  have h : (LinearEquiv.ofBijective entries ⟨entries_injective, entries_surjective hqi⟩)
      (standardBasis d m hqi r) = Pi.single r 1 := by
    unfold standardBasis
    rw [Module.Basis.coe_ofEquivFun, LinearEquiv.apply_symm_apply]
  have h2 := congrFun h s
  rw [Pi.single_apply] at h2
  exact h2

/-! ### The number of basis elements -/

/-- The pairs are the multisets of `m + 1` cells of a `d × d` square. -/
noncomputable def cells (p : Idx d m) : Sym (Fin d ×ₗ (Fin d)ᵒᵈ) (m + 1) :=
  ⟨Finset.univ.val.map fun k => toLex (p.1.1 k, OrderDual.toDual (p.1.2 k)), by simp⟩

theorem exists_perm_of_map_eq {α : Type*} [LinearOrder α] {n : ℕ} {f g : Fin n → α}
    (h : Finset.univ.val.map f = Finset.univ.val.map g) :
    ∃ σ : Equiv.Perm (Fin n), g = f ∘ σ := by
  have hl : ∀ k : Fin n → α, Finset.univ.val.map k = (List.ofFn k : Multiset α) := fun k => by
    rw [List.ofFn_eq_map, ← Multiset.map_coe]; rfl
  have key : ∀ k : Fin n → α, Finset.univ.val.map (k ∘ Tuple.sort k) = Finset.univ.val.map k :=
    fun k => by rw [← Multiset.map_map, Multiset.map_univ_val_equiv]
  have h1 : List.ofFn (f ∘ Tuple.sort f) = List.ofFn (g ∘ Tuple.sort g) := by
    refine List.Perm.eq_of_pairwise' (r := (· ≤ ·)) ?_ ?_ ?_
    · exact List.pairwise_ofFn.2 fun i j hij => Tuple.monotone_sort f hij.le
    · exact List.pairwise_ofFn.2 fun i j hij => Tuple.monotone_sort g hij.le
    · rw [← Multiset.coe_eq_coe, ← hl, ← hl, key, key, h]
  have h2 := List.ofFn_injective h1
  refine ⟨(Tuple.sort g).symm.trans (Tuple.sort f), ?_⟩
  funext k
  have := congrFun h2 ((Tuple.sort g).symm k)
  simpa using this.symm

theorem cells_bijective : Function.Bijective (cells (d := d) (m := m)) := by
  constructor
  · intro p r h
    obtain ⟨σ, hσ⟩ := exists_perm_of_map_eq (congrArg Subtype.val h)
    have h1 := monotone_pair p.2.1 p.2.2
    have h2 := monotone_pair r.2.1 r.2.2
    rw [hσ] at h2
    have h3 := eq_of_monotone_comp h1 h2
    rw [h3] at hσ
    refine Subtype.ext (Prod.ext (funext fun k => ?_) (funext fun k => ?_))
    · have := congrFun hσ k
      simp only [EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq] at this
      exact this.1.symm
    · have := congrFun hσ k
      simp only [EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq] at this
      exact this.2.symm
  · rintro ⟨s, hs⟩
    obtain ⟨l, rfl⟩ := Quot.exists_rep s
    have hl : l.length = m + 1 := hs
    set g : Fin (m + 1) → Fin d ×ₗ (Fin d)ᵒᵈ := fun k => l.get (k.cast hl.symm) with hg
    set f := g ∘ Tuple.sort g with hf
    have hm : Monotone f := Tuple.monotone_sort g
    refine ⟨⟨(fun k => (ofLex (f k)).1, fun k => OrderDual.ofDual (ofLex (f k)).2), ?_, ?_⟩, ?_⟩
    · intro i j hij
      have := hm hij
      rw [Prod.Lex.le_iff] at this
      rcases this with h | h
      · exact h.le
      · exact h.1.le
    · intro a ha
      have := hm (Fin.castSucc_lt_succ (i := a)).le
      rw [Prod.Lex.le_iff] at this
      rcases this with h | h
      · exact absurd ha (ne_of_lt h)
      · exact h.2
    · refine Subtype.ext ?_
      change Finset.univ.val.map f = (l : Multiset _)
      have e1 : Finset.univ.val.map f = Finset.univ.val.map g := by
        rw [hf, ← Multiset.map_map, Multiset.map_univ_val_equiv]
      rw [e1]
      have e2 : List.ofFn g = l := by
        refine List.ext_getElem (by simp only [List.length_ofFn, hl]) fun i h1 h2 => ?_
        rw [List.getElem_ofFn]
        rfl
      conv_rhs => rw [← e2, List.ofFn_eq_map, ← Multiset.map_coe]
      rfl

/-- The number of pairs: the `d × d` matrices of naturals with sum `m + 1`. -/
theorem card_idx (d m : ℕ) : Fintype.card (Idx d m) = (d * d + m).choose (m + 1) := by
  rw [Fintype.card_of_bijective cells_bijective, Sym.card_sym_eq_choose]
  have : Fintype.card (Fin d ×ₗ (Fin d)ᵒᵈ) = d * d := by
    rw [Fintype.card_lex, Fintype.card_prod, Fintype.card_orderDual, Fintype.card_fin]
  rw [this]
  congr 1

/-- **The q-Schur algebra over every commutative ring.** Let `q · qi = 1`. The operators on
`V^{⊗(m+1)}`, `V = R^d`, that commute with every crossing form a free module. It has a basis
indexed by the pairs `(u, c)` of a weakly increasing word `u` and a word `c` that is weakly
decreasing on the blocks of `u`. The element of `(u, c)` sends `e_u` to a vector with the
coefficient `1` at `e_c`, and all other such coefficients are `0`. There are `C(d² + m, m + 1)`
pairs. -/
theorem qSchur_standard_basis (d m : ℕ) (hqi : q * qi = 1) :
    (∃ B : Module.Basis (Idx d m) R (commutant d m q qi),
      (∀ r, (B r).1 (Pi.single r.1.1 1) r.1.2 = 1) ∧
      ∀ r s, s ≠ r → (B r).1 (Pi.single s.1.1 1) s.1.2 = 0) ∧
      Fintype.card (Idx d m) = (d * d + m).choose (m + 1) := by
  haveI : DecidableEq (Idx d m) := by unfold Idx; infer_instance
  refine ⟨⟨standardBasis d m hqi, fun r => ?_, fun r s h => ?_⟩, card_idx d m⟩
  · rw [standardBasis_entry, ite_eq_left rfl]
  · rw [standardBasis_entry, ite_eq_right h]

theorem finrank_commutant [Nontrivial R] (d m : ℕ) (hqi : q * qi = 1) :
    Module.finrank R (commutant d m q qi) = (d * d + m).choose (m + 1) := by
  rw [Module.finrank_eq_card_basis (standardBasis d m hqi), card_idx]

/-- **Change of the ring.** A ring map carries the entries of the standard basis to the entries of
the standard basis. -/
theorem standardBasis_map {R' : Type*} [CommRing R'] (f : R →+* R') (hqi : q * qi = 1)
    (hqi' : f q * f qi = 1) (r : Idx d m) (b c : Fin (m + 1) → Fin d) :
    f ((standardBasis d m hqi r).1 (Pi.single b 1) c) =
      (standardBasis (R := R') d m hqi' r).1 (Pi.single b 1) c := by
  haveI : DecidableEq (Idx d m) := by unfold Idx; infer_instance
  set X := LinearMap.toMatrix' (standardBasis d m hqi r).1
  set X' := LinearMap.toMatrix' (standardBasis (R := R') d m hqi' r).1
  have hT : ∀ a : Fin m,
    f.mapMatrix (strandBraid (d := d) q qi a) = strandBraid (f q) (f qi) a := by
    intro a; ext c b
    rw [RingHom.mapMatrix_apply]
    change f _ = _
    rw [strandBraid_apply, strandBraid_apply, rCheckN_apply, rCheckN_apply]
    split_ifs <;> simp
  have h1 : CommutesAll (f q) (f qi) (f.mapMatrix X) := by
    intro a
    rw [← hT, ← map_mul, ← map_mul,
      toMatrix'_commutesAll (mem_commutant.1 (standardBasis d m hqi r).2) a]
  have h2 : CommutesAll (f q) (f qi) X' :=
    toMatrix'_commutesAll (mem_commutant.1 (standardBasis (R := R') d m hqi' r).2)
  have h3 : f.mapMatrix X - X' = 0 := eq_zero_of_coeffs (q := f q) (qi := f qi)
    (fun a => by rw [sub_mul, mul_sub, h1 a, h2 a]) fun u c hu hc => by
      change f (X c u) - X' c u = 0
      have e1 := standardBasis_entry hqi r ⟨(u, c), hu, hc⟩
      have e2 := standardBasis_entry (R := R') hqi' r ⟨(u, c), hu, hc⟩
      simp only [X, X', LinearMap.toMatrix'_apply]
      dsimp only at e1 e2
      rw [e1, e2]
      split_ifs <;> simp
  have h4 := congrFun (congrFun (sub_eq_zero.1 h3) c) b
  change f (X c b) = X' c b at h4
  simpa only [X, X', LinearMap.toMatrix'_apply] using h4

end Basis

end QOU.SchurWeyl.QSchurStandardBasis
