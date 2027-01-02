/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.CycleCountSwap
import QOU.BraidsAndKnots.GenBraid.PositiveGenus
import QOU.Observations.TorusLinkT2nConway

set_option autoImplicit false

/-!
# The genus formula for closed positive braids and torus links, and the torus links `T(2, n)`

* `braidSurface_minimal_of_positive`: for a positive braid word in which every generator occurs, the surface of the closed braid is
  connected, and no connected Seifert surface of a link of this type has a larger Euler characteristic.
* `components_add_le`: a bound for the number of components of a closed braid, and its parity.
* `two_mul_seifertGenus_positive`: the genus of a closed positive braid, `2 g = ℓ - m + 1 - μ`.
* `hasConway_two_strand`: the Conway polynomial of `T(2, n)` is given by the recursion `∇ₙ₊₂ = z ∇ₙ₊₁ + ∇ₙ`, `∇₀ = 0`, `∇₁ = 1`.
* `genus_of_positive_braids_and_torus_links`: the three results on the genus in one statement.
* `two_strand_torus`: the components, the Conway polynomial and the genus of `T(2, n)`.

-- Ref: [leitner2026] quantum-observable-universe/braids-and-knots/positive-braid-genus.md
-- Ref: [leitner2026] quantum-observable-universe/knots-particles-confinement/torus-link-t2n-genus.md

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure QOU.Observations.TorusLinkT2nConway
open QOU.LinkCarrier hiding conway

/-- **The surface of a closed positive braid is minimal.** -/
theorem braidSurface_minimal_of_positive {m : ℕ} (w : List (Fin m)) (hw : ∀ i, i ∈ w) :
    (braidSurface (toBraidWord (pos w))).Connected ∧
      (braidSurface (toBraidWord (pos w))).euler = (m : ℤ) + 1 - w.length ∧
      ∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L), DeltaEquiv (closureLink (toBraidWord (pos w))) L → S.Connected →
        S.euler ≤ (braidSurface (toBraidWord (pos w))).euler := by
  have hl : (toBraidWord (pos w)).length = w.length := by rw [toBraidWord, List.length_map, pos_length]
  have hgen : ∀ i : Fin (m + 1 - 1), ∃ c ∈ toBraidWord (pos w), c.gen = i := fun i =>
    ⟨letter (⟨i.val, by have := i.isLt; omega⟩, true), List.mem_map_of_mem (List.mem_map_of_mem (f := fun i => (i, true)) (hw _)), rfl⟩
  have he : (braidSurface (toBraidWord (pos w))).euler = (m : ℤ) + 1 - w.length := by rw [braidSurface_euler, hl]; push_cast; ring
  refine ⟨braidSurface_connected _ (Nat.succ_pos m) hgen, he, fun L S e hS => ?_⟩
  have := le_of_positive w hw (L := L) (by rw [braidLink_wordBraid]; exact (Quotient.sound e).symm) hS
  rw [he]; linarith

/-! ## The number of components of a closed braid -/

lemma components_eq_numCycles {n : ℕ} (w : BraidWord n) : components w = CombinatorialMapEuler.numCycles (closurePerm w) := by
  rw [CombinatorialMapEuler.card_cycles, QOU.Knot.BraidClosure.components, Equiv.Perm.card_fixedPoints, Fintype.card_fin, Equiv.Perm.sum_cycleType,
    add_comm]

