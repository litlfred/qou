/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.Electrical.CartanMaxwellContinuumLimit
/-!
# Content-Block Formalisation: `thm:qem-cartan-line-projection`

Packages the four statements of `thm:qem-cartan-line-projection` from
`MathlibExt.Electrical.CartanMaxwellContinuumLimit` over arbitrary commutative rings and fields of
characteristic `≠ 2, 3`:
1. `T_3` trace-zero and `T_3² = (1/4) I_2` on the 2D doublet carrier `K²`;
2. Gell-Mann–Nishijima charge readout `Q_EM = T_3 + Y`, Kirchhoff generation neutrality
   `Tr_gen(Q_EM) = 0`, Cartan orthogonality `Tr_gen(T_3 Y) = 0`, chiral anomaly cancellation, and
   `Tr_gen(T_3²) / Tr_gen(Q_EM²) = 3 / 8`;
3. Exact colour commutation `[Q_EW ⊗ I_3, I_EW ⊗ X_c] = 0` and vanishing photon–gluon trace mixing
   `tr((Q_EW ⊗ I_3)(I_EW ⊗ X_c)) = 0` for every `X_c ∈ sl_3(R)`;
4. Exact vanishing of the non-abelian self-interaction commutator `[A_{1,EM}, A_{2,EM}] = 0` and
   linearity of the projected curvature `F_EM = dA_EM`.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open MathlibExt.Electrical

/-- **Abelian `Q_EM = T_3 + Y` Cartan-line projection from `SU_q(2) × H_4(q)`
(`thm:qem-cartan-line-projection`).** -/
theorem qem_cartan_line_projection :
    (∀ (K : Type*) [Field K] (h2 : (2 : K) ≠ 0),
      Matrix.trace (weakT3Mat (Units.mk0 2 h2)) = 0 ∧
        weakT3Mat (Units.mk0 2 h2) * weakT3Mat (Units.mk0 2 h2) =
          (1 / 4 : K) • (1 : Matrix (Fin 2) (Fin 2) K)) ∧
    Fintype.card GenWeyl = 15 ∧
    (∀ {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0),
      (qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.nuL = (0 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.eL  = (-1 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.eR  = (-1 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.uL  = (2 / 3 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.dL  = -(1 / 3 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.uR  = (2 / 3 : K) ∧
       qemChannel (Units.mk0 2 h2) (Units.mk0 3 h3) SMChannel.dR  = -(1 / 3 : K)) ∧
      (∑ f : GenWeyl, qemGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) = 0 ∧
      (∑ f : GenWeyl, t3Gen (Units.mk0 2 h2) f *
        hyperchargeGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) = 0 ∧
      (∑ f : GenWeyl, (t3Gen (Units.mk0 2 h2) f) ^ 2 *
        hyperchargeGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) = 0 ∧
      (∑ f : GenWeyl, f.channel.chiralitySign *
        (hyperchargeGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) ^ 3) = 0 ∧
      (∑ f : GenWeyl, (t3Gen (Units.mk0 2 h2) f) ^ 2) = 2 ∧
      (∑ f : GenWeyl, (qemGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) ^ 2) = 16 / 3 ∧
      (∑ f : GenWeyl, (t3Gen (Units.mk0 2 h2) f) ^ 2) /
        (∑ f : GenWeyl, (qemGen (Units.mk0 2 h2) (Units.mk0 3 h3) f) ^ 2) = 3 / 8) ∧
    (∀ {R m : Type*} [CommRing R] [Fintype m] [DecidableEq m]
       (Q_ew : Matrix m m R) (X_c : Matrix (Fin 3) (Fin 3) R),
      Matrix.trace X_c = 0 →
      ewTensorId Q_ew * idTensorColour X_c - idTensorColour X_c * ewTensorId Q_ew = 0 ∧
        Matrix.trace (ewTensorId Q_ew * idTensorColour X_c) = 0) ∧
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
       (Q : A) (d12α α1 α2 : R),
      (α1 • Q) * (α2 • Q) - (α2 • Q) * (α1 • Q) = 0 ∧
        nonabelianCurvature (d12α • Q) (α1 • Q) (α2 • Q) = d12α • Q) := by
  refine ⟨?_, card_genWeyl, ?_, ?_, ?_⟩
  · intro K _ h2
    obtain ⟨hsq, hquarter⟩ := weakT3Mat_sq (Units.mk0 (2 : K) h2) rfl
    have h4 : (4 : K) ≠ 0 := left_ne_zero_of_mul_eq_one hquarter
    exact ⟨trace_weakT3Mat _, by rw [hsq, eq_div_of_mul_eq h4 ((mul_comm _ _).trans hquarter)]⟩
  · intro K _ h2 h3
    obtain ⟨⟨v1, v2, v3, v4, v5, v6, v7⟩, s1, s2, s3, s4, s5, s6, -⟩ :=
      qem_values_and_anomaly_neutrality (Units.mk0 (2 : K) h2) (Units.mk0 (3 : K) h3) rfl rfl
    have e : (((Units.mk0 (3 : K) h3)⁻¹ : Kˣ) : K) = 1 / 3 := by
      rw [Units.val_inv_eq_inv_val, Units.val_mk0, one_div]
    rw [e] at v4 v5 v6 v7 s6
    rw [mul_one_div] at v4 v6 s6
    have h16 : (16 : K) ≠ 0 := by
      have h : (16 : K) = 2 ^ 4 := by norm_num
      rw [h]; exact pow_ne_zero 4 h2
    have h8 : (8 : K) ≠ 0 := by
      have h : (8 : K) = 2 ^ 3 := by norm_num
      rw [h]; exact pow_ne_zero 3 h2
    refine ⟨⟨v1, v2, v3, v4, v5, v6, v7⟩, s1, s2, s3, s4, s5, s6, ?_⟩
    rw [s5, s6, div_div_eq_mul_div, div_eq_div_iff h16 h8]
    norm_num
  · intro R m _ _ _ Q_ew X_c hXc
    exact qem_colour_blind_and_trace_orthogonal Q_ew X_c hXc
  · intro R A _ _ _ Q d12α α1 α2
    exact abelian_cartan_curvature_kills_commutator Q d12α α1 α2

end QOU.QuantumNetworks
