import QOU.Nuclear.DecayConjectures
import QOU.BraidsAndKnots.NucleonWeightSpaceSecondOrder

/-!
# What conjecture C1 actually asks for: the pivotal trace of the isospin commutator

Bean `qou-1j51` (gap: flavour p vs n rests on C1 with no instance); bean `qou-99qc` stays open.

`DecayConjectures.DecayFunctionalIsWeightTrace` (C1) says that the β-decay functional is
`ε(M_p, M_n) = ε_n(M_n) − ε_p(M_p)`, with `ε_p = q·tr_{W_p}/[2]³`, `ε_n = q⁻¹·tr_{W_n}/[2]³`.
This file does not prove C1. It does three things, each over a generic commutative ring (`q⁻¹`
and `x / y` read as `Ring.inverse q` and `x * Ring.inverse y`).

## 1. C1 is equivalent to one named insertion (Reading made exact)

With the coproduct `Δ(E) = E⊗K + 1⊗E`, `Δ(F) = F⊗1 + K⁻¹⊗F` (the one commuting with `Ř`),
the isospin commutator `[E, F] = (K − K⁻¹)/(q − q⁻¹)` acts by `+1` on `W_p` and `−1` on `W_n`
(`NucleonWeightSpaceSecondOrder.EFp_eq`, `FEn_eq`, which use the corpus's own `EF`, `FE`
matrices in the bases of `NucleonWeightSpaceTraces`). Define

  `epsIso(M_p, M_n) := −(Tr(K^{⊗3}[E,F] M_p)|_{W_p} + Tr(K^{⊗3}[E,F] M_n)|_{W_n}) / [2]³`,

the pivotal (convention-D) trace over the nucleon charge sector `W_p ⊕ W_n` with `[E, F]`
inserted. `epsIso_isWeightTrace` proves that `epsIso` satisfies the defining equation of C1
for every pair `(M_p, M_n)`, and `isWeightTrace_iff_eq_epsIso` proves C1 holds **iff** the decay
functional is `epsIso`. The open step
is now one sentence: the weak vertex enters the trace as the commutator of the isospin raising
and lowering currents. That identification is not proved here.

## 2. On the γγ elements the elements carry no flavour (Derived)

For every photon pair `Γ = γ(φ)γ(ψ)` (four-term photon, all six weights free) the plain
traces agree (`DecayConjectures.photonPair_trace_n_eq_p`). Hence every functional linear in
the two weight-space traces, `a·tr Γ_n − b·tr Γ_p`, equals `(a − b)·tr Γ_p`
(`linearSplit_photonPair`). In particular the C1 value is `−h·tr Γ_p/[2]³`, `h = q − q⁻¹`
(`epsIso_photonPair`), and on `V³` it is `−h·tr V³/[2]³` (`epsFlavourV3_eq_neg_h_trace`).
All the flavour content of the scored `ε` is the single factor `−h/[2]³`.

## 3. Scope-(b) negatives: each ingredient alone gives zero

* Without the `K`-twist, the `[E, F]` insertion vanishes on every photon pair
  (`untwisted_commutator_photonPair_eq_zero`). Invariant: `photonPair_trace_n_eq_p`.
* Without the sign carried by `[E, F]` — any coefficients symmetric under `p ↔ n` — the
  split vanishes on every photon pair (`symmetric_split_photonPair_eq_zero`). Same invariant.
* Reversing the doublet's orientation (`u ↔ d`, i.e. `K ↔ K⁻¹`) flips the sign of the value
  on every photon pair and leaves `|ε|` unchanged (`orientation_swap_photonPair`). So the
  orientation bit is not an input to `Q_β`.

No numerical value enters. No `sorry`, no axiom, no `ℝ`.

-- Ref: [leitner2026] docs/audits/2026-12-04-gg-gap-flavour-c1.md
-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247 (U_q(gl(N)) and Hecke duality)
-- Ref: [reshetikhin-turaev1990] Commun. Math. Phys. 127 (1990) (pivotal quantum trace)
-/