/-- **The number of components of a closed braid**: if `d` different generators occur in a word with `ℓ` letters on `n` strands, the closure
has at most `n + ℓ - 2 d` components, and the number of components has the parity of `n + ℓ`. -/
theorem components_add_le {n : ℕ} (w : BraidWord n) :
    components w + 2 * (w.map BraidCrossing.gen).toFinset.card ≤ n + w.length ∧ (components w + n + w.length) % 2 = 0 := by
  induction w using List.reverseRecOn with
  | nil => simp; omega
  | append_singleton w c ih =>
    obtain ⟨h1, h2⟩ := ih
    have hne := loIdx_ne_hiIdx c.gen
    have e : closurePerm (w ++ [c]) = closurePerm w * Equiv.swap (loIdx c.gen) (hiIdx c.gen) := by
      rw [closurePerm_append, closurePerm_cons, closurePerm_nil, mul_one]; rfl
    have hF : ((w ++ [c]).map BraidCrossing.gen).toFinset = insert c.gen (w.map BraidCrossing.gen).toFinset := by
      ext i; simp
    rw [components_eq_numCycles] at h1 h2 ⊢
    rw [e, hF, List.length_append, List.length_singleton]
    have hodd := CycleCountSwap.odd_add_numCycles_mul_swap (closurePerm w) hne
    by_cases hg : c.gen ∈ (w.map BraidCrossing.gen).toFinset
    · rw [Finset.insert_eq_of_mem hg]
      by_cases hs : (closurePerm w).SameCycle (loIdx c.gen) (hiIdx c.gen)
      · have := CycleCountSwap.numCycles_mul_swap_of_sameCycle _ hne hs
        omega
      · have := CycleCountSwap.numCycles_mul_swap_of_not_sameCycle _ hs
        omega
    · rw [Finset.card_insert_of_notMem hg]
      have hinv : ∀ v : BraidWord n, (∀ d ∈ v, d.gen ≠ c.gen) → ∀ x, (closurePerm v x).val ≤ c.gen.val ↔ x.val ≤ c.gen.val := by
        intro v
        induction v with
        | nil => intro _ x; rfl
        | cons d v ihv =>
          intro hv x
          rw [closurePerm_cons, Equiv.Perm.mul_apply, ← ihv (fun d hd => hv d (List.mem_cons_of_mem _ hd)) x]
          have hd : d.gen.val ≠ c.gen.val := fun h => hv d List.mem_cons_self (Fin.ext h)
          unfold crossingSwap
          rcases eq_or_ne (closurePerm v x) (loIdx d.gen) with a | a
          · rw [a, Equiv.swap_apply_left]; simp only [loIdx, hiIdx]; omega
          rcases eq_or_ne (closurePerm v x) (hiIdx d.gen) with b | b
          · rw [b, Equiv.swap_apply_right]; simp only [loIdx, hiIdx]; omega
          · rw [Equiv.swap_apply_of_ne_of_ne a b]
      have hw := hinv w fun d hd h => hg (List.mem_toFinset.2 (List.mem_map.2 ⟨d, hd, h⟩))
      have hs : ¬ (closurePerm w).SameCycle (loIdx c.gen) (hiIdx c.gen) := by
        rintro ⟨k, hk⟩
        have key : ∀ (k : ℤ) x, (((closurePerm w) ^ k) x).val ≤ c.gen.val ↔ x.val ≤ c.gen.val := by
          intro k
          induction k using Int.induction_on with
          | zero => intro x; rfl
          | succ k ih => intro x; rw [add_comm, zpow_add, zpow_one, Equiv.Perm.mul_apply, hw, ih]
          | pred k ih =>
            intro x
            rw [← ih x, ← hw]
            rw [sub_eq_neg_add, zpow_add, zpow_neg_one, Equiv.Perm.mul_apply, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
        have := key k (loIdx c.gen)
        rw [hk] at this
        simp only [loIdx, hiIdx] at this; omega
      have := CycleCountSwap.numCycles_mul_swap_of_not_sameCycle _ hs
      omega

/-- **The genus of a closed positive braid.** Let `w` be a positive word with `ℓ` letters on `m + 1` strands in which every generator occurs,
and let the closure have `μ` components. Then its genus `g` is given by `2 g + m + μ = ℓ + 1`. -/
theorem two_mul_seifertGenus_positive {m : ℕ} (w : List (Fin m)) (hw : ∀ i, i ∈ w) :
    2 * seifertGenus (closureLink (toBraidWord (pos w))) + m + components (toBraidWord (pos w)) = w.length + 1 := by
  have hl : (toBraidWord (pos w)).length = w.length := by rw [toBraidWord, List.length_map, pos_length]
  obtain ⟨h1, h2⟩ := components_add_le (toBraidWord (pos w))
  have hF : ((toBraidWord (pos w)).map BraidCrossing.gen).toFinset = Finset.univ := by
    ext i
    simp only [List.mem_toFinset, Finset.mem_univ, iff_true]
    exact List.mem_map.2 ⟨letter (⟨i.val, by have := i.isLt; omega⟩, true),
      List.mem_map_of_mem (List.mem_map_of_mem (f := fun i => (i, true)) (hw _)), rfl⟩
  rw [hF, Finset.card_univ, Fintype.card_fin, hl] at h1
  rw [hl] at h2
  obtain ⟨g, hg⟩ : ∃ g, 2 * g + m + components (toBraidWord (pos w)) = w.length + 1 :=
    ⟨(w.length + 1 - m - components (toBraidWord (pos w))) / 2, by omega⟩
  rw [seifertGenus_positive w hw hg, hg]

lemma wordBraid_two_strand (n : ℕ) : QOU.LinkCarrier.wordBraid (pos (torusWord 1 n)) = (σ 0 : Braid 1) ^ n := by
  induction n with
  | zero => simp [torusWord, pos, QOU.LinkCarrier.wordBraid]
  | succ n ih =>
    have e : QOU.LinkCarrier.wordBraid (pos (torusWord 1 (n + 1))) =
        QOU.LinkCarrier.wordBraid (pos (torusWord 1 n)) * QOU.LinkCarrier.wordBraid (pos (torusWord 1 1)) := by
      rw [torusWord_add]; simp [pos, QOU.LinkCarrier.wordBraid]
    rw [e, ih, pow_succ]
    simp [torusWord, pos, QOU.LinkCarrier.wordBraid, List.finRange_succ, QOU.LinkCarrier.letterBraid]

/-- **The Conway polynomial of the torus link `T(2, n)`**, for every `n`; `T(2, 0)` is the unlink with two components. -/
theorem hasConway_two_strand.{u} (n : ℕ) :
    HasConway.{u} (braidLink 1 (QOU.LinkCarrier.wordBraid (pos (torusWord 1 n)))) (conway n) := by
  intro R _ s F hF
  rw [classF_braidLink, wordBraid_two_strand]
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  match n, ih with
  | 0, _ =>
    have h := hF.stab 0 1
    rw [_root_.map_one] at h
    rw [pow_zero, h, show QOU.Observations.TorusLinkT2nConway.conway 0 = 0 from rfl, Polynomial.eval₂_zero]
  | 1, _ =>
    have h : close ⟨1, (σ 0 : Braid 1)⟩ = QOU.LinkCarrier.unknot := by
      have := Quot.sound (MarkovStep.stabPos 0 1)
      rw [_root_.map_one, one_mul] at this
      exact this
    rw [pow_one, h, hF.unknot, show QOU.Observations.TorusLinkT2nConway.conway 1 = 1 from rfl, Polynomial.eval₂_one]
  | n + 2, ih =>
    have h := hF.skein 1 (σ 0 ^ (n + 1)) 1 0
    rw [mul_one, mul_one, mul_one, ← pow_succ, pow_succ (σ 0 : Braid 1) n, mul_inv_cancel_right, ← pow_succ,
      ih n (by omega), ih (n + 1) (by omega)] at h
    rw [conway_succ_succ, Polynomial.eval₂_add, Polynomial.eval₂_mul, Polynomial.eval₂_X]
    linear_combination h

/-- **The torus links `T(2, n)`**, `n ≥ 1`, closures of `σ₁ⁿ` on two strands.
1. `T(2, n)` has `gcd(2, n)` components.
2. Its Conway polynomial is the polynomial `conway n` over `ℤ`, and no other; it is monic of degree `n - 1`.
3. Its genus `g` satisfies `2 g + gcd(2, n) = n`; the surface of the closed braid has Euler characteristic `2 - n` and this genus. -/
theorem two_strand_torus {n : ℕ} (hn : 0 < n) :
    (closureLink (toBraidWord (pos (torusWord 1 n)))).k = Nat.gcd 2 n ∧
      (∀ P, HasConway.{0} ⟦closureLink (toBraidWord (pos (torusWord 1 n)))⟧ P ↔ P = conway n) ∧
      (conway n).Monic ∧ (conway n).natDegree = n - 1 ∧
      2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) + Nat.gcd 2 n = n ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).Connected ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).euler = 2 - n ∧
      (2 : ℤ) - n = 2 - 2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) - Nat.gcd 2 n := by
  have hc := hasConway_two_strand.{0} n
  rw [braidLink_wordBraid] at hc
  obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
  have hd := conway_monic_natDegree j
  have hw : ∀ i : Fin 1, i ∈ torusWord 1 (j + 1) := fun i => by simp [torusWord]
  obtain ⟨h1, h2, -⟩ := braidSurface_minimal_of_positive _ hw
  have hg : 2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (j + 1))))) + Nat.gcd 2 (j + 1) = j + 1 := by
    have h := torus_genus_eq (n := 1) hn
    rw [seifertGenus_torus hn]
    simp only [Nat.reduceAdd, Nat.add_sub_cancel] at h ⊢
    omega
  have hz : (2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (j + 1))))) + Nat.gcd 2 (j + 1) : ℤ) = (j + 1 : ℕ) := by
    exact_mod_cast hg
  refine ⟨by rw [closureLink_k_eq_components, components_torus], fun P => ⟨fun h => h.unique hc, fun h => h ▸ hc⟩, hd.1,
    by rw [hd.2, Nat.add_sub_cancel], hg, h1, ?_, by linarith⟩
  rw [h2, torusWord_length]; push_cast; ring

