import BraidKnotOctonion.TorusKnotColouredJones.RossoJones
import QOU.BraidsAndKnots.GenBraid.CrossingNumber
import QOU.BraidsAndKnots.GenBraid.GenusFormula
import QOU.BraidsAndKnots.KashaevLinkTypes
import QOU.BringsSurface.EmbeddabilityClosure
import BraidKnotOctonion.TorusKnotColouredJones.TorusSwap

/-!
# The classification of positive torus knots

`T(p, q)` is the closure in `ℝ³` of the braid `(σ_0 ⋯ σ_{p-2})^q` on `p` strands (`torusType p q`).

* `torusType_symm`: `T(p, q) = T(q, p)` for `p, q ≥ 1`, by Markov moves (`torusBraid_markov`).
* `two_mul_genus_torusType`: `2 g = (p - 1)(q - 1)` for coprime `p, q ≥ 1`.
* `torusType_eq_iff`: for coprime pairs with entries at least `2`, `T(p, q) = T(p', q')` exactly when the pairs agree up to order.
* `torusType_least`: every closed braid with closure `T(p, q)`, `p ≤ q`, has at least `(p - 1) q` crossings.
* `crossingNumber_torusType`: the crossing number over all regular projections is `(p - 1) q` for `p ≤ q`.
* `jones_four_terms`: the four terms of the Jones polynomial.
* `torus_genus_four_every_item`: the torus knots of genus `4` are `T(2, 9)` and `T(3, 5)`, and they are different knots.
* `torus_prime_powers_every_item`: the case `T(3, l^k)`, `l ≠ 3` prime.

*Proof of the classification.* Let `1 < s < t` be coprime and `g = (s - 1)(t - 1)/2`. The Jones polynomial `J` of `T(s, t)` satisfies
`(q² - 1) J = q^{2-g} - q^{1-g-s} + q^{2-g-s-t} - q^{1-g-t}`. The exponents satisfy `2-g > 1-g-s > 1-g-t > 2-g-s-t`. So the
highest term gives `g`, and the two negative terms give `s < t`. ∎
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL.GeomBraid

open LaurentPolynomial MathlibExt.TorusJones QOU.Mass.QuantumSl2.Alg MathlibExt.KashaevJones
open QOU.LinkCarrier (pos torusWord)

/-- Coefficients of a Laurent polynomial, read as a function (Mathlib 4.35 made `AddMonoidAlgebra` a
structure; this restores the earlier `f k` spelling). -/
noncomputable instance instCoeFunCoeff (S W : Type*) [Semiring S] :
    CoeFun (AddMonoidAlgebra S W) (fun _ => W → S) :=
  ⟨fun f => ⇑f.coeff⟩

/-- `1 < s < t` coprime. -/
local notation "TGood" => _root_.MathlibExt.TorusJones.Good

/-! ### The Jones polynomial separates the pairs -/

/-- `(q² - 1) J` has four terms. -/
theorem sub_one_mul_jones {s t : ℕ} (h : TGood s t) :
    (T 2 - 1) * torusJones s t 2 = T (2 - genus s t : ℤ) - T (1 - genus s t - s : ℤ) +
      (T (2 - genus s t - s - t : ℤ) - T (1 - genus s t - t : ℤ)) := by
  have h1 := h.sub_one_mul_torusJones (N := 2) two_pos
  rw [Finset.sum_range_succ, Finset.sum_range_one] at h1
  refine h1.trans ?_
  congr 1 <;> congr 1 <;> congr 1 <;> simp only [exp₁, exp₂] <;> push_cast <;> ring

theorem coeff_T (a k : ℤ) : (T a : ℤ[T;T⁻¹]) k = if a = k then 1 else 0 := T_apply k a

