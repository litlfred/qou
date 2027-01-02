/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.BandSurface
import QOU.BraidsAndKnots.GenBraid.GenusFormula
import QOU.BringsSurface.EmbeddabilityClosure

set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The genus of the twist knots, and of two families of closed braids

* `seifertGenus_eq_of_conway`: if a connected Seifert surface `S` of a link has `1 - χ(S)` equal to the exponent of a nonzero coefficient
  of the Conway polynomial, then `S` has the least genus.
* `genus_twistA`: for `r ≥ 1`, the closure of `σ₀ʳ (σ₀ σ₁ σ₀⁻¹) ⋯ (σ_{j-1} σ_j σ_{j-1}⁻¹) σ_j` on `j + 2` strands has `gcd(2, r + 1)` components,
  the Conway polynomial `conway (r + 1) + j z conway r`, and genus `g` with `2 g + gcd(2, r + 1) = r + 1`. For `j = 0` this is `T(2, r + 1)`.
* `genus_twistB`: for `r ≥ 1`, the closure of `σ₀ʳ (σ₀ σ₁ σ₀⁻¹) ⋯ (σ_{j-1} σ_j σ_{j-1}⁻¹) σ_{j+1}⁻¹ σ_j σ_{j+1}⁻¹` on `j + 3` strands has `gcd(2, r)`
  components, the Conway polynomial `conway r - z (conway (r + 1) + j z conway r)`, and genus `g` with `2 g + gcd(2, r) = r + 2`.
* `twistKnot_genus`: **every twist knot has genus `1`**: `3₁, 5₂, 7₂, …` are the closures of the first kind with `r = 2`, with Conway
  polynomial `1 + (j + 1) z²`, and `4₁, 6₁, 8₁, …` are those of the second kind with `r = 1`, with `1 - (j + 1) z²`.

The surface has one disc for each strand and one band for each factor.

The names of the twist knots are those of the knot tables, which list these braid words for them; the theorems are about the closures.

-- Ref: [seifert1935] H. Seifert, Über das Geschlecht von Knoten, Math. Ann. 110 (1935) 571–592.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier hiding conway
open QOU.BraidKnot QOU.Knot.BraidClosure Polynomial QOU.Observations.TorusLinkT2nConway

