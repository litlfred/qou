import QOU.RealAlgebraic.SignMatching
import Mathlib.Data.Multiset.DershowitzManna
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Inductions
import Mathlib.Algebra.Polynomial.EraseLead
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Finitely many coefficient signs determine the sign pattern of a family of polynomials

Let `L` be a finite list of polynomials in one variable over a commutative ring `A`, and let
`φ, ψ : A →+* K` be two evaluations of the coefficients in an ordered commutative ring. There is a finite set
`M ⊆ A`, which depends only on `L`, such that if `φ` and `ψ` give the same signs on `M` then an
order isomorphism of the line matches the signs of all polynomials of `L`
(`exists_finite_lineMatch`). This is the elimination step of the Tarski–Seidenberg theorem.

The induction is on the multiset of degrees, in the Dershowitz–Manna order. Take `p` of largest
degree. If a leading coefficient vanishes, drop that term. Otherwise replace `p` by its derivative
and its pseudo-remainders by the other polynomials (`residual`), all of smaller degree. At a root of
`g` the sign of `p` is the sign of its pseudo-remainder by `g`, because the multiplier is an even
power (`IsPseudoRem.sign_eq`). So a match for the residual list gives the hypotheses of `Matches.extend`.
-/

open Polynomial

namespace QOU.RealAlgebraic

section Ends
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A polynomial with positive leading coefficient is bounded below by a positive constant near
`+∞`. -/
theorem exists_pos_of_leadingCoeff_pos (H : OrderedLine K) (n : ℕ) : ∀ p : K[X], p.natDegree = n → 0 < p.leadingCoeff →
    ∃ B ε, 0 < ε ∧ ∀ x, B < x → ε ≤ p.eval x := by
  induction n with
  | zero =>
    intro p hn hp
    refine ⟨0, p.leadingCoeff, hp, fun x _ => ?_⟩
    rw [eq_C_of_natDegree_eq_zero hn]; simp
  | succ n ih =>
    intro p hn hp
    have h1 : p.divX.natDegree = n := by rw [natDegree_divX_eq_natDegree_tsub_one, hn]; rfl
    have h2 : p.divX.leadingCoeff = p.leadingCoeff := by
      rw [leadingCoeff, h1, coeff_divX, leadingCoeff, hn]
    obtain ⟨B, ε, hε, hB⟩ := ih p.divX h1 (h2 ▸ hp)
    obtain ⟨x₀, h₀⟩ := H.exists_le_mul ε (ε - p.coeff 0) hε
    refine ⟨max (max B 0) x₀, ε, hε, fun x hx => ?_⟩
    have a1 := hB x (lt_of_le_of_lt ((le_max_left _ _).trans (le_max_left _ _)) hx)
    have a2 : 0 < x := lt_of_le_of_lt ((le_max_right _ _).trans (le_max_left _ _)) hx
    have a3 := mul_lt_mul_of_pos_left (lt_of_le_of_lt (le_max_right _ _) hx) hε
    have a4 : p.eval x = p.divX.eval x * x + p.coeff 0 := by
      conv_lhs => rw [← divX_mul_X_add p]
      simp
    have := mul_le_mul_of_nonneg_right a1 a2.le
    rw [a4]; linarith

/-- Near `+∞` the sign is that of the leading coefficient. -/
theorem exists_sign_top (H : OrderedLine K) (p : K[X]) :
    ∃ B, ∀ x, B < x → SignType.sign (p.eval x) = SignType.sign p.leadingCoeff := by
  rcases lt_trichotomy p.leadingCoeff 0 with h | h | h
  · obtain ⟨B, ε, hε, hB⟩ := exists_pos_of_leadingCoeff_pos H _ (-p) rfl (by simpa using h)
    refine ⟨B, fun x hx => ?_⟩
    have := hB x hx
    rw [eval_neg] at this
    rw [sign_neg h, sign_neg (by linarith)]
  · rw [leadingCoeff_eq_zero] at h; simp [h]
  · obtain ⟨B, ε, hε, hB⟩ := exists_pos_of_leadingCoeff_pos H _ p rfl h
    exact ⟨B, fun x hx => by rw [sign_pos h, sign_pos (hε.trans_le (hB x hx))]⟩

