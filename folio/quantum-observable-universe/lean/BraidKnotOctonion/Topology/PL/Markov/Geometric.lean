/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Perturb
import BraidKnotOctonion.Topology.PL.Markov.Cone

set_option autoImplicit false

/-!
# Markov's theorem in space

**Two closed braids that are Δ-equivalent as links are related by isotopies through closed braids and
stabilisations** (`closedBraidEquiv_iff_deltaEquiv`).

`cls_delta` compares the closed braids of two links that differ by a Δ-move, when no edge lies in a
plane through the axis or parallel to it, and the triangle is not parallel to the axis. A sequence of
Δ-moves between two closed braids need not satisfy this. We move the whole sequence by one affine map

`tilt t : (x, y, z) ↦ (x + t z + t⁴, y + t² z + t⁸, z)`.

For an edge or a triangle, the condition is that a certain polynomial in `t` is not zero, and its
coefficients contain the coordinates of the edge, or of the normal of the triangle. So all
conditions hold for all small `t > 0` at once (`turn_tilt`, `area_tilt`). The two ends of the
sequence are closed braids whose vertices moved a little, and `PolygonalLink.IsBraided.exists_nhd`
applies to them.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} {a b x : Fin 3 → ℝ} {t : ℝ}

/-! ## The affine maps -/

/-- The affine map `(x, y, z) ↦ (x + t z + t⁴, y + t² z + t⁸, z)`. -/
def tilt (t : ℝ) (a : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![a 0 + t * a 2 + t ^ 4, a 1 + t ^ 2 * a 2 + t ^ 8, a 2]

lemma tilt_zero (a : Fin 3 → ℝ) : tilt 0 a = a := by
  funext i; fin_cases i <;> simp [tilt]

lemma near_tilt (a : Fin 3 → ℝ) {P : (Fin 3 → ℝ) → Prop} (h : ∀ᶠ y in 𝓝 a, P y) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), P (tilt t a) := by
  refine nhdsWithin_le_nhds (near_of_continuous (f := fun t => tilt t a) ?_ (by simpa only [tilt_zero] using h))
  refine continuous_pi fun i => ?_
  fin_cases i <;> simp only [tilt] <;> simp <;> fun_prop

lemma tilt_injective (t : ℝ) : Function.Injective (tilt t) := by
  intro a b h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 : a 2 = b 2 := congrFun h 2
  simp only [tilt, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
  rw [h2] at h0 h1
  funext i
  fin_cases i
  · simpa using h0
  · simpa using h1
  · exact h2

lemma tilt_two {α β : ℝ} (h : α + β = 1) (a b : Fin 3 → ℝ) :
    tilt t (α • a + β • b) = α • tilt t a + β • tilt t b := by
  obtain rfl : α = 1 - β := by linarith
  funext i
  fin_cases i <;> simp [tilt] <;> ring

lemma tilt_three {α β γ : ℝ} (h : α + β + γ = 1) (a b x : Fin 3 → ℝ) :
    tilt t (α • a + β • b + γ • x) = α • tilt t a + β • tilt t b + γ • tilt t x := by
  obtain rfl : α = 1 - β - γ := by linarith
  funext i
  fin_cases i <;> simp [tilt] <;> ring

lemma frame_of_area (h : turnArea a b x ≠ 0) : Frame ℝ a b x := by
  intro u v e
  have e0 := congrFun e 0
  have e1 := congrFun e 1
  simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.zero_apply] at e0 e1
  have key : turnArea a b x = (b 0 - a 0) * (x 1 - a 1) - (b 1 - a 1) * (x 0 - a 0) := by
    unfold turnArea turn; ring
  constructor
  · refine (mul_eq_zero.1 (show u * turnArea a b x = 0 from ?_)).resolve_right h
    rw [key]; linear_combination (x 1 - a 1) * e0 - (x 0 - a 0) * e1
  · refine (mul_eq_zero.1 (show v * turnArea a b x = 0 from ?_)).resolve_right h
    rw [key]; linear_combination (b 0 - a 0) * e1 - (b 1 - a 1) * e0