noncomputable section

namespace QOU.QBeta.FlavourDecayIsospinCommutator

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.BraidsAndKnots.NucleonWeightSpaceSecondOrder
open QOU.QBeta.FlavourWeightSplit
open QOU.QBeta.DecayConjectures

variable {R : Type*} [CommRing R]

/-- The four-term photon pair `γ(φ)γ(ψ)` on the proton weight space `W_p`. -/
def photonPairP (q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) : Matrix (Fin 3) (Fin 3) R :=
  (1 + φ₀ • A₁ q + φ₁ • A₂ q + φ₀₁ • (A₁ q * A₂Inv q)) *
    (1 + ψ₀ • A₁ q + ψ₁ • A₂ q + ψ₀₁ • (A₁ q * A₂Inv q))

/-- The same photon pair on the neutron weight space `W_n`. -/
def photonPairN (q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) : Matrix (Fin 3) (Fin 3) R :=
  (1 + φ₀ • B₁ q + φ₁ • B₂ q + φ₀₁ • (B₁ q * B₂Inv q)) *
    (1 + ψ₀ • B₁ q + ψ₁ • B₂ q + ψ₀₁ • (B₁ q * B₂Inv q))

/-- The plain trace of a photon pair is the same on both nucleons (the ring form of
`DecayConjectures.photonPair_trace_n_eq_p`, `q` a unit). -/
theorem trace_photonPairN_eq_P (q : R) (hq : IsUnit q) (φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    trace (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) = trace (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [photonPairN, photonPairP, B₁, B₂, A₁, A₂, B₂Inv, A₂Inv]
  simp [Matrix.trace, Fin.sum_univ_three, Matrix.mul_apply, Matrix.add_apply,
    Matrix.one_apply]
  · linear_combination (-(q - Ring.inverse q)*(2*q*φ₀₁*ψ₀₁ + φ₁*ψ₀₁
      + ψ₁*φ₀₁ - φ₀*ψ₀₁ - φ₀₁*ψ₀ - 2*φ₀₁*ψ₀₁*Ring.inverse q)) * e

/-! ## 1. The isospin-commutator pivotal trace satisfies the C1 equation -/

/-- Pivotal trace over the nucleon charge sector `W_p ⊕ W_n` with the isospin commutator
`[E, F] = EF − FE` inserted, with the overall sign of a decay `n → p` and the convention-D
normalisation `[2]³`. -/
noncomputable def epsIso (q : R) (Mp Mn : Matrix (Fin 3) (Fin 3) R) : R :=
  -(trace (Kp q * (EFp q - FEp q) * Mp) + trace (Kn q * (EFn q - FEn q) * Mn)) *
    Ring.inverse (qd2 q ^ 3)

/-- `[E, F] = 1` on `W_p` and `= −1` on `W_n`, in the corpus matrices. -/
theorem commutator_p (q : R) : EFp q - FEp q = 1 := by
  rw [EFp_eq]; abel

theorem commutator_n (q : R) : EFn q - FEn q = -1 := by
  rw [FEn_eq]; abel

/-- **`epsIso` satisfies the defining equation of C1 for every pair of elements.** -/
theorem epsIso_eq_weight_trace (q : R) (Mp Mn : Matrix (Fin 3) (Fin 3) R) :
    epsIso q Mp Mn = epsN q Mn - epsP q Mp := by
  unfold epsIso epsN epsP
  rw [commutator_p, commutator_n]
  simp only [Kp, Kn, Matrix.mul_one, Matrix.mul_neg, Matrix.neg_mul, Matrix.smul_mul,
    Matrix.one_mul, trace_neg, trace_smul, smul_eq_mul]
  ring

/-- **C1 for the isospin-commutator trace** (a theorem, deliberately not a global `instance`):
the class is inhabited by `epsIso`. So C1 is equivalent to the identification
"decay functional = `epsIso`", and that identification is what remains open. -/
theorem epsIso_isWeightTrace (q : R) : DecayFunctionalIsWeightTrace q (epsIso q) :=
  ⟨epsIso_eq_weight_trace q⟩

/-- **C1 is exactly the identification of the decay functional with `epsIso`.** -/
theorem isWeightTrace_iff_eq_epsIso (q : R)
    (ε : Matrix (Fin 3) (Fin 3) R → Matrix (Fin 3) (Fin 3) R → R) :
    DecayFunctionalIsWeightTrace q ε ↔ ε = epsIso q := by
  constructor
  · intro h
    funext Mp Mn
    rw [h.eq_weight_trace, epsIso_eq_weight_trace]
  · rintro rfl
    exact epsIso_isWeightTrace q

/-! ## 2. On photon pairs only one scalar of flavour survives -/

/-- Any functional linear in the two weight-space traces is `(a − b)·tr Γ_p` on a photon
pair: the elements carry no flavour, only the coefficients do. -/
theorem linearSplit_photonPair (q : R) (hq : IsUnit q) (a b φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    a * trace (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) - b * trace (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) =
      (a - b) * trace (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) := by
  rw [trace_photonPairN_eq_P q hq]; ring

/-- **The C1 value on every photon pair is `−h·tr Γ_p / [2]³`.** -/
theorem epsIso_photonPair (q : R) (hq : IsUnit q) (φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    epsIso q (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) =
      -(q - Ring.inverse q) * trace (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) *
        Ring.inverse (qd2 q ^ 3) := by
  rw [epsIso_eq_weight_trace]
  unfold epsN epsP
  rw [trace_photonPairN_eq_P q hq]
  ring

/-- **On the scored element `V³` the flavour functional is `−h·tr V³ / [2]³`.** -/
theorem epsFlavourV3_eq_neg_h_trace (q : R) (hq : IsUnit q) :
    epsFlavourV3 q = -(q - Ring.inverse q) * trace (borromeanV3A q) * Ring.inverse (qd2 q ^ 3) := by
  unfold epsFlavourV3 epsN epsP
  rw [trace_borromeanV3B q hq, ← trace_borromeanV3A q hq]
  ring

/-! ## 3. Scope-(b) negatives -/

/-- **Without the `K`-twist the commutator insertion vanishes on every photon pair.** -/
theorem untwisted_commutator_photonPair_eq_zero (q : R) (hq : IsUnit q)
    (φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    trace ((EFp q - FEp q) * photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) +
      trace ((EFn q - FEn q) * photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) = 0 := by
  rw [commutator_p, commutator_n, one_mul, Matrix.neg_mul, one_mul, trace_neg,
    trace_photonPairN_eq_P q hq]
  ring

/-- **Coefficients symmetric under `p ↔ n` give zero on every photon pair**, whatever the
coefficient (`K`-weight, quantum dimension, or any function of `q`). -/
theorem symmetric_split_photonPair_eq_zero (q : R) (hq : IsUnit q) (c φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    c * trace (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) - c * trace (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) =
      0 := by
  rw [linearSplit_photonPair q hq, sub_self, zero_mul]

/-- The split with the doublet orientation reversed (`u ↔ d`, so `K ↔ K⁻¹`). -/
noncomputable def epsSwapped (q : R) (Mp Mn : Matrix (Fin 3) (Fin 3) R) : R :=
  (q * trace Mn - Ring.inverse q * trace Mp) * Ring.inverse (qd2 q ^ 3)

/-- **Reversing the orientation negates the value on every photon pair**, so `|ε|` and hence
`Q_β = |ε|·E₀` do not depend on which strand state is called `u`. -/
theorem orientation_swap_photonPair (q : R) (hq : IsUnit q) (φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁ : R) :
    epsSwapped q (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) =
      -epsIso q (photonPairP q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) (photonPairN q φ₀ φ₁ φ₀₁ ψ₀ ψ₁ ψ₀₁) := by
  rw [epsIso_eq_weight_trace]
  unfold epsSwapped epsN epsP
  rw [trace_photonPairN_eq_P q hq]
  ring

end QOU.QBeta.FlavourDecayIsospinCommutator
