import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator
import QOU.Transcendental.BraidsAndKnots.KZGroupLike
import QOU.Transcendental.BraidsAndKnots.FiniteAlgebraNorm
import QOU.BraidsAndKnots.RationalAssociator.NilAssociator

/-!
# The Knizhnik–Zamolodchikov associator on nilpotent elements, and rational associators at every level

Beans `qou-3fdg`, `qou-tnz5`. For nilpotent `a`, `b` in a finite-dimensional `ℂ`-algebra put
`Φ(a, b) = Φ_KZ(−a/(2πi), −b/(2πi))`. With this scale the half-monodromy `e^{−iπx}` becomes `exp(a/2)`,
and the known laws of `Φ_KZ` say that `Φ` is a `NilAssociator ℂ` (`kzNil`). By
`NilAssociator.exists_assoc` there is a group-like `ℂ`-associator modulo words of every length `N`
(the instance `KZAssociatorExists ℂ`), and by the descent proved in `AssociatorChain.lean` there is a
rational one (`rational_associator`), with no hypothesis (Drinfeld).

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [drinfeld1991] Leningrad Math. J. 2 (1991) 829–860, §5

Archimedean step: T2 kzNil
-/

namespace QOU.KZ.NilAssociatorKZ

open QOU.KZ.FuchsianFormal QOU.KZ.KZHexagon QOU.KZ.KZShiftPhi
open QOU.BraidsAndKnots.RationalAssociator

universe u

/-- The scale `−1/(2πi)`. -/
noncomputable def scale : ℂ := -(2 * Real.pi * Complex.I)⁻¹

