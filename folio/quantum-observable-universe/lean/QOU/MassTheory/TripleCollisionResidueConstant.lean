import QOU.MassTheory.BridgeADeligneGauge
import QOU.MassTheory.LagrangianKZIdentification

/-!
# Bridge A, P2 condition (c): flatness makes a pair residue constant along its diagonal

The written P2 argument (audit `docs/audits/2026-11-15-bridge-a2-lagrangian-kz.md`, §P2, and
`BridgeAP2Regular`) needs condition (c), *regular residues*: the residue of the `n`-body
connection along a diagonal `z_i = z_j` has no pole when a third point arrives. For `n ≥ 4` this
was open in the matrix case. `BridgeAP2Regular` replaced it by a modelling input (log poles over
the whole collision compactification) plus a cited theorem (Deligne, Hodge II §3.2; Arnold 1969).

This file gives a second route that needs neither. It proves that the residue is **constant**
along its diagonal, which is stronger than (c), from three things:

1. **Flatness, at the polar order (written, not formalised).** Near a generic point of the
   diagonal `H = {x = 0}`, `x = z_i − z_j`, write `ω = R(y) dx/x + Σ_k η_k dy_k + (regular) dx`
   with `η_k` regular. The `dy_k ∧ dx / x` part of `dω + ω ∧ ω = 0` is
   `∂_{y_k} R = [R, η_k|_H]`. So along `H` the residue is transported by the induced connection.
   This is the hypothesis `R.map d = R * η - η * R` below, one derivation `d` per direction
   along `H`. Here `R` takes values in a field `F` of functions on `H` (for example its rational
   functions); nothing is assumed about how `R` behaves at triple collisions.
2. **Pair-locality (`PairLocalResidue`, the open input).** The residue acts only on the two
   colliding tensor factors, `R = X ⊗ 1`, and `X` commutes with the diagonal `𝔤𝔩_N`. This is
   exactly what the derivation of P3 (`LagrangianKZ.schurWeyl_two`) already uses: it is the
   two-body locality of P2, now named once. It is a class with no instance in the corpus.
3. **No new constants on `H`** (`hconst`): a function killed by every derivation along `H` is a
   constant. This holds for the rational functions on a connected `H`.

**The argument.** By (1), `d tr(R^m) = tr[R^m, η] = 0`, so the characteristic data of the residue
are constant along `H` (`der_trace_pow_eq_zero`). By (2) and Schur–Weyl, `X = α + β P` with `P`
the flip, `P² = 1`. Two traces suffice: with `N₀ = dim(V⊗V)` and `t = tr P`,
`d tr X = N₀ dα + t dβ` and `½ d tr X² = (N₀α + tβ) dα + (tα + N₀β) dβ`, whose determinant is
`(N₀² − t²) β`. For the flip `N₀ = N²`, `t = N`, so `N₀² − t² ≠ 0` once `N ≥ 2`. Hence
`dα = dβ = 0` in characteristic zero (`der_coeffs_zero`), and by (3) `α, β` are constants
(`pairResidue_const_of_pairLocal`).

What this does **not** do: it does not formalise step (1) (the polar-part bookkeeping on a
divisor of `Conf_n`); it does not remove Reeb invariance (b), which P2 still needs to exclude a
polynomial part; and it does not derive pair-locality. Without pair-locality the eigenvalues are
still constant along `H`, but the residue could move inside a conjugacy class, which is the room
the audit note describes; that general matrix case stays open.

No empirical number enters. Base ring: any field of characteristic zero (§7c).

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), §1.1 (log connections on `Conf_n`).
-- Ref: [deligne1970] Deligne, Équations différentielles à points singuliers réguliers, LNM 163,
--   Ch. II §3 (residues of a flat log connection are transported along the divisor).
-/

namespace QOU.Mass.TripleCollision

open QOU.Mass.BridgeADeligneGauge QOU.Mass.LagrangianKZ Matrix

/-! ## Flat transport keeps the traces of powers constant -/

section Transport