theorem torusJones_injective {s t s' t' : ℕ} (h : TGood s t) (h' : TGood s' t') 
    (e : qT4 (torusJones s t 2) = qT4 (torusJones s' t' 2)) : s = s' ∧ t = t' := by
  have H := congrArg qT4 (sub_one_mul_jones h)
  rw [map_mul, e, ← map_mul, sub_one_mul_jones h'] at H
  simp only [map_add, map_sub, qT4_T] at H
  have hs := h.one_lt
  have ht := h.lt
  have hs' := h'.one_lt
  have ht' := h'.lt
  have K : ∀ k : ℤ, ((if (2 - genus s' t' : ℤ) = k then 1 else 0) - (if (1 - genus s' t' - s' : ℤ) = k then 1 else 0) +
      ((if (2 - genus s' t' - s' - t' : ℤ) = k then 1 else 0) - (if (1 - genus s' t' - t' : ℤ) = k then 1 else 0)) : ℤ) =
      (if (2 - genus s t : ℤ) = k then 1 else 0) - (if (1 - genus s t - s : ℤ) = k then 1 else 0) +
      ((if (2 - genus s t - s - t : ℤ) = k then 1 else 0) - (if (1 - genus s t - t : ℤ) = k then 1 else 0)) := fun k => by
    have := congrArg (fun f : ℤ[T;T⁻¹] => f (4 * k)) H
    have c : ∀ a : ℤ, (if a = k then 1 else 0 : ℤ) = (T (4 * a) : ℤ[T;T⁻¹]) (4 * k) := fun a => by
      rw [coeff_T]; exact if_congr (by omega) rfl rfl
    simp only [c]; exact this
  generalize genus s t = g at *
  generalize genus s' t' = g' at *
  have hg : g = g' := by
    have a := K (2 - g)
    have b := K (2 - g')
    rw [if_pos rfl, if_neg (show ¬ (1 - g - s : ℤ) = 2 - g by omega), if_neg (show ¬ (2 - g - s - t : ℤ) = 2 - g by omega),
      if_neg (show ¬ (1 - g - t : ℤ) = 2 - g by omega)] at a
    rw [if_pos rfl, if_neg (show ¬ (1 - g' - s' : ℤ) = 2 - g' by omega),
      if_neg (show ¬ (2 - g' - s' - t' : ℤ) = 2 - g' by omega), if_neg (show ¬ (1 - g' - t' : ℤ) = 2 - g' by omega)] at b
    split_ifs at a b <;> omega
  subst hg
  have c : s = s' ∨ s = t' := by
    have a := K (1 - g - s)
    rw [if_neg (show ¬ (2 - g : ℤ) = 1 - g - s by omega), if_pos rfl, if_neg (show ¬ (2 - g - s - t : ℤ) = 1 - g - s by omega),
      if_neg (show ¬ (1 - g - t : ℤ) = 1 - g - s by omega)] at a
    split_ifs at a <;> omega
  have d : t = s' ∨ t = t' := by
    have a := K (1 - g - t)
    rw [if_neg (show ¬ (2 - g : ℤ) = 1 - g - t by omega), if_neg (show ¬ (1 - g - s : ℤ) = 1 - g - t by omega),
      if_neg (show ¬ (2 - g - s - t : ℤ) = 1 - g - t by omega), if_pos rfl] at a
    split_ifs at a <;> omega
  omega

/-! ### Torus knots in space -/

/-- The word `torusWord` spells the torus braid. -/
theorem lib_torusWord (n k : ℕ) :
    QOU.LinkCarrier.libraryEquiv n (QOU.LinkCarrier.wordBraid (pos (torusWord n k))) = torusBraid n k := by
  rw [QOU.LinkCarrier.wordBraid_torusWord, map_pow, torusBraid]
  congr 1
  suffices h : ∀ j, j ≤ n → QOU.LinkCarrier.libraryEquiv n 
      (_root_.QOU.SchurWeyl.BraidMonoidTwist.asc (QOU.LinkCarrier.gen n) j) = cox n j from h n le_rfl
  intro j hj
  induction j with
  | zero => exact map_one _
  | succ j ih =>
    have e : QOU.LinkCarrier.gen n j = QOU.LinkCarrier.σ ⟨j, hj⟩ := dif_pos (show j < n from hj)
    have e' : QOU.Mass.QuantumSl2.Alg.sg n j = QOU.MathlibExt.Braid.σ ⟨j, hj⟩ := dif_pos (show j < n from hj)
    rw [_root_.QOU.SchurWeyl.BraidMonoidTwist.asc, map_mul, ih (by omega), cox, e', e, QOU.LinkCarrier.libraryEquiv_σ]

/-- Closed braids are the same link when their braids are Markov equivalent in the library. -/
theorem braidLink_eq_of_lib {a b : QOU.LinkCarrier.AnyBraid}
    (h : QOU.MathlibExt.MarkovMoveInvariance.MarkovEquiv (QOU.LinkCarrier.anyBraidEquiv a) (QOU.LinkCarrier.anyBraidEquiv b)) :
    braidLink a.1 a.2 = braidLink b.1 b.2 := by
  refine (markov a b).2 ?_
  have key : ∀ x y, QOU.MathlibExt.MarkovMoveInvariance.MarkovEquiv x y →
      QOU.LinkCarrier.MarkovEquiv (QOU.LinkCarrier.anyBraidEquiv.symm x) (QOU.LinkCarrier.anyBraidEquiv.symm y) := by
    intro x y h
    induction h with
    | rel x y h => exact .symm _ _ (.rel _ _ ((QOU.LinkCarrier.markovStep_iff _ _).2 (by simpa using h)))
    | refl x => exact .refl _
    | symm x y _ ih => exact .symm _ _ ih
    | trans x y z _ _ h1 h2 => exact .trans _ _ _ h1 h2
  simpa using key _ _ h

/-- The torus link as an `AnyBraid`. -/
def torusAny (n k : ℕ) : QOU.LinkCarrier.AnyBraid := ⟨n, QOU.LinkCarrier.wordBraid (pos (torusWord n k))⟩

theorem lib_torusAny (n k : ℕ) : QOU.LinkCarrier.anyBraidEquiv (torusAny n k) = ⟨n, torusBraid n k⟩ :=
  congrArg (Sigma.mk n) (lib_torusWord n k)

/-- **`T(p, q) = T(q, p)`.** -/
theorem torusType_symm {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) : torusType p q = torusType q p := by
  refine braidLink_eq_of_lib (a := torusAny (p - 1) q) (b := torusAny (q - 1) p) ?_
  rw [lib_torusAny, lib_torusAny]
  have := torusBraid_markov (p - 1) (q - 1)
  rwa [Nat.sub_add_cancel hp, Nat.sub_add_cancel hq] at this

/-- **The genus of a torus knot** is `(p - 1)(q - 1)/2`. -/
theorem two_mul_genus_torusType {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q) (h : p.Coprime q) :
    2 * LinkClass.genus (torusType p q) = (p - 1) * (q - 1) := by
  have := (genus_of_positive_braids_and_torus_links.2.2 (p - 1) q hq).2
  have e : (p - 1 + 1).gcd q = 1 := by rw [Nat.sub_add_cancel hp, h.gcd_eq_one]
  rw [e] at this
  rw [torusType, braidLink_wordBraid, LinkClass.genus_mk]
  omega

theorem jones_markov {x y : Σ n, QOU.MathlibExt.Braid.BraidGroup n} (h : QOU.MathlibExt.MarkovMoveInvariance.MarkovEquiv x y) :
    jonesPoly 2 x = jonesPoly 2 y := by
  induction h with
  | rel _ _ h => exact jonesPoly_step 2 h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ h1 h2 => exact h1.trans h2

/-- The Jones polynomial of `T(s, t)` depends on the knot only. -/
theorem jones_of_torusType {s t n k : ℕ} (h : TGood s t)
    (e : braidLink n (QOU.LinkCarrier.wordBraid (pos (torusWord n k))) = torusType s t) :
    jonesPoly 2 ⟨n, torusBraid n k⟩ = qT4 (torusJones s t 2) := by
  rw [← jonesPoly_eq_torusJones h 1 (s - 1) t (.inl ⟨Nat.sub_add_cancel h.one_lt.le, rfl⟩)]
  have m := QOU.LinkCarrier.KashaevJones.lib_markov ((markov (torusAny n k) (torusAny (s - 1) t)).1 e)
  have m' : QOU.MathlibExt.MarkovMoveInvariance.MarkovEquiv ⟨n, torusBraid n k⟩ ⟨s - 1, torusBraid (s - 1) t⟩ := by
    rw [← lib_torusAny, ← lib_torusAny]; exact m
  exact jones_markov m'

theorem torusType_inj_of_lt {s t s' t' : ℕ} (h : TGood s t) (h' : TGood s' t')
    (e : torusType s t = torusType s' t') : s = s' ∧ t = t' := by
  refine torusJones_injective h h' ?_
  rw [← jones_of_torusType h rfl, jones_of_torusType h' e]

theorem exists_good {p q : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (h : p.Coprime q) :
    ∃ s t, TGood s t ∧ torusType p q = torusType s t ∧
    (s = p ∧ t = q ∨ s = q ∧ t = p) := by
  rcases lt_trichotomy p q with l | rfl | l
  · exact ⟨p, q, ⟨hp, l, h⟩, rfl, .inl ⟨rfl, rfl⟩⟩
  · rw [Nat.coprime_self] at h; omega
  · exact ⟨q, p, ⟨hq, l, h.symm⟩, torusType_symm (by omega) (by omega), .inr ⟨rfl, rfl⟩⟩

/-- **The classification of positive torus knots.** -/
theorem torusType_eq_iff {p q p' q' : ℕ} (hp : 2 ≤ p) (hq : 2 ≤ q) (h : p.Coprime q) 
    (hp' : 2 ≤ p') (hq' : 2 ≤ q') (h' : p'.Coprime q') :
    torusType p q = torusType p' q' ↔ p = p' ∧ q = q' ∨ p = q' ∧ q = p' := by
  constructor
  · intro e
    obtain ⟨s, t, g, e1, c⟩ := exists_good hp hq h
    obtain ⟨s', t', g', e1', c'⟩ := exists_good hp' hq' h'
    have := torusType_inj_of_lt g g' (e1.symm.trans (e.trans e1'))
    omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact torusType_symm (by omega) (by omega)

/-- **The least number of crossings of a closed braid** with closure `T(p, q)`, `p ≤ q`, is `(p - 1) q`. -/
theorem torusType_least {p q : ℕ} (hp : 1 ≤ p) (h : p ≤ q) : (torusWord (p - 1) q).length = q * (p - 1) ∧
    ∀ (n : ℕ) (w : List (Fin n × Bool)), braidLink n (QOU.LinkCarrier.wordBraid w) = torusType p q → q * (p - 1) ≤ w.length :=
  ⟨QOU.LinkCarrier.torusWord_length _ _, fun n w e => (QOU.LinkCarrier.torus_least (by omega) w
    ((QOU.LinkCarrier.close_eq_iff _ _).2 ((markov ⟨n, _⟩ (torusAny (p - 1) q)).1 e))).2⟩

/-- **The crossing number of a torus link**, over all regular projections, is `(p - 1) q` for `p ≤ q`. -/
theorem crossingNumber_torusType {p q : ℕ} (hp : 1 ≤ p) (h : p ≤ q) : crossingNumber (torusType p q) = q * (p - 1) :=
  crossingNumber_torus (n := p - 1) (k := q) (by omega)

/-- **The Jones polynomial of a torus knot**, in the variable `T 1 = q^{1/4}`. It is the same for every closed braid with this closure. -/
theorem jones_four_terms {s t : ℕ} (hs : 2 ≤ s) (hst : s < t) (h : s.Coprime t) (n : ℕ) (b : QOU.LinkCarrier.Braid n)
    (e : braidLink n b = torusType s t) :
    (T (4 * 2) - 1) * jonesPoly 2 (QOU.LinkCarrier.anyBraidEquiv ⟨n, b⟩) =
      T (4 * (2 - ((s - 1) * (t - 1) / 2 : ℕ))) - T (4 * (1 - ((s - 1) * (t - 1) / 2 : ℕ) - s)) -
        T (4 * (1 - ((s - 1) * (t - 1) / 2 : ℕ) - t)) + T (4 * (2 - ((s - 1) * (t - 1) / 2 : ℕ) - s - t)) := by
  have g : TGood s t := ⟨hs, hst, h⟩
  have m : QOU.MathlibExt.MarkovMoveInvariance.MarkovEquiv (QOU.LinkCarrier.anyBraidEquiv ⟨n, b⟩) ⟨s - 1, torusBraid (s - 1) t⟩ := by
    rw [← lib_torusAny]; exact QOU.LinkCarrier.KashaevJones.lib_markov ((markov ⟨n, b⟩ (torusAny (s - 1) t)).1 e)
  rw [jones_markov m, jonesPoly_eq_torusJones g 1 (s - 1) t (.inl ⟨Nat.sub_add_cancel g.one_lt.le, rfl⟩)]
  have H := congrArg qT4 (sub_one_mul_jones g)
  rw [map_mul, map_sub, map_one, qT4_T] at H
  rw [H]
  simp only [map_add, map_sub, qT4_T]
  have hg : (s - 1) * (t - 1) / 2 = _root_.MathlibExt.TorusJones.genus s t := rfl
  rw [hg]; ring

theorem prime_power_ne {l k : ℕ} (hl : l.Prime) (h3 : l ≠ 3) (hk : 1 ≤ k) : Nat.Coprime 3 (l ^ k) ∧ 2 ≤ l ^ k :=
  ⟨Nat.Coprime.pow_right _ ((Nat.coprime_primes Nat.prime_three hl).2 (Ne.symm h3)),
    hl.two_le.trans (Nat.le_self_pow (by omega) l)⟩

/-- **The remark on torus knots of prime power.** Links are links in `ℝ³`, and `T(p, q)` is the closure of
`(σ_0 ⋯ σ_{p-2})^q`.

1. `T(p, q) = T(q, p)` for `p, q ≥ 1`.
2. For coprime `p, q ≥ 1` the genus `g` of `T(p, q)` has `2 g = (p - 1)(q - 1)`.
3. For coprime `p, q ≥ 2` and coprime `p', q' ≥ 2`: `T(p, q) = T(p', q')` exactly when `{p, q} = {p', q'}`.
   For `2 ≤ s < t` coprime and `g = (s - 1)(t - 1)/2` the Jones polynomial `J`, in `q = T 4`, has
   `(q² - 1) J = q^{2-g} - q^{1-g-s} - q^{1-g-t} + q^{2-g-s-t}`, computed from any closed braid with closure `T(s, t)`.
4. For `1 ≤ p ≤ q` the word of `T(p, q)` has `q (p - 1)` letters, no closed braid with the same closure has fewer, and
   no regular projection of a link of this type has fewer double points: the crossing number is `q (p - 1)`.
5. For a prime `l ≠ 3` and `k ≥ 1`, `T(3, l^k)` has genus `l^k - 1`. This is at most `4` exactly for `l^k = 2, 4, 5`.
6. For `n, m ≥ 2` prime to `2` and `3`: `T(2, n) = T(3, m)` exactly when `n = 3` and `m = 2`.
7. `T(2, 9)` has genus `4`. -/
theorem torus_prime_powers_every_item :
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → torusType p q = torusType q p) ∧
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q → 2 * LinkClass.genus (torusType p q) = (p - 1) * (q - 1)) ∧
    (∀ p q p' q' : ℕ, 2 ≤ p → 2 ≤ q → p.Coprime q → 2 ≤ p' → 2 ≤ q' → p'.Coprime q' →
      (torusType p q = torusType p' q' ↔ p = p' ∧ q = q' ∨ p = q' ∧ q = p')) ∧
    (∀ s t : ℕ, 2 ≤ s → s < t → s.Coprime t → ∀ (n : ℕ) (b : QOU.LinkCarrier.Braid n), braidLink n b = torusType s t →
      (T (4 * 2) - 1) * jonesPoly 2 (QOU.LinkCarrier.anyBraidEquiv ⟨n, b⟩) =
        T (4 * (2 - ((s - 1) * (t - 1) / 2 : ℕ))) - T (4 * (1 - ((s - 1) * (t - 1) / 2 : ℕ) - s)) -
          T (4 * (1 - ((s - 1) * (t - 1) / 2 : ℕ) - t)) + T (4 * (2 - ((s - 1) * (t - 1) / 2 : ℕ) - s - t))) ∧
    (∀ p q : ℕ, 1 ≤ p → p ≤ q → crossingNumber (torusType p q) = q * (p - 1) ∧ (torusWord (p - 1) q).length = q * (p - 1) ∧
      ∀ (n : ℕ) (w : List (Fin n × Bool)), braidLink n (QOU.LinkCarrier.wordBraid w) = torusType p q → q * (p - 1) ≤ w.length) ∧
    (∀ l k : ℕ, l.Prime → l ≠ 3 → 1 ≤ k → LinkClass.genus (torusType 3 (l ^ k)) = l ^ k - 1 ∧
      (LinkClass.genus (torusType 3 (l ^ k)) ≤ 4 ↔ l ^ k = 2 ∨ l ^ k = 4 ∨ l ^ k = 5)) ∧
    (∀ n m : ℕ, 2 ≤ n → 2 ≤ m → Nat.Coprime 2 n → Nat.Coprime 3 m → (torusType 2 n = torusType 3 m ↔ n = 3 ∧ m = 2)) ∧
    LinkClass.genus (torusType 2 9) = 4 := by
  refine ⟨fun p q => torusType_symm, fun p q => two_mul_genus_torusType, fun p q p' q' h1 h2 h3 h4 h5 h6 =>
    torusType_eq_iff h1 h2 h3 h4 h5 h6, fun s t h1 h2 h3 => jones_four_terms h1 h2 h3,
    fun p q h1 h2 => ⟨crossingNumber_torusType h1 h2, torusType_least h1 h2⟩, fun l k hl h3 hk => ?_, fun n m hn hm h2 h3 => ?_, ?_⟩
  · obtain ⟨c, h2⟩ := prime_power_ne hl h3 hk
    have g := two_mul_genus_torusType (p := 3) (by norm_num) (by omega) c
    refine ⟨by omega, fun h => ?_, fun h => by omega⟩
    have h4 : l ^ k ≠ 3 := fun e => by rw [e] at c; norm_num at c
    omega
  · rw [torusType_eq_iff le_rfl hn h2 (by norm_num) hm h3]
    omega
  · have := two_mul_genus_torusType (p := 2) (q := 9) (by norm_num) (by norm_num) (by norm_num)
    omega

/-- **The torus knots of genus `4`.**

1. For coprime `p, q ≥ 1`, `T(p, q)` has genus `4` exactly when it is the knot `T(2, 9)` or the knot `T(3, 5)`.
2. `T(2, 9)` and `T(3, 5)` are different knots.
3. For `2 ≤ m ≤ n` coprime, `(m - 1)(n - 1)/2 = 4` exactly when `(m, n) = (2, 9)` or `(3, 5)`.
4. For `1 ≤ m ≤ n`, `(m - 1) n` is the smaller of `m (n - 1)` and `(m - 1) n`. A closed braid with closure `T(2, 9)` has at
   least `9` crossings, and one with closure `T(3, 5)` has at least `10`. The words `σ_0^9` and `(σ_0 σ_1)^5` attain this.
   Over all regular projections the crossing numbers are `9` and `10` too. -/
theorem torus_genus_four_every_item :
    (∀ p q : ℕ, 1 ≤ p → 1 ≤ q → p.Coprime q →
      (LinkClass.genus (torusType p q) = 4 ↔ torusType p q = torusType 2 9 ∨ torusType p q = torusType 3 5)) ∧
    torusType 2 9 ≠ torusType 3 5 ∧
    (∀ m n : ℕ, 2 ≤ m → m ≤ n → m.Coprime n → ((m - 1) * (n - 1) = 2 * 4 ↔ (m, n) = (2, 9) ∨ (m, n) = (3, 5))) ∧
    (∀ m n : ℕ, 1 ≤ m → m ≤ n → min (m * (n - 1)) ((m - 1) * n) = (m - 1) * n) ∧
    crossingNumber (torusType 2 9) = 9 ∧ crossingNumber (torusType 3 5) = 10 ∧
    ((torusWord 1 9).length = 9 ∧
      ∀ (n : ℕ) (w : List (Fin n × Bool)), braidLink n (QOU.LinkCarrier.wordBraid w) = torusType 2 9 → 9 ≤ w.length) ∧
    (torusWord 2 5).length = 10 ∧
      ∀ (n : ℕ) (w : List (Fin n × Bool)), braidLink n (QOU.LinkCarrier.wordBraid w) = torusType 3 5 → 10 ≤ w.length := by
  have key : ∀ a b : ℕ, a * b = 8 → a = 1 ∧ b = 8 ∨ a = 8 ∧ b = 1 ∨ a = 2 ∧ b = 4 ∨ a = 4 ∧ b = 2 := fun a b h => by
    have ha : a ≤ 8 := Nat.le_of_dvd (by norm_num) ⟨b, h.symm⟩
    interval_cases a <;> omega
  have g29 := two_mul_genus_torusType (p := 2) (q := 9) (by norm_num) (by norm_num) (by norm_num)
  have g35 := two_mul_genus_torusType (p := 3) (q := 5) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun p q hp hq h => ⟨fun g => ?_, ?_⟩, fun e => ?_, fun m n hm hn h => ⟨fun e => ?_, ?_⟩, fun m n hm hn => ?_,
    crossingNumber_torusType (p := 2) (q := 9) (by norm_num) (by norm_num),
    crossingNumber_torusType (p := 3) (q := 5) (by norm_num) (by norm_num),
    torusType_least (p := 2) (q := 9) (by norm_num) (by norm_num), torusType_least (p := 3) (q := 5) (by norm_num) (by norm_num)⟩
  · have g' := two_mul_genus_torusType hp hq h
    rw [g] at g'
    rcases key _ _ g'.symm with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩
    · obtain rfl : p = 2 := by omega
      obtain rfl : q = 9 := by omega
      exact .inl rfl
    · obtain rfl : p = 9 := by omega
      obtain rfl : q = 2 := by omega
      exact .inl (torusType_symm (by norm_num) (by norm_num))
    · obtain rfl : p = 3 := by omega
      obtain rfl : q = 5 := by omega
      exact .inr rfl
    · obtain rfl : p = 5 := by omega
      obtain rfl : q = 3 := by omega
      exact .inr (torusType_symm (by norm_num) (by norm_num))
  · rintro (e | e) <;> rw [e] <;> omega
  · have := (torusType_eq_iff (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 e
    omega
  · simp only [Prod.mk.injEq]
    have := key _ _ e
    omega
  · rintro (e | e) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e <;> rfl
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hm
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' (hm.trans hn)
    refine min_eq_right ?_
    simp only [Nat.add_sub_cancel]
    nlinarith

end QOU.MathlibExt.PL.GeomBraid