lemma scale_mul : -(Real.pi * Complex.I) * scale = 1 / 2 := by
  have h : (Real.pi : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  have hI := Complex.I_ne_zero
  rw [scale]; field_simp

/-- A nilpotent element is non-resonant. -/
theorem nonResonant {B : Type*} [Ring B] [Algebra ℂ B] {a : B} (ha : IsNilpotent a) :
    NonResonant a := by
  have h : IsNilpotent (adL (K := ℂ) a) :=
    (LinearMap.commute_mulLeft_right a a).isNilpotent_sub
      ((LinearMap.isNilpotent_mulLeft_iff ℂ a).mpr ha) ((LinearMap.isNilpotent_mulRight_iff ℂ a).mpr ha)
  obtain ⟨n, hn⟩ := h
  refine nonResonant_of_aeval (K := ℂ) a (Polynomial.X ^ n) (by rw [map_pow, Polynomial.aeval_X, hn])
    fun k hk => ?_
  rw [Polynomial.eval_pow, Polynomial.eval_X]
  exact pow_ne_zero _ (Nat.cast_ne_zero.mpr hk.ne')

section Normed

variable {R : Type u} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
lemma nr {a : R} (ha : IsNilpotent a) : NonResonant (scale • a) := nonResonant (ha.smul scale)

/-- `Φ_KZ` at the scaled arguments. -/
noncomputable def phi (a b : R) (ha : IsNilpotent a) (hb : IsNilpotent b) : R :=
  KZPentagon.Φ (scale • a) (scale • b) (nr ha) (nr hb)

omit [CompleteSpace R] in
lemma eπ_scale {N : ℕ} {x : R} (hx : x ^ N = 0) : eπ (scale • x) = expHalfK ℂ N x := by
  have h (n : ℕ) : (n.factorial⁻¹ : ℂ) • ((1 / 2 : ℂ) • x) ^ n =
      algebraMap ℚ ℂ (((2 ^ n * n.factorial : ℕ) : ℚ)⁻¹) • x ^ n := by
    rw [smul_pow, smul_smul]
    congr 1
    rw [eq_ratCast]; push_cast
    rw [mul_inv, one_div, inv_pow, mul_comm]
  rw [eπ, smul_smul, scale_mul, NormedSpace.exp_eq_tsum]
  change ∑' n : ℕ, (n.factorial⁻¹ : ℂ) • ((1 / 2 : ℂ) • x) ^ n = _
  rw [tsum_eq_sum (s := Finset.range N) fun n hn => ?_, expHalfK]
  · exact Finset.sum_congr rfl fun n _ => h n
  · rw [h, pow_eq_zero_of_le (not_lt.mp fun h => hn (Finset.mem_range.mpr h)) hx, smul_zero]

lemma phi_pentagon {t12 t13 t14 t23 t24 t34 : R} (dk : DK4 t12 t13 t14 t23 t24 t34)
    (h12 : IsNilpotent t12) (h23 : IsNilpotent t23) (h34 : IsNilpotent t34)
    (h1213 : IsNilpotent (t12 + t13)) (h2434 : IsNilpotent (t24 + t34))
    (h2324 : IsNilpotent (t23 + t24)) (h1323 : IsNilpotent (t13 + t23))
    (h123 : IsNilpotent (t12 + t13 + t23)) (h234 : IsNilpotent (t23 + t24 + t34)) :
    phi t12 (t23 + t24) h12 h2324 * phi (t13 + t23) t34 h1323 h34 =
      phi t23 t34 h23 h34 * phi (t12 + t13) (t24 + t34) h1213 h2434 * phi t12 t23 h12 h23 := by
  let c := scale
  let r : KZ4.Res R := ⟨c • t12, c • t13, c • t23, c • t24, c • t34⟩
  have cs {x y : R} (h : Commute x y) : Commute (c • x) (c • y) := (h.smul_left c).smul_right c
  have hr : r.Rel :=
    { r1 := cs dk.f12_34
      r2 := cs dk.f13_24
      r3 := by change Commute (c • t12) (c • t13 + c • t23); rw [← smul_add]; exact cs dk.n12_3
      r4 := by change Commute (c • t23) (c • t12 + c • t13); rw [← smul_add]; exact cs dk.n23_1
      r5 := by change Commute (c • t23) (c • t24 + c • t34); rw [← smul_add]; exact cs dk.n23_4
      r6 := by change Commute (c • t24) (c • t23 + c • t34); rw [← smul_add]; exact cs dk.n24_3 }
  have h2 {x y : R} (h : IsNilpotent (x + y)) : NonResonant (c • x + c • y) := by
    rw [← smul_add]; exact nr h
  have h3 {x y z : R} (h : IsNilpotent (x + y + z)) : NonResonant (c • x + c • y + c • z) := by
    rw [← smul_add, ← smul_add]; exact nr h
  have h := pentagon_drinfeld r hr (nr h12) (nr h23) (nr h34) (h3 h123) (h3 h234) (h2 h1213)
    (h2 h2434) (h2 h2324) (h2 h1323)
  simp only [phi]
  rw [Φ_congr rfl (smul_add _ _ _) (nr h12) (nr h2324) (nr h12) (h2 h2324),
    Φ_congr (smul_add _ _ _) rfl (nr h1323) (nr h34) (h2 h1323) (nr h34),
    Φ_congr (smul_add _ _ _) (smul_add _ _ _) (nr h1213) (nr h2434) (h2 h1213) (h2 h2434)]
  exact h.symm

lemma phi_hexagon {t12 t13 t23 : R} (dk : DK3 t12 t13 t23) (h12 : IsNilpotent t12)
    (h13 : IsNilpotent t13) (h23 : IsNilpotent t23) (h : IsNilpotent (t12 + t23)) {N : ℕ}
    (e13 : t13 ^ N = 0) (e23 : t23 ^ N = 0) (es : (t13 + t23) ^ N = 0) :
    expHalfK ℂ N (t13 + t23) = phi t13 t12 h13 h12 * expHalfK ℂ N t13 * phi t23 t13 h23 h13 *
      expHalfK ℂ N t23 * phi t12 t23 h12 h23 := by
  let c := scale
  have hT : c • t12 + c • t23 + c • t13 = c • (t12 + (t13 + t23)) := by
    rw [smul_add, smul_add]; abel
  have cs {x y : R} (h : Commute x y) : Commute (c • x) (c • y) := (h.smul_left c).smul_right c
  have cA : Commute (t12 + (t13 + t23)) t12 := (Commute.refl _).add_left dk.n12_3.symm
  have cB : Commute (t12 + (t13 + t23)) t23 := by
    rw [← add_assoc]; exact dk.n23_1.symm.add_left (Commute.refl _)
  have cC : Commute (t12 + (t13 + t23)) t13 := by
    have : t12 + (t13 + t23) = (t12 + t23) + t13 := by abel
    rw [this]; exact dk.n13_2.symm.add_left (Commute.refl _)
  have key := KZHexagonCentral.hexagon_central (c • t12) (c • t23) (c • t13) (nr h12) (nr h23)
    (nr h13) (by rw [← neg_add', ← smul_add, ← smul_neg]; exact nr h.neg)
    (by rw [hT]; exact cs cA) (by rw [hT]; exact cs cB) (by rw [hT]; exact cs cC)
  rw [hT, smul_add, KZHexagonCentral.eπ_add (cs dk.n12_3), eπ_scale e13, eπ_scale e23,
    eπ_scale es] at key
  have h1 := congrArg (eπ (-(c • t12)) * ·) key
  simp only [← mul_assoc] at h1
  rw [KZHexagonCentral.eπ_neg_mul_eπ, one_mul, one_mul] at h1
  exact h1.symm

end Normed

open QOU.KZ.FiniteAlgebra in
/-- **The KZ associator on the nilpotent elements of the finite-dimensional `ℂ`-algebras.** -/
noncomputable def kzNil : NilAssociator.{0} ℂ where
  Φ {B} _ _ _ a b ha hb :=
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    phi a b ha hb
  map {B B'} _ _ _ _ _ _ f a b ha hb := by
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    letI := finNorm B'
    letI := finAlg B'
    haveI : CompleteSpace B' := FiniteDimensional.complete ℂ B'
    have hf : Continuous f := LinearMap.continuous_of_finiteDimensional f.toLinearMap
    have h (x : B) : f (scale • x) = scale • f x := map_smul f _ _
    refine (KZFunctorial.map_Φ f hf _ _ (nr ha) (nr hb) (by rw [h]; exact nr (ha.map f))
      (by rw [h]; exact nr (hb.map f))).trans (Φ_congr (h a) (h b) _ _ _ _)
  swap {B} _ _ _ a b ha hb := by
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    exact (Φ_swap_mul _ _ _ _).2
  mul {B} _ _ _ a b a' b' ha hb ha' hb' haa hbb c1 c2 c3 c4 := by
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    have cs {x y : B} (h : Commute x y) : Commute (scale • x) (scale • y) :=
      (h.smul_left _).smul_right _
    refine (Φ_congr (smul_add _ _ _) (smul_add _ _ _) (nr haa) (nr hbb)
      (by rw [← smul_add]; exact nr haa) (by rw [← smul_add]; exact nr hbb)).trans ?_
    exact Φ_mul _ _ _ _ _ _ _ _ _ _ (cs c1) (cs c2) (cs c3) (cs c4)
  pentagon {B} _ _ _ t12 t13 t14 t23 t24 t34 dk h12 h23 h34 h1213 h2434 h2324 h1323 h123 h234 := by
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    exact phi_pentagon dk h12 h23 h34 h1213 h2434 h2324 h1323 h123 h234
  hexagon {B} _ _ _ t12 t13 t23 dk h12 h13 h23 h N _ e13 e23 es := by
    letI := finNorm B
    letI := finAlg B
    haveI : CompleteSpace B := FiniteDimensional.complete ℂ B
    exact phi_hexagon dk h12 h13 h23 h e13 e23 es

/-- **`KZAssociatorExists ℂ`**: a group-like associator over `ℂ` modulo words of every length. -/
instance : KZTowerTarget.KZAssociatorExists ℂ :=
  ⟨fun _ hN => kzNil.exists_assoc (by omega)⟩

/-- **Drinfeld's theorem: there is a rational associator at every level.** For every `N ≥ 2` there is a
rational group-like `Φ` that satisfies the pentagon, the hexagon with `exp(x/2)` and the inversion
modulo words of length `N`. -/
theorem rational_associator {N : ℕ} (hN : 2 ≤ N) :
    ∃ Φ : FreeAlgebra ℚ (Fin 2), AssocU4 N (expHalfTrunc N) Φ ∧
      QOU.BraidsAndKnots.RationalAssociator.GL N Φ :=
  KZTowerTarget.rational_associator_of_kz (K := ℂ) hN

end QOU.KZ.NilAssociatorKZ