/-- Near `-∞` the sign is that of the leading coefficient times `(-1) ^ deg p`. -/
theorem exists_sign_bot (H : OrderedLine K) (p : K[X]) :
    ∃ B, ∀ x, x < B → SignType.sign (p.eval x) =
      SignType.sign (p.leadingCoeff * (-1) ^ p.natDegree) := by
  obtain ⟨B, hB⟩ := exists_sign_top H (p.comp (-X))
  refine ⟨-B, fun x hx => ?_⟩
  have := hB (-x) (by linarith)
  rw [leadingCoeff_comp (by simp)] at this
  simpa using this

end Ends

section Rem
variable {A : Type*} [CommRing A]

/-- Pseudo-division over a commutative ring. -/
theorem exists_pseudoRem (g : A[X]) (hg : 0 < g.natDegree) (n : ℕ) : ∀ p : A[X], p.natDegree ≤ n →
    ∃ (m : ℕ) (s r : A[X]), C (g.leadingCoeff ^ m) * p = s * g + r ∧ r.natDegree < g.natDegree := by
  induction n with
  | zero => exact fun p hp => ⟨0, 0, p, by simp, by omega⟩
  | succ n ih =>
    intro p hp
    by_cases h : p.natDegree < g.natDegree
    · exact ⟨0, 0, p, by simp, h⟩
    push_neg at h
    let p₁ := C g.leadingCoeff * p - C p.leadingCoeff * X ^ (p.natDegree - g.natDegree) * g
    have h1 : p₁.natDegree ≤ n := by
      refine natDegree_le_iff_coeff_eq_zero.2 fun N hN => ?_
      have e : (C p.leadingCoeff * X ^ (p.natDegree - g.natDegree) * g).coeff N =
          p.leadingCoeff * g.coeff (N - (p.natDegree - g.natDegree)) := by
        rw [mul_assoc, coeff_C_mul, coeff_X_pow_mul', if_pos (by omega)]
      rw [coeff_sub, coeff_C_mul, e]
      rcases (show p.natDegree ≤ N by omega).eq_or_lt with h2 | h2
      · rw [← h2, show p.natDegree - (p.natDegree - g.natDegree) = g.natDegree by omega]
        simp only [leadingCoeff]; ring
      · rw [coeff_eq_zero_of_natDegree_lt h2, coeff_eq_zero_of_natDegree_lt (by omega)]; simp
    obtain ⟨m, s, r, h2, h3⟩ := ih p₁ h1
    refine ⟨m + 1, s + C (g.leadingCoeff ^ m) * (C p.leadingCoeff *
      X ^ (p.natDegree - g.natDegree)), r, ?_, h3⟩
    rw [pow_succ, C_mul]
    linear_combination h2

/-- Pseudo-division with an even power of the leading coefficient as multiplier. -/
theorem exists_evenPseudoRem (g : A[X]) (hg : 0 < g.natDegree) (p : A[X]) :
    ∃ (m : ℕ) (s r : A[X]), C ((g.leadingCoeff ^ m) ^ 2) * p = s * g + r ∧
      r.natDegree < g.natDegree := by
  obtain ⟨m, s, r, h1, h2⟩ := exists_pseudoRem g hg _ p le_rfl
  refine ⟨m, C (g.leadingCoeff ^ m) * s, C (g.leadingCoeff ^ m) * r, ?_,
    (natDegree_C_mul_le _ _).trans_lt h2⟩
  rw [sq, C_mul]
  linear_combination C (g.leadingCoeff ^ m) * h1

/-- `rem` gives, for every non-constant `g`, a remainder of an even multiple of `p` by `g`. -/
def IsPseudoRem (p : A[X]) (rem : A[X] → A[X]) : Prop :=
  ∀ g, 0 < g.natDegree → (rem g).natDegree < g.natDegree ∧
    ∃ (m : ℕ) (s : A[X]), C ((g.leadingCoeff ^ m) ^ 2) * p = s * g + rem g

/-- Pseudo-remainders exist for all divisors at once. -/
theorem exists_isPseudoRem (p : A[X]) : ∃ rem, IsPseudoRem p rem := by
  have h : ∀ g : A[X], ∃ r : A[X], 0 < g.natDegree → r.natDegree < g.natDegree ∧
      ∃ (m : ℕ) (s : A[X]), C ((g.leadingCoeff ^ m) ^ 2) * p = s * g + r := by
    intro g
    by_cases hg : 0 < g.natDegree
    · obtain ⟨m, s, r, h1, h2⟩ := exists_evenPseudoRem g hg p
      exact ⟨r, fun _ => ⟨h2, m, s, h1⟩⟩
    · exact ⟨0, fun h => absurd h hg⟩
  choose rem hrem using h
  exact ⟨rem, hrem⟩

/-- At a root of `g`, `p` and its pseudo-remainder have the same sign. -/
theorem IsPseudoRem.sign_eq {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {p g : A[X]} {rem : A[X] → A[X]} (hr : IsPseudoRem p rem)
    (hg : 0 < g.natDegree) (φ : A →+* K) (h : φ g.leadingCoeff ≠ 0) {x : K}
    (hx : (g.map φ).eval x = 0) :
    SignType.sign ((p.map φ).eval x) = SignType.sign (((rem g).map φ).eval x) := by
  obtain ⟨-, m, s, key⟩ := hr g hg
  have h1 := congrArg (fun f => (f.map φ).eval x) key
  simp only [Polynomial.map_mul, Polynomial.map_add, map_C, eval_mul, eval_add, eval_C, hx,
    mul_zero, zero_add] at h1
  have h2 : 0 < φ ((g.leadingCoeff ^ m) ^ 2) := by
    rw [map_pow, map_pow]; exact sq_pos_of_ne_zero (pow_ne_zero m h)
  rw [← h1, sign_mul, sign_pos h2, one_mul]

end Rem

section Main
variable {A K : Type*} [CommRing A] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `φ` and `ψ` give the same sign to every element of `M`. -/
def SameSigns (M : Set A) (φ ψ : A →+* K) : Prop :=
  ∀ a ∈ M, SignType.sign (φ a) = SignType.sign (ψ a)

/-- One order isomorphism of the line matches the signs of all members of `L` under `φ` and `ψ`. -/
def LineMatch (L : Multiset A[X]) (φ ψ : A →+* K) : Prop :=
  ∃ h : K ≃o K, ∀ p ∈ L, ∀ x, SignType.sign ((p.map φ).eval x) = SignType.sign ((p.map ψ).eval (h x))

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A leading term that evaluates to zero can be dropped. -/
theorem map_eraseLead_of_zero {p : A[X]} {φ : A →+* K} (h : φ p.leadingCoeff = 0) :
    p.eraseLead.map φ = p.map φ := by
  have h1 := congrArg (Polynomial.map φ) (eraseLead_add_C_mul_X_pow p)
  rwa [Polynomial.map_add, Polynomial.map_mul, map_C, h, C_0, zero_mul, add_zero] at h1

/-- `L` with `p'` added, and the pseudo-remainders of `p` by its non-constant members. -/
noncomputable def residual (L : Multiset A[X]) (p : A[X]) (rem : A[X] → A[X]) : Multiset A[X] :=
  (derivative p ::ₘ L) + ((derivative p ::ₘ L).filter fun g => 0 < g.natDegree).map rem

/-- A match for the residual list gives a match for `p ::ₘ L`, when no leading coefficient
vanishes. -/
theorem lineMatch_of_residual (H : OrderedLine K) {L : Multiset A[X]} {p : A[X]}
    (hp : 0 < p.natDegree) {φ ψ : A →+* K} (hs : SignType.sign (φ p.leadingCoeff) =
      SignType.sign (ψ p.leadingCoeff)) (h0 : φ p.leadingCoeff ≠ 0)
    (hL : ∀ g ∈ L, 0 < g.natDegree → φ g.leadingCoeff ≠ 0 ∧ ψ g.leadingCoeff ≠ 0)
    {rem : A[X] → A[X]} (hrem : IsPseudoRem p rem)
    (hr : LineMatch (residual L p rem) φ ψ) : LineMatch (p ::ₘ L) φ ψ := by
  obtain ⟨h, hh⟩ := hr
  have h0' : ψ p.leadingCoeff ≠ 0 := fun h1 => by
    rw [h1, sign_zero, sign_eq_zero_iff] at hs; exact h0 hs
  have hd : ∀ χ : A →+* K, χ p.leadingCoeff ≠ 0 → (derivative p).natDegree = p.natDegree - 1 ∧
      χ (derivative p).leadingCoeff ≠ 0 := by
    intro χ hχ
    have h1 : χ ((derivative p).coeff (p.natDegree - 1)) ≠ 0 := by
      rw [coeff_derivative, show p.natDegree - 1 + 1 = p.natDegree by omega, map_mul]
      refine mul_ne_zero hχ ?_
      have : ((p.natDegree - 1 : ℕ) : A) + 1 = (p.natDegree : A) := by
        rw [← Nat.cast_succ]; congr 1; omega
      rw [this, map_natCast]
      exact Nat.cast_ne_zero.2 hp.ne'
    have h2 : (derivative p).natDegree = p.natDegree - 1 :=
      le_antisymm (natDegree_derivative_le p) (le_natDegree_of_ne_zero fun h => h1 (by rw [h, map_zero]))
    exact ⟨h2, by rwa [leadingCoeff, h2]⟩
  have hdφ : (p.map φ).derivative ≠ 0 := fun h => by
    refine (hd φ h0).2 ?_
    have := congrArg (fun f => f.coeff (derivative p).natDegree) h
    simpa only [derivative_map, coeff_map, coeff_zero, Polynomial.leadingCoeff] using this
  let R : Set K := ⋃ g ∈ {g | g ∈ derivative p ::ₘ L ∧ g.map φ ≠ 0}, {x | (g.map φ).eval x = 0}
  have hR : R.Finite := by
    have hf : {g | g ∈ derivative p ::ₘ L ∧ g.map φ ≠ 0}.Finite :=
      (Multiset.finite_toSet (derivative p ::ₘ L)).subset fun g hg => hg.1
    refine hf.biUnion fun g hg => ?_
    refine ((g.map φ).roots.toFinset.finite_toSet).subset fun x hx => ?_
    simpa [hg.2] using hx
  have rows : ∀ g ∈ derivative p ::ₘ L, ∀ x,
      SignType.sign ((g.map φ).eval x) = SignType.sign ((g.map ψ).eval (h x)) :=
    fun g hg => hh g (Multiset.mem_add.2 (Or.inl hg))
  have top : ∃ B, ∀ x y, B < x → B < y →
      SignType.sign ((p.map φ).eval x) = SignType.sign ((p.map ψ).eval y) := by
    obtain ⟨B₁, h1⟩ := exists_sign_top H (p.map φ)
    obtain ⟨B₂, h2⟩ := exists_sign_top H (p.map ψ)
    refine ⟨max B₁ B₂, fun x y hx hy => ?_⟩
    rw [h1 x ((le_max_left _ _).trans_lt hx), h2 y ((le_max_right _ _).trans_lt hy),
      leadingCoeff_map_of_leadingCoeff_ne_zero _ h0, leadingCoeff_map_of_leadingCoeff_ne_zero _ h0',
      hs]
  have bot : ∃ B, ∀ x y, x < B → y < B →
      SignType.sign ((p.map φ).eval x) = SignType.sign ((p.map ψ).eval y) := by
    obtain ⟨B₁, h1⟩ := exists_sign_bot H (p.map φ)
    obtain ⟨B₂, h2⟩ := exists_sign_bot H (p.map ψ)
    refine ⟨min B₁ B₂, fun x y hx hy => ?_⟩
    rw [h1 x (hx.trans_le (min_le_left _ _)), h2 y (hy.trans_le (min_le_right _ _)),
      leadingCoeff_map_of_leadingCoeff_ne_zero _ h0, leadingCoeff_map_of_leadingCoeff_ne_zero _ h0',
      natDegree_map_of_leadingCoeff_ne_zero _ h0, natDegree_map_of_leadingCoeff_ne_zero _ h0',
      sign_mul, sign_mul, hs]
  have hm : Matches (fun g : {g // g ∈ L} => g.1.map φ) (fun g : {g // g ∈ L} => g.1.map ψ)
      (p.map φ) (p.map ψ) R h := by
    refine ⟨fun g => rows g.1 (Multiset.mem_cons_of_mem g.2), fun x => ?_, fun x hx => ?_⟩
    · rw [derivative_map, derivative_map]; exact rows _ (Multiset.mem_cons_self _ _) x
    · simp only [R, Set.mem_iUnion] at hx
      obtain ⟨g, ⟨hg, hg0⟩, hx⟩ := hx
      have hx : (g.map φ).eval x = 0 := hx
      have hdeg : 0 < g.natDegree := by
        by_contra hc
        rw [eq_C_of_natDegree_eq_zero (by omega : g.natDegree = 0)] at hx hg0
        simp at hx hg0; exact hg0 hx
      have hlc : φ g.leadingCoeff ≠ 0 ∧ ψ g.leadingCoeff ≠ 0 := by
        rcases Multiset.mem_cons.1 hg with rfl | hg
        · exact ⟨(hd φ h0).2, (hd ψ h0').2⟩
        · exact hL g hg hdeg
      have hx' : (g.map ψ).eval (h x) = 0 := by
        have := rows g hg x
        rwa [hx, sign_zero, eq_comm, sign_eq_zero_iff] at this
      rw [hrem.sign_eq hdeg φ hlc.1 hx, hrem.sign_eq hdeg ψ hlc.2 hx']
      exact hh _ (Multiset.mem_add.2 (Or.inr (Multiset.mem_map_of_mem _
        (Multiset.mem_filter.2 ⟨hg, hdeg⟩)))) x
  obtain ⟨h', h1, h2⟩ := hm.extend H hR hdφ
    (fun x hx => Set.mem_biUnion (x := derivative p)
      ⟨Multiset.mem_cons_self _ _, by rwa [derivative_map] at hdφ⟩ (by rwa [derivative_map] at hx))
    (fun g hg x hx => Set.mem_biUnion (x := g.1) ⟨Multiset.mem_cons_of_mem g.2, hg⟩ hx) top bot
  refine ⟨h', fun g hg => ?_⟩
  rcases Multiset.mem_cons.1 hg with rfl | hg
  · exact h2
  · exact h1 ⟨g, hg⟩

/-- **Finitely many coefficient signs determine the sign pattern on the line.** -/
theorem exists_finite_lineMatch (H : OrderedLine K) (L : Multiset A[X]) :
    ∃ M : Set A, M.Finite ∧ ∀ φ ψ : A →+* K, SameSigns M φ ψ → LineMatch L φ ψ := by
  obtain ⟨D, hD⟩ : ∃ D, D = L.map natDegree := ⟨_, rfl⟩
  revert L
  refine Multiset.wellFounded_isDershowitzMannaLT.induction
    (C := fun D : Multiset ℕ => ∀ L : Multiset A[X], D = L.map natDegree → ∃ M : Set A, M.Finite ∧
      ∀ φ ψ : A →+* K, SameSigns M φ ψ → LineMatch L φ ψ) D ?_
  intro D ih L hD
  subst hD
  by_cases hc : ∀ g ∈ L, g.natDegree = 0
  · refine ⟨(fun g : A[X] => g.coeff 0) '' {g | g ∈ L}, (Multiset.finite_toSet L).image _,
      fun φ ψ hs => ⟨OrderIso.refl K, fun g hg x => ?_⟩⟩
    rw [eq_C_of_natDegree_eq_zero (hc g hg)]
    simpa using hs _ ⟨g, hg, rfl⟩
  push_neg at hc
  -- a polynomial of largest degree
  obtain ⟨p, hpL, hmax⟩ := (Multiset.finite_toSet L).exists_maximalFor natDegree _
    ⟨hc.choose, hc.choose_spec.1⟩
  have hmax' : ∀ g ∈ L, g.natDegree ≤ p.natDegree := fun g hg => by
    by_contra h; exact h (hmax hg (not_le.1 h).le)
  have hp : 0 < p.natDegree :=
    (Nat.pos_of_ne_zero hc.choose_spec.2).trans_le (hmax' _ hc.choose_spec.1)
  -- drop a vanishing leading term
  have e1 : ∀ g ∈ L, 0 < g.natDegree → ∃ (L' : Multiset A[X]) (M : Set A), L = g ::ₘ L' ∧
      M.Finite ∧ ∀ φ ψ : A →+* K, SameSigns M φ ψ → LineMatch (g.eraseLead ::ₘ L') φ ψ := by
    intro g hg hg0
    obtain ⟨L', rfl⟩ := Multiset.exists_cons_of_mem hg
    obtain ⟨M, hM, hM'⟩ := ih _ ⟨L'.map natDegree, {g.eraseLead.natDegree}, {g.natDegree}, by simp,
      by rw [Multiset.map_cons, add_comm, Multiset.singleton_add],
      by rw [Multiset.map_cons, add_comm, Multiset.singleton_add], by
        have := eraseLead_natDegree_le g
        simp; omega⟩ (g.eraseLead ::ₘ L') rfl
    exact ⟨L', M, rfl, hM, hM'⟩
  choose! T M₁ hT hM₁ hM₁' using e1
  obtain ⟨L₀, hL₀⟩ := Multiset.exists_cons_of_mem hpL
  have hmem : ∀ g ∈ L₀, g ∈ L := fun g hg => hL₀ ▸ Multiset.mem_cons_of_mem hg
  obtain ⟨rem, hrem⟩ := exists_isPseudoRem p
  obtain ⟨M₂, hM₂, hM₂'⟩ := ih ((residual L₀ p rem).map natDegree) (by
    refine ⟨L₀.map natDegree, (derivative p ::ₘ
      ((derivative p ::ₘ L₀).filter fun g => 0 < g.natDegree).map rem).map
        natDegree, {p.natDegree}, by simp, ?_, ?_, ?_⟩
    · simp only [residual, Multiset.map_add, Multiset.map_cons, Multiset.cons_add, Multiset.add_cons]
    · rw [add_comm, Multiset.singleton_add, ← Multiset.map_cons, hL₀]
    · have hd := natDegree_derivative_le p
      intro y hy
      refine ⟨p.natDegree, by simp, ?_⟩
      rw [Multiset.map_cons, Multiset.mem_cons] at hy
      rcases hy with rfl | hy
      · omega
      · simp only [Multiset.mem_map, Multiset.mem_filter] at hy
        obtain ⟨_, ⟨g, ⟨hg, hg0⟩, rfl⟩, rfl⟩ := hy
        refine (hrem g hg0).1.trans_le ?_
        rcases Multiset.mem_cons.1 hg with rfl | hg
        · omega
        · exact hmax' g (hmem g hg)) _ rfl
  refine ⟨leadingCoeff '' {g | g ∈ L} ∪ (⋃ g ∈ {g | g ∈ L ∧ 0 < g.natDegree}, M₁ g) ∪ M₂,
    (((Multiset.finite_toSet L).image _).union (((Multiset.finite_toSet L).subset
      fun g hg => hg.1).biUnion fun g hg => hM₁ g hg.1 hg.2)).union hM₂, fun φ ψ hs => ?_⟩
  have hlc : ∀ g ∈ L, SignType.sign (φ g.leadingCoeff) = SignType.sign (ψ g.leadingCoeff) :=
    fun g hg => hs _ (Or.inl (Or.inl ⟨g, hg, rfl⟩))
  have hz : ∀ g ∈ L, φ g.leadingCoeff = 0 ↔ ψ g.leadingCoeff = 0 := fun g hg => by
    rw [← sign_eq_zero_iff, hlc g hg, sign_eq_zero_iff]
  by_cases hv : ∃ g ∈ L, 0 < g.natDegree ∧ φ g.leadingCoeff = 0
  · obtain ⟨g, hg, hg0, h0⟩ := hv
    obtain ⟨h, hh⟩ := hM₁' g hg hg0 φ ψ fun a ha =>
      hs a (Or.inl (Or.inr (Set.mem_biUnion (x := g) ⟨hg, hg0⟩ ha)))
    refine ⟨h, fun f hf => ?_⟩
    rw [hT g hg hg0] at hf
    rcases Multiset.mem_cons.1 hf with rfl | hf
    · have := hh _ (Multiset.mem_cons_self _ _)
      rwa [map_eraseLead_of_zero h0, map_eraseLead_of_zero ((hz _ hg).1 h0)] at this
    · exact hh f (Multiset.mem_cons_of_mem hf)
  · push_neg at hv
    have := lineMatch_of_residual H hp (hlc p hpL) (hv p hpL hp) (fun g hg hg0 => by
      have hg := hmem g hg
      exact ⟨hv g hg hg0, fun h => hv g hg hg0 ((hz g hg).2 h)⟩) hrem
      (hM₂' φ ψ fun a ha => hs a (Or.inr ha))
    rwa [← hL₀] at this

end Main
end QOU.RealAlgebraic
