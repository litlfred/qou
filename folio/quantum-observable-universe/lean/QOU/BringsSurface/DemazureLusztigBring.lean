import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Tactic.LinearCombination

/-!
# The Hecke algebra `H₅(Q)` acting on the cone over Bring's curve

Demazure–Lusztig operators `T_i = (Q - 1) π_i + s_i` on `R[x₀,…,x₄]` (`R` a domain, `Q ∈ R`)
satisfy the Hecke relations of `H₅(Q)`: `T_i² = (Q - 1) T_i + Q`, the braid relation, and far
commutation. They are linear over symmetric polynomials, so they preserve the ideal
`(e₁, e₂, e₃)` of the cone over Bring's curve and act on its coordinate ring. At `Q = 1` they are
the transpositions of the classical `S₅` action.

Ring-first: the operators are written with the inverse `w` of `x_i - x_{i+1}` in the
localisation away from the symmetric element `D = ∏_{i ≠ j} (x_i - x_j)`; no field is used.
The relations are proved for an abstract commutative ring with an involution, then
instantiated. Reference: Lusztig, *Affine Hecke algebras and their graded version*,
J. Amer. Math. Soc. 2 (1989), 599–635.
-/

namespace QOU.BringsSurface.DemazureLusztig

open MvPolynomial

section Abstract

variable {K : Type*} [CommRing K]

/-- Demazure–Lusztig operator for an involution `s` exchanging `a` and `b`; `w` is the inverse
of `a - b`: `dl f = (Q - 1)(a f - b s f) w + s f`. -/
def dl (Q : K) (s : K ≃+* K) (a b w : K) (f : K) : K :=
  (Q - 1) * (a * f - b * s f) * w + s f

theorem dl_add (Q : K) (s : K ≃+* K) (a b w f g : K) :
    dl Q s a b w (f + g) = dl Q s a b w f + dl Q s a b w g := by
  simp only [dl, map_add]; ring

theorem dl_mul_invariant (Q : K) (s : K ≃+* K) (a b w c : K) (hc : s c = c) (f : K) :
    dl Q s a b w (c * f) = c * dl Q s a b w f := by
  simp only [dl, map_mul, hc]; ring

theorem dl_quadratic (Q : K) (s : K ≃+* K) (a b w : K) (hw : (a - b) * w = 1) (hsQ : s Q = Q)
    (hsa : s a = b) (hsb : s b = a) (hsw : s w = -w) (hss : ∀ g, s (s g) = g) (f : K) :
    dl Q s a b w (dl Q s a b w f) = (Q - 1) * dl Q s a b w f + Q * f := by
  simp only [dl, map_add, map_mul, map_sub, map_one, hsa, hsb, hss, hsQ, hsw]
  grind

theorem dl_braid (Q : K) (s t : K ≃+* K) (x y z w1 w2 w3 : K)
    (h1 : (x - y) * w1 = 1) (h2 : (y - z) * w2 = 1) (h3 : (x - z) * w3 = 1)
    (hsQ : s Q = Q) (htQ : t Q = Q)
    (hsx : s x = y) (hsy : s y = x) (hsz : s z = z)
    (htx : t x = x) (hty : t y = z) (htz : t z = y)
    (hsw1 : s w1 = -w1) (hsw2 : s w2 = w3) (hsw3 : s w3 = w2)
    (htw1 : t w1 = w3) (htw2 : t w2 = -w2) (htw3 : t w3 = w1)
    (hss : ∀ g, s (s g) = g) (htt : ∀ g, t (t g) = g)
    (hb : ∀ g, s (t (s g)) = t (s (t g))) (f : K) :
    dl Q s x y w1 (dl Q t y z w2 (dl Q s x y w1 f))
      = dl Q t y z w2 (dl Q s x y w1 (dl Q t y z w2 f)) := by
  simp only [dl, map_add, map_mul, map_sub, map_one, hsx, hsy, hsz, htx, hty, htz,
    hsQ, htQ, hb, hss, htt, hsw1, hsw2, hsw3, htw1, htw2, htw3]
  grind