/-- **A surface with `1 - χ` in the support of the Conway polynomial has the least genus.** -/
theorem seifertGenus_eq_of_conway {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (e : DeltaEquiv L L') {S : SeifertSurface L'} {g i : ℕ}
    (hS : S.Connected) (hχ : S.euler = 1 - i) {P : ℤ[X]} (hP : HasConway.{0} ⟦L⟧ P) (hi : P.coeff i ≠ 0) (hk : 0 < L.k)
    (hg : 2 * g + L.k = i + 1) : seifertGenus L = g := by
  have hg' : (2 * g + L.k : ℤ) = i + 1 := by exact_mod_cast hg
  have h : S.HasGenus g := ⟨hS, by rw [hχ, ← e.card_eq]; linarith⟩
  refine le_antisymm (seifertGenus_le e S h) ?_
  unfold seifertGenus
  refine le_csInf ⟨g, L', S, e, h⟩ ?_
  rintro g' ⟨M, S', e', hc, h'⟩
  have hkM : L.k = M.k := e'.card_eq
  obtain ⟨P', h0, -, hd⟩ := SeifertSurface.exists_conway.{0} hc (dedges_nonempty (hkM ▸ hk))
  have hc : (⟦L⟧ : LinkClass) = ⟦M⟧ := Quotient.sound e'
  obtain rfl := h0.unique (hc ▸ hP)
  have h1 := hd i hi
  rw [h', ← hkM] at h1
  have : (g : ℤ) ≤ g' := by linarith
  exact_mod_cast this

/-! ## The braids -/

/-- `σ₀ʳ (σ₀ σ₁ σ₀⁻¹) ⋯ (σ_{j-1} σ_j σ_{j-1}⁻¹)` on `j + 2` strands. -/
def twistCore (r : ℕ) : (j : ℕ) → Braid (j + 1)
  | 0 => σ 0 ^ r
  | j + 1 => stab (j + 1) (twistCore r j) * (stab (j + 1) (σlast j) * σlast (j + 1) * (stab (j + 1) (σlast j))⁻¹)

/-- The first family. -/
def twistA (r j : ℕ) : Braid (j + 1) := twistCore r j * σlast j

/-- The second family. -/
def twistB (r j : ℕ) : Braid (j + 2) :=
  stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) * (σlast (j + 1))⁻¹

section Markov

variable {A : Type*} (G : BraidClosure → A)

private lemma G_comm {m : ℕ} (a b : Braid m) : G (close ⟨m, a * b⟩) = G (close ⟨m, b * a⟩) := congrArg G (close_mul_comm a b)

private lemma G_pos {m : ℕ} (b : Braid m) : G (close ⟨m + 1, stab m b * σlast m⟩) = G (close ⟨m, b⟩) :=
  congrArg G (Quot.sound (MarkovStep.stabPos m b))

private lemma G_neg {m : ℕ} (b : Braid m) : G (close ⟨m + 1, stab m b * (σlast m)⁻¹⟩) = G (close ⟨m, b⟩) :=
  congrArg G (Quot.sound (MarkovStep.stabNeg m b))

/-- `x z x⁻¹ = z⁻¹ x z`. -/
lemma rel_xz (j : ℕ) : stab (j + 1) (σlast j) * σlast (j + 1) * (stab (j + 1) (σlast j))⁻¹ =
    (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) * σlast (j + 1) := by
  have h : stab (j + 1) (σlast j) * σlast (j + 1) * stab (j + 1) (σlast j) = σlast (j + 1) * stab (j + 1) (σlast j) * σlast (j + 1) := by
    unfold σlast; rw [stab_σ]; exact σ_braid _ _ (by simp)
  rw [mul_inv_eq_iff_eq_mul, mul_assoc, mul_assoc, eq_inv_mul_iff_mul_eq, ← mul_assoc, ← mul_assoc, ← h]

/-- The last band may be removed. -/
private lemma G_core {j' : ℕ} (P : Braid (j' + 1)) : G (close ⟨j' + 2, stab (j' + 1) P * (stab (j' + 1) (σlast j') * σlast (j' + 1) *
    (stab (j' + 1) (σlast j'))⁻¹)⟩) = G (close ⟨j' + 1, P⟩) := by
  calc _ = G (close ⟨j' + 2, (stab (j' + 1) (σlast j'))⁻¹ * (stab (j' + 1) P * stab (j' + 1) (σlast j') * σlast (j' + 1))⟩) := by
        rw [← mul_assoc, ← mul_assoc]; exact G_comm G _ _
    _ = G (close ⟨j' + 2, stab (j' + 1) ((σlast j')⁻¹ * (P * σlast j')) * σlast (j' + 1)⟩) := by
        simp only [_root_.map_mul, _root_.map_inv, mul_assoc]
    _ = G (close ⟨j' + 1, (σlast j')⁻¹ * (P * σlast j')⟩) := G_pos G _
    _ = _ := by rw [G_comm G, mul_inv_cancel_right]

private lemma G_mid {j' : ℕ} (P : Braid (j' + 1)) : G (close ⟨j' + 2, stab (j' + 1) P * (σlast (j' + 1))⁻¹ * stab (j' + 1) (σlast j')⟩) =
    G (close ⟨j' + 1, P * σlast j'⟩) := by
  rw [G_comm G, ← mul_assoc, ← _root_.map_mul, G_neg G, G_comm G]

end Markov

section Conway

variable {R : Type*} [CommRing R] {s : Rˣ} {F : BraidClosure → R}

omit [CommRing R] in
private lemma F_core (F : BraidClosure → R) (r j : ℕ) : F (close ⟨j + 1, twistCore r j⟩) = F (close ⟨1, (σ 0 : Braid 1) ^ r⟩) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [twistCore, G_core F, ih]

private lemma F_twistA_succ (hF : IsConway s F) (r j : ℕ) : F (close ⟨j + 2, twistA r (j + 1)⟩) =
    F (close ⟨j + 1, twistA r j⟩) + ((s : R) - ((s⁻¹ : Rˣ) : R)) * F (close ⟨1, (σ 0 : Braid 1) ^ r⟩) := by
  have h := hF.skein (j + 2) (twistCore r (j + 1)) 1 (Fin.last (j + 1))
  rw [mul_one, mul_one, mul_one, F_core F] at h
  have e : twistCore r (j + 1) * (σ (Fin.last (j + 1)))⁻¹ = stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) := by
    rw [twistCore, rel_xz, ← mul_assoc, ← mul_assoc]; exact mul_inv_cancel_right _ _
  rw [e, G_mid F] at h
  rw [twistA, twistA, ← h, σlast, σlast]; ring

private lemma F_twistB (hF : IsConway s F) (r j : ℕ) : F (close ⟨j + 2, twistB r j⟩) =
    F (close ⟨1, (σ 0 : Braid 1) ^ r⟩) - ((s : R) - ((s⁻¹ : Rˣ) : R)) * F (close ⟨j + 1, twistA r j⟩) := by
  have h := hF.skein (j + 2) (stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j)) 1 (Fin.last (j + 1))
  rw [mul_one, mul_one, mul_one, G_mid F] at h
  have e : stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) * σ (Fin.last (j + 1)) = twistCore r (j + 1) := by
    rw [twistCore, rel_xz]; simp only [mul_assoc]; rfl
  rw [e, F_core F] at h
  rw [twistB, twistA, ← h, σlast]; ring

end Conway

/-- The Conway polynomials of the first family. -/
noncomputable def conwayA (r j : ℕ) : ℤ[X] := conway (r + 1) + (j : ℤ[X]) * (X * conway r)

private lemma F_two_strand {R : Type*} [CommRing R] {s : Rˣ} {F : BraidClosure → R} (hF : IsConway s F) (n : ℕ) :
    F (close ⟨1, (σ 0 : Braid 1) ^ n⟩) = (conway n).eval₂ (Int.castRingHom R) ((s : R) - ((s⁻¹ : Rˣ) : R)) := by
  have h := hasConway_two_strand n R s F hF
  rwa [classF_braidLink, wordBraid_two_strand] at h

private lemma F_twistA {R : Type*} [CommRing R] {s : Rˣ} {F : BraidClosure → R} (hF : IsConway s F) (r j : ℕ) :
    F (close ⟨j + 1, twistA r j⟩) = (conwayA r j).eval₂ (Int.castRingHom R) ((s : R) - ((s⁻¹ : Rˣ) : R)) := by
  induction j with
  | zero =>
    have e : twistA r 0 = (σ 0 : Braid 1) ^ (r + 1) := (pow_succ _ _).symm
    rw [e, F_two_strand hF, conwayA, Nat.cast_zero, zero_mul, add_zero]
  | succ j ih =>
    rw [F_twistA_succ hF, ih, F_two_strand hF]
    have e : conwayA r (j + 1) = conwayA r j + X * conway r := by unfold conwayA; push_cast; ring
    rw [e, eval₂_add, eval₂_mul, eval₂_X]

/-- **The Conway polynomials of the first family.** -/
theorem hasConway_twistA.{u} (r j : ℕ) : HasConway.{u} (braidLink (j + 1) (twistA r j)) (conwayA r j) := fun R _ s F hF => by
  rw [classF_braidLink]; exact F_twistA hF r j

/-- **The Conway polynomials of the second family.** -/
theorem hasConway_twistB.{u} (r j : ℕ) : HasConway.{u} (braidLink (j + 2) (twistB r j)) (conway r - X * conwayA r j) := fun R _ s F hF => by
  rw [classF_braidLink, F_twistB hF, F_two_strand hF, F_twistA hF, eval₂_sub, eval₂_mul, eval₂_X]

private lemma coeff_conwayA {r : ℕ} (hr : 0 < r) (j : ℕ) : (conwayA r j).coeff r = (j : ℤ) + 1 := by
  obtain ⟨k, rfl⟩ : ∃ k, r = k + 1 := ⟨r - 1, by omega⟩
  obtain ⟨a1, a2⟩ := conway_monic_natDegree (k + 1)
  obtain ⟨b1, b2⟩ := conway_monic_natDegree k
  have h1 : (conway (k + 1 + 1)).coeff (k + 1) = 1 := by have := a1.coeff_natDegree; rwa [a2] at this
  have h2 : (conway (k + 1)).coeff k = 1 := by have := b1.coeff_natDegree; rwa [b2] at this
  have e : (j : ℤ[X]) = C (j : ℤ) := (C_eq_natCast j).symm
  rw [conwayA, coeff_add, e, coeff_C_mul, coeff_X_mul, h1, h2]; ring

private lemma coeff_twistB {r : ℕ} (hr : 0 < r) (j : ℕ) : (conway r - X * conwayA r j).coeff (r + 1) = -((j : ℤ) + 1) := by
  have h : (conway r).coeff (r + 1) = 0 := by
    obtain ⟨k, rfl⟩ : ∃ k, r = k + 1 := ⟨r - 1, by omega⟩
    exact coeff_eq_zero_of_natDegree_lt (by rw [(conway_monic_natDegree k).2]; omega)
  rw [coeff_sub, coeff_X_mul, coeff_conwayA hr, h, zero_sub]

/-! ## Components -/

/-- A crossing change keeps the number of components. -/
lemma card_crossing_change {m : ℕ} (x : Braid m) (i : Fin m) :
    LinkClass.card (braidLink m (x * σ i)) = LinkClass.card (braidLink m (x * (σ i)⁻¹)) := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
  have e1 : (σ i : Braid m) = QuotientGroup.mk (FreeGroup.mk [(i, true)]) := rfl
  have e2 : (σ i : Braid m)⁻¹ = QuotientGroup.mk (FreeGroup.mk [(i, false)]) := by
    rw [e1, ← QuotientGroup.mk_inv, FreeGroup.inv_mk]; rfl
  rw [e2, e1, ← FreeGroup.mk_toWord (x := g), ← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, FreeGroup.mul_mk, FreeGroup.mul_mk,
    braidLink_mk, braidLink_mk, LinkClass.card_mk, LinkClass.card_mk, closureLink_k_eq_components, closureLink_k_eq_components,
    components_eq_numCycles, components_eq_numCycles, toBraidWord_append, toBraidWord_append, closurePerm_append, closurePerm_append]
  rfl

private lemma card_core (r j : ℕ) : LinkClass.card (braidLink (j + 1) (twistCore r j)) = Nat.gcd 2 r := by
  have h : ∀ j, LinkClass.card (braidLink (j + 1) (twistCore r j)) = LinkClass.card (braidLink 1 ((σ 0 : Braid 1) ^ r)) := by
    intro j
    induction j with
    | zero => rfl
    | succ j ih => rw [← ih]; exact G_core (fun c => LinkClass.card (closureClass c)) (twistCore r j)
  rw [h, ← wordBraid_two_strand, card_torus]

theorem card_twistA (r j : ℕ) : LinkClass.card (braidLink (j + 1) (twistA r j)) = Nat.gcd 2 (r + 1) := by
  induction j with
  | zero =>
    have e : twistA r 0 = (σ 0 : Braid 1) ^ (r + 1) := (pow_succ _ _).symm
    rw [e, ← wordBraid_two_strand, card_torus]
  | succ j ih =>
    have e : twistCore r (j + 1) * (σ (Fin.last (j + 1)))⁻¹ = stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) := by
      rw [twistCore, rel_xz, ← mul_assoc, ← mul_assoc]; exact mul_inv_cancel_right _ _
    rw [twistA, σlast, card_crossing_change, e, ← ih]
    exact G_mid (fun c => LinkClass.card (closureClass c)) (twistCore r j)

theorem card_twistB (r j : ℕ) : LinkClass.card (braidLink (j + 2) (twistB r j)) = Nat.gcd 2 r := by
  have e : stab (j + 1) (twistCore r j) * (σlast (j + 1))⁻¹ * stab (j + 1) (σlast j) * σ (Fin.last (j + 1)) = twistCore r (j + 1) := by
    rw [twistCore, rel_xz]; simp only [mul_assoc]; rfl
  rw [twistB]
  exact (card_crossing_change _ _).symm.trans (by rw [e, card_core])

/-! ## The bands -/

/-- A band on one more strand. -/
def bandUp {n : ℕ} (β : Band n) : Band (n + 1) := ⟨β.g, β.d, β.lt.trans (Nat.lt_succ_self n), β.positive⟩

/-- The bands of `twistCore`. -/
def coreBands (r : ℕ) : (j : ℕ) → List (Band (j + 2))
  | 0 => List.replicate r ⟨0, 0, by norm_num, true⟩
  | j + 1 => (coreBands r j).map bandUp ++ [⟨j, 1, by omega, true⟩]

/-- The bands of the first family. -/
def bandsA (r j : ℕ) : List (Band (j + 2)) := coreBands r j ++ [⟨j, 0, by omega, true⟩]

/-- The bands of the second family. -/
def bandsB (r j : ℕ) : List (Band (j + 3)) :=
  (coreBands r j).map bandUp ++ [⟨j + 1, 0, by omega, false⟩, ⟨j, 0, by omega, true⟩, ⟨j + 1, 0, by omega, false⟩]

/-- The bands `l` are bands of the braid `b`. -/
def Reads {m : ℕ} (l : List (Band (m + 1))) (b : Braid m) : Prop :=
  ∃ L : List (Fin m × Bool), toBraidWord L = Band.words l ∧ QOU.LinkCarrier.wordBraid L = b

lemma Reads.append {m : ℕ} {l l' : List (Band (m + 1))} {b b' : Braid m} (h : Reads l b) (h' : Reads l' b') :
    Reads (l ++ l') (b * b') := by
  obtain ⟨L, h1, rfl⟩ := h
  obtain ⟨L', h2, rfl⟩ := h'
  exact ⟨L ++ L', by rw [toBraidWord_append, h1, h2, Band.words, Band.words, Band.words, List.flatMap_append],
    QOU.LinkCarrier.wordBraid_append _ _⟩

private lemma Reads.up {m : ℕ} {l : List (Band (m + 1))} {b : Braid m} (h : Reads l b) : Reads (l.map bandUp) (stab m b) := by
  obtain ⟨L, h1, rfl⟩ := h
  have hw : ∀ (e : Bool) (d g : ℕ) (h : g + d + 1 < m + 1) (h' : g + d + 1 < m + 2), bandWord e d g h' = GenBraid.inclW (bandWord e d g h) := by
    intro e d
    induction d with
    | zero => intro g h h'; rfl
    | succ d ih => intro g h h'; simp only [bandWord, ih (g + 1) (by omega) (by omega)]; simp only [GenBraid.inclW, List.map_append]; rfl
  refine ⟨L.map fun x => (Fin.castSucc x.1, x.2), ?_, ?_⟩
  · rw [toBraidWord_castSucc, h1]
    clear h1
    induction l with
    | nil => rfl
    | cons β l ih =>
      have e : ∀ {n : ℕ} (β : Band n) (l : List (Band n)), Band.words (β :: l) = β.word ++ Band.words l := fun _ _ => rfl
      rw [List.map_cons, e, e, ← ih]
      have : Band.word (bandUp β) = GenBraid.inclW β.word := hw _ _ _ β.lt _
      rw [this]; simp only [GenBraid.inclW, List.map_append]
  · clear h1
    induction L with
    | nil => simp [QOU.LinkCarrier.wordBraid]
    | cons a L ih =>
      have e : ∀ {m : ℕ} (a : Fin m × Bool) (L : List (Fin m × Bool)), QOU.LinkCarrier.wordBraid (a :: L) =
          QOU.LinkCarrier.letterBraid a * QOU.LinkCarrier.wordBraid L := fun a L => by simp [QOU.LinkCarrier.wordBraid]
      rw [List.map_cons, e, e, ih, _root_.map_mul]
      congr 1
      obtain ⟨i, b⟩ := a
      cases b <;> simp [QOU.LinkCarrier.letterBraid]

lemma Reads.class {m : ℕ} {l : List (Band (m + 1))} {b : Braid m} (h : Reads l b) :
    (⟦closureLink (Band.words l)⟧ : LinkClass) = braidLink m b := by
  obtain ⟨L, h1, rfl⟩ := h
  rw [braidLink_wordBraid, h1]

private lemma reads_core (r j : ℕ) : Reads (coreBands r j) (twistCore r j) := by
  induction j with
  | zero =>
    refine ⟨List.replicate r (0, true), ?_, ?_⟩
    · induction r with
      | zero => rfl
      | succ r ih =>
        have e : Band.words (coreBands (r + 1) 0) = Band.word ⟨0, 0, by norm_num, true⟩ ++ Band.words (coreBands r 0) := rfl
        rw [e, ← ih]; rfl
    · simp [QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, twistCore]
  | succ j ih =>
    refine ih.up.append ⟨[(Fin.castSucc (Fin.last j), true), (Fin.last (j + 1), true), (Fin.castSucc (Fin.last j), false)], rfl, ?_⟩
    simp [QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, σlast, mul_assoc]

lemma class_bandsA (r j : ℕ) : (⟦closureLink (Band.words (bandsA r j))⟧ : LinkClass) = braidLink (j + 1) (twistA r j) :=
  ((reads_core r j).append ⟨[(Fin.last j, true)], rfl, by simp [QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, σlast]⟩).class

lemma class_bandsB (r j : ℕ) : (⟦closureLink (Band.words (bandsB r j))⟧ : LinkClass) = braidLink (j + 2) (twistB r j) := by
  have h := ((reads_core r j).up.append ⟨[(Fin.last (j + 1), false), (Fin.castSucc (Fin.last j), true), (Fin.last (j + 1), false)], rfl, rfl⟩ (l' := [⟨j + 1, 0, by omega, false⟩, ⟨j, 0, by omega, true⟩, ⟨j + 1, 0, by omega, false⟩])).class
  refine h.trans (congrArg _ ?_)
  simp [QOU.LinkCarrier.wordBraid, QOU.LinkCarrier.letterBraid, σlast, twistB, mul_assoc]

lemma length_coreBands (r j : ℕ) : (coreBands r j).length = r + j := by
  induction j with
  | zero => simp [coreBands]
  | succ j ih => rw [coreBands, List.length_append, List.length_map, ih]; rfl

/-- The bands connect all strand positions. -/
private def Joined {n : ℕ} (l : List (Band n)) : Prop := ∀ p q : Fin n, Relation.EqvGen (fun a b => ∃ β ∈ l, a = β.lo ∧ b = β.hi) p q

private lemma Joined.up {n : ℕ} {l : List (Band n)} (h : Joined l) (l' : List (Band (n + 1))) {β : Band (n + 1)} (hβ : β ∈ l')
    (hl : β.hi = Fin.last n) : Joined (l.map bandUp ++ l') := by
  have old : ∀ p q : Fin n, Relation.EqvGen (fun a b => ∃ β ∈ l.map bandUp ++ l', a = β.lo ∧ b = β.hi) p.castSucc q.castSucc := by
    intro p q
    induction h p q with
    | rel a b h =>
      obtain ⟨γ, h1, rfl, rfl⟩ := h
      exact .rel _ _ ⟨bandUp γ, List.mem_append_left _ (List.mem_map_of_mem h1), rfl, rfl⟩
    | refl a => exact .refl _
    | symm _ _ _ ih => exact ih.symm _ _
    | trans _ _ _ _ _ h1 h2 => exact h1.trans _ _ _ h2
  have hlo : β.lo ≠ Fin.last n := fun h => β.lo_ne_hi (h.trans hl.symm)
  obtain ⟨p₀, hp₀⟩ := Fin.exists_castSucc_eq.2 hlo
  have new : ∀ p : Fin (n + 1), Relation.EqvGen (fun a b => ∃ β ∈ l.map bandUp ++ l', a = β.lo ∧ b = β.hi) p β.lo := by
    intro p
    rcases Fin.eq_castSucc_or_eq_last p with ⟨p, rfl⟩ | rfl
    · rw [← hp₀]; exact old p p₀
    · exact .symm _ _ (.rel _ _ ⟨β, List.mem_append_right _ hβ, rfl, hl.symm⟩)
  exact fun p q => (new p).trans _ _ _ ((new q).symm _ _)

private lemma joined_core {r : ℕ} (hr : 0 < r) (j : ℕ) : Joined (coreBands r j) := by
  induction j with
  | zero =>
    have key : ∀ p : Fin 2, Relation.EqvGen (fun a b => ∃ β ∈ coreBands r 0, a = β.lo ∧ b = β.hi) p 1 := by
      intro p
      fin_cases p
      · exact .rel _ _ ⟨⟨0, 0, by norm_num, true⟩, List.mem_replicate.2 ⟨hr.ne', rfl⟩, rfl, rfl⟩
      · exact .refl _
    exact fun p q => (key p).trans _ _ _ ((key q).symm _ _)
  | succ j ih => exact ih.up _ List.mem_cons_self rfl

private lemma joined_append {n : ℕ} {l : List (Band n)} (h : Joined l) (l' : List (Band n)) : Joined (l ++ l') := fun p q =>
  (h p q).mono fun _ _ ⟨β, h1, h2⟩ => ⟨β, List.mem_append_left _ h1, h2⟩

/-! ## The genera -/

private lemma exists_genus (k : ℕ) (hk : 0 < k) : ∃ g, 2 * g + Nat.gcd 2 k = k := by
  rcases Nat.even_or_odd' k with ⟨j, rfl | rfl⟩
  · exact ⟨j - 1, by rw [Nat.gcd_mul_right_right]; omega⟩
  · exact ⟨j, by simp⟩

/-- **The first family**: components, Conway polynomial and genus. -/
theorem genus_twistA {r : ℕ} (hr : 0 < r) (j : ℕ) : (closureLink (Band.words (bandsA r j))).k = Nat.gcd 2 (r + 1) ∧
    HasConway.{0} ⟦closureLink (Band.words (bandsA r j))⟧ (conwayA r j) ∧
    2 * seifertGenus (closureLink (Band.words (bandsA r j))) + Nat.gcd 2 (r + 1) = r + 1 := by
  have hc : (closureLink (Band.words (bandsA r j))).k = Nat.gcd 2 (r + 1) := by rw [← LinkClass.card_mk, class_bandsA, card_twistA]
  have hP := hasConway_twistA.{0} r j
  rw [← class_bandsA] at hP
  refine ⟨hc, hP, ?_⟩
  obtain ⟨g, hg⟩ := exists_genus (r + 1) (by omega)
  rw [seifertGenus_eq_of_conway (Band.closureLink_words _) (S := Band.surface (bandsA r j)) (g := g) (i := r)
    (Band.surface_connected _ (by omega) (joined_append (joined_core hr j) _)) ?_ hP (by rw [coeff_conwayA hr]; omega)
    (by rw [hc]; exact Nat.gcd_pos_of_pos_left _ two_pos) (by rw [hc]; exact hg)]
  · exact hg
  · rw [Band.surface_euler, bandsA, List.length_append, length_coreBands]; simp only [List.length_cons, List.length_nil]
    push_cast; ring

/-- **The second family**: components, Conway polynomial and genus. -/
theorem genus_twistB {r : ℕ} (hr : 0 < r) (j : ℕ) : (closureLink (Band.words (bandsB r j))).k = Nat.gcd 2 r ∧
    HasConway.{0} ⟦closureLink (Band.words (bandsB r j))⟧ (conway r - X * conwayA r j) ∧
    2 * seifertGenus (closureLink (Band.words (bandsB r j))) + Nat.gcd 2 r = r + 2 := by
  have hc : (closureLink (Band.words (bandsB r j))).k = Nat.gcd 2 r := by rw [← LinkClass.card_mk, class_bandsB, card_twistB]
  have hP := hasConway_twistB.{0} r j
  rw [← class_bandsB] at hP
  refine ⟨hc, hP, ?_⟩
  obtain ⟨g, hg⟩ := exists_genus (r + 2) (by omega)
  rw [Nat.gcd_add_self_right] at hg
  rw [seifertGenus_eq_of_conway (Band.closureLink_words _) (S := Band.surface (bandsB r j)) (g := g) (i := r + 1)
    (Band.surface_connected _ (by omega) ((joined_core hr j).up _ List.mem_cons_self rfl)) ?_ hP (by rw [coeff_twistB hr]; omega)
    (by rw [hc]; exact Nat.gcd_pos_of_pos_left _ two_pos) (by rw [hc]; omega)]
  · exact hg
  · rw [Band.surface_euler, bandsB, List.length_append, List.length_map, length_coreBands]
    simp only [List.length_cons, List.length_nil]
    push_cast; ring

/-- **Every twist knot has genus `1`.** The knots `3₁, 5₂, 7₂, …` have the Conway polynomials `1 + (j + 1) z²`, the knots `4₁, 6₁, 8₁, …` the
polynomials `1 - (j + 1) z²`. -/
theorem twistKnot_genus (j : ℕ) :
    ((closureLink (Band.words (bandsA 2 j))).k = 1 ∧ seifertGenus (closureLink (Band.words (bandsA 2 j))) = 1 ∧
      HasConway.{0} ⟦closureLink (Band.words (bandsA 2 j))⟧ (1 + C (j + 1 : ℤ) * X ^ 2)) ∧
    ((closureLink (Band.words (bandsB 1 j))).k = 1 ∧ seifertGenus (closureLink (Band.words (bandsB 1 j))) = 1 ∧
      HasConway.{0} ⟦closureLink (Band.words (bandsB 1 j))⟧ (1 - C (j + 1 : ℤ) * X ^ 2)) := by
  obtain ⟨a1, a2, a3⟩ := genus_twistA (r := 2) two_pos j
  obtain ⟨b1, b2, b3⟩ := genus_twistB (r := 1) one_pos j
  have e : (C (j + 1 : ℤ) : ℤ[X]) = (j : ℤ[X]) + 1 := by rw [C_add, C_1]; congr 1
  have c1 : conway 1 = 1 := rfl
  have c2 : conway 2 = X := by rw [conway_succ_succ, c1, mul_one]; exact add_zero _
  have c3 : conway 3 = 1 + X * X := by rw [conway_succ_succ, c2, c1, add_comm]
  have g2 : Nat.gcd 2 (2 + 1) = 1 := rfl
  have g1 : Nat.gcd 2 1 = 1 := rfl
  refine ⟨⟨a1, by omega, ?_⟩, ⟨b1, by omega, ?_⟩⟩
  · have : conwayA 2 j = 1 + C (j + 1 : ℤ) * X ^ 2 := by rw [conwayA, c2, c3, e]; ring
    rwa [this] at a2
  · have : conway 1 - X * conwayA 1 j = 1 - C (j + 1 : ℤ) * X ^ 2 := by rw [conwayA, c1, c2, e]; ring
    rwa [this] at b2

/-- **The knot `5₂` has genus `1`.** -/
theorem genus_fiveTwo : LinkClass.genus (threeType fiveTwo) = 1 := by
  have e : threeType fiveTwo = ⟦closureLink (Band.words (bandsA 2 1))⟧ := braidLink_wordBraid _
  rw [e, LinkClass.genus_mk]; exact (twistKnot_genus 1).1.2.1

/-- **The figure-eight knot has genus `1`.** -/
theorem genus_fourOne : LinkClass.genus (threeType fourOne) = 1 := by
  have e : threeType fourOne = ⟦closureLink (Band.words (bandsB 1 0))⟧ := braidLink_wordBraid _
  rw [e, LinkClass.genus_mk]; exact (twistKnot_genus 0).2.2.1

end QOU.MathlibExt.PL.GeomBraid
