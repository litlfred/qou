import BraidKnotOctonion.BraidGroupNStrand
import BraidKnotOctonion.Vassiliev.FourTermRelation
import BraidKnotOctonion.Vassiliev.FourTermDegreeTwo
import BraidKnotOctonion.Vassiliev.BraidSingularSetup
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.GroupTheory.Perm.Support

/-!
# Drinfeld–Kohno Infinitesimal Braid Algebra, Bar-Natan 4T Closure & the `[CommRing R]` Braid-to-Chord Jet (`qou-bgq9`)

Math-only `[CommRing R]` formalization of the Drinfeld–Kohno infinitesimal pure-braid relations,
their cyclic-closure bridge to Bar-Natan's four-term chord-diagram relation (`FourTermRelation.lean`),
and the truncated `[CommRing R]` braid-to-chord-diagram jet read directly off `BraidWord n`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `Real.*`):

1. **§1 — Infinitesimal Braid / Drinfeld–Kohno Presentation, Casimir Centrality & Jucys–Murphy (`[CommRing R]`):**
   - `DrinfeldKohnoChordFamily t`: symmetric chord generators `t i j` (`t i i = 0`, `t i j = t j i`)
     satisfying disjoint-strand **locality** (`[t_{ij}, t_{kl}] = 0`) and the **infinitesimal 4T**
     relation (`[t_{ij}, t_{ik} + t_{jk}] = 0` and `[t_{ik}, t_{ij} + t_{jk}] = 0` for distinct `i, j, k`).
   - **`jucysMurphyChord_commute`**: proves the infinitesimal Jucys–Murphy theorem `[Y_k, Y_m] = 0`
     for all `k, m : Fin n` (`Y_k = ∑_{i < k} t_{i,k}`), reading commuting spectral shell sums off chord jets.
   - **`totalChordCasimir_central`**: proves division-freely over arbitrary rings that the total chord
     Casimir `Ω_n = ∑_{i < j} t_{i,j} = ∑_k Y_k` commutes with **every** generator `t_{a,b}`.

2. **§2 — Concrete `R[S_n]` Transposition Realization & Bar-Natan `FourTermRelation` Closure Bridge:**
   - **`symmGroupChord_drinfeldKohno`**: proves over every `[CommRing R]` and every `n : ℕ` that
     off-diagonal transpositions `(i j) ∈ MonoidAlgebra R (Perm (Fin n))` satisfy `DrinfeldKohnoChordFamily`,
     yielding classical Young–Jucys–Murphy commutativity (`youngJucysMurphy_commute`) as an immediate corollary.
   - **`cyclicClosureDK3_012_eq_fourTermRelator` & `cyclicClosureDK3_mem_fourTermSubmodule`**: proves
     the explicit positional closure link from `qou-bgq9`: closing `3` strands cyclically into one circle
     sends the Drinfeld–Kohno near commutator `[t_{ij}, t_{ik} + t_{jk}]` **into `fourTermSubmodule R`**
     (`FourTermRelation.lean`), with `[t_{01}, t_{02} + t_{12}]` mapping identically to
     `fourTermRelator R (ChordDiagram.adjacentPairs 2) 0 0`.

