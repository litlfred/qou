/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealTetSideForms
import QOU.Core.GeodesicHermitianMobius

/-!
# QOU.Core.PlacedTetSides — the faces of a placed ideal tetrahedron are its side functions

A placed ideal tetrahedron is `g · T(p₁, p₂, p₃)` for `g ∈ SL(2, ℂ)` and the standard
tetrahedron `T` with vertices `∞, p₁, p₂, p₃` on the unit circle. By
`QOU.Transcendental.MassTheory.PlacedIdealTetHalfSpaces` it is cut out by the four
half-spaces `F_{H_k} > 0`, `H_k = (g⁻¹)* (tetForms k) g⁻¹`. This file shows that the boundary
value of each `H_k` is a **positive** multiple of the intrinsic side function
`side V k` of `QOU.Core.IdealFaceForm`, for any choice of vertex vectors
`V m = κ_m · g (stdV m)`, `κ_m ≠ 0` (`qb_pullSL_tetForms`).

The side function depends only on the vertices, so the face-pairing law `side_pair` now
speaks about the half-spaces themselves.

-- Ref: [ratcliffe] §4.3, §6.5 ; [beardon1983] §4.3
-/

namespace QOU.Core.PlacedTetSides

open QOU.Core.IdealFaceForm QOU.Core.GeodesicHermitianForm QOU.Core.QuaternionPoincare
open QOU.Core.IdealTetHermitianFaces QOU.Core.IdealTetSideForms QOU.Core.GeodesicHermitianMobius
open QOU.Core.MobiusDivisionRing Quaternion

/-- `g ∈ SL(2, ℂ)` acting on `ℂ²`. -/
def linSL (g : SL2C) : ℂ × ℂ → ℂ × ℂ := lin (g 0 0) (g 0 1) (g 1 0) (g 1 1)

theorem linSL_det (g : SL2C) : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := sl_det g

theorem linSL_inv_linSL (g : SL2C) (y : ℂ × ℂ) : linSL g⁻¹ (linSL g y) = y := by
  obtain ⟨h00, h01, h10, h11⟩ := sl_inv_entries g
  have hd := linSL_det g
  obtain ⟨y1, y2⟩ := y
  simp only [linSL, lin, h00, h01, h10, h11, Prod.mk.injEq]
  constructor
  · linear_combination y1 * hd
  · linear_combination y2 * hd

theorem linSL_linSL_inv (g : SL2C) (y : ℂ × ℂ) : linSL g (linSL g⁻¹ y) = y := by
  obtain ⟨h00, h01, h10, h11⟩ := sl_inv_entries g
  have hd := linSL_det g
  obtain ⟨y1, y2⟩ := y
  simp only [linSL, lin, h00, h01, h10, h11, Prod.mk.injEq]
  constructor
  · linear_combination y1 * hd
  · linear_combination y2 * hd

/-- **The boundary law for `SL(2, ℂ)`**: `Q_{g*Hg}(x) = Q_H(g x)`. -/
theorem qb_pullSL (H : HermForm ℝ) (hβ : Horiz H.β) (g : SL2C) (x : ℂ × ℂ) :
    qb (pullSL H g) x = qb H (linSL g x) := by
  simp only [qb, pullSL, linSL, lin]
  rw [HermForm.evalPair_pull H (horiz_cq _) (horiz_cq _) (horiz_cq _) (horiz_cq _) hβ
    (horiz_cq _) (horiz_cq _)]
  simp only [map_add, map_mul]

/-- `SL(2, ℂ)` preserves the orientation of four ideal points. -/
theorem orient4_linSL (g : SL2C) (u : Fin 4 → ℂ × ℂ) :
    orient4 (fun m => linSL g (u m)) = orient4 u :=
  orient4_lin (linSL_det g) u

/-- `κ κ^*` is the real number `|κ|²`. -/
theorem mul_star_eq (κ : ℂ) : κ * star κ = ((Complex.normSq κ : ℝ) : ℂ) := Complex.mul_conj κ

/-- **Rescaling and moving the vertices multiplies the side function by `∏ |κ|²`.** -/
theorem side_placed (g : SL2C) (u : Fin 4 → ℂ × ℂ) (κ : Fin 4 → ℂ) (k : Fin 4) (x : ℂ × ℂ) :
    side (fun m => κ m • linSL g (u m)) k x =
      ((∏ m, Complex.normSq (κ m)) * (∏ m, Complex.normSq (Function.update κ k 1 m)) : ℝ) *
        side u k (linSL g⁻¹ x) := by
  have hupd : Function.update (fun m => κ m • linSL g (u m)) k x =
      fun m => Function.update κ k 1 m •
        linSL g (Function.update u k (linSL g⁻¹ x) m) := by
    funext m
    by_cases hm : m = k
    · subst hm
      simp only [Function.update_self, linSL_linSL_inv]
      ext <;> simp
    · simp only [Function.update_of_ne hm]
  simp only [side, hupd, orient4_smul, mul_star_eq]
  rw [orient4_linSL, orient4_linSL]
  push_cast
  ring