theorem dl_far_comm (Q : K) (s u : K ≃+* K) (a b c d w v : K)
    (hsQ : s Q = Q) (huQ : u Q = Q) (hsc : s c = c) (hsd : s d = d) (hsv : s v = v)
    (hua : u a = a) (hub : u b = b) (huw : u w = w) (hsu : ∀ g, s (u g) = u (s g)) (f : K) :
    dl Q s a b w (dl Q u c d v f) = dl Q u c d v (dl Q s a b w f) := by
  simp only [dl, map_add, map_mul, map_sub, map_one, hsQ, huQ, hsc, hsd, hsv, hua, hub, huw, hsu]
  ring

theorem dl_classical (s : K ≃+* K) (a b w f : K) : dl 1 s a b w f = s f := by
  simp [dl]

end Abstract

/-- `X i - X j` divides `p - swap p`. -/
theorem sub_dvd_sub_rename_swap {R : Type*} [CommRing R] {n : ℕ} (i j : Fin n)
    (p : MvPolynomial (Fin n) R) :
    (X i - X j) ∣ p - rename (Equiv.swap i j) p := by
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq =>
    rw [map_add, add_sub_add_comm]; exact dvd_add hp hq
  | mul_X p k hp =>
    have hk : (X i - X j : MvPolynomial (Fin n) R) ∣ X k - rename (Equiv.swap i j) (X k) := by
      rw [rename_X]
      by_cases hki : k = i
      · subst hki; rw [Equiv.swap_apply_left]
      · by_cases hkj : k = j
        · subst hkj; rw [Equiv.swap_apply_right]; exact ⟨-1, by ring⟩
        · rw [Equiv.swap_apply_of_ne_of_ne hki hkj, sub_self]; exact dvd_zero _
    have : p * X k - rename (Equiv.swap i j) (p * X k)
        = (p - rename (Equiv.swap i j) p) * X k
          + rename (Equiv.swap i j) p * (X k - rename (Equiv.swap i j) (X k)) := by
      rw [map_mul]; ring
    rw [this]
    exact dvd_add (dvd_mul_of_dvd_left hp _) (dvd_mul_of_dvd_right hk _)

set_option linter.unusedSectionVars false

section Bring

variable {R : Type*} [CommRing R]

local notation "P" => MvPolynomial (Fin 5) R

