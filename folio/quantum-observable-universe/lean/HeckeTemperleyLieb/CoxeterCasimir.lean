import HeckeTemperleyLieb.Matsumoto
import HeckeTemperleyLieb.PermLength
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.TwoSidedIdeal.Operations

/-!
# Two Hecke families of a finite Coxeter group are intertwined by the Casimir element

Bean `qou-kzjb`. Let `(W, S)` be a finite Coxeter system and `A` an algebra over a commutative ring
`K`. A family `a : S → A` which satisfies the braid relations has a product `a_w` for every `w ∈ W`,
the product along any reduced word (Matsumoto's theorem). For two such families `a`, `b` put

  `F = Σ_{w ∈ W} a_w b_{w⁻¹}`.

* `casimir_intertwine`: if `a_s² = z_s a_s + u_s` and `u_s b_s² = z_s b_s + 1`, then
  `a_s F = F (u_s b_s)`. For `u_s = 1` both families satisfy the Hecke relation
  `g² = z_s g + 1` and `a_s F = F b_s`. The parameters `z_s`, `u_s` are arbitrary elements of `K`,
  one for every `s`; nothing is assumed to be invertible.
* `exists_conj_of_congr`: **rigidity**. If `a_s ≡ b_s` and `a_s² ≡ 1` modulo a two-sided ideal `I`
  for which `1 + I` consists of units, and `|W|` is a unit, then `a` and `b` are conjugate by a unit
  `U ≡ 1` modulo `I`.
* `exists_conj_of_congr_typeA`: the same for the braid relations on `n + 1` strands, where `W` is the
  symmetric group and the hypothesis is that `(n + 1)!` is a unit.

The element `F` is the Casimir element of the Hecke algebra of `W`, a symmetric algebra with dual
bases `T_w`, `T_{w⁻¹}`, evaluated on two representations. The identity `a_s F = F b_s` is proved by
pairing `w` with `s w`: the two terms of a pair cancel. No basis theorem is used, so `A` need not be
free and the two families need not come from a faithful representation.
`QOU.BraidsAndKnots.HAdicDrinfeld.HeckeRigidity` is the case `W = S₃`, by expansion.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.

-- Ref: [geckpfeiffer2000] Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras, §7.1, §8.1
-/

set_option autoImplicit false

namespace QOU.Hecke.CoxeterCasimir

open CoxeterSystem
open QOU.MathlibExt.IwahoriHecke (altProd)
open QOU.IwahoriHecke.BraidWord QOU.IwahoriHecke.TwMatsumoto

/-! ## 1. The product of a braid family along an element of the group -/

section Word

variable {B W A : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W) [Monoid A]

/-- The braid relations `a_i a_j a_i ⋯ = a_j a_i a_j ⋯`, with `M i j` factors on each side. -/
def IsBraidFamily (M : CoxeterMatrix B) (a : B → A) : Prop :=
  ∀ i j, altProd (a i) (a j) (M i j) = altProd (a j) (a i) (M j i)

theorem prod_altWord (a : B → A) : ∀ (n : ℕ) (i j : B),
    ((altWord i j n).map a).prod = altProd (a i) (a j) n
  | 0, _, _ => rfl
  | n + 1, i, j => by
      rw [altWord_succ, List.map_cons, List.prod_cons, prod_altWord a n j i]; rfl

theorem prod_eq_of_braidEquiv {a : B → A} (ha : IsBraidFamily M a) {u v : List B}
    (h : BraidEquiv (fun i j => M i j) u v) : (u.map a).prod = (v.map a).prod := by
  induction h with
  | refl => rfl
  | tail _ hs ih =>
      rw [ih]
      cases hs with
      | move l₁ l₂ i j =>
          simp only [List.map_append, List.prod_append, prod_altWord]
          rw [ha i j]

/-- `a_w`: the product of the family along a reduced word for `w`. -/
noncomputable def wprod (a : B → A) (w : W) : A := ((redWord cs w).map a).prod

variable {cs}

/-- The product is the same along every reduced word. -/
theorem wprod_wordProd {a : B → A} (ha : IsBraidFamily M a) {l : List B} (hl : cs.IsReduced l) :
    wprod cs a (cs.wordProd l) = (l.map a).prod :=
  prod_eq_of_braidEquiv ha (QOU.IwahoriHecke.Matsumoto.matsumoto' cs (redWord_isReduced cs _) hl
    (wordProd_redWord cs _))

theorem wprod_simple_mul {a : B → A} (ha : IsBraidFamily M a) {w : W} {s : B}
    (h : cs.length (cs.simple s * w) = cs.length w + 1) :
    wprod cs a (cs.simple s * w) = a s * wprod cs a w := by
  have hw := redWord_isReduced cs w
  have hp : cs.wordProd (s :: redWord cs w) = cs.simple s * w := by
    rw [cs.wordProd_cons, wordProd_redWord]
  have hr : cs.IsReduced (s :: redWord cs w) := by
    rw [CoxeterSystem.IsReduced] at hw ⊢
    rw [hp, h, List.length_cons, ← hw, wordProd_redWord]
  rw [← hp, wprod_wordProd ha hr, List.map_cons, List.prod_cons]
  rfl

theorem wprod_mul_simple {a : B → A} (ha : IsBraidFamily M a) {w : W} {s : B}
    (h : cs.length (w * cs.simple s) = cs.length w + 1) :
    wprod cs a (w * cs.simple s) = wprod cs a w * a s := by
  have hw := redWord_isReduced cs w
  have hp : cs.wordProd (redWord cs w ++ [s]) = w * cs.simple s := by
    rw [cs.wordProd_append, cs.wordProd_singleton, wordProd_redWord]
  have hr : cs.IsReduced (redWord cs w ++ [s]) := by
    rw [CoxeterSystem.IsReduced] at hw ⊢
    rw [hp, h, List.length_append, List.length_singleton, ← hw, wordProd_redWord]
  rw [← hp, wprod_wordProd ha hr, List.map_append, List.prod_append, List.map_singleton,
    List.prod_singleton]
  rfl

/-- If `a_s b_s = 1` for every `s`, then `a_w b_{w⁻¹} = 1`. -/
theorem wprod_mul_wprod_inv {a b : B → A} (hb : IsBraidFamily M b) (h : ∀ s, a s * b s = 1)
    (w : W) : wprod cs a w * wprod cs b w⁻¹ = 1 := by
  have hp : cs.wordProd (redWord cs w).reverse = w⁻¹ := by
    rw [cs.wordProd_reverse, wordProd_redWord]
  rw [← hp, wprod_wordProd hb ((cs.isReduced_reverse_iff _).2 (redWord_isReduced cs w)), wprod]
  generalize redWord cs w = l
  induction l with
  | nil => simp
  | cons s l ih =>
      rw [List.reverse_cons, List.map_append, List.prod_append, List.map_cons, List.prod_cons,
        List.map_singleton, List.prod_singleton, mul_assoc, ← mul_assoc (l.map a).prod, ih,
        one_mul, h]

theorem map_wprod {A' : Type*} [Monoid A'] (f : A →* A') (a : B → A) (w : W) :
    f (wprod cs a w) = wprod cs (fun s => f (a s)) w := by
  rw [wprod, map_list_prod, List.map_map]; rfl

theorem IsBraidFamily.map {A' : Type*} [Monoid A'] {a : B → A} (h : IsBraidFamily M a)
    (f : A →* A') : IsBraidFamily M fun s => f (a s) := by
  intro i j
  have e : ∀ (n : ℕ) (x y : A), f (altProd x y n) = altProd (f x) (f y) n := by
    intro n
    induction n with
    | zero => intro x y; exact map_one f
    | succ n ih => intro x y; rw [altProd, map_mul, ih]; rfl
  rw [← e, ← e, h i j]

end Word

/-! ## 2. The intertwiner -/

section Casimir

variable {B W K A : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W) [Fintype W]
  [CommRing K] [Ring A] [Algebra K A]

/-- **The Casimir element** `Σ_w a_w b_{w⁻¹}` of two families. -/
noncomputable def casimir (a b : B → A) : A := ∑ w : W, wprod cs a w * wprod cs b w⁻¹

variable {cs}

/-- The two terms of `a_s F − F (u b_s)` at `w` and `s w` cancel. -/
theorem pair_cancel {z u : K} {a b : A} (ha : a * a = z • a + u • (1 : A))
    (hb : u • (b * b) = z • b + 1) (x y : A) :
    (a * (x * y) - x * y * (u • b)) + (a * (a * x * (y * b)) - a * x * (y * b) * (u • b)) = 0 := by
  have h1 : a * (a * x * (y * b)) = z • (a * x * y * b) + u • (x * y * b) := by
    calc a * (a * x * (y * b)) = (a * a) * (x * y * b) := by simp only [mul_assoc]
      _ = _ := by
        rw [ha, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
        simp only [mul_assoc]
  have h2 : a * x * (y * b) * (u • b) = z • (a * x * y * b) + a * x * y := by
    calc a * x * (y * b) * (u • b) = a * x * y * (u • (b * b)) := by
          simp only [mul_smul_comm, mul_assoc]
      _ = _ := by rw [hb, mul_add, mul_one, mul_smul_comm]
  rw [h1, h2, mul_smul_comm, mul_assoc a x y]
  abel

/-- **The Casimir element intertwines the two families**: `a_s F = F (u_s b_s)`. -/
theorem casimir_intertwine {z u : B → K} {a b : B → A} (hA : IsBraidFamily M a)
    (hB : IsBraidFamily M b) (ha : ∀ s, a s * a s = z s • a s + u s • (1 : A))
    (hb : ∀ s, u s • (b s * b s) = z s • b s + 1) (s : B) :
    a s * casimir cs a b = casimir cs a b * (u s • b s) := by
  classical
  rw [← sub_eq_zero, casimir, Finset.mul_sum, Finset.sum_mul, ← Finset.sum_sub_distrib]
  have key : ∀ w : W, cs.length (cs.simple s * w) = cs.length w + 1 →
      (a s * (wprod cs a w * wprod cs b w⁻¹) - wprod cs a w * wprod cs b w⁻¹ * (u s • b s)) +
        (a s * (wprod cs a (cs.simple s * w) * wprod cs b (cs.simple s * w)⁻¹) -
          wprod cs a (cs.simple s * w) * wprod cs b (cs.simple s * w)⁻¹ * (u s • b s)) = 0 := by
    intro w hw
    have hi : (cs.simple s * w)⁻¹ = w⁻¹ * cs.simple s := by rw [mul_inv_rev, cs.inv_simple]
    rw [hi, wprod_simple_mul hA hw, wprod_mul_simple hB (by rw [← hi, cs.length_inv, cs.length_inv, hw])]
    exact pair_cancel (ha s) (hb s) _ _
  refine Finset.sum_involution (fun w _ => cs.simple s * w) ?_ ?_ (fun _ _ => Finset.mem_univ _) ?_
  · intro w _
    rcases cs.length_simple_mul w s with h | h
    · exact key w h
    · have h' := key (cs.simple s * w) (by rw [cs.simple_mul_simple_cancel_left]; omega)
      rw [cs.simple_mul_simple_cancel_left] at h'
      rw [add_comm]; exact h'
  · intro w _ _ h
    have := cs.length_simple_mul w s
    rw [show cs.simple s * w = w from h] at this
    omega
  · intro w _
    exact cs.simple_mul_simple_cancel_left s

include cs in
/-- **Rigidity.** Two families with the Hecke relation `g² = z_s g + 1` that agree modulo `I`, and
whose squares are `1` modulo `I`, are conjugate by a unit congruent to `1`. Here `1 + I` consists of
units, for instance when `I` is nilpotent or contained in the Jacobson radical, and the order of the
group is a unit. -/
theorem exists_conj_of_congr {z : B → K} {a b : B → A} (hA : IsBraidFamily M a)
    (hB : IsBraidFamily M b) (ha : ∀ s, a s * a s = z s • a s + 1)
    (hb : ∀ s, b s * b s = z s • b s + 1) (I : Ideal A) [I.IsTwoSided]
    (hI : ∀ x ∈ I, IsUnit (1 + x)) (hab : ∀ s, a s - b s ∈ I) (hsq : ∀ s, a s * a s - 1 ∈ I)
    (hW : IsUnit (Fintype.card W : K)) :
    ∃ U : Aˣ, (U : A) - 1 ∈ I ∧ ∀ s, a s * U = U * b s := by
  obtain ⟨c, hc⟩ := hW
  set F := casimir cs a b
  have hF : ∀ s, a s * F = F * b s := fun s => by
    simpa using casimir_intertwine (cs := cs) (z := z) (u := fun _ => (1 : K)) hA hB
      (fun s => by rw [ha, one_smul]) (fun s => by rw [hb, one_smul]) s
  have hmod : F - algebraMap K A (Fintype.card W) ∈ I := by
    rw [← Ideal.Quotient.eq]
    have hinv : ∀ s, Ideal.Quotient.mk I (a s) * Ideal.Quotient.mk I (b s) = 1 := fun s => by
      rw [← Ideal.Quotient.eq.2 (hab s), ← map_mul, Ideal.Quotient.eq.2 (hsq s), map_one]
    have hB' : IsBraidFamily M fun s => Ideal.Quotient.mk I (b s) :=
      hB.map (Ideal.Quotient.mk I : A →* A ⧸ I)
    have ht : ∀ w : W, Ideal.Quotient.mk I (wprod cs a w * wprod cs b w⁻¹) = 1 := fun w => by
      rw [map_mul]
      have e1 := map_wprod (cs := cs) (Ideal.Quotient.mk I : A →* A ⧸ I) a w
      have e2 := map_wprod (cs := cs) (Ideal.Quotient.mk I : A →* A ⧸ I) b w⁻¹
      exact (congrArg₂ (· * ·) e1 e2).trans (wprod_mul_wprod_inv hB' hinv w)
    simp only [F, casimir, map_sum, ht, map_natCast]
    simp
  set g := algebraMap K A (↑c⁻¹ : K)
  have hg : g * algebraMap K A (Fintype.card W) = 1 := by
    rw [← map_mul, ← hc, Units.inv_mul, map_one]
  have h1 : g * F - 1 ∈ I := by
    have := I.mul_mem_left g hmod
    rwa [mul_sub, hg] at this
  have hu : IsUnit (g * F) := by
    have := hI _ h1
    rwa [add_sub_cancel] at this
  refine ⟨hu.unit, h1, fun s => ?_⟩
  change a s * (g * F) = g * F * b s
  rw [← mul_assoc, ← Algebra.commutes, mul_assoc, hF, mul_assoc]

end Casimir

/-! ## 3. Type `A`: the braid relations on `n + 1` strands -/

section TypeA

open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem An_val)

/-- Far commutation and the braid relation of neighbours are the braid relations of type `Aₙ`. -/
theorem isBraidFamily_typeA {A : Type*} [Monoid A] {n : ℕ} {a : Fin n → A}
    (hcomm : ∀ i j : Fin n, (i : ℕ) + 2 ≤ j → a i * a j = a j * a i)
    (hbraid : ∀ i j : Fin n, (i : ℕ) + 1 = j → a i * a j * a i = a j * a i * a j) :
    IsBraidFamily (CoxeterMatrix.Aₙ n) a := by
  intro i j
  rw [(CoxeterMatrix.Aₙ n).symmetric j i, An_val]
  split_ifs with h1 h2
  · rw [Fin.ext h1]
  · simp only [altProd, mul_one, ← mul_assoc]
    rcases h2 with h | h
    · exact (hbraid j i h).symm
    · exact hbraid i j h
  · simp only [altProd, mul_one]
    rcases Nat.lt_or_ge (i : ℕ) j with h | h
    · exact hcomm i j (by omega)
    · exact (hcomm j i (by omega)).symm

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- **Rigidity on `n + 1` strands.** Two families of `n` elements with the braid relations and the
Hecke relation `g² = z g + 1`, congruent to each other and of square `1` modulo `I`, are conjugate by
a unit congruent to `1`, when `(n + 1)!` is a unit. -/
theorem exists_conj_of_congr_typeA {n : ℕ} {z : K} {a b : Fin n → A}
    (hA : IsBraidFamily (CoxeterMatrix.Aₙ n) a) (hB : IsBraidFamily (CoxeterMatrix.Aₙ n) b)
    (ha : ∀ i, a i * a i = z • a i + 1) (hb : ∀ i, b i * b i = z • b i + 1)
    (I : Ideal A) [I.IsTwoSided] (hI : ∀ x ∈ I, IsUnit (1 + x)) (hab : ∀ i, a i - b i ∈ I)
    (hsq : ∀ i, a i * a i - 1 ∈ I) (hn : IsUnit ((n + 1).factorial : K)) :
    ∃ U : Aˣ, (U : A) - 1 ∈ I ∧ ∀ i, a i * U = U * b i :=
  exists_conj_of_congr (cs := permCoxeterSystem n) (z := fun _ => z) hA hB ha hb I hI hab hsq
    (by rwa [Fintype.card_perm, Fintype.card_fin])

end TypeA

end QOU.Hecke.CoxeterCasimir
