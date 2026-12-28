import BraidKnotOctonion.SU2PeterWeyl

/-!
# Orthogonality of the matrix coefficients of `SU(2)`, for every invariant mean

`H` is a mean on the coordinate algebra (`Mean`): linear, `H(1) = 1`, and invariant under left translation. For matrices
`u` of `V(n)` that are unitary, `H(conj u_{ij} · v_{kl}) = δ δ_{ik} δ_{jl} / (n + 1)` (`orth_ne`, `orth_same`). The matrix of
these numbers commutes with the group, so Schur's lemma makes it zero or a scalar, and unitarity gives the trace. It follows that
the coefficients form a basis of the coordinate algebra (`exists_basis`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SU2PeterWeyl

variable {G : Type*} [Group G] (q : G →* SL2 ℂ)

/-- **An invariant mean on the coordinate algebra.** -/
structure Mean (H : (G → ℂ) → ℂ) : Prop where
  add : ∀ f ∈ coord q, ∀ g ∈ coord q, H (f + g) = H f + H g
  smul : ∀ (c : ℂ), ∀ f ∈ coord q, H (c • f) = c * H f
  one : H 1 = 1
  left : ∀ (g : G), ∀ f ∈ coord q, H (fun x => f (g * x)) = H f

/-- A form of `V(n)` in which the group acts by unitary matrices. -/
def IsUnitaryForm (n : ℕ) (P : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ)) : Prop :=
  ∀ (g : G) (v w : Fin (n + 1) → ℂ),
    ∑ i, star (P (SL2.repV n (q g) v) i) * P (SL2.repV n (q g) w) i = ∑ i, star (P v i) * P w i

/-- The matrix coefficient `u_{ij}` of `V(n)` in the basis given by `P`. -/
noncomputable def mc {n : ℕ} (P : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ)) (i j : Fin (n + 1)) (g : G) : ℂ :=
  P (SL2.repV n (q g) (P.symm (Pi.single j 1))) i

variable {q}

theorem Mean.sum {H : (G → ℂ) → ℂ} (h : Mean q H) {ι : Type*} (s : Finset ι) (f : ι → G → ℂ) (hf : ∀ i ∈ s, f i ∈ coord q) :
    H (∑ i ∈ s, f i) = ∑ i ∈ s, H (f i) := by
  induction s using Finset.cons_induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.sum_empty]
    have := h.smul 0 1 (one_mem _)
    rwa [zero_smul, zero_mul] at this
  | cons a s ha ih =>
    rw [Finset.sum_cons, Finset.sum_cons, h.add _ (hf a (Finset.mem_cons_self _ _)) _
      (sum_mem fun i hi => hf i (Finset.mem_cons_of_mem hi)), ih fun i hi => hf i (Finset.mem_cons_of_mem hi)]

section

variable {n m : ℕ} {P : (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ)} {Q : (Fin (m + 1) → ℂ) ≃ₗ[ℂ] (Fin (m + 1) → ℂ)}

theorem apply_eq_sum (g : G) (v : Fin (n + 1) → ℂ) (i : Fin (n + 1)) :
    P (SL2.repV n (q g) (P.symm v)) i = ∑ j, v j * mc q P i j g := by
  have h : v = ∑ j, v j • (Pi.single j 1 : Fin (n + 1) → ℂ) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [h]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mc]

theorem mc_mul (g x : G) (i j : Fin (n + 1)) : mc q P i j (g * x) = ∑ k, mc q P i k g * mc q P k j x := by
  have h := apply_eq_sum (q := q) (P := P) g (P (SL2.repV n (q x) (P.symm (Pi.single j 1)))) i
  rw [LinearEquiv.symm_apply_apply] at h
  rw [mc, map_mul, map_mul, Module.End.mul_apply, h]
  exact Finset.sum_congr rfl fun k _ => mul_comm _ _

theorem unit_sum (hP : IsUnitaryForm q n P) (g : G) (i j : Fin (n + 1)) :
    ∑ k, star (mc q P k i g) * mc q P k j g = if i = j then 1 else 0 := by
  have h := hP g (P.symm (Pi.single i 1)) (P.symm (Pi.single j 1))
  refine h.trans ?_
  simp only [LinearEquiv.apply_symm_apply, Pi.single_apply]
  rw [Finset.sum_eq_single i (fun k _ hk => by simp [hk]) (by simp)]
  simp

