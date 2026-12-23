import QOU.BraidsAndKnots.AssociatorLaws
import QOU.BraidsAndKnots.RationalAssociator.NilAssociator

/-!
# Associators on the finite algebras over a ring, restricted to nilpotent elements

Beans `qou-3fdg`, `qou-tnz5`. Let `Ψ` be an associator over the class `finClass K` of all
algebras of finite rank over a commutative `ℚ`-algebra `K`, and let `s ∈ K` be a scale at which
the half-twist is `exp(x/2)` on nilpotent elements. If `Ψ` is multiplicative on commuting pairs, then
`(a, b) ↦ Ψ(s a, s b)` is a `NilAssociator K` (`NilAssociator.ofAssociator`).

* `nonResonant_of_isNilpotent`: nilpotent elements are non-resonant, because `ad a` is nilpotent.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `K`. Sorry-free.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open QOU.KZ.FuchsianFormal QOU.KZ.AssociatorLaws

universe u

/-- An algebra that is finitely generated as a module. -/
structure FinAlg (K : Type u) [CommRing K] where
  /-- The underlying type. -/
  carrier : Type u
  [ring : Ring carrier]
  [algebra : Algebra K carrier]
  [finite : Module.Finite K carrier]

attribute [instance] FinAlg.ring FinAlg.algebra FinAlg.finite

/-- Finite algebras over `K`, with all algebra maps. -/
@[reducible] def finClass (K : Type u) [CommRing K] : RingClass.{u, u + 1} where
  Obj := FinAlg K
  carrier X := X.carrier
  Hom {X Y} f := ∀ r : K, f (algebraMap K X.carrier r) = algebraMap K Y.carrier r

variable {K : Type u}