/-- **The torus link `T(2, 2 k + 2)`** has two components and genus `k`. -/
theorem seifertGenus_two_strand_even (k : ℕ) :
    (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 2))))).k = 2 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 2))))) = k := by
  obtain ⟨h1, -, -, -, h2, -⟩ := two_strand_torus (n := 2 * k + 2) (by omega)
  have h3 : Nat.gcd 2 (2 * k + 2) = 2 := Nat.gcd_eq_left ⟨k + 1, by ring⟩
  rw [h3] at h1 h2
  exact ⟨h1, by omega⟩

/-- **The torus knot `T(2, 2 k + 1)`** has genus `k`. -/
theorem seifertGenus_two_strand_odd (k : ℕ) :
    (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 1))))).k = 1 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 1))))) = k := by
  obtain ⟨h1, -, -, -, h2, -⟩ := two_strand_torus (n := 2 * k + 1) (by omega)
  have h3 : Nat.gcd 2 (2 * k + 1) = 1 := by simp
  rw [h3] at h1 h2
  exact ⟨h1, by omega⟩

/-- **Complete `prop:torus-link-t2n-genus` bundle:** packages items 1–3 for every `n ≥ 1`
(`two_strand_torus`), the Conway skein recursion `∇₀ = 0`, `∇₁ = 1`, `∇_{m+2} = z ∇_{m+1} + ∇_m`,
the explicit degree-`7` polynomial `∇₈(z) = z⁷ + 6z⁵ + 10z³ + 4z` (`conway_eight`), the even/odd
genus specializations (`seifertGenus_two_strand_even`, `seifertGenus_two_strand_odd`), and the
closing `T(2, 8)` statement (`2` components, genus `3`, closed-braid surface `χ = 2 - 8 = -6`). -/
theorem two_strand_torus_complete :
    (∀ {n : ℕ}, 0 < n →
      (closureLink (toBraidWord (pos (torusWord 1 n)))).k = Nat.gcd 2 n ∧
      (∀ P, HasConway.{0} ⟦closureLink (toBraidWord (pos (torusWord 1 n)))⟧ P ↔ P = conway n) ∧
      (conway n).Monic ∧ (conway n).natDegree = n - 1 ∧
      2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) + Nat.gcd 2 n = n ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).Connected ∧
      (braidSurface (toBraidWord (pos (torusWord 1 n)))).euler = 2 - n ∧
      (2 : ℤ) - n = 2 - 2 * seifertGenus (closureLink (toBraidWord (pos (torusWord 1 n)))) - Nat.gcd 2 n) ∧
    (conway 0 = 0 ∧ conway 1 = 1 ∧ ∀ m, conway (m + 2) = Polynomial.X * conway (m + 1) + conway m) ∧
    conway 8 = Polynomial.X ^ 7 + 6 * Polynomial.X ^ 5 + 10 * Polynomial.X ^ 3 + 4 * Polynomial.X ∧
    (∀ k : ℕ, (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 2))))).k = 2 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 2))))) = k) ∧
    (∀ k : ℕ, (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 1))))).k = 1 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 (2 * k + 1))))) = k) ∧
    ((closureLink (toBraidWord (pos (torusWord 1 8)))).k = 2 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 8)))) = 3 ∧
      (braidSurface (toBraidWord (pos (torusWord 1 8)))).euler = -6) := by
  refine ⟨fun hn => two_strand_torus hn, ⟨rfl, rfl, conway_succ_succ⟩, conway_eight,
    seifertGenus_two_strand_even, seifertGenus_two_strand_odd, ?_⟩
  obtain ⟨hk, hg⟩ := seifertGenus_two_strand_even 3
  obtain ⟨-, -, -, -, -, -, he, -⟩ := two_strand_torus (n := 8) (by omega)
  exact ⟨hk, hg, by omega⟩

