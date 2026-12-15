import QOU.Core.ProjectorOrbitAlgebra
import QOU.Core.InvariantVanishing

/-!
# Invariant forms on the adjoint object are multiples of the trace form

Ring-first Lean for `prop:fiber-adjoint-orbit`. A `Fibre` (`QOU.Core.ProjectorOrbitAlgebra`)
together with an `sl₂` triple `H, E, F` spanning its traceless part and three explicit
elements of `SU` (a torus element, the Weyl element, a rotation) is an `Sl2Fibre`.

* `invariant_form_eq` — a bilinear form `B` on `A` invariant under conjugation by `SU` is,
  on traceless elements, `B(E,F)` times the trace form (Schur, by weights: no Lie algebra,
  no limits, three group elements).
* `transport_orbit` — for an invariant form, `X ↦ B(X, ·)` carries the projector orbit
  `J(ℙ(V))` onto the coadjoint orbit of `B(J ρ₀, ·)`, and is injective when `B` is
  non-degenerate on traceless elements.
* `weight_J_rho0` — the functional `tr(J ρ₀ · ·)` is `2` on `H` and `0` on `E`, `F`: the
  dominant weight.
-/

set_option autoImplicit false

namespace QOU.ProjectorOrbitAlgebra

/-- A fibre with an `sl₂` triple and three elements of `SU` that separate weights. -/
structure Sl2Fibre (K A : Type*) [CommRing K] [StarRing K] [Ring A] [StarRing A]
    [Algebra K A] [StarModule K A] extends Fibre K A where
  eH : A
  eE : A
  eF : A
  tr_HH : tr (eH * eH) = 2
  tr_EF : tr (eE * eF) = 1
  tr_FE : tr (eF * eE) = 1
  tr_HE : tr (eH * eE) = 0
  tr_EH : tr (eE * eH) = 0
  tr_HF : tr (eH * eF) = 0
  tr_FH : tr (eF * eH) = 0
  tr_EE : tr (eE * eE) = 0
  tr_FF : tr (eF * eF) = 0
  traceless_span : ∀ X : A, tr X = 0 → ∃ a b c : K, X = a • eH + b • eE + c • eF
  /-- a torus element, with weights `sE` on `E` and `sF` on `F` -/
  tor : A
  tor_mem : tor ∈ unitary A
  tor_det : det tor = 1
  sE : K
  sF : K
  tor_H : tor * eH * star tor = eH
  tor_E : tor * eE * star tor = sE • eE
  tor_F : tor * eF * star tor = sF • eF
  sE_cancel : ∀ k : K, (sE ^ 2 - 1) * k = 0 → k = 0
  sF_cancel : ∀ k : K, (sF ^ 2 - 1) * k = 0 → k = 0
  /-- the Weyl element -/
  weyl : A
  weyl_mem : weyl ∈ unitary A
  weyl_det : det weyl = 1
  weyl_E : weyl * eE * star weyl = -eF
  weyl_F : weyl * eF * star weyl = -eE
  /-- a rotation mixing `H` with `E + F` -/
  rot : A
  rot_mem : rot ∈ unitary A
  rot_det : det rot = 1
  ra : K
  rb : K
  rot_H : rot * eH * star rot = (ra ^ 2 - rb ^ 2) • eH + (2 * ra * rb) • (eE + eF)
  rot_norm : ra ^ 2 + rb ^ 2 = 1
  rot_cancel : ∀ k : K, (4 * ra ^ 2 * rb ^ 2) * k = 0 → k = 0
  /-- the doubled traceless part of `ρ₀` is `H` -/
  J_rho0 : (2 : K) • rho0 - 1 = eH

variable {K A : Type*} [CommRing K] [StarRing K] [Ring A] [StarRing A] [Algebra K A]
  [StarModule K A]

/-- A `K`-bilinear form on `A`. -/
structure BilinForm (K A : Type*) [CommRing K] [Ring A] [Algebra K A] where
  B : A → A → K
  add_left : ∀ x y z, B (x + y) z = B x z + B y z
  add_right : ∀ x y z, B x (y + z) = B x y + B x z
  smul_left : ∀ (k : K) x y, B (k • x) y = k * B x y
  smul_right : ∀ (k : K) x y, B x (k • y) = k * B x y

namespace BilinForm

variable (β : BilinForm K A)

theorem neg_left (x y : A) : β.B (-x) y = -β.B x y := by
  have := β.smul_left (-1) x y; simpa using this

theorem neg_right (x y : A) : β.B x (-y) = -β.B x y := by
  have := β.smul_right (-1) x y; simpa using this

end BilinForm

namespace Sl2Fibre

variable (S : Sl2Fibre K A) (β : BilinForm K A)

