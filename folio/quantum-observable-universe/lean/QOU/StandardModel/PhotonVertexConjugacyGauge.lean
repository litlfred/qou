import Mathlib.Algebra.Group.Conj
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Tactic.Group

set_option autoImplicit false

/-!
# The four neutral photon vertices are one class; the electron is the stabilised meson

Named choices N1/N2 (the four-term photon `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`, neutral term by
term) and N26 (meson `σ₀^{±2}`) are words in the braid group. This file records what of their
*shape* is a gauge, using nothing but the braid relation. Everything is stated in an arbitrary
group `G` with two elements `s₀, s₁` that satisfy `s₀s₁s₀ = s₁s₀s₁`; it applies to `B₃` and to
the group of units of `H₃(R, q)` over any commutative ring, since every braid word is
invertible there. No ring, no field, no number enters.

* `delta_conj_s0`, `delta_conj_s1`: the half twist `Δ = s₀s₁s₀` (the electron word) conjugates
  `s₀` to `s₁` and `s₁` to `s₀` (Kassel–Turaev, *Braid Groups*, §1.3, the Garside element).
* `vertex_isConj_*`: the four reduced neutral two-crossing words `s₀s₁⁻¹`, `s₁⁻¹s₀`, `s₁s₀⁻¹`,
  `s₀⁻¹s₁` (exactly the neutral two-crossing words, `PhotonSupportAndMinimalNeutral`) are
  pairwise conjugate. In particular the vertex is conjugate to its inverse (`vertex_isConj_inv`)
  and to its crossing reversal (`vertex_isConj_mirror`). So which of the four is written as the
  photon's vertex, and in which order the two crossings stand, is a choice of conjugacy
  representative: every class function (trace, closure) is blind to it.
* `borromean_isConj_mirror`: the Borromean word `(s₀s₁⁻¹)³` is conjugate to its crossing
  reversal `(s₀⁻¹s₁)³` (the statement used in `def:antiparticle`).
* `electron_isConj_stabilised_meson`: `s₀s₁s₀` is conjugate to `s₀s₀s₁`, the positive Markov
  stabilisation of the meson word `s₀²`; no braid relation is needed. The electron and the
  positive meson have one closure, the Hopf link.
* `electron_not_isConj_mirror`: if a homomorphism to `Multiplicative ℤ` sends `s₀, s₁` to the
  generator (the writhe on `B₃`), the electron is not conjugate to its crossing reversal. So
  the positivity in N5 and the sign of the framing in N8 are not a conjugation gauge: they are
  the mirror (time-reversal) binary, which only words of nonzero writhe see.

Ref: [kassel2008] C. Kassel, V. Turaev, *Braid Groups*, GTM 247 (2008), §1.3 (Garside element).
Ref: [birman1974] J. S. Birman, *Braids, Links, and Mapping Class Groups* (1974), §2.2 (Markov).
Ref: [leitner2026] `def:photon`, `def:electron-knot`, `def:categorical-meson`,
`def:antiparticle`, `sec:introduction-named-choices` (N1, N2, N5, N8, N26).
-/

namespace QOU.StandardModel.PhotonVertexConjugacyGauge

variable {G : Type*} [Group G] (s₀ s₁ : G)

/-- The half twist `Δ = s₀s₁s₀`; on `B₃` this is the electron word. -/
def delta : G := s₀ * s₁ * s₀

/-- The photon vertex `V = s₀s₁⁻¹`. -/
def vertex : G := s₀ * s₁⁻¹

section Braid

variable {s₀ s₁} (h : s₀ * s₁ * s₀ = s₁ * s₀ * s₁)
include h

theorem delta_mul_s0 : delta s₀ s₁ * s₀ = s₁ * delta s₀ s₁ := by
  unfold delta
  calc s₀ * s₁ * s₀ * s₀ = (s₁ * s₀ * s₁) * s₀ := by rw [h]
    _ = s₁ * (s₀ * s₁ * s₀) := by group

theorem delta_mul_s1 : delta s₀ s₁ * s₁ = s₀ * delta s₀ s₁ := by
  unfold delta
  calc s₀ * s₁ * s₀ * s₁ = s₀ * (s₁ * s₀ * s₁) := by group
    _ = s₀ * (s₀ * s₁ * s₀) := by rw [h]

/-- `Δ s₀ Δ⁻¹ = s₁`. -/
theorem delta_conj_s0 : delta s₀ s₁ * s₀ * (delta s₀ s₁)⁻¹ = s₁ := by
  rw [delta_mul_s0 h]; group

/-- `Δ s₁ Δ⁻¹ = s₀`. -/
theorem delta_conj_s1 : delta s₀ s₁ * s₁ * (delta s₀ s₁)⁻¹ = s₀ := by
  rw [delta_mul_s1 h]; group