/-- Ordered pairs of distinct indices. -/
abbrev OffDiag := {p : Fin 5 × Fin 5 // p.1 ≠ p.2}

variable (R) in
/-- The symmetric element `D = ∏_{i ≠ j} (x_i - x_j)` (the discriminant up to sign). -/
noncomputable def disc : P := ∏ p : OffDiag, (X p.1.1 - X p.1.2)

/-- A permutation of the indices, acting on ordered pairs of distinct indices. -/
def offDiagPerm (σ : Equiv.Perm (Fin 5)) : OffDiag ≃ OffDiag :=
  Equiv.subtypeEquiv (σ.prodCongr σ) (fun p => by simp)

theorem rename_disc (σ : Equiv.Perm (Fin 5)) : rename σ (disc R) = disc R := by
  rw [disc, map_prod]
  simp only [map_sub, rename_X]
  exact Fintype.prod_equiv (offDiagPerm σ) _ _ (fun p => rfl)

variable [IsDomain R]

theorem disc_ne_zero : disc R ≠ 0 := by
  rw [disc, Finset.prod_ne_zero_iff]
  intro p _
  rw [sub_ne_zero]
  exact fun e => p.2 (X_injective e)

local notation "K" => Localization.Away (disc R)

theorem algebraMap_injective : Function.Injective (algebraMap P K) :=
  IsLocalization.injective _ (powers_le_nonZeroDivisors_of_noZeroDivisors disc_ne_zero)

theorem map_powers_disc (σ : Equiv.Perm (Fin 5)) :
    (Submonoid.powers (disc R)).map (renameEquiv R σ).toRingEquiv.toMonoidHom
      = Submonoid.powers (disc R) := by
  rw [Submonoid.map_powers]
  congr 1
  exact rename_disc σ

variable (R) in
/-- A permutation of the five variables, extended to the localisation away from `D`. -/
noncomputable def permK (σ : Equiv.Perm (Fin 5)) : K ≃+* K :=
  IsLocalization.ringEquivOfRingEquiv K K (renameEquiv R σ).toRingEquiv (map_powers_disc σ)

@[simp] theorem permK_algebraMap (σ : Equiv.Perm (Fin 5)) (p : P) :
    permK R σ (algebraMap P K p) = algebraMap P K (rename σ p) := by
  simp [permK]

theorem permK_mul (σ τ : Equiv.Perm (Fin 5)) (g : K) :
    permK R σ (permK R τ g) = permK R (σ * τ) g := by
  have : ((permK R σ).toRingHom.comp (permK R τ).toRingHom) = (permK R (σ * τ)).toRingHom := by
    apply IsLocalization.ringHom_ext (Submonoid.powers (disc R))
    ext p <;> simp
  exact congrArg (fun φ : K →+* K => φ g) this

theorem permK_one (g : K) : permK R 1 g = g := by
  have : (permK R (1 : Equiv.Perm (Fin 5))).toRingHom = RingHom.id K := by
    apply IsLocalization.ringHom_ext (Submonoid.powers (disc R)); ext p <;> simp
  exact congrArg (fun φ : K →+* K => φ g) this

theorem permK_comp (σ τ ρ : Equiv.Perm (Fin 5)) (g : K) :
    permK R σ (permK R τ (permK R ρ g)) = permK R (σ * (τ * ρ)) g := by
  rw [permK_mul, permK_mul, mul_assoc]

theorem permK_C (σ : Equiv.Perm (Fin 5)) (r : R) :
    permK R σ (algebraMap P K (C r)) = algebraMap P K (C r) := by simp

variable (R) in
/-- `x_k` in the localisation. -/
noncomputable def xK (k : Fin 5) : K := algebraMap P K (X k)

theorem permK_xK (σ : Equiv.Perm (Fin 5)) (k : Fin 5) :
    permK R σ (xK R k) = xK R (σ k) := by rw [xK, permK_algebraMap, rename_X]; rfl

theorem sub_dvd_disc {k l : Fin 5} (h : k ≠ l) : (X k - X l : P) ∣ disc R := by
  unfold disc
  exact Finset.dvd_prod_of_mem (f := fun p : OffDiag => (X p.1.1 - X p.1.2 : P))
    (a := ⟨(k, l), h⟩) (Finset.mem_univ _)

theorem isUnit_disc : IsUnit (algebraMap P K (disc R)) :=
  IsLocalization.Away.algebraMap_isUnit (disc R)

theorem isUnit_xK_sub {k l : Fin 5} (h : k ≠ l) : IsUnit (xK R k - xK R l) := by
  have e : xK R k - xK R l = algebraMap P K (X k - X l) := by rw [xK, xK, map_sub]
  rw [e]
  exact isUnit_of_dvd_unit (map_dvd (algebraMap P K) (sub_dvd_disc h)) isUnit_disc

variable (R) in
/-- The inverse of `x_k - x_l` in the localisation (zero on the diagonal). -/
noncomputable def wK (k l : Fin 5) : K :=
  if h : k = l then 0 else ↑(isUnit_xK_sub (R := R) h).unit⁻¹

theorem xK_sub_mul_wK {k l : Fin 5} (h : k ≠ l) : (xK R k - xK R l) * wK R k l = 1 := by
  rw [wK, dif_neg h]; exact (isUnit_xK_sub h).mul_val_inv

theorem inv_unique {a u v : K} (hu : a * u = 1) (hv : a * v = 1) : u = v := by
  linear_combination v * hu - u * hv

theorem permK_wK (σ : Equiv.Perm (Fin 5)) {k l : Fin 5} (h : k ≠ l) :
    permK R σ (wK R k l) = wK R (σ k) (σ l) := by
  have h' : σ k ≠ σ l := σ.injective.ne h
  refine inv_unique (a := xK R (σ k) - xK R (σ l)) ?_ (xK_sub_mul_wK h')
  rw [← permK_xK, ← permK_xK, ← map_sub, ← map_mul, xK_sub_mul_wK h, map_one]

theorem wK_swap {k l : Fin 5} (h : k ≠ l) : wK R l k = -wK R k l := by
  refine inv_unique (a := xK R l - xK R k) (xK_sub_mul_wK (Ne.symm h)) ?_
  linear_combination (xK_sub_mul_wK (R := R) h)

/-- The simple transposition `s_i = (i, i+1)`, `i : Fin 4`. -/
def sTr (i : Fin 4) : Equiv.Perm (Fin 5) := Equiv.swap i.castSucc i.succ

theorem castSucc_ne_succ (i : Fin 4) : i.castSucc ≠ i.succ := (Fin.castSucc_lt_succ (i := i)).ne

theorem sTr_inv (i : Fin 4) (g : K) : permK R (sTr i) (permK R (sTr i) g) = g := by
  rw [permK_mul, sTr, Equiv.swap_mul_self, permK_one]

variable (Q : R)

/-- The Demazure–Lusztig operator `T_i = (Q - 1) π_i + s_i` on the localisation. -/
noncomputable def DL (i : Fin 4) (f : K) : K :=
  dl (algebraMap P K (C Q)) (permK R (sTr i)) (xK R i.castSucc) (xK R i.succ)
    (wK R i.castSucc i.succ) f

theorem DL_quadratic (i : Fin 4) (f : K) :
    DL Q i (DL Q i f) = (algebraMap P K (C Q) - 1) * DL Q i f + algebraMap P K (C Q) * f := by
  have hn := castSucc_ne_succ i
  have h1 : permK R (sTr i) (xK R i.castSucc) = xK R i.succ := by
    rw [permK_xK, sTr, Equiv.swap_apply_left]
  have h2 : permK R (sTr i) (xK R i.succ) = xK R i.castSucc := by
    rw [permK_xK, sTr, Equiv.swap_apply_right]
  have h3 : permK R (sTr i) (wK R i.castSucc i.succ) = -wK R i.castSucc i.succ := by
    rw [permK_wK _ hn, sTr, Equiv.swap_apply_left, Equiv.swap_apply_right, wK_swap hn]
  exact dl_quadratic _ _ _ _ _ (xK_sub_mul_wK hn) (permK_C _ _) h1 h2 h3 (sTr_inv i) f

theorem sTr_braid_perm : ∀ i : Fin 3,
    sTr i.castSucc * (sTr i.succ * sTr i.castSucc) = sTr i.succ * (sTr i.castSucc * sTr i.succ) := by
  decide

theorem sTr_far_perm : ∀ i j : Fin 4, i.val + 2 ≤ j.val → sTr i * sTr j = sTr j * sTr i := by
  decide

theorem sTr_braid_vals : ∀ i : Fin 3,
    sTr i.castSucc i.castSucc.castSucc = i.castSucc.succ ∧
    sTr i.castSucc i.castSucc.succ = i.castSucc.castSucc ∧
    sTr i.castSucc i.succ.succ = i.succ.succ ∧
    sTr i.succ i.castSucc.castSucc = i.castSucc.castSucc ∧
    sTr i.succ i.succ.castSucc = i.succ.succ ∧
    sTr i.succ i.succ.succ = i.succ.castSucc := by
  decide

theorem sTr_far_vals : ∀ i j : Fin 4, i.val + 2 ≤ j.val →
    sTr i j.castSucc = j.castSucc ∧ sTr i j.succ = j.succ ∧
    sTr j i.castSucc = i.castSucc ∧ sTr j i.succ = i.succ := by
  decide

/-- Braid relation `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}`. -/
theorem DL_braid (i : Fin 3) (f : K) :
    DL Q i.castSucc (DL Q i.succ (DL Q i.castSucc f))
      = DL Q i.succ (DL Q i.castSucc (DL Q i.succ f)) := by
  obtain ⟨v1, v2, v3, v4, v5, v6⟩ := sTr_braid_vals i
  have e1 : i.castSucc.succ = i.succ.castSucc := rfl
  have hb : ∀ g, permK R (sTr i.castSucc) (permK R (sTr i.succ) (permK R (sTr i.castSucc) g))
      = permK R (sTr i.succ) (permK R (sTr i.castSucc) (permK R (sTr i.succ) g)) := by
    intro g; rw [permK_comp, permK_comp, sTr_braid_perm]
  have n1 : i.castSucc.castSucc ≠ i.castSucc.succ := castSucc_ne_succ _
  have n2 : i.succ.castSucc ≠ i.succ.succ := castSucc_ne_succ _
  have n3 : i.castSucc.castSucc ≠ i.succ.succ := by
    intro h; have := congrArg Fin.val h; simp at this; omega
  rw [e1] at v1 v2 n1
  unfold DL
  rw [e1]
  exact dl_braid (algebraMap P K (C Q)) (permK R (sTr i.castSucc)) (permK R (sTr i.succ))
    (xK R i.castSucc.castSucc) (xK R i.succ.castSucc) (xK R i.succ.succ)
    (wK R i.castSucc.castSucc i.succ.castSucc) (wK R i.succ.castSucc i.succ.succ)
    (wK R i.castSucc.castSucc i.succ.succ)
    (xK_sub_mul_wK n1) (xK_sub_mul_wK n2) (xK_sub_mul_wK n3) (permK_C _ _) (permK_C _ _)
    (by rw [permK_xK, v1]) (by rw [permK_xK, v2]) (by rw [permK_xK, v3])
    (by rw [permK_xK, v4]) (by rw [permK_xK, v5]) (by rw [permK_xK, v6])
    (by rw [permK_wK _ n1, v1, v2, wK_swap n1])
    (by rw [permK_wK _ n2, v2, v3])
    (by rw [permK_wK _ n3, v1, v3])
    (by rw [permK_wK _ n1, v4, v5])
    (by rw [permK_wK _ n2, v5, v6, wK_swap n2])
    (by rw [permK_wK _ n3, v4, v6])
    (sTr_inv _) (sTr_inv _) hb f

/-- Far commutation `T_i T_j = T_j T_i` for `|i - j| ≥ 2`. -/
theorem DL_far_comm (i j : Fin 4) (h : i.val + 2 ≤ j.val) (f : K) :
    DL Q i (DL Q j f) = DL Q j (DL Q i f) := by
  obtain ⟨v1, v2, v3, v4⟩ := sTr_far_vals i j h
  have hsu : ∀ g, permK R (sTr i) (permK R (sTr j) g) = permK R (sTr j) (permK R (sTr i) g) := by
    intro g; rw [permK_mul, permK_mul, sTr_far_perm i j h]
  exact dl_far_comm (algebraMap P K (C Q)) (permK R (sTr i)) (permK R (sTr j))
    (xK R i.castSucc) (xK R i.succ) (xK R j.castSucc) (xK R j.succ) _ _
    (permK_C _ _) (permK_C _ _)
    (by rw [permK_xK, v1]) (by rw [permK_xK, v2])
    (by rw [permK_wK _ (castSucc_ne_succ j), v1, v2])
    (by rw [permK_xK, v3]) (by rw [permK_xK, v4])
    (by rw [permK_wK _ (castSucc_ne_succ i), v3, v4])
    hsu f

/-- `T_i` maps polynomials to polynomials. -/
theorem DL_poly (i : Fin 4) (f : P) : ∃ g : P, algebraMap P K g = DL Q i (algebraMap P K f) := by
  obtain ⟨h, hh⟩ := sub_dvd_sub_rename_swap (R := R) i.castSucc i.succ f
  refine ⟨(C Q - 1) * (X i.castSucc * h + rename (sTr i) f) + rename (sTr i) f, ?_⟩
  have hw := xK_sub_mul_wK (R := R) (castSucc_ne_succ i)
  have hK : algebraMap P K f - algebraMap P K (rename (sTr i) f)
      = (xK R i.castSucc - xK R i.succ) * algebraMap P K h := by
    simp only [xK, ← map_sub, ← map_mul]; exact congrArg _ hh
  unfold DL dl
  rw [permK_algebraMap]
  simp only [map_add, map_mul, map_sub, map_one]
  rw [← xK]
  linear_combination -(algebraMap P K (C Q) - 1) * xK R i.castSucc * wK R i.castSucc i.succ * hK
    - (algebraMap P K (C Q) - 1) * (xK R i.castSucc * algebraMap P K h
      + algebraMap P K (rename (sTr i) f)) * hw

theorem DL_esymm_mul (i : Fin 4) (k : ℕ) (a : K) :
    DL Q i (algebraMap P K (esymm (Fin 5) R k) * a)
      = algebraMap P K (esymm (Fin 5) R k) * DL Q i a := by
  unfold DL
  refine dl_mul_invariant _ _ _ _ _ _ ?_ a
  rw [permK_algebraMap, rename_esymm]

variable (R) in
/-- The ideal of the cone over Bring's curve: `e₁ = e₂ = e₃ = 0` in five variables. -/
noncomputable def bringIdeal : Ideal P :=
  Ideal.span {esymm (Fin 5) R 1, esymm (Fin 5) R 2, esymm (Fin 5) R 3}

/-- `T_i` preserves the Bring ideal. -/
theorem DL_bringIdeal (i : Fin 4) {f : P} (hf : f ∈ bringIdeal R) :
    ∃ g ∈ bringIdeal R, algebraMap P K g = DL Q i (algebraMap P K f) := by
  obtain ⟨a1, z, hz, rfl⟩ := Ideal.mem_span_insert.mp hf
  obtain ⟨a2, z', hz', rfl⟩ := Ideal.mem_span_insert.mp hz
  obtain ⟨a3, rfl⟩ := Ideal.mem_span_singleton'.mp hz'
  obtain ⟨g1, hg1⟩ := DL_poly Q i a1
  obtain ⟨g2, hg2⟩ := DL_poly Q i a2
  obtain ⟨g3, hg3⟩ := DL_poly Q i a3
  refine ⟨esymm (Fin 5) R 1 * g1 + (esymm (Fin 5) R 2 * g2 + esymm (Fin 5) R 3 * g3), ?_, ?_⟩
  · refine Ideal.add_mem _ (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp)))
      (Ideal.add_mem _ (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp)))
        (Ideal.mul_mem_right _ _ (Ideal.subset_span (by simp))))
  · have hadd : ∀ u v : K, DL Q i (u + v) = DL Q i u + DL Q i v := fun u v => dl_add _ _ _ _ _ u v
    simp only [map_add, map_mul, hadd]
    rw [mul_comm (algebraMap P K a1), mul_comm (algebraMap P K a2), mul_comm (algebraMap P K a3),
      DL_esymm_mul, DL_esymm_mul, DL_esymm_mul, hg1, hg2, hg3]

