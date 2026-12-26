import QOU.Core.FourArcs
import QOU.Core.SlopeRelation
import QOU.Transcendental.SimplexGluing.BridgeSphere
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# SimplexGluing: the four closed-up strands form a circle

* `exists_link_circle`: if `m + n` is odd, the link in `Bridge ℝ 1 (-1) m n` is one closed curve. At the bottom the
  curves of slope `(1, -1)` join the corners `(0, 0)` and `(1, 1)`, and the corners `(0, 1)` and `(1, 0)`. At the top
  the corner `(0, 0)` is joined to `(0, 1)` or to `(1, 0)`, according to the parity of `n`. So the four strands follow
  each other in a circle.

Archimedean step: T3 `exists_link_circle`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The four closed-up strands form a circle.** -/
theorem exists_link_circle {m n : ℤ} (hmn : IsCoprime m n) (odd : (m + n) % 2 = 1) :
    ∃ e : {y : Bridge ℝ 1 (-1) m n // y.IsLink} ≃ AddCircle (4 : ℝ), Continuous e ∧ Continuous e.symm := by
  haveI : Fact ((0 : ℝ) < 4) := ⟨four_pos⟩
  let V := Under fun _ : Pillowcase ℝ => (1 : ℝ)
  have h₀ : IsCoprime (1 : ℤ) (-1) := isCoprime_one_left
  -- Two corners on one curve.
  have corner : ∀ {m n : ℤ}, IsCoprime m n → ∀ c c' : ℤ × ℤ,
      Pillowcase.slopeSetoid ℝ m n (Pillowcase.mk ((c.1 : ℝ), (c.2 : ℝ))) (Pillowcase.mk ((c'.1 : ℝ), (c'.2 : ℝ))) ↔
        (m * c.1 + n * c.2) % 2 = (m * c'.1 + n * c'.2) % 2 := by
    intro m n hmn c c'
    constructor
    · rintro ⟨x, x', h, h', e⟩
      have key : ∀ {c : ℤ × ℤ} {x : ℝ × ℝ}, PillowRel ((c.1 : ℝ), (c.2 : ℝ)) x →
          ∃ k : ℤ, (m : ℝ) * x.1 + n * x.2 = ((m * c.1 + n * c.2 + 2 * k : ℤ) : ℝ) := by
        rintro c x ⟨i, j, ⟨a, b⟩ | ⟨a, b⟩⟩
        · exact ⟨m * i + n * j, by rw [a, b]; push_cast; ring⟩
        · exact ⟨m * i + n * j - m * c.1 - n * c.2, by rw [a, b]; push_cast; ring⟩
      obtain ⟨k, hk⟩ := key (Pillowcase.mk_eq_iff.1 h)
      obtain ⟨k', hk'⟩ := key (Pillowcase.mk_eq_iff.1 h')
      rw [hk, hk'] at e
      have := Int.cast_injective e
      omega
    · intro h
      obtain ⟨a, b, hab⟩ := hmn
      obtain ⟨k, hk⟩ : ∃ k, m * c.1 + n * c.2 = m * c'.1 + n * c'.2 + 2 * k :=
        ⟨(m * c.1 + n * c.2 - (m * c'.1 + n * c'.2)) / 2, by omega⟩
      have hk' : (m : ℝ) * c.1 + n * c.2 = m * c'.1 + n * c'.2 + 2 * k := by exact_mod_cast hk
      have hab' : (a : ℝ) * m + b * n = 1 := by exact_mod_cast hab
      refine ⟨_, ((c'.1 : ℝ) + 2 * (k * a : ℤ), (c'.2 : ℝ) + 2 * (k * b : ℤ)), rfl,
        Pillowcase.mk_eq_iff.2 ⟨k * a, k * b, .inl ⟨rfl, rfl⟩⟩, ?_⟩
      push_cast
      linear_combination hk' - 2 * k * hab'
  -- The four corners in the order of the circle.
  have order : ∃ c : Fin 4 → ℤ × ℤ, (∀ i j, ((1 * (c i).1 + -1 * (c i).2) % 2 = (1 * (c j).1 + -1 * (c j).2) % 2 ↔
      (![0, 1, 1, 0] i : Fin 2) = ![0, 1, 1, 0] j)) ∧ (∀ i j, ((m * (c i).1 + n * (c i).2) % 2 =
        (m * (c j).1 + n * (c j).2) % 2 ↔ (![0, 0, 1, 1] i : Fin 2) = ![0, 0, 1, 1] j)) ∧
      ∀ a b : ℤ, ∃ i u v, a = (c i).1 + 2 * u ∧ b = (c i).2 + 2 * v := by
    have four : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
    rcases Int.emod_two_eq_zero_or_one n with hn | hn
    · refine ⟨![(0, 0), (0, 1), (1, 0), (1, 1)], by decide, fun i j => ?_, fun a b => ?_⟩
      · have hm : m % 2 = 1 := by omega
        rcases four i with rfl | rfl | rfl | rfl <;> rcases four j with rfl | rfl | rfl | rfl <;>
          simp <;> omega
      · rcases Int.emod_two_eq_zero_or_one a with ha | ha <;> rcases Int.emod_two_eq_zero_or_one b with hb | hb
        · exact ⟨0, a / 2, b / 2, by change a = 0 + _; omega, by change b = 0 + _; omega⟩
        · exact ⟨1, a / 2, b / 2, by change a = 0 + _; omega, by change b = 1 + _; omega⟩
        · exact ⟨2, a / 2, b / 2, by change a = 1 + _; omega, by change b = 0 + _; omega⟩
        · exact ⟨3, a / 2, b / 2, by change a = 1 + _; omega, by change b = 1 + _; omega⟩
    · refine ⟨![(0, 0), (1, 0), (0, 1), (1, 1)], by decide, fun i j => ?_, fun a b => ?_⟩
      · have hm : m % 2 = 0 := by omega
        rcases four i with rfl | rfl | rfl | rfl <;> rcases four j with rfl | rfl | rfl | rfl <;>
          simp <;> omega
      · rcases Int.emod_two_eq_zero_or_one a with ha | ha <;> rcases Int.emod_two_eq_zero_or_one b with hb | hb
        · exact ⟨0, a / 2, b / 2, by change a = 0 + _; omega, by change b = 0 + _; omega⟩
        · exact ⟨2, a / 2, b / 2, by change a = 0 + _; omega, by change b = 1 + _; omega⟩
        · exact ⟨1, a / 2, b / 2, by change a = 1 + _; omega, by change b = 0 + _; omega⟩
        · exact ⟨3, a / 2, b / 2, by change a = 1 + _; omega, by change b = 1 + _; omega⟩
  obtain ⟨c, bot, top, all⟩ := order
  let Q := Σ _ : Fin 4, Icc (0 : ℝ) 1
  let κ : Fin 4 → Pillowcase ℝ := fun i => Pillowcase.mk (((c i).1 : ℝ), ((c i).2 : ℝ))
  have hκ : ∀ i, (κ i).IsCorner := fun i => Pillowcase.isCorner_mk.2 ⟨_, _, rfl⟩
  let L := {y : Bridge ℝ 1 (-1) m n // y.IsLink}
  let α : Q → L := fun q => ⟨Quotient.mk _ ⟨(κ q.1, q.2.1), q.2.2⟩, _, hκ q.1, rfl⟩
  let β : Q → AddCircle (4 : ℝ) := fun q => (arcPlace q.1 q.2.1 : ℝ)
  have four : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide
  have ct : Continuous fun t : Icc (0 : ℝ) 1 => t.1 := continuous_subtype_val
  have cα : Continuous α := continuous_sigma fun i => by
    have : Continuous fun t : Icc (0 : ℝ) 1 => (⟨(κ i, t.1), t.2⟩ : V) := (continuous_const.prodMk ct).subtype_mk _
    exact (continuous_quot_mk.comp this).subtype_mk _
  have cβ : Continuous β := continuous_sigma fun i => (AddCircle.continuous_mk' 4).comp (by
    rcases four i with rfl | rfl | rfl | rfl
    · exact ct
    · exact continuous_const.sub ct
    · exact continuous_const.add ct
    · exact continuous_const.sub ct)
  have sα : Function.Surjective α := by
    rintro ⟨_, ⟨⟨z, t⟩, ht⟩, hz, rfl⟩
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨a, b, rfl⟩ := Pillowcase.isCorner_mk.1 hz
    obtain ⟨i, u, v, rfl, rfl⟩ := all a b
    refine ⟨⟨i, t, ht⟩, Subtype.ext (congrArg (Quotient.mk _) (Subtype.ext (Prod.ext ?_ rfl)))⟩
    exact Pillowcase.mk_eq_iff.2 ⟨u, v, .inl ⟨by push_cast; rfl, by push_cast; rfl⟩⟩
  have sβ : Function.Surjective β := by
    intro p
    obtain ⟨x, ⟨x0, x1⟩, rfl⟩ := (AddCircle.coe_image_Ico_eq 4 (0 : ℝ)).ge (mem_univ p)
    rw [zero_add] at x1
    by_cases h1 : x ≤ 1
    · exact ⟨⟨0, x, x0, h1⟩, rfl⟩
    by_cases h2 : x ≤ 2
    · exact ⟨⟨1, 2 - x, by linarith, by linarith⟩, congrArg _ (sub_sub_cancel 2 x)⟩
    by_cases h3 : x ≤ 3
    · exact ⟨⟨2, x - 2, by linarith, by linarith⟩, congrArg _ (add_sub_cancel 2 x)⟩
    · exact ⟨⟨3, 4 - x, by linarith, by linarith⟩, congrArg _ (sub_sub_cancel 4 x)⟩
  -- Both maps have the same fibres.
  let K : Q → Q → Prop := fun q q' => SameArc q.1 q'.1 q.2.1 q'.2.1
  have no : ∀ {B D : Setoid (Pillowcase ℝ)} {x : V}, ¬OnStrand (fun _ => False) B D x := by
    rintro B D x (h | ⟨-, k, h, -⟩ | ⟨-, k, h, -⟩) <;> exact h
  have Kα : ∀ q q', α q = α q' ↔ K q q' := by
    rintro ⟨i, t, ht⟩ ⟨j, t', ht'⟩
    constructor
    · intro h
      rcases Quotient.exact (congrArg Subtype.val h) with h | ⟨h, a, b⟩ | ⟨h, a, b⟩ | ⟨h, -⟩
      · obtain ⟨h1, h2⟩ := Prod.mk.inj (congrArg Subtype.val h)
        dsimp only at h1 h2
        subst h2
        have e1 := (bot i j).1 ((corner h₀ _ _).1 (by change Pillowcase.slopeSetoid ℝ 1 (-1) (κ i) (κ j); rw [h1]))
        have e2 := (top i j).1 ((corner hmn _ _).1 (by change Pillowcase.slopeSetoid ℝ m n (κ i) (κ j); rw [h1]))
        exact .inl ⟨(by decide : ∀ i j : Fin 4, (![0, 1, 1, 0] i : Fin 2) = ![0, 1, 1, 0] j →
          (![0, 0, 1, 1] i : Fin 2) = ![0, 0, 1, 1] j → i = j) i j e1 e2, rfl⟩
      · exact .inr (.inl ⟨a, b, (bot i j).1 ((corner h₀ _ _).1 h)⟩)
      · exact .inr (.inr ⟨a, b, (top i j).1 ((corner hmn _ _).1 h)⟩)
      · exact absurd h no
    · rintro (⟨a, b⟩ | ⟨a, b, h⟩ | ⟨a, b, h⟩)
      · dsimp only at a b
        subst a b; rfl
      · exact Subtype.ext (Quotient.sound (.inr (.inl ⟨(corner h₀ _ _).2 ((bot i j).2 h), a, b⟩)))
      · exact Subtype.ext (Quotient.sound (.inr (.inr (.inl ⟨(corner hmn _ _).2 ((top i j).2 h), a, b⟩))))
  have Kβ : ∀ q q', β q = β q' ↔ K q q' := by
    rintro ⟨i, t, t0, t1⟩ ⟨j, t', t0', t1'⟩
    have per : ∀ x y : ℝ, (x : AddCircle (4 : ℝ)) = y ↔ ∃ k : ℤ, x = y + 4 * k := by
      intro x y
      rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
      exact exists_congr fun k => by rw [zsmul_eq_mul]; constructor <;> intro h <;> linarith
    exact (per _ _).trans (arcPlace_eq_iff t0 t1 t0' t1')
  -- Two quotient maps with the same fibres.
  obtain ⟨s, cs, -⟩ := exists_bridge_sphere h₀ hmn
  haveI : T2Space (Bridge ℝ 1 (-1) m n) := T2Space.of_injective_continuous s.injective cs
  have qα : IsQuotientMap α := cα.isClosedMap.isQuotientMap cα sα
  have qβ : IsQuotientMap β := cβ.isClosedMap.isQuotientMap cβ sβ
  choose a ha using sα
  choose b hb using sβ
  have e1 : ∀ q, β (a (α q)) = β q := fun q => (Kβ _ _).2 ((Kα _ _).1 (ha _))
  have e2 : ∀ q, α (b (β q)) = α q := fun q => (Kα _ _).2 ((Kβ _ _).1 (hb _))
  exact ⟨⟨fun y => β (a y), fun p => α (b p), fun y => (e2 _).trans (ha y), fun p => (e1 _).trans (hb p)⟩,
    qα.continuous_iff.2 (cβ.congr fun q => (e1 q).symm), qβ.continuous_iff.2 (cα.congr fun q => (e2 q).symm)⟩

end QOU.Core.SimplexGluing