theorem prod_normSq_pos (κ : Fin 4 → ℂ) (hκ : ∀ m, κ m ≠ 0) (k : Fin 4) :
    0 < (∏ m, Complex.normSq (κ m)) * (∏ m, Complex.normSq (Function.update κ k 1 m)) := by
  refine mul_pos (Finset.prod_pos fun m _ => Complex.normSq_pos.mpr (hκ m))
    (Finset.prod_pos fun m _ => Complex.normSq_pos.mpr ?_)
  by_cases hm : m = k
  · subst hm; simp
  · rw [Function.update_of_ne hm]; exact hκ m

/-- At the vertex at infinity the floor's side function is a positive real number. -/
theorem side_stdV_zero_self_pos (p1 p2 p3 : ℂ) (h : orient4 (stdV p1 p2 p3) ≠ 0) :
    ∃ s : ℝ, 0 < s ∧ side (stdV p1 p2 p3) 0 (stdV p1 p2 p3 0) = (s : ℂ) := by
  have ho : orient4 (stdV p1 p2 p3) =
      ((2 * (faceT (stdV p1 p2 p3 1) (stdV p1 p2 p3 2) (stdV p1 p2 p3 3)
        (stdV p1 p2 p3 0)).im : ℝ) : ℂ) * Complex.I := faceForm_eq_im _ _ _ _
  set t := (faceT (stdV p1 p2 p3 1) (stdV p1 p2 p3 2) (stdV p1 p2 p3 3) (stdV p1 p2 p3 0)).im
  have ht : t ≠ 0 := by
    intro h0; apply h; rw [ho, h0]; simp
  refine ⟨(2 * t) ^ 2, by positivity, ?_⟩
  rw [side, Function.update_eq_self, ho]
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- **The faces of a placed ideal tetrahedron are its side functions**: the boundary value of
the `k`-th face form of `g · T(p₁, p₂, p₃)` is a positive multiple of `side V k`, for any
nonzero rescaling `V m = κ_m · g (stdV m)` of the vertices. -/
theorem qb_pullSL_tetForms (g : SL2C) (p1 p2 p3 : ℂ) (h1 : Complex.normSq p1 = 1)
    (h2 : Complex.normSq p2 = 1) (h3 : Complex.normSq p3 = 1)
    (horient : orient4 (stdV p1 p2 p3) ≠ 0) (κ : Fin 4 → ℂ) (hκ : ∀ m, κ m ≠ 0) (k : Fin 4) :
    ∃ c : ℝ, 0 < c ∧ ∀ x, (c : ℂ) * ((qb (pullSL (tetForms (p1.re, p1.im) (p2.re, p2.im)
      (p3.re, p3.im) k) g⁻¹) x : ℝ) : ℂ) = side (fun m => κ m • linSL g (stdV p1 p2 p3 m)) k x := by
  set N := (∏ m, Complex.normSq (κ m)) * (∏ m, Complex.normSq (Function.update κ k 1 m))
  have hN : 0 < N := prod_normSq_pos κ hκ k
  have hq : ∀ x, qb (pullSL (tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) k) g⁻¹) x =
      qb (tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) k) (linSL g⁻¹ x) :=
    fun x => qb_pullSL _ (horiz_tetForms_β _ _ _ k) _ x
  simp only [hq, side_placed]
  have hk : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by fin_cases k <;> simp
  rcases hk with rfl | rfl | rfl | rfl
  · obtain ⟨s, hs, hse⟩ := side_stdV_zero_self_pos p1 p2 p3 horient
    refine ⟨N * s, mul_pos hN hs, fun x => ?_⟩
    rw [side_stdV_zero p1 p2 p3 h1 h2 h3, hse]
    have e : tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) 0 = unitHemiForm := rfl
    rw [e]
    simp only [N]
    push_cast
    ring
  · refine ⟨2 * N, by positivity, fun x => ?_⟩
    rw [side_stdV_one]
    have e : tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) 1 =
      vertForm (p2.re, p2.im) (p3.re, p3.im) (p1.re, p1.im) := rfl
    rw [e]
    simp only [N]
    push_cast
    ring
  · refine ⟨2 * N, by positivity, fun x => ?_⟩
    rw [side_stdV_two]
    have e : tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) 2 =
      vertForm (p1.re, p1.im) (p3.re, p3.im) (p2.re, p2.im) := rfl
    rw [e]
    simp only [N]
    push_cast
    ring
  · refine ⟨2 * N, by positivity, fun x => ?_⟩
    rw [side_stdV_three]
    have e : tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) 3 =
      vertForm (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) := rfl
    rw [e]
    simp only [N]
    push_cast
    ring