variable {S : Type*} [CommRing S] {n : Type*} [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
/-- A derivation commutes with the trace. -/
theorem der_trace (d : Derivation ℤ S S) (M : Matrix n n S) : d M.trace = (M.map d).trace := by
  simp [Matrix.trace, Matrix.diag, map_sum]

/-- If `R` is transported, `dR = [R, η]`, then so is every power of `R`. -/
theorem map_pow_der_of_transport (d : Derivation ℤ S S) {R η : Matrix n n S}
    (h : R.map d = R * η - η * R) (m : ℕ) :
    (R ^ m).map d = R ^ m * η - η * R ^ m := by
  induction m with
  | zero => rw [pow_zero, map_one_der, one_mul, mul_one, sub_self]
  | succ m ih =>
    rw [pow_succ, map_mul_der, ih, h]
    simp only [sub_mul, mul_sub, mul_assoc]
    abel

/-- **The characteristic data of a transported residue are constant**: `d tr(R^m) = 0`. -/
theorem der_trace_pow_eq_zero (d : Derivation ℤ S S) {R η : Matrix n n S}
    (h : R.map d = R * η - η * R) (m : ℕ) : d (R ^ m).trace = 0 := by
  rw [der_trace, map_pow_der_of_transport d h, Matrix.trace_sub, Matrix.trace_mul_comm,
    sub_self]

end Transport

/-! ## A residue `α + βP` with constant traces has constant coefficients -/

section Coeffs

variable {F : Type*} [Field F] [CharZero F] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Two traces pin `α` and `β`.** Let `P² = 1` with constant entries, and suppose
`dim² ≠ (tr P)²` (`P` is not `±1`). If `tr R` and `tr R²` of `R = α + βP` are killed by `d`, then
so are `α` and `β`. -/
theorem der_coeffs_zero (d : Derivation ℤ F F) {P : Matrix ι ι F} (hPP : P * P = 1)
    (hP : P.map d = 0) (hdisc : (Fintype.card ι : F) ^ 2 ≠ P.trace ^ 2) {α β : F}
    (h1 : d (α • (1 : Matrix ι ι F) + β • P).trace = 0)
    (h2 : d ((α • (1 : Matrix ι ι F) + β • P) ^ 2).trace = 0) :
    d α = 0 ∧ d β = 0 := by
  set N : F := (Fintype.card ι : F) with hNdef
  set t : F := P.trace with htdef
  have hdt : d t = 0 := by rw [htdef, der_trace, hP, Matrix.trace_zero]
  have hdN : d N = 0 := by rw [hNdef]; exact d.map_natCast _
  have tr1 : (α • (1 : Matrix ι ι F) + β • P).trace = α * N + β * t := by
    simp [Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one, hNdef, htdef]
  have tr2 : ((α • (1 : Matrix ι ι F) + β • P) ^ 2).trace =
      (α * α + β * β) * N + (α * β * t + α * β * t) := by
    have hsq : (α • (1 : Matrix ι ι F) + β • P) ^ 2 =
        (α * α + β * β) • (1 : Matrix ι ι F) + (2 * (α * β)) • P := by
      rw [sq]
      simp only [add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, hPP,
        smul_smul, add_smul]
      rw [two_mul, add_smul]
      simp only [mul_comm β α]
      abel
    rw [hsq]
    simp only [Matrix.trace_add, Matrix.trace_smul, Matrix.trace_one, smul_eq_mul, hNdef, htdef]
    ring
  rw [tr1] at h1
  rw [tr2] at h2
  simp only [Derivation.leibniz, map_add, smul_eq_mul, hdN, hdt, mul_zero, zero_add] at h1 h2
  have hN : N ≠ 0 := by
    intro h0
    apply hdisc
    have hc : Fintype.card ι = 0 := by exact_mod_cast (show (Fintype.card ι : F) = 0 from h0)
    haveI : IsEmpty ι := Fintype.card_eq_zero_iff.mp hc
    have : P.trace = 0 := by simp [Matrix.trace]
    rw [h0, htdef, this]
  have hdisc' : N ^ 2 - t ^ 2 ≠ 0 := sub_ne_zero.mpr hdisc
  have key : 2 * ((N ^ 2 - t ^ 2) * (β * d β)) = 0 := by
    linear_combination N * h2 - 2 * (N * α + t * β) * h1
  have hβy : β * d β = 0 := by
    rcases mul_eq_zero.mp key with h | h
    · exact absurd h two_ne_zero
    · exact (mul_eq_zero.mp h).resolve_left hdisc'
  have hy : d β = 0 := by
    rcases mul_eq_zero.mp hβy with h | h
    · rw [h, map_zero]
    · exact h
  refine ⟨?_, hy⟩
  have : N * d α = 0 := by linear_combination h1 - t * hy
  exact (mul_eq_zero.mp this).resolve_left hN

end Coeffs

/-! ## The flip on `V ⊗ V` -/

section Flip

variable {F : Type*} [Field F] {N : ℕ}

theorem swapM_mul_self : (swapM : Matrix (Fin N × Fin N) (Fin N × Fin N) F) * swapM = 1 := by
  ext ⟨a, b⟩ ⟨c, e⟩
  simp only [Matrix.mul_apply, swapM, Fintype.sum_prod_type, Matrix.one_apply, Prod.mk.injEq,
    mul_ite, mul_one, mul_zero]
  by_cases hac : a = c <;> by_cases hbe : b = e <;>
    simp [hac, hbe, ite_and, Finset.sum_ite_eq, eq_comm]

theorem trace_swapM : (swapM : Matrix (Fin N × Fin N) (Fin N × Fin N) F).trace = N := by
  unfold Matrix.trace Matrix.diag swapM
  rw [Fintype.sum_prod_type]
  have h : ∀ a b : Fin N, (if (a, b).1 = (a, b).2 ∧ (a, b).2 = (a, b).1 then (1 : F) else 0) =
      if a = b then 1 else 0 := by
    intro a b; by_cases hab : a = b <;> simp [hab, eq_comm]
  simp only [h, Finset.sum_ite_eq, Finset.mem_univ, if_true, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul, mul_one]

theorem swapM_map_der (d : Derivation ℤ F F) :
    (swapM : Matrix (Fin N × Fin N) (Fin N × Fin N) F).map d = 0 := by
  ext p q
  simp only [Matrix.map_apply, swapM, Matrix.zero_apply]
  split_ifs
  · exact d.map_one_eq_zero
  · exact map_zero d

theorem swapM_disc [CharZero F] (hN : 2 ≤ N) :
    (Fintype.card (Fin N × Fin N) : F) ^ 2 ≠
      (swapM : Matrix (Fin N × Fin N) (Fin N × Fin N) F).trace ^ 2 := by
  rw [trace_swapM, Fintype.card_prod, Fintype.card_fin]
  intro h
  have h' : ((N * N) ^ 2 : ℕ) = N ^ 2 := by exact_mod_cast h
  have h4 : N * N > N := by nlinarith
  have : (N * N) ^ 2 > N ^ 2 := Nat.pow_lt_pow_left h4 two_ne_zero
  omega

end Flip

/-! ## The pair residue: Schur–Weyl plus transport makes it constant -/

section PairResidue

variable {F : Type*} [Field F] [CharZero F] {N : ℕ}

/-- **Pair residue, transported, is `α + βP` with `α, β` killed by `d`.** `X` is a residue on
`V ⊗ V` commuting with the diagonal `𝔤𝔩_N` whose traces `tr X`, `tr X²` are killed by `d`. -/
theorem pairResidue_der_zero (hN : 2 ≤ N) (d : Derivation ℤ F F)
    {X : Matrix (Fin N × Fin N) (Fin N × Fin N) F} (hX : ∀ a b, Commute X (coprodE a b))
    (h1 : d X.trace = 0) (h2 : d (X ^ 2).trace = 0) :
    ∃ α β : F, X = α • 1 + β • swapM ∧ d α = 0 ∧ d β = 0 := by
  obtain ⟨α, β, rfl⟩ := schurWeyl_two hN hX
  exact ⟨α, β, rfl, der_coeffs_zero d swapM_mul_self (swapM_map_der d) (swapM_disc hN) h1 h2⟩

/-- Same, from the transport equation of the pair residue itself. -/
theorem pairResidue_der_zero_of_transport (hN : 2 ≤ N) (d : Derivation ℤ F F)
    {X η : Matrix (Fin N × Fin N) (Fin N × Fin N) F} (hX : ∀ a b, Commute X (coprodE a b))
    (htr : X.map d = X * η - η * X) :
    ∃ α β : F, X = α • 1 + β • swapM ∧ d α = 0 ∧ d β = 0 :=
  pairResidue_der_zero hN d hX (by simpa using der_trace_pow_eq_zero d htr 1)
    (der_trace_pow_eq_zero d htr 2)

end PairResidue

/-! ## The `n`-body residue: pair-locality as a named input -/

section NBody

variable {F : Type*} [Field F] [CharZero F] {N : ℕ} {ρ : Type*} [Fintype ρ] [DecidableEq ρ]

/-- **Pair-locality of a residue (open input, no instance in the corpus).** The residue `R` of
the `n`-body connection along `z_i = z_j`, written on `(V_i ⊗ V_j) ⊗ (other factors)`, acts only
on the colliding pair, `R = X ⊗ 1`, and `X` commutes with the diagonal `𝔤𝔩_N`. This is the
two-body locality that the derivation of P3 (`schurWeyl_two`) already presupposes. -/
class PairLocalResidue (N : ℕ) (ρ : Type*) [Fintype ρ] [DecidableEq ρ]
    (R : Matrix ((Fin N × Fin N) × ρ) ((Fin N × Fin N) × ρ) F) : Prop where
  pair_local : ∃ X : Matrix (Fin N × Fin N) (Fin N × Fin N) F,
    R = Matrix.kroneckerMap (· * ·) X (1 : Matrix ρ ρ F) ∧ ∀ a b, Commute X (coprodE a b)

omit [CharZero F] in
theorem kronecker_one_pow (X : Matrix (Fin N × Fin N) (Fin N × Fin N) F) (m : ℕ) :
    (Matrix.kroneckerMap (· * ·) X (1 : Matrix ρ ρ F)) ^ m =
      Matrix.kroneckerMap (· * ·) (X ^ m) (1 : Matrix ρ ρ F) := by
  induction m with
  | zero => simp only [pow_zero]; exact (Matrix.one_kronecker_one).symm
  | succ m ih =>
    rw [pow_succ, ih, pow_succ]
    exact (Matrix.mul_kronecker_mul _ _ _ _).symm.trans (by rw [mul_one])

/-- **Condition (c) of P2, from flatness and pair-locality.** Let `R` be the residue along a
diagonal, valued in a field `F` of functions on it, transported along every direction `D j` of
the diagonal (flatness at the polar order), and pair-local. If `F` has no new constants over
`K`, then `R = (a + b·P) ⊗ 1` with `a, b ∈ K` constants: the residue does not depend on where the
other points are, so it has no pole when a third point arrives. -/
theorem pairResidue_const_of_pairLocal [Nonempty ρ] (hN : 2 ≤ N) {ι : Type*}
    (D : ι → Derivation ℤ F F) {K : Type*} [CommRing K] [Algebra K F]
    (hconst : ∀ s : F, (∀ j, D j s = 0) → ∃ c : K, algebraMap K F c = s)
    (R : Matrix ((Fin N × Fin N) × ρ) ((Fin N × Fin N) × ρ) F) [PairLocalResidue N ρ R]
    (η : ι → Matrix ((Fin N × Fin N) × ρ) ((Fin N × Fin N) × ρ) F)
    (htr : ∀ j, R.map (D j) = R * η j - η j * R) :
    ∃ a b : K, R = Matrix.kroneckerMap (· * ·)
      (algebraMap K F a • (1 : Matrix (Fin N × Fin N) (Fin N × Fin N) F) +
        algebraMap K F b • swapM) (1 : Matrix ρ ρ F) := by
  obtain ⟨X, hRX, hX⟩ := PairLocalResidue.pair_local (R := R)
  obtain ⟨α, β, hXαβ⟩ := schurWeyl_two hN hX
  have hcard : (Fintype.card ρ : F) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  -- traces of powers of `R` are `|ρ| · tr X^m`, so `d tr X^m = 0`
  have htrX : ∀ j m, D j (X ^ m).trace = 0 := by
    intro j m
    have h := der_trace_pow_eq_zero (D j) (htr j) m
    rw [hRX, kronecker_one_pow, Matrix.trace_kronecker, Matrix.trace_one,
      Derivation.leibniz, (D j).map_natCast, smul_zero, zero_add, smul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_left hcard
  have hder : ∀ j, D j α = 0 ∧ D j β = 0 := by
    intro j
    rw [hXαβ] at htrX
    exact der_coeffs_zero (D j) swapM_mul_self (swapM_map_der (D j)) (swapM_disc hN)
      (by simpa using htrX j 1) (htrX j 2)
  obtain ⟨a, ha⟩ := hconst α fun j => (hder j).1
  obtain ⟨b, hb⟩ := hconst β fun j => (hder j).2
  exact ⟨a, b, by rw [hRX, hXαβ, ha, hb]⟩

end NBody

end QOU.Mass.TripleCollision