/-- **An edge** has turn different from zero after all small tilts. -/
theorem turn_tilt (h : a ≠ b) : ∀ᶠ t in 𝓝[>] (0 : ℝ), turn (tilt t a) (tilt t b) ≠ 0 := by
  set P : Polynomial ℝ := Polynomial.C (a 0 * b 1 - a 1 * b 0) +
    Polynomial.C (a 2 * b 1 - a 1 * b 2) * Polynomial.X +
    Polynomial.C (a 0 * b 2 - a 2 * b 0) * Polynomial.X ^ 2 +
    Polynomial.C (b 1 - a 1) * Polynomial.X ^ 4 + Polynomial.C (b 2 - a 2) * Polynomial.X ^ 6 +
    Polynomial.C (a 0 - b 0) * Polynomial.X ^ 8 +
    Polynomial.C (a 2 - b 2) * Polynomial.X ^ 9 with hP
  have h1 : P.coeff 4 = b 1 - a 1 := by
    simp only [hP, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    norm_num
  have h2 : P.coeff 6 = b 2 - a 2 := by
    simp only [hP, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    norm_num
  have h3 : P.coeff 8 = a 0 - b 0 := by
    simp only [hP, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    norm_num
  have h0 : P ≠ 0 := by
    intro e
    rw [e, Polynomial.coeff_zero] at h1 h2 h3
    refine h (funext fun i => ?_)
    fin_cases i
    · show a 0 = b 0; linarith
    · show a 1 = b 1; linarith
    · show a 2 = b 2; linarith
  filter_upwards [eventually_poly h0] with t ht e
  refine ht ?_
  rw [← e]
  simp [hP, turn, tilt]; ring

/-- **A triangle** is not parallel to the axis after all small tilts. -/
theorem area_tilt (h : Frame ℝ a b x) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), turnArea (tilt t a) (tilt t b) (tilt t x) ≠ 0 := by
  set P : Polynomial ℝ :=
    Polynomial.C ((b 0 - a 0) * (x 1 - a 1) - (b 1 - a 1) * (x 0 - a 0)) +
    Polynomial.C ((b 2 - a 2) * (x 1 - a 1) - (b 1 - a 1) * (x 2 - a 2)) * Polynomial.X +
    Polynomial.C ((b 0 - a 0) * (x 2 - a 2) - (b 2 - a 2) * (x 0 - a 0)) * Polynomial.X ^ 2 with hP
  have h1 : P.coeff 0 = (b 0 - a 0) * (x 1 - a 1) - (b 1 - a 1) * (x 0 - a 0) := by simp [hP]
  have h2 : P.coeff 1 = (b 2 - a 2) * (x 1 - a 1) - (b 1 - a 1) * (x 2 - a 2) := by
    simp only [hP, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    norm_num
  have h3 : P.coeff 2 = (b 0 - a 0) * (x 2 - a 2) - (b 2 - a 2) * (x 0 - a 0) := by
    simp only [hP, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    norm_num
  have h0 : P ≠ 0 := by
    intro e
    rw [e, Polynomial.coeff_zero] at h1 h2 h3
    have k : ∀ i j : Fin 3, (b i - a i) * (x j - a j) = (b j - a j) * (x i - a i) := by
      intro i j
      fin_cases i <;> fin_cases j <;> simp <;> linarith
    refine h.ne (funext fun i => ?_)
    have := (h (x i - a i) (-(b i - a i)) (funext fun j => by
      simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Pi.zero_apply]
      linarith [k i j])).2
    linarith
  filter_upwards [eventually_poly h0] with t ht e
  refine ht ?_
  rw [← e]
  simp [hP, turnArea, turn, tilt]; ring

/-! ## Tilting a link -/

/-- `K` is the link `L` moved by `tilt t`. -/
def Tilted (t : ℝ) (L K : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  K.dedges = Prod.map (tilt t) (tilt t) '' L.dedges

lemma exists_tilted (t : ℝ) (L : PolygonalLink ℝ (Fin 3 → ℝ)) : ∃ K, Tilted t L K := by
  have h := L.edgeSystem
  have h' : EdgeSystem ℝ (fun e : L.dedges => tilt t e.1.1) (fun e : L.dedges => tilt t e.1.2) := by
    refine ⟨fun i j u v hu hv e => h.inj i j u v hu hv ?_, fun i => ?_, fun i => ?_⟩
    · rw [← tilt_two (by ring), ← tilt_two (by ring)] at e
      exact tilt_injective t e
    · obtain ⟨j, hj⟩ := h.ends i; exact ⟨j, congrArg (tilt t) hj⟩
    · obtain ⟨j, hj⟩ := h.starts i; exact ⟨j, congrArg (tilt t) hj⟩
  obtain ⟨K, hK⟩ := h'.exists_link
  refine ⟨K, hK.trans ?_⟩
  ext e
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨i.1, i.2, rfl⟩
  · rintro ⟨i, hi, rfl⟩; exact ⟨⟨i, hi⟩, rfl⟩

lemma tilted_noFlat (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ K, Tilted t L K → NoFlat K := by
  have : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ e ∈ L.dedges, turn (tilt t e.1) (tilt t e.2) ≠ 0 :=
    (Filter.eventually_all_finite L.dedges_finite).2 fun e he => turn_tilt (dedges_ne he)
  filter_upwards [this] with t ht K hK e he
  rw [hK] at he
  obtain ⟨e, he, rfl⟩ := he
  exact ht e he

lemma tilted_delta {K K' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsDelta L L' a b x)
    (hK : Tilted t L K) (hK' : Tilted t L' K') : IsDelta K K' (tilt t a) (tilt t b) (tilt t x) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hK]; exact ⟨_, h.mem, rfl⟩
  · intro e he
    rw [hK] at he
    obtain ⟨e, he, rfl⟩ := he
    rintro z ⟨hz, p, q, h0, h1, h2, h3⟩
    obtain ⟨α, β, γ, g0, g1, g2, g3, rfl⟩ := mem_tri.1 hz
    simp only [Prod.map_fst, Prod.map_snd] at h3
    rw [← tilt_three g3, ← tilt_two h2] at h3
    have h4 := tilt_injective t h3
    obtain ⟨α', β', k0, k1, k2, k3⟩ := h.tri e he
      ⟨mem_tri.2 ⟨α, β, γ, g0, g1, g2, g3, rfl⟩, p, q, h0, h1, h2, h4⟩
    exact ⟨α', β', k0, k1, k2, by rw [← tilt_two k2, k3, tilt_three g3]⟩
  · have hi : Function.Injective (Prod.map (tilt t) (tilt t)) :=
      (tilt_injective t).prodMap (tilt_injective t)
    rw [hK, hK', h.eq, image_union, image_diff hi, image_singleton, image_pair]
    rfl

/-- **Δ-equivalent links have the same class** after all small tilts. -/
theorem DeltaEquiv.cls (h : DeltaEquiv L L') : ∀ᶠ t in 𝓝[>] (0 : ℝ),
    ∀ K K', Tilted t L K → Tilted t L' K' → Cls K K' := by
  have same : ∀ {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}, L'.dedges = L.dedges → ∀ t,
      ∀ K K', Tilted t L K → Tilted t L' K' → Cls K K' := fun e t K K' hK hK' =>
    cls_same (by rw [hK, hK', e])
  induction h with
  | rel L L' h =>
    rcases h.dedges with e | ⟨a, b, x, h⟩
    · exact Filter.Eventually.of_forall (same e)
    · rcases h.flat_or_frame with hx | hF
      · filter_upwards [tilted_noFlat L] with t ht K K' hK hK'
        refine cls_flat (ht K hK) (tilted_delta h hK hK') ?_
        obtain ⟨α, β, h0, h1, h2, rfl⟩ := hx
        exact ⟨α, β, h0, h1, h2, (tilt_two h2 _ _).symm⟩
      · filter_upwards [tilted_noFlat L, tilted_noFlat L', area_tilt hF] with t h1 h2 h3 K K' hK hK'
        exact cls_delta (h1 K hK) (h2 K' hK') (tilted_delta h hK hK') (frame_of_area h3) h3
  | refl L => exact Filter.Eventually.of_forall (same rfl)
  | symm L L' _ ih => filter_upwards [ih] with t ht K K' hK hK'; exact (ht K' K hK' hK).symm
  | trans L M L' _ _ ih ih' =>
    filter_upwards [ih, ih'] with t h1 h2 K K' hK hK'
    obtain ⟨N, hN⟩ := exists_tilted t M
    exact (h1 K N hK hN).trans (h2 N K' hN hK')

/-- A closed braid keeps its class under all small tilts. -/
theorem PolygonalLink.IsBraided.tilted (hL : L.IsBraided) : ∀ᶠ t in 𝓝[>] (0 : ℝ),
    ∀ K, Tilted t L K → Cls L K := by
  obtain ⟨ε, hε, H⟩ := hL.exists_nhd
  have : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ e ∈ L.dedges, dist (tilt t e.1) e.1 < ε := by
    refine (Filter.eventually_all_finite L.dedges_finite).2 fun e _ =>
      near_tilt e.1 (Metric.ball_mem_nhds _ hε)
  filter_upwards [this] with t ht K hK
  exact (H (tilt t) ht K hK).mk.cls

/-- **Markov's theorem in space.** Two closed braids are related by isotopies through closed braids
and stabilisations if and only if they are Δ-equivalent links. -/
theorem closedBraidEquiv_iff_deltaEquiv {B B' : ClosedBraidLink ℝ} :
    ClosedBraidEquiv B B' ↔ DeltaEquiv B.1 B'.1 := by
  refine ⟨ClosedBraidEquiv.deltaEquiv, fun h => ?_⟩
  obtain ⟨t, ⟨h1, h2⟩, h3⟩ := ((DeltaEquiv.cls h).and (B.2.tilted.and B'.2.tilted)).exists.imp
    fun t ht => (⟨⟨ht.1, ht.2.1⟩, ht.2.2⟩ : (_ ∧ _) ∧ _)
  obtain ⟨K, hK⟩ := exists_tilted t B.1
  obtain ⟨K', hK'⟩ := exists_tilted t B'.1
  obtain ⟨_, _, e⟩ :=
    (((h2 K hK).trans (h1 K K' hK hK')).trans (h3 K' hK').symm).mk B.2 B'.2
  exact e

end QOU.MathlibExt.PL