/-- The Demazure–Lusztig operator on polynomials. -/
noncomputable def T (i : Fin 4) (f : P) : P := (DL_poly Q i f).choose

theorem T_spec (i : Fin 4) (f : P) : algebraMap P K (T Q i f) = DL Q i (algebraMap P K f) :=
  (DL_poly Q i f).choose_spec

/-- Hecke quadratic relation `T_i² = (Q - 1) T_i + Q`. -/
theorem T_quadratic (i : Fin 4) (f : P) :
    T Q i (T Q i f) = (C Q - 1) * T Q i f + C Q * f := by
  apply algebraMap_injective
  rw [T_spec, T_spec, DL_quadratic, map_add, map_mul, map_mul, map_sub, map_one, T_spec]

/-- Braid relation `T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}`. -/
theorem T_braid (i : Fin 3) (f : P) :
    T Q i.castSucc (T Q i.succ (T Q i.castSucc f))
      = T Q i.succ (T Q i.castSucc (T Q i.succ f)) := by
  apply algebraMap_injective
  simp only [T_spec]; exact DL_braid Q i _

/-- Far commutation `T_i T_j = T_j T_i` for `|i - j| ≥ 2`. -/
theorem T_far_comm (i j : Fin 4) (h : i.val + 2 ≤ j.val) (f : P) :
    T Q i (T Q j f) = T Q j (T Q i f) := by
  apply algebraMap_injective
  simp only [T_spec]; exact DL_far_comm Q i j h _

