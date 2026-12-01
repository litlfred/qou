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
2. Gell-Mann–Nishijima charge readout `Q_EM = T_3 + Y / 2`, Kirchhoff generation neutrality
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

/-- **Abelian `Q_EM = T_3 + Y / 2` Cartan-line projection from `SU_q(2) × H_4(q)`
(`thm:qem-cartan-line-projection`).** -/
theorem qem_cartan_line_projection :
    (∀ (K : Type*) [Field K],
      (2 : K) ≠ 0 →
      Matrix.trace (weakT3Mat K) = 0 ∧
        weakT3Mat K * weakT3Mat K = (1 / 4 : K) • (1 : Matrix (Fin 2) (Fin 2) K)) ∧
    Fintype.card GenWeyl = 15 ∧
    (∀ {K : Type*} [Field K],
      (2 : K) ≠ 0 → (3 : K) ≠ 0 →
      (qemChannel SMChannel.nuL = (0 : K) ∧
       qemChannel SMChannel.eL  = (-1 : K) ∧
       qemChannel SMChannel.eR  = (-1 : K) ∧
       qemChannel SMChannel.uL  = (2 / 3 : K) ∧
       qemChannel SMChannel.dL  = -(1 / 3 : K) ∧
       qemChannel SMChannel.uR  = (2 / 3 : K) ∧
       qemChannel SMChannel.dR  = -(1 / 3 : K)) ∧
      (∑ f : GenWeyl, qemGen (K := K) f) = 0 ∧
      (∑ f : GenWeyl, t3Gen (K := K) f * hyperchargeGen f) = 0 ∧
      (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2 * hyperchargeGen f) = 0 ∧
      (∑ f : GenWeyl, f.channel.chiralitySign * (hyperchargeGen (K := K) f) ^ 3) = 0 ∧
      (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2) = 2 ∧
      (∑ f : GenWeyl, (qemGen (K := K) f) ^ 2) = 16 / 3 ∧
      (∑ f : GenWeyl, (t3Gen (K := K) f) ^ 2) /
        (∑ f : GenWeyl, (qemGen (K := K) f) ^ 2) = 3 / 8) ∧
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
    exact ⟨trace_weakT3Mat K, weakT3Mat_sq h2⟩
  · intro K _ h2 h3
    exact qem_values_and_anomaly_neutrality h2 h3
  · intro R m _ _ _ Q_ew X_c hXc
    exact qem_colour_blind_and_trace_orthogonal Q_ew X_c hXc
  · intro R A _ _ _ Q d12α α1 α2
    exact abelian_cartan_curvature_kills_commutator Q d12α α1 α2

end QOU.QuantumNetworks