theorem linSL_eq_zero (g : SL2C) {y : ℂ × ℂ} (h : linSL g y = 0) : y = 0 := by
  have := linSL_inv_linSL g y
  rw [h] at this
  rw [← this]
  simp [linSL, lin]

theorem stdV_ne_zero (p1 p2 p3 : ℂ) (m : Fin 4) : stdV p1 p2 p3 m ≠ 0 := by
  have hm : m = 0 ∨ m = 1 ∨ m = 2 ∨ m = 3 := by fin_cases m <;> simp
  rcases hm with rfl | rfl | rfl | rfl <;> simp [stdV, Prod.ext_iff]

/-- A horizontal quaternion is the image of a complex number. -/
theorem horiz_eq_cq {u : ℍ[ℝ]} (hu : Horiz u) : u = cq ⟨u.re, u.imI⟩ := by
  ext <;> simp [hu.1, hu.2]

/-- **The face step of Poincaré's polyhedron theorem, for two placed ideal tetrahedra.**
Let `V m = κ_m · g (stdV p m)` and `W m = κ'_m · g' (stdV q m)` be the vertices of two placed
tetrahedra, both positively oriented (`orient = o · i`, `o > 0`), and let `γ ∈ SL(2, ℂ)` send
the vertices `V m` (`m ≠ k`) of face `k` to multiples of the vertices `W (σ m)` of face `σ k`
of the second, with `σ` odd. Then for every `p ∈ H³`, `γ · p` is on the inner side of face
`σ k` of the second tetrahedron exactly when `p` is on the **outer** side of face `k` of the
first: the face pairing carries one tetrahedron to the far side of the shared face. -/
theorem faceStep (g g' γ : SL2C) (p1 p2 p3 q1 q2 q3 : ℂ)
    (hp1 : Complex.normSq p1 = 1) (hp2 : Complex.normSq p2 = 1) (hp3 : Complex.normSq p3 = 1)
    (hq1 : Complex.normSq q1 = 1) (hq2 : Complex.normSq q2 = 1) (hq3 : Complex.normSq q3 = 1)
    (oV oW : ℝ) (hoV : 0 < oV) (hoW : 0 < oW)
    (horV : orient4 (stdV p1 p2 p3) = (oV : ℂ) * Complex.I)
    (horW : orient4 (stdV q1 q2 q3) = (oW : ℂ) * Complex.I)
    (κ κ' : Fin 4 → ℂ) (hκ : ∀ m, κ m ≠ 0) (hκ' : ∀ m, κ' m ≠ 0)
    (σ : Equiv.Perm (Fin 4)) (hσ : Equiv.Perm.sign σ = -1) (k : Fin 4) (c : Fin 4 → ℂ)
    (hpair : ∀ m, m ≠ k → linSL γ (κ m • linSL g (stdV p1 p2 p3 m)) =
      c m • (κ' (σ m) • linSL g' (stdV q1 q2 q3 (σ m))))
    {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    0 < (pullSL (tetForms (q1.re, q1.im) (q2.re, q2.im) (q3.re, q3.im) (σ k)) g'⁻¹).eval
        (emb (poincareExt γ p)) ↔
      (pullSL (tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) k) g⁻¹).eval (emb p) < 0 := by
  set V : Fin 4 → ℂ × ℂ := fun m => κ m • linSL g (stdV p1 p2 p3 m) with hV
  set W : Fin 4 → ℂ × ℂ := fun m => κ' m • linSL g' (stdV q1 q2 q3 m) with hW
  set H := pullSL (tetForms (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im) k) g⁻¹ with hH
  set H' := pullSL (tetForms (q1.re, q1.im) (q2.re, q2.im) (q3.re, q3.im) (σ k)) g'⁻¹ with hH'
  have hβ : Horiz H.β := horiz_pullSL_β _ (horiz_tetForms_β _ _ _ _) _
  have hβ' : Horiz H'.β := horiz_pullSL_β _ (horiz_tetForms_β _ _ _ _) _
  -- the pairing scalars are nonzero
  have hc : ∀ m, m ≠ k → c m ≠ 0 := by
    intro m hm h0
    have h := hpair m hm
    rw [h0, zero_smul] at h
    have h1 := linSL_eq_zero γ h
    rcases eq_zero_or_eq_zero_of_smul_eq_zero h1 with h2 | h2
    · exact hκ m h2
    · exact stdV_ne_zero p1 p2 p3 m (linSL_eq_zero g h2)
  -- the face forms are positive multiples of the side functions
  have hor0 : orient4 (stdV p1 p2 p3) ≠ 0 := by
    rw [horV]; exact mul_ne_zero (Complex.ofReal_ne_zero.mpr hoV.ne') Complex.I_ne_zero
  have hor0' : orient4 (stdV q1 q2 q3) ≠ 0 := by
    rw [horW]; exact mul_ne_zero (Complex.ofReal_ne_zero.mpr hoW.ne') Complex.I_ne_zero
  obtain ⟨ci, hci, hHi⟩ := qb_pullSL_tetForms g p1 p2 p3 hp1 hp2 hp3 hor0 κ hκ k
  obtain ⟨cj, hcj, hHj⟩ := qb_pullSL_tetForms g' q1 q2 q3 hq1 hq2 hq3 hor0' κ' hκ' (σ k)
  -- the orientations of the placed tetrahedra
  have hoVp : orient4 V = ((∏ m, Complex.normSq (κ m)) * oV : ℝ) * Complex.I := by
    rw [hV, orient4_smul, orient4_linSL, horV]
    simp only [mul_star_eq]; push_cast; ring
  have hoWp : orient4 W = ((∏ m, Complex.normSq (κ' m)) * oW : ℝ) * Complex.I := by
    rw [hW, orient4_smul, orient4_linSL, horW]
    simp only [mul_star_eq]; push_cast; ring
  -- the face-pairing law
  have hpair' : ∀ m, m ≠ k → lin (γ 0 0) (γ 0 1) (γ 1 0) (γ 1 1) (V m) = c m • W (σ m) :=
    fun m hm => hpair m hm
  have hlaw := fun x => side_pair (linSL_det γ) V W σ hσ k c hpair' x
  set Pc := ∏ m, Complex.normSq (Function.update c k 1 m) with hPc
  have hPc_pos : 0 < Pc := Finset.prod_pos fun m _ => Complex.normSq_pos.mpr (by
    by_cases hm : m = k
    · subst hm; simp
    · rw [Function.update_of_ne hm]; exact hc m hm)
  have hPc' : (∏ m, Function.update c k 1 m * star (Function.update c k 1 m)) = (Pc : ℂ) := by
    simp only [mul_star_eq, hPc]; push_cast; rfl
  set aV := (∏ m, Complex.normSq (κ m)) * oV
  set aW := (∏ m, Complex.normSq (κ' m)) * oW
  have haV : 0 < aV := mul_pos (Finset.prod_pos fun m _ => Complex.normSq_pos.mpr (hκ m)) hoV
  have haW : 0 < aW := mul_pos (Finset.prod_pos fun m _ => Complex.normSq_pos.mpr (hκ' m)) hoW
  -- the pulled-back partner form is a negative multiple of the face form
  -- the pulled-back partner form is a negative multiple of the face form
  have hqb : ∀ x, (Pc * aV * cj) * qb (pullSL H' γ) x = (-(aW * ci)) * qb H x := by
    intro x
    have e1 : (cj : ℂ) * ((qb H' (linSL γ x) : ℝ) : ℂ) = side W (σ k) (linSL γ x) :=
      hHj (linSL γ x)
    have e2 : (ci : ℂ) * ((qb H x : ℝ) : ℂ) = side V k x := hHi x
    have e3 : (aW : ℂ) * side V k x = -((Pc : ℂ) * aV * side W (σ k) (linSL γ x)) := by
      have h : orient4 W * side V k x = -((∏ m, Function.update c k 1 m *
          star (Function.update c k 1 m)) * orient4 V * side W (σ k) (linSL γ x)) := hlaw x
      rw [hoVp, hoWp, hPc'] at h
      apply mul_left_cancel₀ Complex.I_ne_zero
      linear_combination h
    rw [qb_pullSL H' hβ' γ x]
    apply Complex.ofReal_injective
    push_cast
    linear_combination (Pc : ℂ) * aV * e1 + (aW : ℂ) * e2 + e3
  have hev : ∀ w, (Pc * aV * cj) * (pullSL H' γ).eval w = (-(aW * ci)) * H.eval w := by
    refine HermForm.eval_smul_eq_smul_of_evalPair hβ (horiz_pullSL_β _ hβ' γ) _ _ ?_
    intro u v hu hv
    rw [horiz_eq_cq hu, horiz_eq_cq hv]
    exact hqb (⟨u.re, u.imI⟩, ⟨v.re, v.imI⟩)
  have hμ : 0 < Pc * aV * cj := by positivity
  have hl : 0 < aW * ci := by positivity
  rw [pos_eval_poincareExt_iff H' hβ' γ hp]
  constructor
  · intro h
    have := hev (emb p)
    nlinarith
  · intro h
    have := hev (emb p)
    nlinarith

end QOU.Core.PlacedTetSides