theorem T_add (i : Fin 4) (f g : P) : T Q i (f + g) = T Q i f + T Q i g := by
  apply algebraMap_injective
  rw [T_spec, map_add, map_add, T_spec, T_spec]; exact dl_add _ _ _ _ _ _ _

/-- `T_i` commutes with multiplication by each elementary symmetric polynomial. -/
theorem T_esymm_mul (i : Fin 4) (k : ℕ) (f : P) :
    T Q i (esymm (Fin 5) R k * f) = esymm (Fin 5) R k * T Q i f := by
  apply algebraMap_injective
  rw [T_spec, map_mul, DL_esymm_mul, map_mul, T_spec]

/-- `T_i` preserves the ideal `(e₁, e₂, e₃)`, so `H₅(Q)` acts on the coordinate ring of the cone
over Bring's curve. -/
theorem T_bringIdeal (i : Fin 4) {f : P} (hf : f ∈ bringIdeal R) : T Q i f ∈ bringIdeal R := by
  obtain ⟨g, hg, hgf⟩ := DL_bringIdeal Q i hf
  have : T Q i f = g := algebraMap_injective (by rw [T_spec, hgf])
  rw [this]; exact hg

/-- At `Q = 1` the operator is the transposition `s_i`: the classical `S₅` action. -/
theorem T_classical (i : Fin 4) (f : P) : T 1 i f = rename (sTr i) f := by
  apply algebraMap_injective
  rw [T_spec, DL, map_one, map_one, dl_classical, permK_algebraMap]

end Bring

end QOU.BringsSurface.DemazureLusztig