/-- **The genus of closed positive braids and of torus links.**
1. If a link with at least one component bounds a connected Seifert surface `S`, it has a unique Conway polynomial `P` over `ℤ`, and the
   degree of `P` is at most `1 - χ(S)`.
2. For a positive braid word with `ℓ` letters on `m + 1` strands in which every generator occurs, the surface of the closed braid is
   connected, `χ = m + 1 - ℓ` is the largest Euler characteristic of a connected Seifert surface of a link of this type, and the genus `g`
   is given by `2 g + m + μ = ℓ + 1` for `μ` components.
3. The torus link `T(n + 1, k)`, `k ≥ 1`, has `μ = gcd(n + 1, k)` components and genus `g` with `2 g + μ = n (k - 1) + 1`. -/
theorem genus_of_positive_braids_and_torus_links :
    (∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L), S.Connected → L.dedges.Nonempty →
      ∃ P : Polynomial ℤ, (∀ P', HasConway.{0} ⟦L⟧ P' ↔ P' = P) ∧ ∀ i, P.coeff i ≠ 0 → (i : ℤ) ≤ 1 - S.euler) ∧
    (∀ (m : ℕ) (w : List (Fin m)), (∀ i, i ∈ w) →
      (braidSurface (toBraidWord (pos w))).Connected ∧
      (braidSurface (toBraidWord (pos w))).euler = (m : ℤ) + 1 - w.length ∧
      (∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L), DeltaEquiv (closureLink (toBraidWord (pos w))) L → S.Connected →
        S.euler ≤ (braidSurface (toBraidWord (pos w))).euler) ∧
      2 * seifertGenus (closureLink (toBraidWord (pos w))) + m + (closureLink (toBraidWord (pos w))).k = w.length + 1) ∧
    ∀ n k : ℕ, 0 < k → (closureLink (toBraidWord (pos (torusWord n k)))).k = (n + 1).gcd k ∧
      2 * seifertGenus (closureLink (toBraidWord (pos (torusWord n k)))) + (n + 1).gcd k = n * (k - 1) + 1 := by
  refine ⟨fun L S hS hL => ?_, fun m w hw => ?_, fun n k hk => ?_⟩
  · obtain ⟨P, h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hS hL
    exact ⟨P, fun P' => ⟨fun h => h.unique h0, fun h => h ▸ h0⟩, hd⟩
  · obtain ⟨h1, h2, h3⟩ := braidSurface_minimal_of_positive w hw
    exact ⟨h1, h2, h3, by rw [closureLink_k_eq_components]; exact two_mul_seifertGenus_positive w hw⟩
  · exact ⟨by rw [closureLink_k_eq_components, components_torus], by rw [seifertGenus_torus hk]; exact torus_genus_eq hk⟩

end QOU.MathlibExt.PL.GeomBraid
