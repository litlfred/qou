import QOU.Transcendental.SimplexGluing.BallMap
import QOU.Transcendental.SimplexGluing.PillowCompact
import QOU.Transcendental.SimplexGluing.PillowMap
import QOU.Transcendental.SimplexGluing.QuotientModel
import QOU.Transcendental.SimplexGluing.StrandClosed

/-!
# SimplexGluing: closing up the curves of one slope at an end is the same as closing up the whole end

* `exists_cone_end`: let `m`, `n` be coprime. In the product of the pillowcase with `[0, 1]`, with any closed
  identification `D` at the top, it makes no difference whether, at the bottom, each curve `m x + n y = const` is
  collapsed to a point or the whole pillowcase. The homeomorphism is the identity on the top. These curves form a closed
  relation.

Archimedean step: T3 `exists_cone_end`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Collapsing the curves of one slope at the bottom is the same as collapsing the bottom.** -/
theorem exists_cone_end {m n : ℤ} (hmn : IsCoprime m n) :
    IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | Pillowcase.slopeSetoid ℝ m n p.1 p.2} ∧
    ∀ D : Setoid (Pillowcase ℝ), IsClosed {p : Pillowcase ℝ × Pillowcase ℝ | D p.1 p.2} →
      ∃ e : Quotient (strandSetoid (R := ℝ) (fun _ => False) (Pillowcase.slopeSetoid ℝ m n) D) ≃
          Quotient (strandSetoid (R := ℝ) (fun _ => False) ⊤ D), Continuous e ∧ Continuous e.symm ∧
        ∀ z h h', e (Quotient.mk _ ⟨(z, 1), h⟩) = Quotient.mk _ ⟨(z, 1), h'⟩ := by
  obtain ⟨cm, -, t2, -⟩ := pillow_topology
  -- A linear map takes the curves `x = const` to the curves of slope `(m, n)`.
  have lin : ∃ T : Pillowcase ℝ ≃ Pillowcase ℝ, Continuous T.symm ∧ ∀ z z',
      Pillowcase.slopeSetoid ℝ m n z z' ↔ Pillowcase.slopeSetoid ℝ 1 0 (T.symm z) (T.symm z') := by
    obtain ⟨a, b, h⟩ := hmn
    have g : (a : ℝ) * m + b * n = 1 := by exact_mod_cast h
    have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
    have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
    have cl : ∀ a b c d : ℤ, Continuous fun x : ℝ × ℝ => ((a : ℝ) * x.1 + b * x.2, (c : ℝ) * x.1 + d * x.2) :=
      fun a b c d => ((continuous_const.mul c1).add (continuous_const.mul c2)).prodMk
        ((continuous_const.mul c1).add (continuous_const.mul c2))
    let f : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => ((a : ℤ) * x.1 + (-n : ℤ) * x.2, (b : ℤ) * x.1 + (m : ℤ) * x.2),
      fun x => ((m : ℤ) * x.1 + (n : ℤ) * x.2, (-b : ℤ) * x.1 + (a : ℤ) * x.2),
      fun x => Prod.ext (by push_cast; linear_combination x.1 * g) (by push_cast; linear_combination x.2 * g),
      fun x => Prod.ext (by push_cast; linear_combination x.1 * g) (by push_cast; linear_combination x.2 * g)⟩
    obtain ⟨T, -, cT', -, -, hk⟩ := exists_pillow_map f (cl _ _ _ _) (cl _ _ _ _) (fun h => h.linear a (-n) b m)
      (fun h => h.linear m n (-b) a) (fun x => by
        rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
        constructor
        · rintro ⟨i, j, e⟩
          refine ⟨m * i + n * j, -b * i + a * j, ?_⟩
          rw [← f.symm_apply_apply x, e]
          exact Prod.ext (by push_cast; rfl) (by change ((-b : ℤ) : ℝ) * i + a * j = _; push_cast; ring)
        · rintro ⟨i, j, rfl⟩
          exact ⟨a * i + -n * j, b * i + m * j, Prod.ext
            (by change (a : ℝ) * i + ((-n : ℤ) : ℝ) * j = _; push_cast; ring) (by push_cast; rfl)⟩)
    refine ⟨T, cT', fun z z' => ?_⟩
    have := hk (1, 0) (m, n) (fun x => by
      change (m : ℝ) * ((a : ℤ) * x.1 + (-n : ℤ) * x.2) + n * ((b : ℤ) * x.1 + (m : ℤ) * x.2) = _
      push_cast; linear_combination x.1 * g) (T.symm z) (T.symm z')
    rwa [T.apply_symm_apply, T.apply_symm_apply] at this
  obtain ⟨T, cT, hT⟩ := lin
  obtain ⟨Ψ, cΨ, fib, B, C, cone, -⟩ := exists_ball_map
  refine ⟨?_, fun D hD => ?_⟩
  · have c0 : Continuous fun z => Ψ (T.symm z) 0 := cΨ.comp (cT.prodMk continuous_const)
    convert isClosed_eq (c0.comp continuous_fst) (c0.comp continuous_snd) using 1
    ext ⟨z, z'⟩
    refine Iff.trans ?_ (fib (T.symm z) (T.symm z') 0 0 le_rfl le_rfl).symm
    refine (hT z z').trans ⟨fun h => ⟨rfl, .inr ⟨rfl, h⟩⟩, ?_⟩
    rintro ⟨-, h | ⟨-, h⟩⟩
    · rw [h]
    · exact h
  let V := Under fun _ : Pillowcase ℝ => (1 : ℝ)
  let P : V → ℝ × ℂ := fun x => Ψ (T.symm x.1.1) x.1.2
  let K : V → ℝ × ℂ := fun y => y.1.2 • Ψ (T.symm y.1.1) 1
  have d1 : Continuous fun x : V => T.symm x.1.1 := cT.comp (continuous_fst.comp continuous_subtype_val)
  have d2 : Continuous fun x : V => x.1.2 := continuous_snd.comp continuous_subtype_val
  have cP : Continuous P := cΨ.comp (d1.prodMk d2)
  have cK : Continuous K := d2.smul (cΨ.comp (d1.prodMk continuous_const))
  haveI : CompactSpace V := isCompact_iff_compactSpace.1 (by
    have : {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1} = univ ×ˢ Icc 0 1 := by
      ext x; exact ⟨fun h => ⟨trivial, h⟩, fun h => h.2⟩
    change IsCompact {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1}
    rw [this]
    exact isCompact_univ.prod isCompact_Icc)
  let Q := {q : V × V | P q.1 = K q.2}
  haveI : CompactSpace Q := isCompact_iff_compactSpace.1
    (isClosed_eq (cP.comp continuous_fst) (cK.comp continuous_snd)).isCompact
  let s := strandSetoid (R := ℝ) (fun _ : Pillowcase ℝ => False) (Pillowcase.slopeSetoid ℝ m n) D
  let s' := strandSetoid (R := ℝ) (fun _ : Pillowcase ℝ => False) ⊤ D
  have no : ∀ {B : Setoid (Pillowcase ℝ)} {x : V}, ¬OnStrand (fun _ => False) B D x := by
    rintro B x (h | ⟨-, k, h, -⟩ | ⟨-, k, h, -⟩) <;> exact h
  have sP : ∀ x x' : V, P x = P x' → s x x' := by
    intro x x' h
    obtain ⟨h1, h2 | ⟨h2, h3⟩⟩ := (fib _ _ _ _ x.2.1 x'.2.1).1 h
    · exact .inl (Subtype.ext (Prod.ext (T.symm.injective h2) h1))
    · exact .inr (.inl ⟨(hT _ _).2 h3, h2, h1.symm.trans h2⟩)
  have sK : ∀ y y' : V, K y = K y' → s' y y' := by
    intro y y' h
    obtain ⟨h1, h2 | h2⟩ := cone _ _ _ _ y.2.1 y'.2.1 h
    · exact .inr (.inl ⟨trivial, h2, h1.symm.trans h2⟩)
    · exact .inl (Subtype.ext (Prod.ext (T.symm.injective h2) h1))
  have top : ∀ x y : V, P x = K y → (x.1.2 = 1 ∨ y.1.2 = 1) → x = y := by
    rintro ⟨⟨z, r⟩, hx⟩ ⟨⟨z', r'⟩, hy⟩ h (rfl | rfl)
    · obtain ⟨h1, h2 | h2⟩ := cone (T.symm z) (T.symm z') 1 r' zero_le_one hy.1 (by rw [one_smul]; exact h)
      · exact absurd h2 one_ne_zero
      · exact Subtype.ext (Prod.ext (T.symm.injective h2) h1)
    · obtain ⟨h1, h2 | ⟨h2, -⟩⟩ := (fib (T.symm z) (T.symm z') r 1 hx.1 zero_le_one).1
        (by rw [← one_smul ℝ (Ψ (T.symm z') 1)]; exact h)
      · exact Subtype.ext (Prod.ext (T.symm.injective h2) h1)
      · exact absurd (h1.symm.trans h2) one_ne_zero
  obtain ⟨e, ce, ce', he⟩ := exists_quotient_homeo (Q := Q) s s' (isClosed_strandSetoid isClosed_empty isClosed_univ hD)
    (π := fun q => q.1.1) (ψ := fun q => q.1.2) (continuous_fst.comp continuous_subtype_val)
    (continuous_snd.comp continuous_subtype_val) (fun x => by
      obtain ⟨z', t, a, b, h⟩ := B (T.symm x.1.1) x.1.2 x.2.1 x.2.2
      refine ⟨⟨(x, ⟨(T z', t), a, b⟩), ?_⟩, rfl⟩
      change P x = t • Ψ (T.symm (T z')) 1
      rw [T.symm_apply_apply]; exact h) (fun y => by
      obtain ⟨z', t, a, b, h⟩ := C (T.symm y.1.1) y.1.2 y.2.1 y.2.2
      refine ⟨⟨(⟨(T z', t), a, b⟩, y), ?_⟩, s'.refl' _⟩
      change Ψ (T.symm (T z')) t = K y
      rw [T.symm_apply_apply]; exact h) (by
      rintro ⟨⟨x, y⟩, h⟩ ⟨⟨x', y'⟩, h'⟩
      change P x = K y at h
      change P x' = K y' at h'
      change s x x' ↔ s' y y'
      constructor
      · rintro (e | ⟨e, a, b⟩ | ⟨e, a, b⟩ | ⟨e, -⟩)
        · exact sK _ _ (by rw [← h, ← h', e])
        · exact sK _ _ (by rw [← h, ← h']; exact (fib _ _ _ _ x.2.1 x'.2.1).2 ⟨a.trans b.symm, .inr ⟨a, (hT _ _).1 e⟩⟩)
        · rw [← top _ _ h (.inl a), ← top _ _ h' (.inl b)]
          exact .inr (.inr (.inl ⟨e, a, b⟩))
        · exact absurd e no
      · rintro (e | ⟨-, a, b⟩ | ⟨e, a, b⟩ | ⟨e, -⟩)
        · exact sP _ _ (by rw [h, h', e])
        · refine sP _ _ ?_
          rw [h, h']
          change y.1.2 • _ = y'.1.2 • _
          rw [a, b, zero_smul, zero_smul]
        · rw [top _ _ h (.inr a), top _ _ h' (.inr b)]
          exact .inr (.inr (.inl ⟨e, a, b⟩))
        · exact absurd e no)
  exact ⟨e, ce, ce', fun z h h' => he ⟨(⟨(z, 1), h⟩, ⟨(z, 1), h'⟩), (one_smul ℝ _).symm⟩⟩

end QOU.Core.SimplexGluing