3. **§3 — Truncated `[CommRing R]` Braid-to-Chord Jets Directly off `BraidWord n`:**
   - **Untwisted `TrivSqZeroExt R A` (`R[ε]/(ε²)`) jet (`trivSqZeroBraidJet`):** proves inverse cancellation
     and far-commutativity directly from `locality`.
   - **Semidirect degree-1 twisted jet `braidWordChordJet1` (`Perm (Fin n) ⋉ A`):** maps `σ_i^± ↦ (s_i, ± t_{i,i+1})`
     and proves exact invariance under **all** Artin braid relations (`σ_i σ_i⁻¹ = 1`, far commutativity,
     and the Yang–Baxter braid relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`!).
   - **Direct `BraidWord` readouts:**
     - `chordJet1_electronWord`: `e⁻ = σ₀σ₁σ₀ ∈ BraidWord 3` evaluates to `(swap 0 2, Ω_3 = t_{01} + t_{02} + t_{12})`;
     - `chordJet1_fullTwist3`: full twist `Δ₃² = (σ₀σ₁σ₀)²` evaluates to `(1, Ω_3 + Ω_3)`;
     - `chordJet1_figureEightWord`: `4₁ = (σ₀σ₁⁻¹)²` evaluates to `(swap 0 1 * swap 1 2 * ..., t_{12} - t_{02})`;
     - `chordJet1_borromeanWord`: Borromean `𝓑₃ = (σ₀σ₁⁻¹)³` evaluates to **`(1, 0)`** in every
       Drinfeld–Kohno representation (vanishing pairwise linking numbers);
     - `chordJet1_writhe_readout`: specializing to the constant `ℤ`-chord family recovers `w.writhe`
       identically for every `w : BraidWord n`.
   - **Degree-2 pure-braid & semidirect braid-word jets (`PureBraidJet2`, `BraidChordJet2`, division-free!):**
     - `pureBraidJet2_artin_triple_iff_fourTerm`: `(1 + ε t_{ij})(1 + ε t_{ik})(1 + ε t_{jk}) ≡
       (1 + ε t_{ik})(1 + ε t_{jk})(1 + ε t_{ij}) (mod ε³)` **iff** `[t_{ij}, t_{ik} + t_{jk}] = 0`;
     - `chordJet2_borromeanWord_coeff_threeCycle`: proves that while `borromeanBraidWord3` vanishes at
       degree 1, its degree-2 chord jet in `ℤ[S₃]` has `(0 1 2)`-coefficient **`3 ≠ 0`**.

-- Ref: [kohno1987] Ann. Inst. Fourier 37 (1987), 139–160
-- Ref: [barnatan1995] Topology 34 (1995), 423–472
-/

namespace QOU.KnotTheory.Vassiliev

open QOU.BraidKnot Equiv
open scoped BigOperators

/-! ## §1 — Drinfeld–Kohno Infinitesimal Braid Relations, Jucys–Murphy & Casimir Centrality -/

/-- Symmetric chord-generator family `t : Fin n → Fin n → A` in an associative ring `A`
satisfying the Drinfeld–Kohno infinitesimal pure-braid relations:
diagonal vanishing, symmetry, disjoint-strand locality, and the 3-strand infinitesimal 4T relation. -/
structure DrinfeldKohnoChordFamily {n : ℕ} {A : Type*} [Ring A]
    (t : Fin n → Fin n → A) : Prop where
  diag_zero : ∀ i : Fin n, t i i = 0
  symm : ∀ i j : Fin n, t i j = t j i
  locality : ∀ i j k l : Fin n,
    i ≠ k → i ≠ l → j ≠ k → j ≠ l → Commute (t i j) (t k l)
  fourTerm : ∀ i j k : Fin n,
    i ≠ j → i ≠ k → j ≠ k → Commute (t i j) (t i k + t j k)

section AbstractDrinfeldKohno

variable {n : ℕ} {A : Type*} [Ring A] {t : Fin n → Fin n → A}

/-- Disjoint-strand commutator form `[t_{ij}, t_{kl}] = 0`. -/
theorem drinfeldKohno_locality_commutator (ht : DrinfeldKohnoChordFamily t)
    {i j k l : Fin n} (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
    t i j * t k l - t k l * t i j = 0 :=
  sub_eq_zero.mpr (ht.locality i j k l hik hil hjk hjl)

/-- Dual infinitesimal 4T commutation `Commute (t i k) (t i j + t j k)` for distinct `i, j, k`. -/
theorem drinfeldKohno_fourTerm_right (ht : DrinfeldKohnoChordFamily t)
    {i j k : Fin n} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    Commute (t i k) (t i j + t j k) := by
  have h := ht.fourTerm i k j hik hij hjk.symm
  rwa [ht.symm k j] at h

/-- Commutator form of both infinitesimal 4T relations:
`[t_{ij}, t_{ik} + t_{jk}] = 0` and `[t_{ik}, t_{ij} + t_{jk}] = 0`. -/
theorem drinfeldKohno_fourTerm_commutators (ht : DrinfeldKohnoChordFamily t)
    {i j k : Fin n} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    t i j * (t i k + t j k) - (t i k + t j k) * t i j = 0 ∧
    t i k * (t i j + t j k) - (t i j + t j k) * t i k = 0 :=
  ⟨sub_eq_zero.mpr (ht.fourTerm i j k hij hik hjk),
   sub_eq_zero.mpr (drinfeldKohno_fourTerm_right ht hij hik hjk)⟩

/-- Infinitesimal Jucys–Murphy chord sum `Y_k = ∑_{i < k} t_{i, k}`. -/
def jucysMurphyChord (t : Fin n → Fin n → A) (k : Fin n) : A :=
  ∑ i ∈ Finset.univ.filter (fun i : Fin n => i < k), t i k

/-- Sub-braid centrality: every chord generator `t_{i,k}` on strands `< m` commutes with `Y_m`. -/
theorem commute_jucysMurphyChord_of_lt (ht : DrinfeldKohnoChordFamily t)
    {i k m : Fin n} (him : i < m) (hkm : k < m) :
    Commute (t i k) (jucysMurphyChord t m) := by
  by_cases hik : i = k
  · subst hik
    rw [ht.diag_zero]
    exact Commute.zero_left _
  · unfold jucysMurphyChord
    set S : Finset (Fin n) := Finset.univ.filter (fun j : Fin n => j < m)
    have hiS : i ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ i, him⟩
    have hkS : k ∈ S.erase i :=
      Finset.mem_erase.mpr ⟨Ne.symm hik, Finset.mem_filter.mpr ⟨Finset.mem_univ k, hkm⟩⟩
    rw [← Finset.add_sum_erase S (fun j => t j m) hiS]
    rw [← Finset.add_sum_erase (S.erase i) (fun j => t j m) hkS]
    rw [← add_assoc]
    refine Commute.add_right (ht.fourTerm i k m hik him.ne hkm.ne) ?_
    refine Commute.sum_right _ _ _ fun j hj => ?_
    have hj_ne_k : j ≠ k := (Finset.mem_erase.mp hj).1
    have hj_in_erase_i : j ∈ S.erase i := (Finset.mem_erase.mp hj).2
    have hj_ne_i : j ≠ i := (Finset.mem_erase.mp hj_in_erase_i).1
    exact ht.locality i k j m hj_ne_i.symm him.ne hj_ne_k.symm hkm.ne

/-- **Infinitesimal Jucys–Murphy Theorem (`0 sorry`):**
The Jucys–Murphy chord sums `Y_k = ∑_{i < k} t_{i,k}` pairwise commute for all `k, m : Fin n`. -/
theorem jucysMurphyChord_commute (ht : DrinfeldKohnoChordFamily t) (k m : Fin n) :
    Commute (jucysMurphyChord t k) (jucysMurphyChord t m) := by
  rcases lt_trichotomy k m with hkm | rfl | hmk
  · refine Commute.sum_left _ _ _ fun i hi => ?_
    have hik : i < k := (Finset.mem_filter.mp hi).2
    exact commute_jucysMurphyChord_of_lt ht (lt_trans hik hkm) hkm
  · exact Commute.refl _
  · refine (Commute.sum_left _ _ _ fun i hi => ?_).symm
    have him : i < m := (Finset.mem_filter.mp hi).2
    exact commute_jucysMurphyChord_of_lt ht (lt_trans him hmk) hmk

theorem jucysMurphyChord_commutator_eq_zero (ht : DrinfeldKohnoChordFamily t) (k m : Fin n) :
    jucysMurphyChord t k * jucysMurphyChord t m -
      jucysMurphyChord t m * jucysMurphyChord t k = 0 :=
  sub_eq_zero.mpr (jucysMurphyChord_commute ht k m)

/-- Total Drinfeld–Kohno chord Casimir `Ω_n = ∑_{i < j} t_{i, j}` (infinitesimal full twist). -/
def totalChordCasimir (t : Fin n → Fin n → A) : A :=
  ∑ p ∈ Finset.univ.filter (fun p : Fin n × Fin n => p.1 < p.2), t p.1 p.2

/-- Exact decomposition of the total chord Casimir into Jucys–Murphy shell sums: `Ω_n = ∑_k Y_k`. -/
theorem totalChordCasimir_eq_sum_jucysMurphy (t : Fin n → Fin n → A) :
    totalChordCasimir t = ∑ k : Fin n, jucysMurphyChord t k := by
  unfold totalChordCasimir jucysMurphyChord
  simp only [Finset.sum_filter]
  rw [← Finset.univ_product_univ, Finset.sum_product_right]

/-- Ordered-pair helper `ordPair u v = (min u v, max u v)`. -/
def ordPair (u v : Fin n) : Fin n × Fin n :=
  if u < v then (u, v) else (v, u)

theorem t_ordPair (ht : DrinfeldKohnoChordFamily t) (u v : Fin n) :
    t (ordPair u v).1 (ordPair u v).2 = t u v := by
  unfold ordPair
  split_ifs
  · rfl
  · exact ht.symm v u

theorem ordPair_fst_lt_snd {u v : Fin n} (huv : u ≠ v) :
    (ordPair u v).1 < (ordPair u v).2 := by
  unfold ordPair
  split_ifs with h
  · exact h
  · exact lt_of_le_of_ne (not_lt.mp h) huv.symm

/-- Given `a < b` and an incident ordered pair `p ≠ (a, b)`, extracts the unique endpoint `∉ {a, b}`. -/
def otherEndpoint (a b : Fin n) (p : Fin n × Fin n) : Fin n :=
  if p.1 = a ∨ p.1 = b then p.2 else p.1

/-- **Total Chord Casimir Centrality (`totalChordCasimir_central`, `0 sorry`, division-free):**
In **every** Drinfeld–Kohno algebra (over any commutative base ring `R`, without needing `2`
invertible), `Ω_n = ∑_{i < j} t_{i,j}` commutes with **every** generator `t_{a,b}`. -/
theorem totalChordCasimir_central (ht : DrinfeldKohnoChordFamily t) (a b : Fin n) :
    Commute (totalChordCasimir t) (t a b) := by
  suffices hlt : ∀ u v : Fin n, u < v → Commute (totalChordCasimir t) (t u v) by
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact hlt a b hab
    · rw [ht.diag_zero]; exact Commute.zero_right _
    · rw [ht.symm a b]; exact hlt b a hba
  intro a b hab
  unfold totalChordCasimir
  set Pairs : Finset (Fin n × Fin n) := Finset.univ.filter (fun p : Fin n × Fin n => p.1 < p.2)
  let isDisj : Fin n × Fin n → Prop := fun p => p.1 ≠ a ∧ p.1 ≠ b ∧ p.2 ≠ a ∧ p.2 ≠ b
  letI : DecidablePred isDisj := fun p => inferInstanceAs (Decidable (p.1 ≠ a ∧ p.1 ≠ b ∧ p.2 ≠ a ∧ p.2 ≠ b))
  rw [← Finset.sum_filter_add_sum_filter_not Pairs isDisj (fun p => t p.1 p.2)]
  refine Commute.add_left ?_ ?_
  · refine Commute.sum_left _ _ _ fun p hp => ?_
    obtain ⟨_, h1a, h1b, h2a, h2b⟩ := Finset.mem_filter.mp hp
    exact ht.locality p.1 p.2 a b h1a h1b h2a h2b
  · set Hit : Finset (Fin n × Fin n) := Pairs.filter (fun p => ¬ isDisj p)
    have hab_mem : (a, b) ∈ Hit := by
      refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hab⟩, ?_⟩
      intro hd; exact hd.1 rfl
    rw [← Finset.add_sum_erase Hit (fun p => t p.1 p.2) hab_mem]
    refine Commute.add_left (Commute.refl (t a b)) ?_
    set Hit' : Finset (Fin n × Fin n) := Hit.erase (a, b)
    set Other : Finset (Fin n) := (Finset.univ.erase a).erase b
    have hmaps : ∀ p ∈ Hit', otherEndpoint a b p ∈ Other := by
      intro p hp
      rcases p with ⟨u, v⟩
      obtain ⟨hp_ne, hp_hit⟩ := Finset.mem_erase.mp hp
      obtain ⟨hp_pairs, _⟩ := Finset.mem_filter.mp hp_hit
      have hp_lt : u < v := (Finset.mem_filter.mp hp_pairs).2
      unfold otherEndpoint
      dsimp only
      split_ifs with h1
      · refine Finset.mem_erase.mpr ⟨?_, Finset.mem_erase.mpr ⟨?_, Finset.mem_univ _⟩⟩
        · intro hvb
          subst hvb
          rcases h1 with rfl | rfl
          · exact hp_ne rfl
          · exact lt_irrefl u hp_lt
        · intro hva
          subst hva
          rcases h1 with rfl | rfl
          · exact lt_irrefl u hp_lt
          · exact lt_asymm hab hp_lt
      · push_neg at h1
        exact Finset.mem_erase.mpr ⟨h1.2, Finset.mem_erase.mpr ⟨h1.1, Finset.mem_univ _⟩⟩
    rw [← Finset.sum_fiberwise_of_maps_to hmaps]
    refine Commute.sum_left _ _ _ fun c hc => ?_
    have hcb : c ≠ b := (Finset.mem_erase.mp hc).1
    have hca : c ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp hc).2).1
    have hpair_ne : ordPair a c ≠ ordPair b c := by
      unfold ordPair
      split_ifs with hac hbc <;> intro heq
      · exact hab.ne (congrArg Prod.fst heq)
      · exact hca (congrArg Prod.fst heq).symm
      · exact hcb (congrArg Prod.fst heq)
      · exact hab.ne (congrArg Prod.snd heq)
    have hmem_ord : ∀ x : Fin n, (x = a ∨ x = b) → x ≠ c → ordPair x c ≠ (a, b) →
        ordPair x c ∈ Hit' ∧ otherEndpoint a b (ordPair x c) = c := by
      intro x hx hxc hne_ab
      by_cases hxc_lt : x < c
      · have hop : ordPair x c = (x, c) := if_pos hxc_lt
        rw [hop] at hne_ab ⊢
        refine ⟨Finset.mem_erase.mpr ⟨hne_ab, Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxc_lt⟩, ?_⟩⟩, ?_⟩
        · intro hd
          rcases hx with rfl | rfl
          · exact hd.1 rfl
          · exact hd.2.1 rfl
        · unfold otherEndpoint; dsimp only; exact if_pos hx
      · have hcx_lt : c < x := lt_of_le_of_ne (not_lt.mp hxc_lt) hxc.symm
        have hop : ordPair x c = (c, x) := if_neg hxc_lt
        rw [hop] at hne_ab ⊢
        refine ⟨Finset.mem_erase.mpr ⟨hne_ab, Finset.mem_filter.mpr
          ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, hcx_lt⟩, ?_⟩⟩, ?_⟩
        · intro hd
          rcases hx with rfl | rfl
          · exact hd.2.2.1 rfl
          · exact hd.2.2.2 rfl
        · unfold otherEndpoint; dsimp only
          exact if_neg (by rintro (rfl | rfl); exacts [hca rfl, hcb rfl])
    have hfiber : Hit'.filter (fun p => otherEndpoint a b p = c) = {ordPair a c, ordPair b c} := by
      ext ⟨u, v⟩
      simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
      constructor
      · rintro ⟨hp_hit', hoth⟩
        obtain ⟨_, hp_hit⟩ := Finset.mem_erase.mp hp_hit'
        obtain ⟨hp_pairs, hp_not_disj⟩ := Finset.mem_filter.mp hp_hit
        have hp_lt : u < v := (Finset.mem_filter.mp hp_pairs).2
        unfold otherEndpoint at hoth
        dsimp only at hoth
        by_cases h1 : u = a ∨ u = b
        · rw [if_pos h1] at hoth
          subst hoth
          rcases h1 with rfl | rfl
          · left; unfold ordPair; exact (if_pos hp_lt).symm
          · right; unfold ordPair; exact (if_pos hp_lt).symm
        · rw [if_neg h1] at hoth
          subst hoth
          push_neg at h1
          have h2 : v = a ∨ v = b := by
            by_contra h2n
            push_neg at h2n
            exact hp_not_disj ⟨h1.1, h1.2, h2n.1, h2n.2⟩
          rcases h2 with rfl | rfl
          · left; unfold ordPair; exact (if_neg (lt_asymm hp_lt)).symm
          · right; unfold ordPair; exact (if_neg (lt_asymm hp_lt)).symm
      · rintro (heq | heq)
        · rw [heq]
          refine hmem_ord a (Or.inl rfl) hca.symm ?_
          unfold ordPair; split_ifs <;> intro habs
          · exact hcb (congrArg Prod.snd habs)
          · exact hca (congrArg Prod.fst habs)
        · rw [heq]
          refine hmem_ord b (Or.inr rfl) hcb.symm ?_
          unfold ordPair; split_ifs <;> intro habs
          · exact hab.ne.symm (congrArg Prod.fst habs)
          · exact hca (congrArg Prod.fst habs)
    rw [hfiber, Finset.sum_pair hpair_ne, t_ordPair ht a c, t_ordPair ht b c]
    exact (ht.fourTerm a b c hab.ne hca.symm hcb.symm).symm

theorem totalChordCasimir_commutator_eq_zero (ht : DrinfeldKohnoChordFamily t) (a b : Fin n) :
    totalChordCasimir t * t a b - t a b * totalChordCasimir t = 0 :=
  sub_eq_zero.mpr (totalChordCasimir_central ht a b)

end AbstractDrinfeldKohno

/-! ## §2 — Concrete `[CommRing R]` Realization in `R[S_n]` & Bar-Natan 4T Closure Bridge -/

section SymmGroupAndBarNatanBridge

/-- Conjugation `(i j) (i k) (i j) = (j k)` in `Perm (Fin n)` for pairwise distinct `i, j, k`. -/
theorem perm_swap_conj {n : ℕ} {i j k : Fin n}
    (_hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    swap i j * swap i k * swap i j = swap j k := by
  have h := swap_apply_apply (swap i j) i k
  rw [swap_apply_left, swap_apply_of_ne_of_ne hik.symm hjk.symm, swap_inv] at h
  exact h.symm

theorem perm_swap_mul_left {n : ℕ} {i j k : Fin n}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    swap i j * swap i k = swap j k * swap i j := by
  rw [← perm_swap_conj hij hik hjk, mul_assoc, swap_mul_self, mul_one]

theorem perm_swap_mul_right {n : ℕ} {i j k : Fin n}
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    swap i j * swap j k = swap i k * swap i j := by
  have h := perm_swap_mul_left hij.symm hjk hik
  rwa [swap_comm j i] at h

/-- Concrete `[CommRing R]` chord family in the symmetric group algebra `R[S_n]`:
`t_{i,j} = (i j)` for `i ≠ j` and `0` on the diagonal (`0` division, valid over `ℤ` and `𝔽₂`). -/
noncomputable def symmGroupChord (R : Type*) [CommRing R] {n : ℕ} (i j : Fin n) :
    MonoidAlgebra R (Perm (Fin n)) :=
  if i = j then 0 else MonoidAlgebra.of R (Perm (Fin n)) (swap i j)

/-- **Transposition Realization Theorem (`0 sorry`):**
For every commutative ring `R` and every `n : ℕ`, `symmGroupChord R` satisfies
`DrinfeldKohnoChordFamily` in `MonoidAlgebra R (Perm (Fin n))`. -/
theorem symmGroupChord_drinfeldKohno (R : Type*) [CommRing R] (n : ℕ) :
    DrinfeldKohnoChordFamily (symmGroupChord R (n := n)) where
  diag_zero i := by simp [symmGroupChord]
  symm i j := by
    unfold symmGroupChord
    by_cases hij : i = j
    · subst hij; rfl
    · rw [if_neg hij, if_neg (Ne.symm hij), swap_comm]
  locality i j k l hik hil hjk hjl := by
    unfold symmGroupChord
    by_cases hij : i = j
    · rw [if_pos hij]; exact Commute.zero_left _
    by_cases hkl : k = l
    · rw [if_pos hkl]; exact Commute.zero_right _
    rw [if_neg hij, if_neg hkl]
    have hdisj : Perm.Disjoint (swap i j) (swap k l) := by
      intro x
      by_cases hx1 : x = i
      · subst hx1; right; exact swap_apply_of_ne_of_ne hik hil
      by_cases hx2 : x = j
      · subst hx2; right; exact swap_apply_of_ne_of_ne hjk hjl
      left; exact swap_apply_of_ne_of_ne hx1 hx2
    exact hdisj.commute.map (MonoidAlgebra.of R (Perm (Fin n)))
  fourTerm i j k hij hik hjk := by
    unfold symmGroupChord Commute SemiconjBy
    rw [if_neg hij, if_neg hik, if_neg hjk]
    rw [mul_add, add_mul, ← map_mul, ← map_mul, ← map_mul, ← map_mul,
      perm_swap_mul_left hij hik hjk, perm_swap_mul_right hij hik hjk, add_comm]

/-- Non-vacuity of `symmGroupChord R`: over any `[Nontrivial R]` and `2 ≤ n`, `t_{0,1} ≠ 0`. -/
theorem symmGroupChord_ne_zero (R : Type*) [CommRing R] [Nontrivial R] {n : ℕ} (hn : 2 ≤ n) :
    symmGroupChord R (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩ ≠ 0 := by
  have h01 : (⟨0, by omega⟩ : Fin n) ≠ ⟨1, by omega⟩ := fun h => by
    have hv := congrArg Fin.val h; simp at hv
  unfold symmGroupChord
  rw [if_neg h01]
  intro hzero
  have h1 := congrArg (fun x : MonoidAlgebra R (Perm (Fin n)) =>
    x.coeff (swap (⟨0, by omega⟩ : Fin n) ⟨1, by omega⟩)) hzero
  simp [MonoidAlgebra.of_apply] at h1

/-- Classical Young–Jucys–Murphy commutativity in `R[S_n]` over arbitrary `[CommRing R]`,
recovered as a direct specialization of `jucysMurphyChord_commute`. -/
theorem youngJucysMurphy_commute (R : Type*) [CommRing R] {n : ℕ} (k m : Fin n) :
    Commute (jucysMurphyChord (symmGroupChord R (n := n)) k)
            (jucysMurphyChord (symmGroupChord R (n := n)) m) :=
  jucysMurphyChord_commute (symmGroupChord_drinfeldKohno R n) k m

/-- The second isolated degree-2 chord diagram `(0 3)(1 2)` (complementing `adjacentPairs 2 = (0 1)(2 3)`
and `crossed = (0 2)(1 3)` from `FourTermDegreeTwo.lean`). -/
def shiftedAdjacentTwo : ChordDiagram 2 where
  pairing := swap 0 3 * swap 1 2
  involutive := by intro x; fin_cases x <;> decide
  fixedPointFree := by intro x; fin_cases x <;> decide

/-- Unordered chord labels on `3` strands (`01`, `02`, `12`). -/
inductive Strand3Chord : Type
  | c01 : Strand3Chord
  | c02 : Strand3Chord
  | c12 : Strand3Chord
  deriving DecidableEq, Repr

/-- Maps distinct `(i, j) : Fin 3 × Fin 3` symmetrically to its `Strand3Chord` (`c01` fallback on diagonal). -/
def strand3ChordOf (i j : Fin 3) : Strand3Chord :=
  match i.val, j.val with
  | 0, 1 | 1, 0 => .c01
  | 0, 2 | 2, 0 => .c02
  | 1, 2 | 2, 1 => .c12
  | _, _ => .c01

/-- Cyclic strand-closure (`strand 0 → strand 1 → strand 2 → strand 0`, bottom height `0` before
top height `1` on each strand) of a 2-chord pure-braid word `(e₁, e₂)` into `ChordDiagram 2`:
- Repeated chords (`(e, e)`): two parallel chords along the same two strands cross -> `crossed`;
- `(c01, c02)`, `(c12, c01)`, and `(c02, c12)` -> `crossed` `(0 2)(1 3)`;
- `(c01, c12)` -> `ChordDiagram.adjacentPairs 2` `(0 1)(2 3)`;
- `(c02, c01)` and `(c12, c02)` -> `shiftedAdjacentTwo` `(0 3)(1 2)`. -/
def cyclicClosureTwoChords3 : Strand3Chord → Strand3Chord → ChordDiagram 2
  | .c01, .c01 => crossed
  | .c02, .c02 => crossed
  | .c12, .c12 => crossed
  | .c01, .c02 => crossed
  | .c12, .c01 => crossed
  | .c02, .c12 => crossed
  | .c01, .c12 => ChordDiagram.adjacentPairs 2
  | .c02, .c01 => shiftedAdjacentTwo
  | .c12, .c02 => shiftedAdjacentTwo

/-- Positional verification against the explicit circular endpoint-ordering algorithm:
for each pair `(e₁, e₂)`, reading `(strand s, height h)` in lexicographic order `(s ∈ 0..2, h ∈ 0..1)`
produces the exact `Perm (Fin 4)` of `cyclicClosureTwoChords3 e₁ e₂`. -/
def chordTouchesStrand3 (e : Strand3Chord) (s : Fin 3) : Bool :=
  match e, s.val with
  | .c01, 0 | .c01, 1 => true
  | .c02, 0 | .c02, 2 => true
  | .c12, 1 | .c12, 2 => true
  | _, _ => false

def positionalCirclePts3 (e₁ e₂ : Strand3Chord) : List (Fin 3 × Fin 2) :=
  ([0, 1, 2] : List (Fin 3)).flatMap fun s =>
    (if chordTouchesStrand3 e₁ s then [(s, (0 : Fin 2))] else []) ++
    (if chordTouchesStrand3 e₂ s then [(s, (1 : Fin 2))] else [])

theorem cyclicClosureTwoChords3_matches_positional_circle :
    ∀ e₁ e₂ : Strand3Chord,
      (positionalCirclePts3 e₁ e₂).length = 4 ∧
      ∀ a b : Fin 4,
        (cyclicClosureTwoChords3 e₁ e₂).pairing a = b →
          ((positionalCirclePts3 e₁ e₂).getD a.val (0, 0)).2 =
            ((positionalCirclePts3 e₁ e₂).getD b.val (0, 0)).2 ∧ a ≠ b := by
  intro e₁ e₂
  cases e₁ <;> cases e₂ <;> decide

/-- Cyclic closure of the 3-strand Drinfeld–Kohno near commutator
`t_{ij}(t_{ik} + t_{jk}) - (t_{ik} + t_{jk}) t_{ij}` in `CDModule R 2`. -/
noncomputable def cyclicClosureDK3Relator (R : Type*) [CommRing R] (i j k : Fin 3) :
    CDModule R 2 :=
  let e_ij := strand3ChordOf i j
  let e_ik := strand3ChordOf i k
  let e_jk := strand3ChordOf j k
  CDModule.of (cyclicClosureTwoChords3 e_ij e_ik) +
    CDModule.of (cyclicClosureTwoChords3 e_ij e_jk) -
    CDModule.of (cyclicClosureTwoChords3 e_ik e_ij) -
    CDModule.of (cyclicClosureTwoChords3 e_jk e_ij)

theorem adjacentPairsTwo_admissible_zero :
    FourTermAdmissible (ChordDiagram.adjacentPairs 2) 0 := by
  unfold FourTermAdmissible ChordDiagram.adjacentPairs adjPairFun
  decide

/-- **Exact Bar-Natan 4T Closure Identity (`qou-bgq9`, `0 sorry`):**
Over **every** `[CommRing R]`, the cyclic closure of `[t_{01}, t_{02} + t_{12}]` in `CDModule R 2`
equals `⟨(0 1)(2 3)⟩ - ⟨(0 3)(1 2)⟩`, which is **identically equal** to Bar-Natan's
`fourTermRelator R (ChordDiagram.adjacentPairs 2) 0 0`! -/
theorem cyclicClosureDK3_012_eq_fourTermRelator (R : Type*) [CommRing R] :
    cyclicClosureDK3Relator R 0 1 2 =
      fourTermRelator R (ChordDiagram.adjacentPairs 2) 0 0 := by
  have hg2 : (ChordDiagram.adjacentPairs 2).conj (finRotate 4 ^ (0 : ℕ) * gapPerm 4 2) =
      ChordDiagram.adjacentPairs 2 := by
    apply ChordDiagram.ext; decide
  have hg0 : (ChordDiagram.adjacentPairs 2).conj (finRotate 4 ^ (0 : ℕ) * gapPerm 4 0) =
      shiftedAdjacentTwo := by
    apply ChordDiagram.ext; decide
  have hp1 : ((ChordDiagram.adjacentPairs 2).pairing 0).val = 1 := by decide
  unfold cyclicClosureDK3Relator fourTermRelator
  simp only [Fin.val_zero, zero_add, hp1]
  rw [hg2, hg0]
  change CDModule.of crossed + CDModule.of (ChordDiagram.adjacentPairs 2) -
      CDModule.of shiftedAdjacentTwo - CDModule.of crossed = _
  abel

/-- **All 6 Three-Strand Drinfeld–Kohno Near Commutators Close into `fourTermSubmodule R` (`0 sorry`):**
For **every** triple of distinct strands `i, j, k : Fin 3` and **every** `[CommRing R]`,
`cyclicClosureDK3Relator R i j k ∈ fourTermSubmodule R` (and hence vanishes under every
`w : WeightSystem R 2`). -/
theorem cyclicClosureDK3_mem_fourTermSubmodule (R : Type*) [CommRing R]
    {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    cyclicClosureDK3Relator R i j k ∈ fourTermSubmodule R (n := 2) := by
  have hbase : fourTermRelator R (ChordDiagram.adjacentPairs 2) 0 0 ∈
      fourTermSubmodule R (n := 2) :=
    Submodule.subset_span ⟨ChordDiagram.adjacentPairs 2, 0, 0, adjacentPairsTwo_admissible_zero, rfl⟩
  rw [← cyclicClosureDK3_012_eq_fourTermRelator R] at hbase
  have h012 : cyclicClosureDK3Relator R 0 1 2 =
      CDModule.of (ChordDiagram.adjacentPairs 2) - CDModule.of shiftedAdjacentTwo := by
    unfold cyclicClosureDK3Relator
    change CDModule.of crossed + CDModule.of (ChordDiagram.adjacentPairs 2) -
      CDModule.of shiftedAdjacentTwo - CDModule.of crossed = _
    abel
  fin_cases i <;> fin_cases j <;> fin_cases k <;> dsimp only at hij hik hjk ⊢
  all_goals try exact False.elim (hij rfl)
  all_goals try exact False.elim (hik rfl)
  all_goals try exact False.elim (hjk rfl)
  · -- (0, 1, 2)
    exact hbase
  · -- (0, 2, 1): = 0
    have heq : cyclicClosureDK3Relator R 0 2 1 = 0 := by
      unfold cyclicClosureDK3Relator strand3ChordOf cyclicClosureTwoChords3
      simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two]
      abel
    change cyclicClosureDK3Relator R 0 2 1 ∈ _
    rw [heq]; exact Submodule.zero_mem _
  · -- (1, 0, 2): = cyclicClosureDK3Relator R 0 1 2
    have heq : cyclicClosureDK3Relator R 1 0 2 = cyclicClosureDK3Relator R 0 1 2 := by
      rw [h012]
      unfold cyclicClosureDK3Relator strand3ChordOf cyclicClosureTwoChords3
      simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two]
      abel
    change cyclicClosureDK3Relator R 1 0 2 ∈ _
    rw [heq]; exact hbase
  · -- (1, 2, 0): = - cyclicClosureDK3Relator R 0 1 2
    have heq : cyclicClosureDK3Relator R 1 2 0 = - cyclicClosureDK3Relator R 0 1 2 := by
      rw [h012]
      unfold cyclicClosureDK3Relator strand3ChordOf cyclicClosureTwoChords3
      simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two]
      abel
    change cyclicClosureDK3Relator R 1 2 0 ∈ _
    rw [heq]; exact Submodule.neg_mem _ hbase
  · -- (2, 0, 1): = 0
    have heq : cyclicClosureDK3Relator R 2 0 1 = 0 := by
      unfold cyclicClosureDK3Relator strand3ChordOf cyclicClosureTwoChords3
      simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two]
      abel
    change cyclicClosureDK3Relator R 2 0 1 ∈ _
    rw [heq]; exact Submodule.zero_mem _
  · -- (2, 1, 0): = - cyclicClosureDK3Relator R 0 1 2
    have heq : cyclicClosureDK3Relator R 2 1 0 = - cyclicClosureDK3Relator R 0 1 2 := by
      rw [h012]
      unfold cyclicClosureDK3Relator strand3ChordOf cyclicClosureTwoChords3
      simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two]
      abel
    change cyclicClosureDK3Relator R 2 1 0 ∈ _
    rw [heq]; exact Submodule.neg_mem _ hbase

end SymmGroupAndBarNatanBridge

/-! ## §3 — Truncated `[CommRing R]` Braid-to-Chord Jets & Direct `BraidWord` Readouts -/

section BraidToChordJets

/-- Adjacent strand endpoints `(i, i + 1)` in `Fin n` for a braid generator `g : Fin (n - 1)`. -/
def genLeft {n : ℕ} (g : Fin (n - 1)) : Fin n := ⟨g.val, by omega⟩
def genRight {n : ℕ} (g : Fin (n - 1)) : Fin n := ⟨g.val + 1, by omega⟩

theorem genLeft_ne_genRight {n : ℕ} (g : Fin (n - 1)) : genLeft g ≠ genRight g := by
  intro h
  have hv := congrArg Fin.val h
  simp [genLeft, genRight] at hv

/-- Underlying adjacent transposition `s_g = (g, g + 1) ∈ Perm (Fin n)`. -/
def genPerm {n : ℕ} (g : Fin (n - 1)) : Perm (Fin n) :=
  swap (genLeft g) (genRight g)

/-! ### §3A — Untwisted `DualNumber A` (`A[ε]/(ε²)`) Infinitesimal Crossing Jet -/

/-- Untwisted `A[ε]/(ε²)` (`DualNumber A = TrivSqZeroExt A A`) crossing factor `1 ± ε t_{g, g+1}`
over any `[CommRing R]`-algebra `A`. -/
def dualNumberCrossingJet {A : Type*} [Ring A]
    {n : ℕ} (t : Fin n → Fin n → A) (c : BraidCrossing n) : DualNumber A :=
  TrivSqZeroExt.inl 1 +
    TrivSqZeroExt.inr (if c.positive then t (genLeft c.gen) (genRight c.gen)
                       else -t (genLeft c.gen) (genRight c.gen))

/-- Untwisted `DualNumber A` product jet on `BraidWord n`. -/
def dualNumberBraidJet {A : Type*} [Ring A]
    {n : ℕ} (t : Fin n → Fin n → A) (w : BraidWord n) : DualNumber A :=
  (w.map (dualNumberCrossingJet t)).prod

theorem dualNumberBraidJet_append {A : Type*} [Ring A]
    {n : ℕ} (t : Fin n → Fin n → A) (u v : BraidWord n) :
    dualNumberBraidJet t (u ++ v) = dualNumberBraidJet t u * dualNumberBraidJet t v := by
  simp [dualNumberBraidJet, List.map_append, List.prod_append]

theorem dualNumberCrossingJet_inv_cancel {A : Type*} [Ring A]
    {n : ℕ} (t : Fin n → Fin n → A) (g : Fin (n - 1)) :
    dualNumberCrossingJet t ⟨g, true⟩ * dualNumberCrossingJet t ⟨g, false⟩ = 1 ∧
    dualNumberCrossingJet t ⟨g, false⟩ * dualNumberCrossingJet t ⟨g, true⟩ = 1 := by
  constructor <;>
  · ext
    · simp [dualNumberCrossingJet]
    · simp [dualNumberCrossingJet]

theorem dualNumberCrossingJet_comm {A : Type*} [Ring A]
    {n : ℕ} (t : Fin n → Fin n → A) (c₁ c₂ : BraidCrossing n) :
    dualNumberCrossingJet t c₁ * dualNumberCrossingJet t c₂ =
      dualNumberCrossingJet t c₂ * dualNumberCrossingJet t c₁ := by
  unfold dualNumberCrossingJet
  cases c₁.positive <;> cases c₂.positive <;>
    · ext
      · simp
      · simp [add_comm]

/-! ### §3B — Semidirect Degree-1 Twisted Braid-to-Chord Jet (`Perm (Fin n) ⋉ A`) -/

/-- A `DrinfeldKohnoChordFamily` equipped with a strand-permuting ring action of `Perm (Fin n)`
such that `act σ (t i j) = t (σ i) (σ j)` (satisfied by `U(𝔱_n)`, `R[S_n]`, and abelian chord tables). -/
structure PermEquivariantChordSpec (n : ℕ) (A : Type*) [Ring A] where
  t : Fin n → Fin n → A
  act : Perm (Fin n) → (A →+* A)
  act_one : ∀ x, act 1 x = x
  act_mul : ∀ σ τ x, act (σ * τ) x = act σ (act τ x)
  act_chord : ∀ σ i j, act σ (t i j) = t (σ i) (σ j)
  dk : DrinfeldKohnoChordFamily t

/-- Semidirect degree-1 braid-to-chord jet carrier `(σ, x) ∈ Perm (Fin n) × A`
representing `(1 + ε x) · σ (mod ε²)`. -/
structure BraidChordJet1 (n : ℕ) (A : Type*) where
  perm : Perm (Fin n)
  chord1 : A

@[ext] theorem BraidChordJet1.ext {n : ℕ} {A : Type*} {p q : BraidChordJet1 n A}
    (hp : p.perm = q.perm) (hc : p.chord1 = q.chord1) : p = q := by
  cases p; cases q; cases hp; cases hc; rfl

/-- Semidirect product `(σ₁, x₁) * (σ₂, x₂) = (σ₁ * σ₂, x₁ + σ₁ · x₂)`. -/
def BraidChordJet1.mul {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (p q : BraidChordJet1 n A) : BraidChordJet1 n A :=
  ⟨p.perm * q.perm, p.chord1 + S.act p.perm q.chord1⟩

def BraidChordJet1.one (n : ℕ) {A : Type*} [Ring A] : BraidChordJet1 n A := ⟨1, 0⟩

@[simp] theorem BraidChordJet1.one_perm (n : ℕ) {A : Type*} [Ring A] :
    (BraidChordJet1.one n : BraidChordJet1 n A).perm = 1 := rfl

@[simp] theorem BraidChordJet1.one_chord1 (n : ℕ) {A : Type*} [Ring A] :
    (BraidChordJet1.one n : BraidChordJet1 n A).chord1 = 0 := rfl

theorem BraidChordJet1.mul_assoc {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (p q r : BraidChordJet1 n A) :
    BraidChordJet1.mul S (BraidChordJet1.mul S p q) r =
      BraidChordJet1.mul S p (BraidChordJet1.mul S q r) := by
  apply BraidChordJet1.ext
  · exact _root_.mul_assoc p.perm q.perm r.perm
  · dsimp [BraidChordJet1.mul]
    rw [map_add, S.act_mul, add_assoc]

@[simp] theorem BraidChordJet1.one_mul {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (p : BraidChordJet1 n A) :
    BraidChordJet1.mul S (BraidChordJet1.one n) p = p := by
  apply BraidChordJet1.ext
  · exact _root_.one_mul p.perm
  · dsimp [BraidChordJet1.mul, BraidChordJet1.one]
    rw [zero_add, S.act_one]

@[simp] theorem BraidChordJet1.mul_one {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (p : BraidChordJet1 n A) :
    BraidChordJet1.mul S p (BraidChordJet1.one n) = p := by
  apply BraidChordJet1.ext
  · exact _root_.mul_one p.perm
  · dsimp [BraidChordJet1.mul, BraidChordJet1.one]
    rw [map_zero, add_zero]

/-- Degree-1 twisted jet of a single signed crossing `σ_g^± ↦ (s_g, ± t_{g, g+1})`. -/
def crossingChordJet1 {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (c : BraidCrossing n) : BraidChordJet1 n A :=
  ⟨genPerm c.gen,
   if c.positive then S.t (genLeft c.gen) (genRight c.gen)
   else -S.t (genLeft c.gen) (genRight c.gen)⟩

/-- **Degree-1 Twisted Braid-to-Chord Jet (`braidWordChordJet1`) on `BraidWord n`:**
Reads `(underlying permutation, degree-1 chord sum)` directly off any signed braid word `w`. -/
def braidWordChordJet1 {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) : BraidWord n → BraidChordJet1 n A
  | [] => BraidChordJet1.one n
  | c :: rest => BraidChordJet1.mul S (crossingChordJet1 S c) (braidWordChordJet1 S rest)

@[simp] theorem braidWordChordJet1_nil {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) :
    braidWordChordJet1 S [] = BraidChordJet1.one n := rfl

@[simp] theorem braidWordChordJet1_cons {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (c : BraidCrossing n) (w : BraidWord n) :
    braidWordChordJet1 S (c :: w) =
      BraidChordJet1.mul S (crossingChordJet1 S c) (braidWordChordJet1 S w) := rfl

theorem braidWordChordJet1_append {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (u v : BraidWord n) :
    braidWordChordJet1 S (u ++ v) =
      BraidChordJet1.mul S (braidWordChordJet1 S u) (braidWordChordJet1 S v) := by
  induction u with
  | nil => simp
  | cons c tail ih =>
      simp only [List.cons_append, braidWordChordJet1_cons, ih, BraidChordJet1.mul_assoc]

/-- **Artin Relation 1 (`σ_g σ_g⁻¹ = 1` & `σ_g⁻¹ σ_g = 1`, `0 sorry`):** -/
theorem braidWordChordJet1_inv_cancel {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (g : Fin (n - 1)) :
    braidWordChordJet1 S [⟨g, true⟩, ⟨g, false⟩] = BraidChordJet1.one n ∧
    braidWordChordJet1 S [⟨g, false⟩, ⟨g, true⟩] = BraidChordJet1.one n := by
  constructor
  · simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
    apply BraidChordJet1.ext
    · simp [BraidChordJet1.mul, crossingChordJet1, genPerm]
    · simp only [BraidChordJet1.one_chord1, BraidChordJet1.mul, crossingChordJet1,
        ↓reduceIte, Bool.false_eq_true, map_neg, S.act_chord, genPerm,
        swap_apply_left, swap_apply_right]
      rw [S.dk.symm (genRight g) (genLeft g), add_neg_cancel]
  · simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
    apply BraidChordJet1.ext
    · simp [BraidChordJet1.mul, crossingChordJet1, genPerm]
    · simp only [BraidChordJet1.one_chord1, BraidChordJet1.mul, crossingChordJet1,
        ↓reduceIte, Bool.false_eq_true, S.act_chord, genPerm,
        swap_apply_left, swap_apply_right]
      rw [S.dk.symm (genRight g) (genLeft g), neg_add_cancel]

/-- **Artin Relation 2 (Far Commutativity `|i - j| ≥ 2 ⇒ σ_i σ_j = σ_j σ_i`, `0 sorry`):** -/
theorem braidWordChordJet1_far_comm {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (i j : Fin (n - 1))
    (hfar : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) (b₁ b₂ : Bool) :
    braidWordChordJet1 S [⟨i, b₁⟩, ⟨j, b₂⟩] =
      braidWordChordJet1 S [⟨j, b₂⟩, ⟨i, b₁⟩] := by
  have h1 : genLeft i ≠ genLeft j := fun h => by have hv := congrArg Fin.val h; simp [genLeft] at hv; omega
  have h2 : genLeft i ≠ genRight j := fun h => by have hv := congrArg Fin.val h; simp [genLeft, genRight] at hv; omega
  have h3 : genRight i ≠ genLeft j := fun h => by have hv := congrArg Fin.val h; simp [genLeft, genRight] at hv; omega
  have h4 : genRight i ≠ genRight j := fun h => by have hv := congrArg Fin.val h; simp [genRight] at hv; omega
  have hdisj : Perm.Disjoint (genPerm i) (genPerm j) := by
    intro x
    unfold genPerm
    by_cases hx1 : x = genLeft i
    · subst hx1; right; exact swap_apply_of_ne_of_ne h1 h2
    by_cases hx2 : x = genRight i
    · subst hx2; right; exact swap_apply_of_ne_of_ne h3 h4
    left; exact swap_apply_of_ne_of_ne hx1 hx2
  simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
  apply BraidChordJet1.ext
  · exact hdisj.commute
  · have hfix_ij_l : genPerm i (genLeft j) = genLeft j :=
      swap_apply_of_ne_of_ne h1.symm h3.symm
    have hfix_ij_r : genPerm i (genRight j) = genRight j :=
      swap_apply_of_ne_of_ne h2.symm h4.symm
    have hfix_ji_l : genPerm j (genLeft i) = genLeft i :=
      swap_apply_of_ne_of_ne h1 h2
    have hfix_ji_r : genPerm j (genRight i) = genRight i :=
      swap_apply_of_ne_of_ne h3 h4
    dsimp only [BraidChordJet1.mul, crossingChordJet1]
    cases b₁ <;> cases b₂ <;>
      · simp [S.act_chord, hfix_ij_l, hfix_ij_r, hfix_ji_l, hfix_ji_r]
        abel

/-- **Artin Relation 3 (Yang–Baxter Braid Relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`, `0 sorry`):**
Both sides evaluate to the **identical** degree-1 chord jet
`⟨swap a c, t_{a,b} + t_{a,c} + t_{b,c}⟩` for `(a, b, c) = (i, i+1, i+2)`! -/
theorem braidWordChordJet1_artin_braid {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (i j : Fin (n - 1)) (hadj : j.val = i.val + 1) :
    braidWordChordJet1 S [⟨i, true⟩, ⟨j, true⟩, ⟨i, true⟩] =
      ⟨swap (genLeft i) (genRight j),
       S.t (genLeft i) (genRight i) + S.t (genLeft i) (genRight j) + S.t (genRight i) (genRight j)⟩ ∧
    braidWordChordJet1 S [⟨i, true⟩, ⟨j, true⟩, ⟨i, true⟩] =
      braidWordChordJet1 S [⟨j, true⟩, ⟨i, true⟩, ⟨j, true⟩] := by
  set a : Fin n := genLeft i
  set b : Fin n := genRight i
  set c : Fin n := genRight j
  have hj_left : genLeft j = b := Fin.ext (by simp [genLeft, b, genRight, hadj])
  have hab : a ≠ b := genLeft_ne_genRight i
  have hbc : b ≠ c := by rw [← hj_left]; exact genLeft_ne_genRight j
  have hac : a ≠ c := fun h => by
    have hv := congrArg Fin.val h
    simp [a, c, genLeft, genRight, hadj] at hv
    omega
  have hperm_lhs : genPerm i * (genPerm j * genPerm i) = swap a c := by
    unfold genPerm
    rw [hj_left, ← _root_.mul_assoc]
    have hconj := perm_swap_conj (Ne.symm hab) hbc hac
    rwa [swap_comm b a] at hconj
  have hperm_rhs : genPerm j * (genPerm i * genPerm j) = swap a c := by
    unfold genPerm
    rw [hj_left, ← _root_.mul_assoc]
    have hconj := perm_swap_conj hbc (Ne.symm hab) (Ne.symm hac)
    rw [swap_comm b a] at hconj
    rwa [swap_comm c a] at hconj
  have hlhs_chord :
      (braidWordChordJet1 S [⟨i, true⟩, ⟨j, true⟩, ⟨i, true⟩]).chord1 =
        S.t a b + S.t a c + S.t b c := by
    simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
    simp only [BraidChordJet1.mul, crossingChordJet1, ↓reduceIte, map_add, S.act_chord, genPerm, hj_left]
    have hs1 : swap a b b = a := swap_apply_right a b
    have hs2 : swap a b c = c := swap_apply_of_ne_of_ne (Ne.symm hac) (Ne.symm hbc)
    have hs3 : swap a b (swap b c a) = b := by
      rw [swap_apply_of_ne_of_ne hab hac]
      exact swap_apply_left a b
    have hs4 : swap a b (swap b c b) = c := by
      rw [swap_apply_left b c]
      exact hs2
    change S.t a b + (S.t (swap a b b) (swap a b c) + S.t (swap a b (swap b c a)) (swap a b (swap b c b))) =
      S.t a b + S.t a c + S.t b c
    rw [hs1, hs2, hs3, hs4, ← add_assoc]
  have hrhs_chord :
      (braidWordChordJet1 S [⟨j, true⟩, ⟨i, true⟩, ⟨j, true⟩]).chord1 =
        S.t a b + S.t a c + S.t b c := by
    simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
    simp only [BraidChordJet1.mul, crossingChordJet1, ↓reduceIte, map_add, S.act_chord, genPerm, hj_left]
    have hs1 : swap b c a = a := swap_apply_of_ne_of_ne hab hac
    have hs2 : swap b c b = c := swap_apply_left b c
    have hs3 : swap b c (swap a b b) = a := by
      rw [swap_apply_right a b]
      exact hs1
    have hs4 : swap b c (swap a b c) = b := by
      rw [swap_apply_of_ne_of_ne (Ne.symm hac) (Ne.symm hbc)]
      exact swap_apply_right b c
    change S.t b c + (S.t (swap b c a) (swap b c b) + S.t (swap b c (swap a b b)) (swap b c (swap a b c))) =
      S.t a b + S.t a c + S.t b c
    rw [hs1, hs2, hs3, hs4]
    abel
  refine ⟨?_, ?_⟩
  · apply BraidChordJet1.ext
    · simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
      exact hperm_lhs
    · exact hlhs_chord
  · apply BraidChordJet1.ext
    · simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
      exact hperm_lhs.trans hperm_rhs.symm
    · exact hlhs_chord.trans hrhs_chord.symm

/-! ### §3C — Canonical `BraidWord` Readouts (`e⁻`, `Δ₃²`, `4₁`, Borromean `𝓑₃`, & Writhe) -/

/-- Canonical 3-strand electron braid word `e⁻ = σ_0 σ_1 σ_0 = Δ_3 ∈ BraidWord 3`. -/
def electronBraidWord3 : BraidWord 3 := [⟨0, true⟩, ⟨1, true⟩, ⟨0, true⟩]

/-- Canonical 3-strand full twist `Δ_3^2 = (σ_0 σ_1 σ_0)^2 ∈ BraidWord 3`. -/
def fullTwistBraidWord3 : BraidWord 3 := electronBraidWord3 ++ electronBraidWord3

/-- Canonical 3-strand figure-eight braid word `4_1 = σ_0 σ_1⁻¹ σ_0 σ_1⁻¹ ∈ BraidWord 3`. -/
def figureEightBraidWord3 : BraidWord 3 :=
  [⟨0, true⟩, ⟨1, false⟩, ⟨0, true⟩, ⟨1, false⟩]

theorem totalChordCasimir_three {A : Type*} [Ring A] {t : Fin 3 → Fin 3 → A} :
    totalChordCasimir t = t 0 1 + t 0 2 + t 1 2 := by
  have hset : (Finset.univ.filter (fun p : Fin 3 × Fin 3 => p.1 < p.2)) =
      {(0, 1), (0, 2), (1, 2)} := by decide
  unfold totalChordCasimir
  rw [hset]
  have h1 : ((0 : Fin 3), (1 : Fin 3)) ∉ ({(0, 2), (1, 2)} : Finset (Fin 3 × Fin 3)) := by decide
  have h2 : ((0 : Fin 3), (2 : Fin 3)) ∉ ({(1, 2)} : Finset (Fin 3 × Fin 3)) := by decide
  rw [Finset.sum_insert h1, Finset.sum_insert h2, Finset.sum_singleton, ← add_assoc]

/-- **Electron Word Readout (`chordJet1_electronWord`, `0 sorry`):**
Reading the degree-1 chord jet directly off `electronBraidWord3 = σ_0 σ_1 σ_0` yields
`⟨swap 0 2, Ω_3⟩`, extracting all three pairwise strand chord terms `t_{01} + t_{02} + t_{12}`. -/
theorem chordJet1_electronWord {A : Type*} [Ring A] (S : PermEquivariantChordSpec 3 A) :
    braidWordChordJet1 S electronBraidWord3 = ⟨swap 0 2, totalChordCasimir S.t⟩ := by
  have h := (braidWordChordJet1_artin_braid S 0 1 rfl).1
  rw [totalChordCasimir_three]
  exact h

/-- **Full-Twist Pure-Braid Readout (`chordJet1_fullTwist3`, `0 sorry`):**
On `Δ_3^2 = (σ_0 σ_1 σ_0)^2`, the permutation is `1` and the chord jet is `2 • Ω_3 = Ω_3 + Ω_3`. -/
theorem chordJet1_fullTwist3 {A : Type*} [Ring A] (S : PermEquivariantChordSpec 3 A) :
    braidWordChordJet1 S fullTwistBraidWord3 =
      ⟨1, totalChordCasimir S.t + totalChordCasimir S.t⟩ := by
  unfold fullTwistBraidWord3
  rw [braidWordChordJet1_append, chordJet1_electronWord]
  apply BraidChordJet1.ext
  · exact swap_mul_self 0 2
  · dsimp [BraidChordJet1.mul]
    rw [totalChordCasimir_three, map_add, map_add, S.act_chord, S.act_chord, S.act_chord]
    have h0 : swap (0 : Fin 3) 2 0 = 2 := by decide
    have h1 : swap (0 : Fin 3) 2 1 = 1 := by decide
    have h2 : swap (0 : Fin 3) 2 2 = 0 := by decide
    rw [h0, h1, h2, S.dk.symm 2 1, S.dk.symm 2 0, S.dk.symm 1 0]
    abel

/-- **Figure-Eight Word Readout (`chordJet1_figureEightWord`, `0 sorry`):**
On `figureEightBraidWord3 = (σ_0 σ_1⁻¹)^2`, the chord jet simplifies cleanly to `t_{12} - t_{02}`
(net writhe `0`, single strand-3 cycle `(0 2 1)`). -/
theorem chordJet1_figureEightWord {A : Type*} [Ring A] (S : PermEquivariantChordSpec 3 A) :
    braidWordChordJet1 S figureEightBraidWord3 =
      ⟨swap 0 1 * (swap 1 2 * (swap 0 1 * swap 1 2)), S.t 1 2 - S.t 0 2⟩ := by
  unfold figureEightBraidWord3
  simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
  apply BraidChordJet1.ext
  · rfl
  · simp only [BraidChordJet1.mul, crossingChordJet1, ↓reduceIte,
      Bool.false_eq_true, map_add, map_neg, S.act_chord]
    have gL0 : (genLeft (0 : Fin 2) : Fin 3) = 0 := rfl
    have gR0 : (genRight (0 : Fin 2) : Fin 3) = 1 := rfl
    have gL1 : (genLeft (1 : Fin 2) : Fin 3) = 1 := rfl
    have gR1 : (genRight (1 : Fin 2) : Fin 3) = 2 := rfl
    have p0 : genPerm (0 : Fin 2) = swap (0 : Fin 3) 1 := rfl
    have p1 : genPerm (1 : Fin 2) = swap (1 : Fin 3) 2 := rfl
    rw [gL0, gR0, gL1, gR1, p0, p1]
    have e1 : swap (0 : Fin 3) 1 1 = 0 := by decide
    have e2 : swap (0 : Fin 3) 1 2 = 2 := by decide
    have e3 : swap (0 : Fin 3) 1 (swap 1 2 0) = 1 := by decide
    have e4 : swap (0 : Fin 3) 1 (swap 1 2 1) = 2 := by decide
    have e5 : swap (0 : Fin 3) 1 (swap 1 2 2) = 0 := by decide
    rw [e1, e2, e3, e4, e5, S.dk.symm 1 0]
    abel

/-- **Borromean Rings Vanishing at Degree 1 (`chordJet1_borromeanWord`, `0 sorry`):**
On `borromeanBraidWord3 = (σ_0 σ_1⁻¹)^3` (`BraidGroupNStrand.lean`), the degree-1 twisted chord jet
vanishes identically (`= ⟨1, 0⟩`) in **every** Drinfeld–Kohno representation over **every** ring `A`,
certifying algebraically that all pairwise linking numbers of the Borromean link are `0`. -/
theorem chordJet1_borromeanWord {A : Type*} [Ring A] (S : PermEquivariantChordSpec 3 A) :
    braidWordChordJet1 S borromeanBraidWord3 = BraidChordJet1.one 3 := by
  have hsplit : borromeanBraidWord3 = figureEightBraidWord3 ++ [⟨0, true⟩, ⟨1, false⟩] := rfl
  rw [hsplit, braidWordChordJet1_append, chordJet1_figureEightWord]
  simp only [braidWordChordJet1_cons, braidWordChordJet1_nil, BraidChordJet1.mul_one]
  apply BraidChordJet1.ext
  · change swap (0 : Fin 3) 1 * (swap 1 2 * (swap 0 1 * swap 1 2)) * (swap 0 1 * swap 1 2) = 1
    decide
  · simp only [BraidChordJet1.one_chord1, BraidChordJet1.mul, crossingChordJet1, ↓reduceIte,
      Bool.false_eq_true, map_add, map_neg, S.act_chord]
    have gL0 : (genLeft (0 : Fin 2) : Fin 3) = 0 := rfl
    have gR0 : (genRight (0 : Fin 2) : Fin 3) = 1 := rfl
    have gL1 : (genLeft (1 : Fin 2) : Fin 3) = 1 := rfl
    have gR1 : (genRight (1 : Fin 2) : Fin 3) = 2 := rfl
    have p0 : genPerm (0 : Fin 2) = swap (0 : Fin 3) 1 := rfl
    rw [gL0, gR0, gL1, gR1, p0]
    set c2 : Perm (Fin 3) := swap 0 1 * (swap 1 2 * (swap 0 1 * swap 1 2))
    have hc2_0 : c2 0 = 2 := by decide
    have hc2_1 : c2 1 = 0 := by decide
    have hc2_s1 : c2 (swap 0 1 1) = 2 := by decide
    have hc2_s2 : c2 (swap 0 1 2) = 1 := by decide
    rw [hc2_0, hc2_1, hc2_s1, hc2_s2, S.dk.symm 2 0, S.dk.symm 2 1]
    abel

/-- Constant off-diagonal `ℤ`-valued chord spec (`t_{ij} = 1` for `i ≠ j`, trivial `Perm` action)
implementing the universal writhe augmentation. -/
def writheChordSpec (n : ℕ) : PermEquivariantChordSpec n ℤ where
  t i j := if i = j then 0 else 1
  act _ := RingHom.id ℤ
  act_one _ := rfl
  act_mul _ _ _ := rfl
  act_chord σ i j := by simp [σ.injective.eq_iff]
  dk :=
    { diag_zero := fun i => by simp
      symm := fun i j => by by_cases h : i = j <;> simp [h, eq_comm]
      locality := fun _ _ _ _ _ _ _ _ => Commute.all _ _
      fourTerm := fun _ _ _ _ _ _ => Commute.all _ _ }

/-- **Exact Writhe Readout (`chordJet1_writhe_readout`, `0 sorry`):**
Evaluating `braidWordChordJet1` in `writheChordSpec n` recovers `w.writhe` for **every** `w : BraidWord n`. -/
theorem chordJet1_writhe_readout {n : ℕ} (w : BraidWord n) :
    (braidWordChordJet1 (writheChordSpec n) w).chord1 = w.writhe := by
  induction w with
  | nil => rfl
  | cons c tail ih =>
      rw [braidWordChordJet1_cons, BraidWord.writhe_cons]
      dsimp only [BraidChordJet1.mul, crossingChordJet1]
      change (if c.positive = true then (if genLeft c.gen = genRight c.gen then (0 : ℤ) else 1)
              else -(if genLeft c.gen = genRight c.gen then (0 : ℤ) else 1)) +
          (braidWordChordJet1 (writheChordSpec n) tail).chord1 = _
      rw [if_neg (genLeft_ne_genRight c.gen), ih]

/-! ### §3D — Division-Free Degree-2 Pure-Braid & Semidirect Braid-Word Jets (`mod ε³`) -/

/-- Truncated degree-2 pure-braid jet `(x, y) ∈ A × A` representing `1 + ε x + ε² y (mod ε³)`,
valid over **arbitrary** rings `A` (zero division by `2`!). -/
structure PureBraidJet2 (A : Type*) where
  deg1 : A
  deg2 : A

@[ext] theorem PureBraidJet2.ext {A : Type*} {p q : PureBraidJet2 A}
    (h1 : p.deg1 = q.deg1) (h2 : p.deg2 = q.deg2) : p = q := by
  cases p; cases q; cases h1; cases h2; rfl

def PureBraidJet2.mul {A : Type*} [Ring A] (p q : PureBraidJet2 A) : PureBraidJet2 A :=
  ⟨p.deg1 + q.deg1, p.deg2 + p.deg1 * q.deg1 + q.deg2⟩

def PureBraidJet2.one {A : Type*} [Ring A] : PureBraidJet2 A := ⟨0, 0⟩

theorem PureBraidJet2.mul_assoc {A : Type*} [Ring A] (p q r : PureBraidJet2 A) :
    PureBraidJet2.mul (PureBraidJet2.mul p q) r = PureBraidJet2.mul p (PureBraidJet2.mul q r) := by
  apply PureBraidJet2.ext
  · exact add_assoc p.deg1 q.deg1 r.deg1
  · dsimp [PureBraidJet2.mul]
    rw [mul_add, add_mul]
    abel

theorem PureBraidJet2.one_mul {A : Type*} [Ring A] (p : PureBraidJet2 A) :
    PureBraidJet2.mul PureBraidJet2.one p = p := by
  apply PureBraidJet2.ext <;> simp [PureBraidJet2.mul, PureBraidJet2.one]

theorem PureBraidJet2.mul_one {A : Type*} [Ring A] (p : PureBraidJet2 A) :
    PureBraidJet2.mul p PureBraidJet2.one = p := by
  apply PureBraidJet2.ext <;> simp [PureBraidJet2.mul, PureBraidJet2.one]

instance instMonoidPureBraidJet2 {A : Type*} [Ring A] : Monoid (PureBraidJet2 A) where
  mul := PureBraidJet2.mul
  one := PureBraidJet2.one
  mul_assoc := PureBraidJet2.mul_assoc
  one_mul := PureBraidJet2.one_mul
  mul_one := PureBraidJet2.mul_one

/-- Pure-braid generator `A_{ij} ↦ 1 + ε t_{ij} (mod ε³)`. -/
def pureChordGen2 {n : ℕ} {A : Type*} [Ring A] (t : Fin n → Fin n → A) (i j : Fin n) :
    PureBraidJet2 A := ⟨t i j, 0⟩

/-- **Degree-2 Pure-Braid Equivalence with Infinitesimal 4T (`0 sorry`):**
The Artin pure-braid relation `A_{ij} (A_{ik} A_{jk}) = (A_{ik} A_{jk}) A_{ij}` holds modulo `ε³`
**if and only if** the Drinfeld–Kohno infinitesimal 4T relation `Commute (t i j) (t i k + t j k)` holds! -/
theorem pureBraidJet2_artin_triple_iff_fourTerm {n : ℕ} {A : Type*} [Ring A]
    (t : Fin n → Fin n → A) (i j k : Fin n) :
    pureChordGen2 t i j * (pureChordGen2 t i k * pureChordGen2 t j k) =
      (pureChordGen2 t i k * pureChordGen2 t j k) * pureChordGen2 t i j ↔
    Commute (t i j) (t i k + t j k) := by
  constructor
  · intro heq
    have h2 : (pureChordGen2 t i j * (pureChordGen2 t i k * pureChordGen2 t j k)).deg2 =
        ((pureChordGen2 t i k * pureChordGen2 t j k) * pureChordGen2 t i j).deg2 :=
      congrArg PureBraidJet2.deg2 heq
    change 0 + t i j * (t i k + t j k) + (0 + t i k * t j k + 0) =
      (0 + t i k * t j k + 0) + (t i k + t j k) * t i j + 0 at h2
    unfold Commute SemiconjBy
    have hsub :
        (0 + t i j * (t i k + t j k) + (0 + t i k * t j k + 0)) - (t i k * t j k) =
        ((0 + t i k * t j k + 0) + (t i k + t j k) * t i j + 0) - (t i k * t j k) :=
      congrArg (· - t i k * t j k) h2
    simpa [add_sub_cancel_right, add_sub_cancel_left] using hsub
  · intro hcomm
    apply PureBraidJet2.ext
    · change t i j + (t i k + t j k) = (t i k + t j k) + t i j
      abel
    · change 0 + t i j * (t i k + t j k) + (0 + t i k * t j k + 0) =
        (0 + t i k * t j k + 0) + (t i k + t j k) * t i j + 0
      rw [hcomm.eq]
      abel

theorem pureBraidJet2_artin_triple {n : ℕ} {A : Type*} [Ring A]
    {t : Fin n → Fin n → A} (ht : DrinfeldKohnoChordFamily t)
    {i j k : Fin n} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    pureChordGen2 t i j * (pureChordGen2 t i k * pureChordGen2 t j k) =
      (pureChordGen2 t i k * pureChordGen2 t j k) * pureChordGen2 t i j :=
  (pureBraidJet2_artin_triple_iff_fourTerm t i j k).mpr (ht.fourTerm i j k hij hik hjk)

/-- Inner conjugation ring automorphism `x ↦ of σ * x * of σ⁻¹` on `MonoidAlgebra R (Perm (Fin n))`. -/
noncomputable def symmGroupConjRingHom (R : Type*) [CommRing R] {n : ℕ} (σ : Perm (Fin n)) :
    MonoidAlgebra R (Perm (Fin n)) →+* MonoidAlgebra R (Perm (Fin n)) where
  toFun x := MonoidAlgebra.of R (Perm (Fin n)) σ * x * MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹
  map_one' := by
    rw [_root_.mul_one, ← map_mul, mul_inv_cancel, map_one]
  map_mul' x y := by
    have hmid : MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹ * MonoidAlgebra.of R (Perm (Fin n)) σ = 1 := by
      rw [← map_mul, inv_mul_cancel, map_one]
    calc MonoidAlgebra.of R (Perm (Fin n)) σ * (x * y) * MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹
        = MonoidAlgebra.of R (Perm (Fin n)) σ * (x * (1 * y)) * MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹ := by
          rw [_root_.one_mul]
      _ = (MonoidAlgebra.of R (Perm (Fin n)) σ * x * MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹) *
            (MonoidAlgebra.of R (Perm (Fin n)) σ * y * MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹) := by
          rw [← hmid]
          simp only [_root_.mul_assoc]
  map_zero' := by simp
  map_add' x y := by simp [mul_add, add_mul]

/-- Canonical conjugation-equivariant Drinfeld–Kohno spec in `MonoidAlgebra R (Perm (Fin n))`. -/
noncomputable def symmGroupChordSpec (R : Type*) [CommRing R] (n : ℕ) :
    PermEquivariantChordSpec n (MonoidAlgebra R (Perm (Fin n))) where
  t := symmGroupChord R (n := n)
  act := symmGroupConjRingHom R
  act_one x := by
    change MonoidAlgebra.of R (Perm (Fin n)) 1 * x * MonoidAlgebra.of R (Perm (Fin n)) 1⁻¹ = x
    rw [inv_one, map_one, _root_.one_mul, _root_.mul_one]
  act_mul σ τ x := by
    change MonoidAlgebra.of R (Perm (Fin n)) (σ * τ) * x * MonoidAlgebra.of R (Perm (Fin n)) (σ * τ)⁻¹ =
      MonoidAlgebra.of R (Perm (Fin n)) σ *
        (MonoidAlgebra.of R (Perm (Fin n)) τ * x * MonoidAlgebra.of R (Perm (Fin n)) τ⁻¹) *
        MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹
    rw [mul_inv_rev, map_mul, map_mul]
    simp only [_root_.mul_assoc]
  act_chord σ i j := by
    unfold symmGroupChord
    by_cases hij : i = j
    · subst hij; simp
    · have hσ : σ i ≠ σ j := σ.injective.ne hij
      rw [if_neg hij, if_neg hσ]
      change MonoidAlgebra.of R (Perm (Fin n)) σ * MonoidAlgebra.of R (Perm (Fin n)) (swap i j) *
          MonoidAlgebra.of R (Perm (Fin n)) σ⁻¹ =
        MonoidAlgebra.of R (Perm (Fin n)) (swap (σ i) (σ j))
      rw [← map_mul, ← map_mul]
      congr 1
      ext x
      obtain ⟨y, rfl⟩ := σ.surjective x
      simp only [Perm.mul_apply, Equiv.Perm.coe_inv, Equiv.symm_apply_apply]
      by_cases hyi : y = i
      · subst hyi; simp
      · by_cases hyj : y = j
        · subst hyj; simp
        · rw [swap_apply_of_ne_of_ne hyi hyj,
            swap_apply_of_ne_of_ne (σ.injective.ne hyi) (σ.injective.ne hyj)]
  dk := symmGroupChord_drinfeldKohno R n

/-- Semidirect degree-2 braid-word jet `(σ, x, y) ∈ Perm (Fin n) × A × A` representing
`(1 + ε x + ε² y) · σ (mod ε³)`, mapping `σ_i^+ ↦ (s_i, t, 0)` and `σ_i^- ↦ (s_i, -t, t²)`
with **exact two-sided inverse cancellation over arbitrary rings** (zero `1/2`!). -/
structure BraidChordJet2 (n : ℕ) (A : Type*) where
  perm : Perm (Fin n)
  chord1 : A
  chord2 : A

@[ext] theorem BraidChordJet2.ext {n : ℕ} {A : Type*} {p q : BraidChordJet2 n A}
    (hp : p.perm = q.perm) (h1 : p.chord1 = q.chord1) (h2 : p.chord2 = q.chord2) : p = q := by
  cases p; cases q; cases hp; cases h1; cases h2; rfl

def BraidChordJet2.mul {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (p q : BraidChordJet2 n A) : BraidChordJet2 n A :=
  ⟨p.perm * q.perm,
   p.chord1 + S.act p.perm q.chord1,
   p.chord2 + p.chord1 * S.act p.perm q.chord1 + S.act p.perm q.chord2⟩

def BraidChordJet2.one (n : ℕ) {A : Type*} [Ring A] : BraidChordJet2 n A := ⟨1, 0, 0⟩

def crossingChordJet2 {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (c : BraidCrossing n) : BraidChordJet2 n A :=
  let tij := S.t (genLeft c.gen) (genRight c.gen)
  if c.positive then ⟨genPerm c.gen, tij, 0⟩
  else ⟨genPerm c.gen, -tij, tij * tij⟩

def braidWordChordJet2 {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) : BraidWord n → BraidChordJet2 n A
  | [] => BraidChordJet2.one n
  | c :: rest => BraidChordJet2.mul S (crossingChordJet2 S c) (braidWordChordJet2 S rest)

theorem braidWordChordJet2_inv_cancel {n : ℕ} {A : Type*} [Ring A]
    (S : PermEquivariantChordSpec n A) (g : Fin (n - 1)) :
    braidWordChordJet2 S [⟨g, true⟩, ⟨g, false⟩] = BraidChordJet2.one n ∧
    braidWordChordJet2 S [⟨g, false⟩, ⟨g, true⟩] = BraidChordJet2.one n := by
  have hact_t : S.act (genPerm g) (S.t (genLeft g) (genRight g)) = S.t (genLeft g) (genRight g) := by
    rw [S.act_chord, genPerm, swap_apply_left, swap_apply_right, S.dk.symm]
  constructor
  · apply BraidChordJet2.ext
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2, genPerm]
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2, hact_t]
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2,
        map_mul, hact_t]
  · apply BraidChordJet2.ext
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2, genPerm]
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2, hact_t]
    · simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2, hact_t]