/-- `Δ (s₀s₁⁻¹) Δ⁻¹ = s₁s₀⁻¹`. -/
theorem delta_conj_vertex :
    delta s₀ s₁ * vertex s₀ s₁ * (delta s₀ s₁)⁻¹ = s₁ * s₀⁻¹ := by
  have e0 := delta_conj_s0 h
  have e1 := delta_conj_s1 h
  unfold vertex
  calc delta s₀ s₁ * (s₀ * s₁⁻¹) * (delta s₀ s₁)⁻¹
      = (delta s₀ s₁ * s₀ * (delta s₀ s₁)⁻¹) * (delta s₀ s₁ * s₁ * (delta s₀ s₁)⁻¹)⁻¹ := by
        group
    _ = s₁ * s₀⁻¹ := by rw [e0, e1]

/-- The vertex is conjugate to `s₁s₀⁻¹`, the diagram flip of the vertex. -/
theorem vertex_isConj_flip : IsConj (vertex s₀ s₁) (s₁ * s₀⁻¹) :=
  isConj_iff.mpr ⟨delta s₀ s₁, delta_conj_vertex h⟩

/-- The vertex is conjugate to its inverse. -/
theorem vertex_isConj_inv : IsConj (vertex s₀ s₁) (vertex s₀ s₁)⁻¹ := by
  have : (vertex s₀ s₁)⁻¹ = s₁ * s₀⁻¹ := by unfold vertex; group
  rw [this]; exact vertex_isConj_flip h

/-- The vertex is conjugate to its crossing reversal `s₀⁻¹s₁`. -/
theorem vertex_isConj_mirror : IsConj (vertex s₀ s₁) (s₀⁻¹ * s₁) := by
  refine (vertex_isConj_flip h).trans (isConj_iff.mpr ⟨s₀⁻¹, ?_⟩)
  group

/-- The Borromean word `(s₀s₁⁻¹)³` is conjugate to its crossing reversal `(s₀⁻¹s₁)³`. -/
theorem borromean_isConj_mirror : IsConj ((vertex s₀ s₁) ^ 3) ((s₀⁻¹ * s₁) ^ 3) := by
  obtain ⟨c, hc⟩ := isConj_iff.mp (vertex_isConj_mirror h)
  refine isConj_iff.mpr ⟨c, ?_⟩
  rw [← hc]; simp only [pow_succ, pow_zero, one_mul]; group

end Braid

/-- The vertex is conjugate to `s₁⁻¹s₀` (cyclic rotation; no braid relation needed). -/
theorem vertex_isConj_rotate : IsConj (vertex s₀ s₁) (s₁⁻¹ * s₀) :=
  isConj_iff.mpr ⟨s₁⁻¹, by unfold vertex; group⟩

/-- The electron word `s₀s₁s₀` is conjugate to `s₀s₀s₁`, the positive Markov stabilisation of
the meson word `s₀²`. Only the group axioms are used. -/
theorem electron_isConj_stabilised_meson : IsConj (delta s₀ s₁) (s₀ * s₀ * s₁) :=
  isConj_iff.mpr ⟨s₁⁻¹ * s₀⁻¹, by unfold delta; group⟩

/-- A class function to a commutative group takes one value on a conjugacy class. -/
theorem hom_eq_of_isConj {H : Type*} [CommGroup H] (f : G →* H) {a b : G} (hab : IsConj a b) :
    f a = f b := by
  obtain ⟨c, rfl⟩ := isConj_iff.mp hab
  simp [map_mul, map_inv, mul_comm]

/-- With a writhe homomorphism (`s₀, s₁ ↦` the generator of `Multiplicative ℤ`), the electron is
not conjugate to its crossing reversal `s₀⁻¹s₁⁻¹s₀⁻¹`: the writhes are `3` and `-3`. -/
theorem electron_not_isConj_mirror (w : G →* Multiplicative ℤ)
    (h0 : w s₀ = Multiplicative.ofAdd 1) (h1 : w s₁ = Multiplicative.ofAdd 1) :
    ¬ IsConj (delta s₀ s₁) (s₀⁻¹ * s₁⁻¹ * s₀⁻¹) := by
  intro hc
  have := hom_eq_of_isConj w hc
  unfold delta at this
  simp only [map_mul, map_inv, h0, h1] at this
  revert this
  decide

/-- The same writhe homomorphism sends every neutral vertex to `0`: the photon vertex, unlike the
electron, is blind to the orientation convention. -/
theorem vertex_writhe_zero (w : G →* Multiplicative ℤ)
    (h0 : w s₀ = Multiplicative.ofAdd 1) (h1 : w s₁ = Multiplicative.ofAdd 1) :
    w (vertex s₀ s₁) = 1 := by
  unfold vertex
  simp [map_mul, map_inv, h0, h1]

end QOU.StandardModel.PhotonVertexConjugacyGauge