/-- Invariance under conjugation by an element `u`. -/
def Inv (u : A) : Prop := ∀ x y, β.B (u * x * star u) (u * y * star u) = β.B x y

theorem cancel_sub_one (s : K) (h : ∀ k : K, (s ^ 2 - 1) * k = 0 → k = 0) (k : K)
    (hk : s * k = k) : k = 0 := by
  apply h; linear_combination (s + 1) * hk

/-- **The nine values of an invariant form** on the triple: everything vanishes except
`B(H,H) = 2c`, `B(E,F) = B(F,E) = c`, with `c = B(E,F)`. -/
theorem invariant_values (ht : Inv β S.tor) (hw : Inv β S.weyl) (hr : Inv β S.rot) :
    β.B S.eE S.eE = 0 ∧ β.B S.eF S.eF = 0 ∧ β.B S.eH S.eE = 0 ∧ β.B S.eE S.eH = 0 ∧
      β.B S.eH S.eF = 0 ∧ β.B S.eF S.eH = 0 ∧ β.B S.eF S.eE = β.B S.eE S.eF ∧
      β.B S.eH S.eH = 2 * β.B S.eE S.eF := by
  have tEE := ht S.eE S.eE
  rw [S.tor_E, β.smul_left, β.smul_right] at tEE
  have hEE : β.B S.eE S.eE = 0 := S.sE_cancel _ (by linear_combination tEE)
  have tFF := ht S.eF S.eF
  rw [S.tor_F, β.smul_left, β.smul_right] at tFF
  have hFF : β.B S.eF S.eF = 0 := S.sF_cancel _ (by linear_combination tFF)
  have tHE := ht S.eH S.eE
  rw [S.tor_H, S.tor_E, β.smul_right] at tHE
  have hHE := cancel_sub_one S.sE S.sE_cancel _ tHE
  have tEH := ht S.eE S.eH
  rw [S.tor_H, S.tor_E, β.smul_left] at tEH
  have hEH := cancel_sub_one S.sE S.sE_cancel _ tEH
  have tHF := ht S.eH S.eF
  rw [S.tor_H, S.tor_F, β.smul_right] at tHF
  have hHF := cancel_sub_one S.sF S.sF_cancel _ tHF
  have tFH := ht S.eF S.eH
  rw [S.tor_H, S.tor_F, β.smul_left] at tFH
  have hFH := cancel_sub_one S.sF S.sF_cancel _ tFH
  have wEF := hw S.eE S.eF
  rw [S.weyl_E, S.weyl_F, β.neg_left, β.neg_right, neg_neg] at wEF
  have rHH := hr S.eH S.eH
  rw [S.rot_H] at rHH
  simp only [β.add_left, β.add_right, β.smul_left, β.smul_right, hEE, hFF, hHE, hEH, hHF,
    hFH, wEF] at rHH
  refine ⟨hEE, hFF, hHE, hEH, hHF, hFH, wEF, ?_⟩
  have hn := S.rot_norm
  have : (4 * S.ra ^ 2 * S.rb ^ 2) * (β.B S.eH S.eH - 2 * β.B S.eE S.eF) = 0 := by
    linear_combination (-1) * rHH + (β.B S.eH S.eH) * (S.ra ^ 2 + S.rb ^ 2 + 1) * hn
  exact sub_eq_zero.1 (S.rot_cancel _ this)

/-- `SU`-invariance, elementwise. -/
def SUInv : Prop := ∀ u : A, u ∈ unitary A → S.det u = 1 → Inv β u

