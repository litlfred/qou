/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.PositiveBraidWord
import QOU.BraidsAndKnots.GenBraid.ConwayGenus
import QOU.BraidsAndKnots.GenBraid.TorusLinkGenus

set_option autoImplicit false

/-!
# The genus of closed positive braids and of torus links

* `HasConway.unique`: a link has at most one Conway polynomial.
* `exists_hasConway_positive`: the Conway polynomial of the closure of a positive braid has no negative coefficients. If the braid has
  `ℓ` letters on `m + 1` strands and every generator occurs, the coefficient of degree `ℓ - m` is not `0`.
* `le_of_positive`: so every connected Seifert surface `S` of this link has `ℓ - m ≤ 1 - χ(S)`.
* `seifertGenus_positive`: **the genus of a closed positive braid**: `2 g = ℓ - m + 1 - μ` for a link with `μ` components.
* `seifertGenus_torus`: **the genus of the torus link** `T(n + 1, k)`: `2 g = n (k - 1) + 1 - gcd(n + 1, k)`.

-- Ref: [seifert1935] H. Seifert, Über das Geschlecht von Knoten, Math. Ann. 110 (1935) 571–592.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier QOU.Knot.BraidClosure MathlibExt.PositiveBraidWord LaurentPolynomial

/-- **A link has at most one Conway polynomial.** -/
theorem HasConway.unique {c : LinkClass} {P P' : Polynomial ℤ} (h : HasConway.{0} c P) (h' : HasConway.{0} c P') : P = P' := by
  obtain ⟨E, _, φ, s, F, hinj, hF, s1, s2, -⟩ := exists_isConway_laurent ℚ
  by_contra hne
  have e := (h E s F hF).symm.trans (h' E s F hF)
  rw [s1, s2, ← map_sub] at e
  have h5 : ∀ P : Polynomial ℤ, P.eval₂ (Int.castRingHom E) (φ (T 1 - T (-1))) = φ (P.eval₂ (Int.castRingHom ℚ[T;T⁻¹]) (T 1 - T (-1))) :=
    fun P => by rw [Polynomial.hom_eval₂]; congr 1; exact RingHom.ext_int _ _
  rw [h5, h5] at e
  have h6 := (coeff_eval_sub (K := ℚ) (P - P') (sub_ne_zero.2 hne)).1
  rw [Polynomial.eval₂_sub, hinj e, sub_self] at h6
  exact h6 rfl

/-! ## Positive braids -/

/-- The standard generators, with `1` in place of the others. -/
def gen (m i : ℕ) : Braid m := if h : i < m then σ ⟨i, h⟩ else 1

lemma rel_gen (m : ℕ) : Rel m (gen m) where
  far i j hj hi := by
    unfold gen; rw [dif_pos hj, dif_pos (by omega : i < m)]; exact σ_comm _ _ hi
  braid i hi := by
    unfold gen; rw [dif_pos hi, dif_pos (by omega : i < m)]; exact σ_braid _ _ rfl

/-- The braid of a positive word. -/
def posBraid (m : ℕ) (w : List ℕ) : Braid m := (w.map (gen m)).prod

lemma posBraid_append (m : ℕ) (u v : List ℕ) : posBraid m (u ++ v) = posBraid m u * posBraid m v := by
  simp [posBraid]

lemma posBraid_eqv {m : ℕ} {w w' : List ℕ} (h : Eqv m w w') : posBraid m w = posBraid m w' := h _ _ (rel_gen m)

lemma posBraid_stab {m : ℕ} {w : List ℕ} (hw : ∀ i ∈ w, i < m) : posBraid (m + 1) w = QOU.LinkCarrier.stab m (posBraid m w) := by
  unfold posBraid
  rw [map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun i hi => ?_
  have h := hw i hi
  rw [Function.comp_apply, gen, gen, dif_pos h, dif_pos (h.trans (Nat.lt_succ_self m)), stab_σ]; rfl

/-- **The Conway polynomial of the closure of a positive braid.** -/
theorem exists_hasConway_positive.{u} (m : ℕ) (w : List ℕ) (hw : ∀ i ∈ w, i < m) :
    ∃ P : Polynomial ℤ, HasConway.{u} (braidLink m (posBraid m w)) P ∧ (∀ i, 0 ≤ P.coeff i) ∧
      ((∀ i < m, i ∈ w) → ∃ k, w.length = m + k ∧ 1 ≤ P.coeff k) := by
  induction m generalizing w with
  | zero =>
    obtain rfl : w = [] := List.eq_nil_iff_forall_not_mem.2 fun i hi => absurd (hw i hi) (Nat.not_lt_zero i)
    refine ⟨1, fun R _ s F hF => ?_, fun i => ?_, fun _ => ⟨0, rfl, by simp⟩⟩
    · rw [classF_braidLink, Polynomial.eval₂_one]; exact hF.unknot
    · rw [Polynomial.coeff_one]; split_ifs <;> norm_num
  | succ m ihm =>
    induction hn : w.length using Nat.strong_induction_on generalizing w with
    | _ n ihn =>
    subst hn
    obtain ⟨w', hE, hw', h⟩ := exists_normal (m + 1) w hw
    rw [posBraid_eqv hE, hE.length_eq]
    have hmem : (∀ i < m + 1, i ∈ w) → ∀ i < m + 1, i ∈ w' := fun h i hi => (hE.mem_iff i).1 (h i hi)
    rcases h with ⟨u, i, v, rfl⟩ | h
    · -- a letter twice in a row
      have hi : i < m + 1 := hw' i (by simp)
      have hl := hE.length_eq
      simp only [List.length_append, List.length_cons, List.length_nil] at hl
      obtain ⟨P₁, a1, a2, -⟩ := ihn (u ++ v).length (by rw [List.length_append]; omega) (u ++ v)
        (fun j hj => hw' j (by simp only [List.mem_append] at hj ⊢; tauto)) rfl
      obtain ⟨P₂, b1, b2, b3⟩ := ihn (u ++ [i] ++ v).length (by simp only [List.length_append, List.length_cons, List.length_nil]; omega)
        (u ++ [i] ++ v) (fun j hj => hw' j (by simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hj ⊢; tauto)) rfl
      refine ⟨P₁ + Polynomial.X * P₂, fun R _ s F hF => ?_, fun j => ?_, fun hall => ?_⟩
      · have h1 := a1 R s F hF
        have h2 := b1 R s F hF
        have hs := hF.skein (m + 1) (posBraid (m + 1) (u ++ [i])) (posBraid (m + 1) v) ⟨i, hi⟩
        have g1 : posBraid (m + 1) [i] = σ ⟨i, hi⟩ := by simp [posBraid, gen, hi]
        have e1 : posBraid (m + 1) (u ++ [i]) * σ ⟨i, hi⟩ * posBraid (m + 1) v = posBraid (m + 1) (u ++ [i, i] ++ v) := by
          rw [← g1, ← posBraid_append, ← posBraid_append]; simp
        have e2 : posBraid (m + 1) (u ++ [i]) * (σ ⟨i, hi⟩)⁻¹ * posBraid (m + 1) v = posBraid (m + 1) (u ++ v) := by
          rw [posBraid_append, g1, mul_inv_cancel_right, ← posBraid_append]
        rw [e1, e2, ← posBraid_append] at hs
        rw [classF_braidLink] at h1 h2 ⊢
        rw [Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X, ← h1, ← h2]
        linear_combination hs
      · rw [Polynomial.coeff_add]
        refine add_nonneg (a2 j) ?_
        cases j with
        | zero => rw [Polynomial.mul_coeff_zero, Polynomial.coeff_X_zero, zero_mul]
        | succ j => rw [Polynomial.coeff_X_mul]; exact b2 j
      · obtain ⟨k, k1, k2⟩ := b3 fun j hj => by
          have := hmem hall j hj
          simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at this ⊢; tauto
        refine ⟨k + 1, ?_, ?_⟩
        · simp only [List.length_append, List.length_cons, List.length_nil] at k1 ⊢; omega
        · rw [Polynomial.coeff_add, Polynomial.coeff_X_mul]; have := a2 (k + 1); omega
    rw [Nat.add_sub_cancel] at h
    by_cases hm : m ∈ w'
    · -- the last letter occurs once
      obtain ⟨B, C, rfl⟩ := List.append_of_mem hm
      rw [List.count_append, List.count_cons_self] at h
      have hBC : ∀ i ∈ C ++ B, i < m := fun i hi => by
        have h1 := hw' i (by simp only [List.mem_append, List.mem_cons] at hi ⊢; tauto)
        have h2 : m ∉ C ++ B := fun h' => by
          rcases List.mem_append.1 h' with h' | h' <;> have := List.count_pos_iff.2 h' <;> omega
        have : i ≠ m := fun e => h2 (e ▸ hi)
        omega
      obtain ⟨P, a1, a2, a3⟩ := ihm (C ++ B) hBC
      refine ⟨P, fun R _ s F hF => ?_, a2, fun hall => ?_⟩
      · rw [← a1 R s F hF, classF_braidLink, classF_braidLink]
        have e : posBraid (m + 1) (B ++ m :: C) = posBraid (m + 1) (B ++ [m]) * posBraid (m + 1) C := by
          rw [← posBraid_append]; simp
        have g1 : posBraid (m + 1) [m] = σlast m := by simp [posBraid, gen, σlast, Fin.last]
        rw [e, close_mul_comm, posBraid_append _ B, g1, ← mul_assoc, ← posBraid_append, posBraid_stab hBC]
        exact congrArg F (Quot.sound (MarkovStep.stabPos m _))
      · obtain ⟨k, k1, k2⟩ := a3 fun i hi => by
          have := hmem hall i (by omega)
          simp only [List.mem_append, List.mem_cons] at this ⊢
          have : i ≠ m := by omega
          tauto
        refine ⟨k, ?_, k2⟩
        simp only [List.length_append, List.length_cons] at k1 ⊢; omega
    · -- the last strand is not linked
      have hlt : ∀ i ∈ w', i < m := fun i hi => lt_of_le_of_ne (Nat.lt_succ_iff.1 (hw' i hi)) fun e => hm (e ▸ hi)
      refine ⟨0, fun R _ s F hF => ?_, fun i => by simp, fun hall => absurd (hmem hall m (Nat.lt_succ_self m)) hm⟩
      rw [classF_braidLink, posBraid_stab hlt, hF.stab, Polynomial.eval₂_zero]

/-! ## The genus -/

lemma dedges_nonempty {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : 0 < L.k) : L.dedges.Nonempty :=
  ⟨_, ⟨0, h⟩, 0, rfl⟩

lemma posBraid_wordBraid {m : ℕ} (w : List (Fin m)) : posBraid m (w.map Fin.val) = QOU.LinkCarrier.wordBraid (pos w) := by
  unfold posBraid QOU.LinkCarrier.wordBraid pos
  rw [List.map_map, List.map_map]
  congr 1
  refine List.map_congr_left fun i _ => ?_
  rw [Function.comp_apply, Function.comp_apply, gen, dif_pos i.isLt]; rfl

/-- **Every connected Seifert surface of the closure of a positive braid**, with `ℓ` letters on `m + 1` strands such that every generator
occurs, has `ℓ - m ≤ 1 - χ`. -/
theorem le_of_positive {m : ℕ} (w : List (Fin m)) (hw : ∀ i, i ∈ w) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : (⟦L⟧ : LinkClass) = braidLink m (QOU.LinkCarrier.wordBraid (pos w))) {S : SeifertSurface L} (hS : S.Connected) :
    (w.length : ℤ) - m ≤ 1 - S.euler := by
  have hk : 0 < L.k := by
    have h1 := congrArg LinkClass.card hL
    rw [LinkClass.card_mk] at h1
    rw [h1]
    exact (braidClosureEquiv (close ⟨m, QOU.LinkCarrier.wordBraid (pos w)⟩)).2
  obtain ⟨P, h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hS (dedges_nonempty hk)
  obtain ⟨P', h0', -, h⟩ := exists_hasConway_positive.{0} m (w.map Fin.val) fun i hi => by
    obtain ⟨j, -, rfl⟩ := List.mem_map.1 hi; exact j.isLt
  rw [posBraid_wordBraid, ← hL] at h0'
  obtain rfl := h0.unique h0'
  obtain ⟨k, k1, k2⟩ := h fun i hi => List.mem_map.2 ⟨⟨i, hi⟩, hw _, rfl⟩
  have := hd k (by omega)
  rw [List.length_map] at k1
  omega

/-- **The genus of a closed positive braid** in which every generator occurs. -/
theorem seifertGenus_positive {m : ℕ} (w : List (Fin m)) (hw : ∀ i, i ∈ w) {g : ℕ}
    (hg : 2 * g + m + components (toBraidWord (pos w)) = w.length + 1) : seifertGenus (closureLink (toBraidWord (pos w))) = g := by
  have hl : (toBraidWord (pos w)).length = w.length := by rw [toBraidWord, List.length_map, pos_length]
  have hgen : ∀ i : Fin (m + 1 - 1), ∃ c ∈ toBraidWord (pos w), c.gen = i := fun i =>
    ⟨letter (⟨i.val, by have := i.isLt; omega⟩, true), List.mem_map_of_mem (List.mem_map_of_mem (f := fun i => (i, true)) (hw _)), rfl⟩
  refine le_antisymm (seifertGenus_closureLink_le _ (Nat.succ_pos m) hgen (by rw [hl]; omega)) ?_
  unfold seifertGenus
  refine le_csInf ⟨g, closureLink (toBraidWord (pos w)), braidSurface _, Relation.EqvGen.refl _,
    braidSurface_connected _ (Nat.succ_pos m) hgen, ?_⟩ ?_
  · rw [braidSurface_euler, closureLink_k_eq_components, hl]
    have : (2 * g + m + components (toBraidWord (pos w)) : ℤ) = w.length + 1 := by exact_mod_cast hg
    push_cast; linarith
  · rintro g' ⟨L', S, e, hc, hχ⟩
    have h1 := le_of_positive w hw (L := L') (by rw [braidLink_wordBraid]; exact (Quotient.sound e).symm) hc
    have h2 : L'.k = components (toBraidWord (pos w)) := by rw [← e.card_eq, closureLink_k_eq_components]
    rw [hχ, h2] at h1
    have : (2 * g + m + components (toBraidWord (pos w)) : ℤ) = w.length + 1 := by exact_mod_cast hg
    have : (g : ℤ) ≤ g' := by linarith
    exact_mod_cast this

/-- **The genus of the torus link** `T(n + 1, k)` is `(n (k - 1) + 1 - gcd(n + 1, k)) / 2`; for a torus knot it is `n (k - 1) / 2`. -/
theorem seifertGenus_torus {n k : ℕ} (hk : 0 < k) :
    seifertGenus (closureLink (toBraidWord (pos (torusWord n k)))) = (n * (k - 1) + 1 - (n + 1).gcd k) / 2 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  refine seifertGenus_positive _ (fun i => by simp [torusWord]) ?_
  have h := torus_genus_eq (n := n) hk
  rw [components_torus, torusWord_length]
  rw [Nat.add_sub_cancel] at h ⊢
  have e : (j + Nat.succ 0) * n = n * j + n := by rw [Nat.succ_eq_add_one, zero_add]; ring
  rw [e]; omega

end QOU.MathlibExt.PL.GeomBraid