/-- **Borromean Rings Non-Vanishing at Degree 2 (`chordJet2_borromeanWord_coeff_threeCycle`, `0 sorry`):**
While `borromeanBraidWord3` has vanishing degree-1 chord jet (`= (1, 0)`), its degree-2 chord jet
in `ℤ[S₃]` (`symmGroupChordSpec ℤ 3`) equals `3 • (0 1 2) - 3 • (0 2 1)` and evaluates at the
3-cycle `c = (0 1 2) = swap 0 1 * swap 1 2` to **`3 ≠ 0`**, witnessing directly off the braid word
over `ℤ` that the Borromean link is non-trivial beyond Vassiliev degree 1! -/
theorem chordJet2_borromeanWord_coeff_threeCycle :
    let jet2 := (braidWordChordJet2 (symmGroupChordSpec ℤ 3) borromeanBraidWord3).chord2
    jet2.coeff (swap 0 1 * swap 1 2) = 3 ∧ jet2 ≠ 0 := by
  let c : Perm (Fin 3) := swap 0 1 * swap 1 2
  let c2 : Perm (Fin 3) := swap 1 2 * swap 0 1
  set S3 := symmGroupChordSpec ℤ 3
  let ofP := MonoidAlgebra.of ℤ (Perm (Fin 3))
  have hs0 : S3.t 0 1 = ofP (swap 0 1) := by simp [S3, symmGroupChordSpec, symmGroupChord, ofP]
  have hs1 : S3.t 1 2 = ofP (swap 1 2) := by simp [S3, symmGroupChordSpec, symmGroupChord, ofP]
  have hs2 : S3.t 0 2 = ofP (swap 0 2) := by simp [S3, symmGroupChordSpec, symmGroupChord, ofP]
  let u : BraidChordJet2 3 (MonoidAlgebra ℤ (Perm (Fin 3))) :=
    braidWordChordJet2 S3 [⟨0, true⟩, ⟨1, false⟩]
  have hu_split : borromeanBraidWord3 =
      [⟨0, true⟩, ⟨1, false⟩] ++ ([⟨0, true⟩, ⟨1, false⟩] ++ [⟨0, true⟩, ⟨1, false⟩]) := rfl
  have happ2 : ∀ v w : BraidWord 3,
      braidWordChordJet2 S3 (v ++ w) =
        BraidChordJet2.mul S3 (braidWordChordJet2 S3 v) (braidWordChordJet2 S3 w) := by
    intro v w
    induction v with
    | nil =>
        apply BraidChordJet2.ext <;>
          simp [braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, S3.act_one]
    | cons ch tl ih =>
        rw [List.cons_append, braidWordChordJet2, braidWordChordJet2, ih]
        apply BraidChordJet2.ext
        · exact _root_.mul_assoc _ _ _
        · dsimp [BraidChordJet2.mul]
          rw [map_add, S3.act_mul, add_assoc]
        · dsimp [BraidChordJet2.mul]
          simp only [map_add, map_mul, S3.act_mul, mul_add, add_mul]
          abel
  have hu_perm : u.perm = c := by
    simp [u, c, braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one,
      crossingChordJet2, genPerm, genLeft, genRight]
  have hu_c1 : u.chord1 = ofP (swap 0 1) - ofP (swap 0 2) := by
    dsimp [u, braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2]
    have gL0 : (genLeft (0 : Fin 2) : Fin 3) = 0 := rfl
    have gR0 : (genRight (0 : Fin 2) : Fin 3) = 1 := rfl
    have gL1 : (genLeft (1 : Fin 2) : Fin 3) = 1 := rfl
    have gR1 : (genRight (1 : Fin 2) : Fin 3) = 2 := rfl
    have p0 : genPerm (0 : Fin 2) = swap (0 : Fin 3) 1 := rfl
    rw [gL0, gR0, gL1, gR1, p0]
    simp only [map_zero, add_zero, map_neg, S3.act_chord]
    have e1 : swap (0 : Fin 3) 1 1 = 0 := by decide
    have e2 : swap (0 : Fin 3) 1 2 = 2 := by decide
    rw [e1, e2, hs0, hs2, sub_eq_add_neg]
  have hu_c2 : u.chord2 = ofP 1 - ofP c2 := by
    dsimp [u, braidWordChordJet2, BraidChordJet2.mul, BraidChordJet2.one, crossingChordJet2]
    have gL0 : (genLeft (0 : Fin 2) : Fin 3) = 0 := rfl
    have gR0 : (genRight (0 : Fin 2) : Fin 3) = 1 := rfl
    have gL1 : (genLeft (1 : Fin 2) : Fin 3) = 1 := rfl
    have gR1 : (genRight (1 : Fin 2) : Fin 3) = 2 := rfl
    have p0 : genPerm (0 : Fin 2) = swap (0 : Fin 3) 1 := rfl
    rw [gL0, gR0, gL1, gR1, p0]
    simp only [zero_add, map_zero, add_zero, mul_zero, map_neg, map_mul, S3.act_chord]
    have e1 : swap (0 : Fin 3) 1 1 = 0 := by decide
    have e2 : swap (0 : Fin 3) 1 2 = 2 := by decide
    rw [e1, e2, hs0, hs2]
    have hm1 : ofP (swap 0 1) * (- ofP (swap 0 2)) = - ofP c2 := by
      rw [mul_neg, ← map_mul]
      have hp : swap (0 : Fin 3) 1 * swap 0 2 = c2 := by decide
      rw [hp]
    have hm2 : ofP (swap 0 2) * ofP (swap 0 2) = ofP 1 := by
      rw [← map_mul, swap_mul_self]
    rw [hm1, hm2]
    abel
  have hact_ofP : ∀ (σ τ : Perm (Fin 3)), S3.act σ (ofP τ) = ofP (σ * τ * σ⁻¹) := by
    intro σ τ
    change MonoidAlgebra.of ℤ (Perm (Fin 3)) σ * ofP τ * MonoidAlgebra.of ℤ (Perm (Fin 3)) σ⁻¹ =
      ofP (σ * τ * σ⁻¹)
    dsimp only [ofP]
    rw [← map_mul, ← map_mul]
  have hborr_eq :
      (braidWordChordJet2 S3 borromeanBraidWord3).chord2 =
        (3 : ℤ) • ofP c - (3 : ℤ) • ofP c2 := by
    rw [hu_split, happ2, happ2]
    change (BraidChordJet2.mul S3 u (BraidChordJet2.mul S3 u u)).chord2 = _
    dsimp [BraidChordJet2.mul]
    rw [hu_perm, hu_c1, hu_c2]
    have p1 : c * swap 0 1 * c⁻¹ = swap 1 2 := by decide
    have p2 : c * swap 0 2 * c⁻¹ = swap 0 1 := by decide
    have p3 : c * 1 * c⁻¹ = 1 := by decide
    have p4 : c * c2 * c⁻¹ = c2 := by decide
    have p5 : c * swap 1 2 * c⁻¹ = swap 0 2 := by decide
    have pc : c * c * c⁻¹ = c := by decide
    have m01_01 : swap (0 : Fin 3) 1 * swap 0 1 = 1 := by decide
    have m01_02 : swap (0 : Fin 3) 1 * swap 0 2 = c2 := by decide
    have m01_12 : swap (0 : Fin 3) 1 * swap 1 2 = c := rfl
    have m02_01 : swap (0 : Fin 3) 2 * swap 0 1 = c := by decide
    have m02_02 : swap (0 : Fin 3) 2 * swap 0 2 = 1 := by decide
    have m02_12 : swap (0 : Fin 3) 2 * swap 1 2 = c2 := by decide
    simp only [map_add, map_sub, hact_ofP, p1, p2, p3, p4, p5]
    simp only [mul_add, sub_mul, mul_sub, ← map_mul]
    simp only [m01_01, m01_02, m01_12, m02_01, m02_02, m02_12]
    simp only [map_sub, hact_ofP, p3, p4, pc]
    abel
  have hval : ((braidWordChordJet2 S3 borromeanBraidWord3).chord2).coeff c = 3 := by
    rw [hborr_eq]
    have hne : c2 ≠ c := by decide
    simp only [ofP, MonoidAlgebra.of_apply, zsmul_eq_mul, MonoidAlgebra.smul_single, mul_one]
    change (MonoidAlgebra.single c (3 : ℤ)).coeff c - (MonoidAlgebra.single c2 (3 : ℤ)).coeff c = 3
    rw [MonoidAlgebra.coeff_single, MonoidAlgebra.coeff_single, Finsupp.single_apply,
      Finsupp.single_apply, if_pos rfl, if_neg hne]
    omega
  refine ⟨hval, ?_⟩
  intro hzero
  rw [hzero] at hval
  change (0 : ℤ) = 3 at hval
  omega

end BraidToChordJets

end QOU.KnotTheory.Vassiliev