variable (hq : ∀ g, q g ∈ SL2.unitary ℂ)
include hq

theorem mc_mem_fil (i j : Fin (n + 1)) : mc q P i j ∈ fil q n := by
  let w : Fin (n + 1) → ℂ := fun k => P (Pi.single k 1) i
  have e : mc q P i j = ∑ k, w k • fun g => SL2.repV n (q g) (P.symm (Pi.single j 1)) k := by
    funext g
    have h : ∀ v : Fin (n + 1) → ℂ, P v i = ∑ k, w k * v k := fun v => by
      have h : v = ∑ k, v k • (Pi.single k 1 : Fin (n + 1) → ℂ) := by
        funext k; simp [Finset.sum_apply, Pi.single_apply]
      conv_lhs => rw [h]
      simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, w, mul_comm]
    rw [Finset.sum_apply]
    exact h _
  rw [e]
  exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (repV_mem q hq n _ k)

theorem mc_mem (i j : Fin (n + 1)) : mc q P i j ∈ coord q := fil_le q n (mc_mem_fil hq i j)

variable {H : (G → ℂ) → ℂ} (h : Mean q H)
include h

/-- The averaged matrix commutes with the group. -/
theorem average (hP : IsUnitaryForm q n P) (g : G) (j : Fin (n + 1)) (l k : Fin (m + 1)) (i : Fin (n + 1)) :
    ∑ p, H (star (mc q P p j) * mc q Q k l) * mc q P p i g = ∑ p, mc q Q k p g * H (star (mc q P i j) * mc q Q p l) := by
  have hm : ∀ p r, star (mc q P p j) * mc q Q r l ∈ coord q := fun p r =>
    mul_mem (star_mem q (mc_mem hq p j)) (mc_mem hq r l)
  have e1 : ∀ p, H (star (mc q P p j) * mc q Q k l) * mc q P p i g =
      H (mc q P p i g • fun x => (star (mc q P p j) * mc q Q k l) (g * x)) := fun p => by
    have h1 : (fun x => (star (mc q P p j) * mc q Q k l) (g * x)) ∈ coord q := by
      have : (fun x => (star (mc q P p j) * mc q Q k l) (g * x)) =
          star (∑ r, mc q P p r g • mc q P r j) * ∑ r, mc q Q k r g • mc q Q r l := by
        funext x
        simp only [Pi.mul_apply, Pi.star_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mc_mul]
      rw [this]
      exact mul_mem (star_mem q (sum_mem fun r _ => Subalgebra.smul_mem _ (mc_mem hq r j) _))
        (sum_mem fun r _ => Subalgebra.smul_mem _ (mc_mem hq r l) _)
    rw [h.smul _ _ h1, h.left g _ (hm p k), mul_comm]
  have hmem : ∀ p, (mc q P p i g • fun x => (star (mc q P p j) * mc q Q k l) (g * x)) ∈ coord q := fun p => by
    have : (mc q P p i g • fun x => (star (mc q P p j) * mc q Q k l) (g * x)) =
        mc q P p i g • (star (∑ r, mc q P p r g • mc q P r j) * ∑ r, mc q Q k r g • mc q Q r l) := by
      funext x
      simp only [Pi.mul_apply, Pi.star_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mc_mul]
    rw [this]
    exact Subalgebra.smul_mem _ (mul_mem (star_mem q (sum_mem fun r _ => Subalgebra.smul_mem _ (mc_mem hq r j) _))
      (sum_mem fun r _ => Subalgebra.smul_mem _ (mc_mem hq r l) _)) _
  rw [Finset.sum_congr rfl fun p _ => e1 p, ← h.sum _ _ fun p _ => hmem p]
  rw [Finset.sum_congr rfl fun p _ => (h.smul (mc q Q k p g) _ (hm i p)).symm,
    ← h.sum _ _ fun p _ => Subalgebra.smul_mem _ (hm i p) _]
  congr 1
  funext x
  simp only [Finset.sum_apply, Pi.smul_apply, Pi.mul_apply, Pi.star_apply, smul_eq_mul, mc_mul g x k l]
  have e2 : ∀ p, mc q P p i g * (star (mc q P p j (g * x)) * ∑ r, mc q Q k r g * mc q Q r l x) =
      (∑ r, star (mc q P r j x) * (star (mc q P p r g) * mc q P p i g)) * ∑ r, mc q Q k r g * mc q Q r l x := fun p => by
    refine (mul_assoc _ _ _).symm.trans (congrArg (· * ∑ r, mc q Q k r g * mc q Q r l x) ?_)
    rw [mc_mul g x p j, star_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun r _ => by rw [star_mul']; ring
  rw [Finset.sum_congr rfl fun p _ => e2 p, ← Finset.sum_mul, Finset.sum_comm]
  have e3 : ∑ r, ∑ p, star (mc q P r j x) * (star (mc q P p r g) * mc q P p i g) = star (mc q P i j x) := by
    rw [Finset.sum_congr rfl fun r _ => by rw [← Finset.mul_sum, unit_sum hP g r i]]
    simp
  rw [e3, Finset.mul_sum]
  exact Finset.sum_congr rfl fun r _ => by ring

variable (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u)
include hs

/-- The averaged matrix as an intertwiner of `V(n)` and `V(m)`. -/
theorem schur (hP : IsUnitaryForm q n P) (j : Fin (n + 1)) (l : Fin (m + 1)) :
    (m ≠ n → ∀ k i, H (star (mc q P i j) * mc q Q k l) = 0) ∧
    (∀ e : n = m, ∃ T : (Fin (n + 1) → ℂ) →ₗ[ℂ] (Fin (m + 1) → ℂ), (∀ v k, Q (T v) k =
      ∑ p, P v p * H (star (mc q P p j) * mc q Q k l)) ∧ ∃ c : ℂ, ∀ x i, T x (Fin.cast (by rw [e]) i) = c * x i) := by
  let M : (Fin (n + 1) → ℂ) →ₗ[ℂ] (Fin (m + 1) → ℂ) :=
    LinearMap.pi fun k => ∑ p, H (star (mc q P p j) * mc q Q k l) • LinearMap.proj p
  have hM : ∀ v k, M v k = ∑ p, v p * H (star (mc q P p j) * mc q Q k l) := fun v k => by
    simp [M, LinearMap.sum_apply, mul_comm]
  let T : (Fin (n + 1) → ℂ) →ₗ[ℂ] (Fin (m + 1) → ℂ) := Q.symm.toLinearMap ∘ₗ M ∘ₗ P.toLinearMap
  have hT1 : ∀ v, Q (T v) = M (P v) := fun v => Q.apply_symm_apply _
  have hT : ∀ u ∈ SL2.unitary ℂ, ∀ x, T (SL2.repV n u x) = SL2.repV m u (T x) := by
    intro u hu x
    obtain ⟨g, rfl⟩ := hs u hu
    refine Q.injective ?_
    rw [hT1]
    funext k
    have e1 : ∀ p, P (SL2.repV n (q g) x) p = ∑ r, P x r * mc q P p r g := fun p => by
      rw [← apply_eq_sum, LinearEquiv.symm_apply_apply]
    have e2 : Q (SL2.repV m (q g) (T x)) k = ∑ r, Q (T x) r * mc q Q k r g := by
      rw [← apply_eq_sum, LinearEquiv.symm_apply_apply]
    rw [e2, hM, Finset.sum_congr rfl fun p _ => by rw [e1, Finset.sum_mul], Finset.sum_comm]
    simp only [hT1, hM, Finset.sum_mul]
    rw [Finset.sum_comm (s := Finset.univ (α := Fin (m + 1)))]
    refine Finset.sum_congr rfl fun r _ => ?_
    have := average hq h (Q := Q) hP g j l k r
    calc _ = P x r * ∑ p, H (star (mc q P p j) * mc q Q k l) * mc q P p r g := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun p _ => by ring
      _ = _ := by rw [this, Finset.mul_sum]; exact Finset.sum_congr rfl fun p _ => by ring
  have hS := MathlibExt.ChernCharacterDimension.su2_schur n m T hT
  refine ⟨fun hne k i => ?_, fun e => ⟨T, fun v k => by rw [hT1, hM], hS.2 e⟩⟩
  have h0 := hT1 (P.symm (Pi.single i 1))
  rw [hS.1 (Ne.symm hne), LinearMap.zero_apply, map_zero, LinearEquiv.apply_symm_apply] at h0
  have h1 := congrFun h0 k
  rw [hM, Finset.sum_eq_single i (fun p _ hp => by simp [hp]) (by simp)] at h1
  simpa using h1.symm

/-- **Coefficients of different representations are orthogonal.** -/
theorem orth_ne (hP : IsUnitaryForm q n P) (hne : m ≠ n) (i j : Fin (n + 1)) (k l : Fin (m + 1)) :
    H (star (mc q P i j) * mc q Q k l) = 0 := (schur hq h hs hP j l).1 hne k i

/-- **Coefficients of the same representation.** -/
theorem orth_same (hP : IsUnitaryForm q n P) (i j k l : Fin (n + 1)) :
    H (star (mc q P i j) * mc q P k l) = if i = k ∧ j = l then ((n : ℂ) + 1)⁻¹ else 0 := by
  obtain ⟨T, hT, c, hc⟩ := (schur hq h hs (Q := P) hP j l).2 rfl
  have hc' : ∀ x, T x = c • x := fun x => funext fun i => hc x i
  have key : ∀ i k, H (star (mc q P i j) * mc q P k l) = if i = k then c else 0 := fun i k => by
    have h0 := hT (P.symm (Pi.single i 1)) k
    rw [hc', map_smul, LinearEquiv.apply_symm_apply, Finset.sum_eq_single i (fun p _ hp => by simp [hp]) (by simp)] at h0
    simpa [Pi.single_apply, eq_comm] using h0.symm
  have tr : (if j = l then (1 : ℂ) else 0) = ((n : ℂ) + 1) * c := by
    have h1 : H (∑ k, star (mc q P k j) * mc q P k l) = ∑ k : Fin (n + 1), c := by
      rw [h.sum _ _ fun k _ => mul_mem (star_mem q (mc_mem hq k j)) (mc_mem hq k l)]
      exact Finset.sum_congr rfl fun k _ => by rw [key, if_pos rfl]
    have h2 : (∑ k, star (mc q P k j) * mc q P k l) = (if j = l then (1 : ℂ) else 0) • (1 : G → ℂ) := by
      funext g
      rw [Finset.sum_apply]
      refine (unit_sum hP g j l).trans ?_
      simp
    rw [h2, h.smul _ _ (one_mem _), h.one, mul_one, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
    rw [h1]; push_cast; ring
  have hn : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  rw [key]
  by_cases h1 : i = k <;> by_cases h2 : j = l
  · rw [if_pos h1, if_pos ⟨h1, h2⟩]
    rw [if_pos h2] at tr
    exact eq_inv_of_mul_eq_one_right tr.symm
  · rw [if_pos h1, if_neg fun h => h2 h.2]
    rw [if_neg h2] at tr
    exact (mul_eq_zero.1 tr.symm).resolve_left hn
  · rw [if_neg h1, if_neg fun h => h1 h.1]
  · rw [if_neg h1, if_neg fun h => h1 h.1]

end

/-! ### The basis -/

variable (P : ∀ n : ℕ, (Fin (n + 1) → ℂ) ≃ₗ[ℂ] (Fin (n + 1) → ℂ))

variable (q) in
/-- The matrix coefficient with label `(n, i, j)`. -/
noncomputable def cf (x : Idx) : G → ℂ := mc q (P x.1) x.2.1 x.2.2

variable (hq : ∀ g, q g ∈ SL2.unitary ℂ) (hs : ∀ u ∈ SL2.unitary ℂ, ∃ g, q g = u) (hP : ∀ n, IsUnitaryForm q n (P n))
  {H : (G → ℂ) → ℂ} (h : Mean q H)
include hq hs hP h

/-- **Orthogonality.** -/
theorem orth (x y : Idx) : H (star (cf q P x) * cf q P y) = if x = y then ((x.1 : ℂ) + 1)⁻¹ else 0 := by
  obtain ⟨n, i, j⟩ := x
  obtain ⟨m, k, l⟩ := y
  by_cases e : m = n
  · subst e
    rw [cf, cf, orth_same hq h hs (hP _)]
    simp [Sigma.mk.injEq, Prod.ext_iff]
  · rw [cf, cf, orth_ne hq h hs (hP _) e, if_neg]
    rintro ⟨⟩
    exact e rfl

theorem linearIndependent_cf : LinearIndependent ℂ (cf q P) := by
  rw [linearIndependent_iff']
  intro s g hg x hx
  have h1 : H (star (cf q P x) * ∑ y ∈ s, g y • cf q P y) = ∑ y ∈ s, g y * H (star (cf q P x) * cf q P y) := by
    rw [Finset.mul_sum, h.sum _ _ fun y _ => ?_]
    · refine Finset.sum_congr rfl fun y _ => ?_
      rw [mul_smul_comm, h.smul (g y) (star (cf q P x) * cf q P y) (mul_mem (star_mem q (mc_mem hq _ _)) (mc_mem hq _ _))]
    · exact mul_mem (star_mem q (mc_mem hq _ _)) (Subalgebra.smul_mem _ (mc_mem hq _ _) _)
  have h0 : H 0 = 0 := by
    have := h.smul 0 1 (one_mem _)
    rwa [zero_smul, zero_mul] at this
  rw [hg, mul_zero, h0, Finset.sum_eq_single x (fun y _ hy => by rw [orth P hq hs hP h, if_neg (Ne.symm hy), mul_zero])
    (fun hx' => absurd hx hx'), orth P hq hs hP h, if_pos rfl] at h1
  exact (mul_eq_zero.1 h1.symm).resolve_right (inv_ne_zero (by exact_mod_cast Nat.succ_ne_zero x.1))

theorem span_cf (N : ℕ) : Submodule.span ℂ (Set.range fun x : upTo N => cf q P x) = fil q N := by
  obtain ⟨f1, f2⟩ := finrank_fil q hq N
  have li : LinearIndependent ℂ fun x : upTo N => cf q P x :=
    (linearIndependent_cf P hq hs hP h).comp _ Subtype.val_injective
  refine Submodule.eq_of_le_of_finrank_le (Submodule.span_le.2 ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact fil_mono q (mem_upTo.1 x.2) (mc_mem_fil hq _ _)
  · rw [finrank_span_eq_card li, Fintype.card_coe]; exact f2

/-- **Peter–Weyl: the matrix coefficients are a basis of the coordinate algebra.** -/
theorem exists_basis : ∃ b : Module.Basis Idx ℂ (coord q), ∀ x, (b x : G → ℂ) = cf q P x := by
  let v : Idx → coord q := fun x => ⟨cf q P x, mc_mem hq _ _⟩
  have li : LinearIndependent ℂ v :=
    LinearIndependent.of_comp (coord q).val.toLinearMap (linearIndependent_cf P hq hs hP h)
  refine ⟨Module.Basis.mk li ?_, fun x => by rw [Module.Basis.mk_apply]⟩
  rintro ⟨f, hf⟩ -
  obtain ⟨N, hN⟩ := mem_fil q hf
  rw [← span_cf P hq hs hP h] at hN
  have h1 : f ∈ (Submodule.span ℂ (Set.range v)).map (coord q).val.toLinearMap := by
    rw [Submodule.map_span]
    refine Submodule.span_mono ?_ hN
    rintro _ ⟨x, rfl⟩
    exact ⟨v x, ⟨x, rfl⟩, rfl⟩
  obtain ⟨y, hy, e⟩ := h1
  rwa [show (⟨f, hf⟩ : coord q) = y from Subtype.ext e.symm]

end QOU.BraidKnot.SU2PeterWeyl