/-- A nilpotent element of a `ℚ`-algebra is non-resonant. -/
theorem nonResonant_of_isNilpotent {B : Type*} [Ring B] [Algebra ℚ B] {a : B} (ha : IsNilpotent a) :
    NonResonant a := by
  have h : IsNilpotent (adL (K := ℚ) a) :=
    (LinearMap.commute_mulLeft_right a a).isNilpotent_sub
      ((LinearMap.isNilpotent_mulLeft_iff ℚ a).mpr ha) ((LinearMap.isNilpotent_mulRight_iff ℚ a).mpr ha)
  obtain ⟨n, hn⟩ := h
  refine nonResonant_of_aeval (K := ℚ) a (Polynomial.X ^ n) (by rw [map_pow, Polynomial.aeval_X, hn])
    fun k hk => ?_
  rw [Polynomial.eval_pow, Polynomial.eval_X]
  exact pow_ne_zero _ (Nat.cast_ne_zero.mpr hk.ne')

variable [CommRing K] [Algebra ℚ K]

section Laws

variable (Ψ : Associator (finClass K)) (s : K) {R : Type u} [Ring R] [Algebra K R] [Module.Finite K R]

omit [Module.Finite K R] in
lemma nr {a : R} (ha : IsNilpotent a) : NonResonant (s • a) :=
  letI : Algebra ℚ R := Algebra.compHom R (algebraMap ℚ K)
  nonResonant_of_isNilpotent (ha.smul s)

/-- `Ψ` at the scaled arguments. -/
def scaled (a b : R) (ha : IsNilpotent a) (hb : IsNilpotent b) : R :=
  Ψ.ΦN (X := ⟨R⟩) (s • a) (s • b) (nr s ha) (nr s hb)

lemma scaled_pentagon {t12 t13 t14 t23 t24 t34 : R} (dk : DK4 t12 t13 t14 t23 t24 t34)
    (h12 : IsNilpotent t12) (h23 : IsNilpotent t23) (h34 : IsNilpotent t34)
    (h1213 : IsNilpotent (t12 + t13)) (h2434 : IsNilpotent (t24 + t34))
    (h2324 : IsNilpotent (t23 + t24)) (h1323 : IsNilpotent (t13 + t23))
    (h123 : IsNilpotent (t12 + t13 + t23)) (h234 : IsNilpotent (t23 + t24 + t34)) :
    scaled Ψ s t12 (t23 + t24) h12 h2324 * scaled Ψ s (t13 + t23) t34 h1323 h34 =
      scaled Ψ s t23 t34 h23 h34 * scaled Ψ s (t12 + t13) (t24 + t34) h1213 h2434 * scaled Ψ s t12 t23 h12 h23 := by
  let c := s
  let r : QOU.KZ.KZ4.Res R := ⟨c • t12, c • t13, c • t23, c • t24, c • t34⟩
  have cs {x y : R} (h : Commute x y) : Commute (c • x) (c • y) := (h.smul_left c).smul_right c
  have hr : r.Rel :=
    { r1 := cs dk.f12_34
      r2 := cs dk.f13_24
      r3 := by change Commute (c • t12) (c • t13 + c • t23); rw [← smul_add]; exact cs dk.n12_3
      r4 := by change Commute (c • t23) (c • t12 + c • t13); rw [← smul_add]; exact cs dk.n23_1
      r5 := by change Commute (c • t23) (c • t24 + c • t34); rw [← smul_add]; exact cs dk.n23_4
      r6 := by change Commute (c • t24) (c • t23 + c • t34); rw [← smul_add]; exact cs dk.n24_3 }
  have h2 {x y : R} (h : IsNilpotent (x + y)) : NonResonant (c • x + c • y) := by
    rw [← smul_add]; exact nr s h
  have h3 {x y z : R} (h : IsNilpotent (x + y + z)) : NonResonant (c • x + c • y + c • z) := by
    rw [← smul_add, ← smul_add]; exact nr s h
  have h := Ψ.pentagon_drinfeldN (X := ⟨R⟩) r hr (nr s h12) (nr s h23) (nr s h34) (h3 h123) (h3 h234) (h2 h1213)
    (h2 h2434) (h2 h2324) (h2 h1323)
  simp only [scaled]
  rw [Ψ.ΦN_congr (X := ⟨R⟩) rfl (smul_add _ _ _) (nr s h12) (nr s h2324) (nr s h12) (h2 h2324),
    Ψ.ΦN_congr (X := ⟨R⟩) (smul_add _ _ _) rfl (nr s h1323) (nr s h34) (h2 h1323) (nr s h34),
    Ψ.ΦN_congr (X := ⟨R⟩) (smul_add _ _ _) (smul_add _ _ _) (nr s h1213) (nr s h2434) (h2 h1213) (h2 h2434)]
  exact h.symm

lemma scaled_hexagon {N : ℕ}
    (he : ∀ x : R, x ^ N = 0 → Ψ.e (X := ⟨R⟩) (s • x) = expHalfK K N x) {t12 t13 t23 : R} (dk : DK3 t12 t13 t23) (h12 : IsNilpotent t12)
    (h13 : IsNilpotent t13) (h23 : IsNilpotent t23) (h : IsNilpotent (t12 + t23))
    (e13 : t13 ^ N = 0) (e23 : t23 ^ N = 0) (es : (t13 + t23) ^ N = 0) :
    expHalfK K N (t13 + t23) = scaled Ψ s t13 t12 h13 h12 * expHalfK K N t13 * scaled Ψ s t23 t13 h23 h13 *
      expHalfK K N t23 * scaled Ψ s t12 t23 h12 h23 := by
  let c := s
  have hT : c • t12 + c • t23 + c • t13 = c • (t12 + (t13 + t23)) := by
    rw [smul_add, smul_add]; abel
  have cs {x y : R} (h : Commute x y) : Commute (c • x) (c • y) := (h.smul_left c).smul_right c
  have cA : Commute (t12 + (t13 + t23)) t12 := (Commute.refl _).add_left dk.n12_3.symm
  have cB : Commute (t12 + (t13 + t23)) t23 := by
    rw [← add_assoc]; exact dk.n23_1.symm.add_left (Commute.refl _)
  have cC : Commute (t12 + (t13 + t23)) t13 := by
    have : t12 + (t13 + t23) = (t12 + t23) + t13 := by abel
    rw [this]; exact dk.n13_2.symm.add_left (Commute.refl _)
  have key := Ψ.hexagon_centralN (X := ⟨R⟩) (c • t12) (c • t23) (c • t13) (nr s h12) (nr s h23)
    (nr s h13) (by rw [← neg_add', ← smul_add, ← smul_neg]; exact nr s h.neg)
    (by rw [hT]; exact cs cA) (by rw [hT]; exact cs cB) (by rw [hT]; exact cs cC)
  have top (x : R) : x ∈ Ψ.Dom ⟨R⟩ := Ψ.mem_dom (X := ⟨R⟩) x
  rw [hT, smul_add, Ψ.add (X := ⟨R⟩) (top _) (top _) (cs dk.n12_3),
    he _ e13, he _ e23, he _ es] at key
  have h1 := congrArg (Ψ.e (X := ⟨R⟩) (-(c • t12)) * ·) key
  simp only [← mul_assoc] at h1
  rw [Ψ.neg_mul (X := ⟨R⟩) (top _), one_mul, one_mul] at h1
  exact h1.symm

end Laws

/-- **An associator over the finite algebras gives one on nilpotent elements.** -/
def NilAssociator.ofAssociator (Ψ : Associator (finClass K)) (s : K)
    (he : ∀ (X : FinAlg K) (N : ℕ) (x : X.carrier), x ^ N = 0 → Ψ.e (X := X) (s • x) = expHalfK K N x)
    (hm : ∀ (X : FinAlg K) (A B A' B' : X.carrier) (hA : NonResonant A) (hB : NonResonant B)
      (hA' : NonResonant A') (hB' : NonResonant B') (hAA : NonResonant (A + A'))
      (hBB : NonResonant (B + B')), Commute A A' → Commute A B' → Commute B A' → Commute B B' →
        Ψ.ΦN (X := X) (A + A') (B + B') hAA hBB = Ψ.ΦN A B hA hB * Ψ.ΦN A' B' hA' hB') :
    NilAssociator K where
  Φ a b ha hb := scaled Ψ s a b ha hb
  map {B B'} _ _ _ _ _ _ f a b ha hb := by
    have h (x : B) : f (s • x) = s • f x := map_smul f _ _
    refine (Ψ.map_ΦN (X := ⟨B⟩) (Y := ⟨B'⟩) f.toRingHom f.commutes _ _ (nr s ha) (nr s hb)
      (by change NonResonant (f _); rw [h]; exact nr s (ha.map f))
      (by change NonResonant (f _); rw [h]; exact nr s (hb.map f))).trans
      (Ψ.ΦN_congr (X := ⟨B'⟩) (h a) (h b) _ _ _ _)
  swap a b ha hb := (Ψ.ΦN_swap_mul (X := ⟨_⟩) _ _ _ _).2
  mul {B} _ _ _ a b a' b' ha hb ha' hb' haa hbb c1 c2 c3 c4 := by
    have cs {x y : B} (h : Commute x y) : Commute (s • x) (s • y) := (h.smul_left _).smul_right _
    refine (Ψ.ΦN_congr (X := ⟨B⟩) (smul_add _ _ _) (smul_add _ _ _) (nr s haa) (nr s hbb)
      (by rw [← smul_add]; exact nr s haa) (by rw [← smul_add]; exact nr s hbb)).trans ?_
    exact hm ⟨B⟩ _ _ _ _ _ _ _ _ _ _ (cs c1) (cs c2) (cs c3) (cs c4)
  pentagon {_} _ _ _ _ _ _ _ _ _ dk h12 h23 h34 h1213 h2434 h2324 h1323 h123 h234 :=
    scaled_pentagon Ψ s dk h12 h23 h34 h1213 h2434 h2324 h1323 h123 h234
  hexagon {B} _ _ _ t12 t13 t23 dk h12 h13 h23 h N _ e13 e23 es :=
    scaled_hexagon Ψ s (he ⟨B⟩ N) dk h12 h13 h23 h e13 e23 es

end QOU.BraidsAndKnots.RationalAssociator
