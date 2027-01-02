import QOU.EightfoldWay.GellMannOkuboSecondOrder

/-!
# The octet mass formula at second order: every item in one theorem

`gmo_second_order_every_item` states together the five items of the page. All masses are multiplied
by `16`, so that no division occurs: `m16 a b c e f g (4 d) Y = 16 m`.
-/

namespace QOU.Eightfold.GellMannOkuboSecondOrder

/-- **The octet mass formula at second order.** -/
theorem gmo_second_order_every_item :
    (∀ {R : Type*} [CommRing R] (a b c e f g : R),
      (∀ d Y : R, m16 a b c e f g (4 * d) Y =
        16 * (a + b * Y + c * d + e * Y ^ 2 + f * d ^ 2 + g * Y * d)) ∧
      gmoCombination a b c e f g = 16 * (4 * e - 3 * f) ∧
      gmoBaryon a b c e f g = 16 * (4 * e - 3 * f) ∧
      spacingUpper a b c e f g = 8 * (4 * e + 9 * f + 6 * g) ∧
      spacingLower a b c e f g = 8 * (4 * e + 9 * f + 6 * g)) ∧
    ((gmoCombination (0 : ℤ) 0 0 3 4 0 = 0 ∧ spacingUpper (0 : ℤ) 0 0 3 4 0 ≠ 0) ∧
      spacingUpper (0 : ℤ) 0 0 3 (-4) 4 = 0 ∧ gmoCombination (0 : ℤ) 0 0 3 (-4) 4 ≠ 0) ∧
    (∀ {R : Type*} [CommRing R] (h : R), 2 * h = 1 →
      (∀ a b c e f g : R,
        (∀ v ∈ [((8 : R), (0 : R)), (0, 0), (2, 1), (2, -1)],
          m16 a b c e f g v.1 v.2 = m16 a (b + g * h) c e f 0 v.1 v.2) ∧
        ∀ v ∈ [((14 : R), (1 : R)), (8, 0), (2, -1), (-4, -2)],
          m16 a b c e f g v.1 v.2 = m16 a (b + 2 * g) c (e + 3 * g * h) f 0 v.1 v.2) ∧
      (∀ mπ mη mK : R, ∃ a e f : R, pion a 0 0 e f 0 = 16 * mπ ∧ eta a 0 0 e f 0 = 16 * mη ∧
        kaonPlus a 0 0 e f 0 = 16 * mK ∧ kaonMinus a 0 0 e f 0 = 16 * mK) ∧
      (∀ mN mΛ mS mX : R, ∃ a b e f : R, nucleon a b 0 e f 0 = 16 * mN ∧
        lambdaB a b 0 e f 0 = 16 * mΛ ∧ sigmaB a b 0 e f 0 = 16 * mS ∧
        xiB a b 0 e f 0 = 16 * mX) ∧
      ∀ t : R, (∃ a b c e f g : R, gmoCombination a b c e f g = t) ∧
        ∃ a b c e f g : R, gmoBaryon a b c e f g = t) := by
  refine ⟨fun a b c e f g => ⟨fun d Y => by simp only [m16]; ring, gmo_second_order a b c e f g,
      gmo_baryon_second_order a b c e f g, decuplet_second_order a b c e f g,
      (decuplet_second_differences_equal a b c e f g).symm.trans (decuplet_second_order a b c e f g)⟩,
    ⟨gmo_zero_decuplet_nonzero, decuplet_zero_gmo_nonzero⟩, fun {R} _ h hh => ?_⟩
  letI : Invertible (2 : R) := ⟨h, by rw [mul_comm]; exact hh, hh⟩
  refine ⟨fun a b c e f g => ⟨?_, ?_⟩, fun p η k => meson_octet_second_order_surjectiveR _ _ _,
    fun n l s x => baryon_octet_second_order_surjectiveR _ _ _ _,
    fun t => ⟨gmo_combination_surjectiveR t, gmo_baryon_surjectiveR t⟩⟩
  · simp only [List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true, m16]
    refine ⟨?_, ?_, ?_, ?_⟩
    · ring
    · ring
    · linear_combination (-8 * g) * hh
    · linear_combination (8 * g) * hh
  · simp only [List.forall_mem_cons, List.not_mem_nil, false_imp_iff, implies_true, and_true, m16]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-24 * g) * hh
    · ring
    · linear_combination (-24 * g) * hh
    · linear_combination (-96 * g) * hh

end QOU.Eightfold.GellMannOkuboSecondOrder