theorem tr_mul_expand (a b c a' b' c' : K) :
    S.tr ((a • S.eH + b • S.eE + c • S.eF) * (a' • S.eH + b' • S.eE + c' • S.eF))
      = 2 * a * a' + b * c' + c * b' := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, S.tr_add, S.tr_smul,
    S.tr_HH, S.tr_EF, S.tr_FE, S.tr_HE, S.tr_EH, S.tr_HF, S.tr_FH, S.tr_EE, S.tr_FF]
  ring

/-- **Uniqueness of the invariant form (Schur).** An `SU`-invariant bilinear form is, on
traceless elements, `B(E,F)` times the trace form. -/
theorem invariant_form_eq (h : S.SUInv β) (X Y : A) (hX : S.tr X = 0) (hY : S.tr Y = 0) :
    β.B X Y = β.B S.eE S.eF * S.tr (X * Y) := by
  obtain ⟨hEE, hFF, hHE, hEH, hHF, hFH, hFE, hHH⟩ := S.invariant_values β
    (h _ S.tor_mem S.tor_det) (h _ S.weyl_mem S.weyl_det) (h _ S.rot_mem S.rot_det)
  obtain ⟨a, b, c, rfl⟩ := S.traceless_span X hX
  obtain ⟨a', b', c', rfl⟩ := S.traceless_span Y hY
  rw [S.tr_mul_expand]
  simp only [β.add_left, β.add_right, β.smul_left, β.smul_right, hEE, hFF, hHE, hEH, hHF,
    hFH, hFE, hHH]
  ring

/-- Invariance moves a conjugation to the other slot. -/
theorem inv_move (u : A) (hu : u ∈ unitary A) (hinv : Inv β u) (X Y : A) :
    β.B (u * X * star u) Y = β.B X (star u * Y * u) := by
  have h2 : u * star u = 1 := unitary.mul_star_self_of_mem hu
  have := hinv X (star u * Y * u)
  rwa [show u * (star u * Y * u) * star u = Y by
    rw [← mul_assoc, ← mul_assoc, h2, one_mul, mul_assoc, h2, mul_one]] at this

/-- **Transport of the orbit.** For an `SU`-invariant form, `X ↦ B(X, ·)` sends the doubled
projector orbit `J(ℙ(V))` onto the coadjoint orbit of `B(J ρ₀, ·)`. -/
theorem transport_orbit (h : S.SUInv β) (f : A → K) :
    (∃ ρ, S.IsProj ρ ∧ f = β.B (Fibre.J (K := K) ρ)) ↔
      ∃ u ∈ S.SU, f = fun Y => β.B (Fibre.J (K := K) S.rho0)
        (star ((u : unitary A) : A) * Y * ((u : unitary A) : A)) := by
  constructor
  · rintro ⟨ρ, hρ, rfl⟩
    obtain ⟨u, hu, he⟩ := S.exists_su_conj ρ hρ
    refine ⟨u, hu, ?_⟩
    funext Y
    rw [he, Fibre.J_conj _ (u : unitary A).2, inv_move β _ (u : unitary A).2 (h _ (u : unitary A).2 hu)]
  · rintro ⟨u, hu, rfl⟩
    refine ⟨((u : unitary A) : A) * S.rho0 * star ((u : unitary A) : A),
      S.isProj_conj _ (u : unitary A).2 _ S.isProj_rho0, ?_⟩
    funext Y
    rw [Fibre.J_conj _ (u : unitary A).2, inv_move β _ (u : unitary A).2 (h _ (u : unitary A).2 hu)]

/-- **`ℙ(V)` is recovered from the coadjoint image** when the invariant form is non-zero on
`(E, F)` up to cancellation: `ρ ↦ B(J ρ, ·)` is injective. -/
theorem transport_injective (h : S.SUInv β) (hc : ∀ k : K, β.B S.eE S.eF * k = 0 → k = 0)
    (ρ ρ' : A) (hρ : S.IsProj ρ) (hρ' : S.IsProj ρ')
    (heq : β.B (Fibre.J (K := K) ρ) = β.B (Fibre.J (K := K) ρ')) : ρ = ρ' := by
  set D := Fibre.J (K := K) ρ - Fibre.J (K := K) ρ'
  have hs := S.J_mem_sym ρ hρ
  have hs' := S.J_mem_sym ρ' hρ'
  have hDt : S.tr D = 0 := by rw [S.tr_sub, hs.2.2, hs'.2.2, sub_self]
  have hDs : star D = D := by rw [star_sub, hs.2.1, hs'.2.1]
  have hzero : β.B D D = 0 := by
    have : β.B D = fun Y => β.B (Fibre.J (K := K) ρ) Y - β.B (Fibre.J (K := K) ρ') Y := by
      funext Y
      have := β.add_left (Fibre.J (K := K) ρ) (-(Fibre.J (K := K) ρ')) Y
      rw [← sub_eq_add_neg, β.neg_left] at this
      rw [this]; ring
    rw [this, heq]; exact sub_self _
  rw [S.invariant_form_eq β h D D hDt hDt] at hzero
  have hD : D = 0 := S.traceForm_definite D hDs hDt (hc _ hzero)
  exact S.J_injective (K := K) (sub_eq_zero.1 (by simpa [D] using hD))

/-- **The dominant weight.** `tr(J ρ₀ · ·)` is `2` on `H` and `0` on `E` and `F`. -/
theorem weight_J_rho0 :
    S.tr (Fibre.J (K := K) S.rho0 * S.eH) = 2 ∧ S.tr (Fibre.J (K := K) S.rho0 * S.eE) = 0 ∧
      S.tr (Fibre.J (K := K) S.rho0 * S.eF) = 0 := by
  have : Fibre.J (K := K) S.rho0 = S.eH := S.J_rho0
  rw [this]; exact ⟨S.tr_HH, S.tr_HE, S.tr_HF⟩

end Sl2Fibre

end QOU.ProjectorOrbitAlgebra
