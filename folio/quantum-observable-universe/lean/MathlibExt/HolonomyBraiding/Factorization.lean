import MathlibExt.HolonomyBraiding.Intertwiner

/-!
# The holonomy braiding factors into four quantum dilogarithms

The theorem `holonomy_braiding_factorization`.

-- Ref: [mcphail-snyder-reshetikhin2025] C. McPhail-Snyder, N. Reshetikhin, *The holonomy
-- braiding for `U_ξ(sl₂)` in terms of geometric quantum dilogarithms*, arXiv:2509.02354v2,
-- Theorem 4.5.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.HolonomyBraiding

variable {R : Type*} [CommRing R] {N : ℕ} [NeZero N] {ψ : AddChar (ZMod N) Rˣ}

namespace LogCrossing
variable (C : LogCrossing R)
/-- `ω ^ ζ_N⁰` at a negative crossing. -/
def zN' : Rˣ := C.b₁ / C.b₂'
/-- `ω ^ ζ_N¹` at a negative crossing. -/
def wN' : Rˣ := C.k / C.gN
/-- `ω ^ ζ_W⁰` at a negative crossing. -/
def zW' : Rˣ := C.b₁ * C.m₁ / C.b₂
/-- `ω ^ ζ_W¹` at a negative crossing. -/
def wW' : Rˣ := C.k / (C.gW * C.m₁)
/-- `ω ^ ζ_S⁰` at a negative crossing. -/
def zS' : Rˣ := C.b₁' * C.m₁ / (C.b₂ * C.m₂)
/-- `ω ^ ζ_S¹` at a negative crossing. -/
def wS' : Rˣ := C.k * C.m₂ / (C.gS * C.m₁)
/-- `ω ^ ζ_E⁰` at a negative crossing. -/
def zE' : Rˣ := C.b₁' / (C.b₂' * C.m₂)
/-- `ω ^ ζ_E¹` at a negative crossing. -/
def wE' : Rˣ := C.k * C.m₂ / C.gE
end LogCrossing

/-- A negative log-coloured crossing. -/
structure NegColoring (ψ : AddChar (ZMod N) Rˣ) extends LogCrossing R where
  (LN LW LS LE : ZMod N → Rˣ)
  hN : IsDilog ψ toLogCrossing.zN' toLogCrossing.wN' LN
  hW : IsDilog ψ toLogCrossing.zW' toLogCrossing.wW' LW
  hS : IsDilog ψ toLogCrossing.zS' toLogCrossing.wS' LS
  hE : IsDilog ψ toLogCrossing.zE' toLogCrossing.wE' LE

omit [NeZero N] in
/-- The coefficients of the matrix of a negative crossing. -/
def NegColoring.rmat (D : NegColoring ψ) (ν : Rˣ) (n₁ n₂ p₁ p₂ : ZMod N) : Rˣ :=
  ν⁻¹ * (D.zE' * D.wE' / (D.zS' * D.wS' * (D.zN' * D.wN'))) ^ (N - 1) * ψ (n₁ - n₂) *
    (D.LW (n₁ - n₂) * D.LE (p₁ - p₂ - 1) / (D.LN (n₁ - p₂ - 1) * D.LS (p₁ - n₂ - 1)))

/-- The matrix of a negative crossing. -/
def NegColoring.rOp (D : NegColoring ψ) (ν : Rˣ) : Sq R N →ₗ[R] Sq R N :=
  op fun n p => D.rmat ν n.1 n.2 p.1 p.2

omit [NeZero N] in
/-- The negative crossing which undoes a positive crossing: the strands `2'`, `1'` enter and the
strands `1`, `2` leave. -/
def Coloring.mirror (C : Coloring ψ) : NegColoring ψ where
  b₁ := C.b₂'
  b₂ := C.b₁'
  b₁' := C.b₂
  b₂' := C.b₁
  m₁ := C.m₂
  m₂ := C.m₁
  gN := C.gN
  gW := C.gE
  gS := C.gS
  gE := C.gW
  k := C.k
  LN := C.LN
  LW := C.LE
  LS := C.LS
  LE := C.LW
  hN := C.hN
  hW := C.hE
  hS := C.hS
  hE := C.hW

/-- The factorisation at a positive crossing. -/
theorem Coloring.factor (C : Coloring ψ) (ν : Rˣ) :
    flip ∘ₗ C.rOp ν = ((ν⁻¹ : Rˣ) : R) •
      (diag (fun n => (C.LE (n.1 - n.2))⁻¹) ∘ₗ
        tens (fun n n' => (C.LN (n' - n) : R)) (fun n n' => (C.LS (n - n') : R)) ∘ₗ
          diag (fun n => ((C.zW * C.wW) ^ (N - 1))⁻¹ * (ψ (n.2 - n.1) /
            C.LW (n.2 - n.1 - 1)))) := by
  refine ext_bas fun p q => ?_
  change C.rOp ν (bas p) q.swap = _
  simp only [LinearMap.smul_apply, LinearMap.comp_apply, diag_bas, map_smul, Pi.smul_apply,
    smul_eq_mul, diag_apply, tens, bas, op_single, Coloring.rOp, Coloring.rmat, Prod.fst_swap,
    Prod.snd_swap, div_eq_mul_inv, mul_inv, Units.val_mul]
  ring

/-- The factorisation at a negative crossing. -/
theorem NegColoring.factor (D : NegColoring ψ) (ν : Rˣ) :
    D.rOp ν ∘ₗ flip = ((ν⁻¹ : Rˣ) : R) •
      (diag (fun n => (D.zE' * D.wE') ^ (N - 1) * D.LE (n.1 - n.2 - 1)) ∘ₗ
        tens (fun n n' => (((D.zS' * D.wS') ^ (N - 1))⁻¹ * (D.LS (n' - n - 1))⁻¹ : Rˣ))
          (fun n n' => (((D.zN' * D.wN') ^ (N - 1))⁻¹ * (D.LN (n - n' - 1))⁻¹ : Rˣ)) ∘ₗ
          diag (fun n => ψ (n.2 - n.1) * D.LW (n.2 - n.1))) := by
  refine ext_bas fun p q => ?_
  have h : flip (bas p : Sq R N) = bas p.swap := by
    ext q; simp [flip, bas, Pi.single_apply, Prod.swap_eq_iff_eq_swap]
  simp only [LinearMap.smul_apply, LinearMap.comp_apply, h, diag_bas, map_smul, Pi.smul_apply,
    smul_eq_mul, diag_apply, tens, bas, op_single, NegColoring.rOp, NegColoring.rmat, Prod.fst_swap,
    Prod.snd_swap, div_eq_mul_inv, mul_pow, mul_inv, inv_pow, Units.val_mul]
  ring

theorem group_aux₁ {G : Type*} [CommGroup G] (v s t p a b c d e f u₁ u₂ u₃ u₄ : G) :
    v⁻¹ * (u₄ / (s * t)) * (u₁ * u₂) * (u₃ * c / (e * f)) *
      (v⁻¹ * u₄⁻¹ * p * (a * b / (d * u₃))) =
    v⁻¹ * v⁻¹ * (s * t)⁻¹ * p * (c / d) * (u₁ * (a / e) * (u₂ * (b / f))) := by
  refine Additive.ofMul.injective ?_
  simp only [ofMul_mul, ofMul_inv, ofMul_div]
  abel

theorem group_aux₂ {G : Type*} [CommGroup G] (v s t p₁ p₂ : G) :
    v⁻¹ * v⁻¹ * (s * t)⁻¹ * (p₂ * p₁⁻¹) * (p₁ * (v * t) * (p₂⁻¹ * (v * s))) = 1 := by
  refine Additive.ofMul.injective ?_
  simp only [ofMul_mul, ofMul_inv, ofMul_one]
  abel

/-- The matrix of the negative crossing is the inverse. -/
theorem Coloring.mirror_comp (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R)))
    (C : Coloring ψ) {ν : Rˣ} (hν : (ν : R) = N) :
    (flip ∘ₗ C.mirror.rOp ν) ∘ₗ (flip ∘ₗ C.rOp ν) = LinearMap.id := by
  refine ext_bas fun n q => ?_
  have e : ((flip ∘ₗ C.mirror.rOp ν) ∘ₗ (flip ∘ₗ C.rOp ν)) (bas n) q =
      ∑ x : ZMod N × ZMod N, (C.mirror.rmat ν x.1 x.2 q.2 q.1 : R) * C.rmat ν n.1 n.2 x.2 x.1 := by
    change (∑ x : ZMod N × ZMod N, (C.mirror.rmat ν x.1 x.2 q.2 q.1 : R) *
      C.rOp ν (bas n) x.swap) = _
    exact sum_congr rfl fun x _ => by rw [Coloring.rOp, bas, op_single]; rfl
  set c : Rˣ := ν⁻¹ * ν⁻¹ * ((C.zS * C.wS) ^ (N - 1) * (C.zN * C.wN) ^ (N - 1))⁻¹ *
    ψ (n.2 - n.1) * (C.LW (q.2 - q.1 - 1) / C.LW (n.2 - n.1 - 1)) with hc
  have h1 : ∀ x : ZMod N × ZMod N,
      (C.mirror.rmat ν x.1 x.2 q.2 q.1 : R) * C.rmat ν n.1 n.2 x.2 x.1 =
        c * (((ψ x.1 * (C.LN (x.1 - n.1) / C.LN (x.1 - q.1 - 1)) : Rˣ) : R) *
          ((ψ (-x.2) * (C.LS (-x.2 - -n.2) / C.LS (-x.2 - -q.2 - 1)) : Rˣ) : R)) := fun x => by
    rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul]
    congr 1
    change ν⁻¹ * (C.zW * C.wW / (C.zS * C.wS * (C.zN * C.wN))) ^ (N - 1) * ψ (x.1 - x.2) *
      (C.LE (x.1 - x.2) * C.LW (q.2 - q.1 - 1) / (C.LN (x.1 - q.1 - 1) * C.LS (q.2 - x.2 - 1))) *
      (ν⁻¹ * ((C.zW * C.wW) ^ (N - 1))⁻¹ * ψ (n.2 - n.1) *
    (C.LN (x.1 - n.1) * C.LS (n.2 - x.2) / (C.LW (n.2 - n.1 - 1) * C.LE (x.1 - x.2)))) = _
    rw [hc, show -x.2 - -n.2 = n.2 - x.2 by ring, show -x.2 - -q.2 - 1 = q.2 - x.2 - 1 by ring,
      sub_eq_add_neg x.1 x.2, AddChar.map_add_eq_mul]
    rw [div_pow, mul_pow (C.zS * C.wS)]
    generalize ψ x.1 = u1
    generalize ψ (-x.2) = u2
    generalize C.LE (x.1 + -x.2) = u3
    generalize (C.zW * C.wW) ^ (N - 1) = u4
    exact group_aux₁ ..
  have h2 : ∑ x : ZMod N, ((ψ (-x) * (C.LS (-x - -n.2) / C.LS (-x - -q.2 - 1)) : Rˣ) : R) =
      ∑ k, ((ψ k * (C.LS (k - -n.2) / C.LS (k - -q.2 - 1)) : Rˣ) : R) :=
    Fintype.sum_equiv (Equiv.neg _) _ _ fun _ => rfl
  rw [e, sum_congr rfl fun x _ => h1 x, ← mul_sum, Fintype.sum_prod_type]
  simp only [← mul_sum, ← sum_mul]
  rw [h2]
  have h3 : ∀ {z w : Rˣ} {L : ZMod N → Rˣ}, IsDilog ψ z w L → ∀ a : ZMod N,
      ∑ k, ((ψ k * (L (k - a) / L (k - a - 1)) : Rˣ) : R) =
        ψ a * (N * ((z * w) ^ (N - 1) : Rˣ)) := by
    intro z w L hL a
    rw [← hL.sum_diag hψ, mul_sum]
    refine Fintype.sum_equiv (Equiv.subRight a) _ _ fun k => ?_
    rw [← Units.val_mul, ← mul_assoc, Equiv.subRight_apply, ← AddChar.map_add_eq_mul,
      add_sub_cancel]
  by_cases h4 : n.1 = q.1
  · by_cases h5 : n.2 = q.2
    · obtain rfl : n = q := Prod.ext h4 h5
      rw [h3 C.hN, h3 C.hS, ← hν]
      simp only [← Units.val_mul]
      rw [LinearMap.id_apply, bas, Pi.single_eq_same, Units.val_eq_one]
      rw [hc, div_self', mul_one, sub_eq_add_neg, AddChar.map_add_eq_mul,
        AddChar.map_neg_eq_inv, AddChar.map_neg_eq_inv]
      generalize (C.zS * C.wS) ^ (N - 1) = u
      generalize (C.zN * C.wN) ^ (N - 1) = v
      exact group_aux₂ ..
    · rw [C.hS.sum_off hψ (neg_injective.ne h5), mul_zero, mul_zero]
      have : q ≠ n := fun h => h5 (by rw [h])
      simp [bas, this]
  · rw [C.hN.sum_off hψ h4, zero_mul, mul_zero]
    have : q ≠ n := fun h => h4 (by rw [h])
    simp [bas, this]

/-- A left inverse of an operator is a right inverse. -/
theorem comp_eq_id_symm {S T : Sq R N →ₗ[R] Sq R N} (h : S ∘ₗ T = LinearMap.id) :
    T ∘ₗ S = LinearMap.id := by
  have h1 : Function.Injective S := OrzechProperty.injective_of_surjective_endomorphism S
    fun x => ⟨T x, LinearMap.congr_fun h x⟩
  exact LinearMap.ext fun x => h1 (LinearMap.congr_fun h (S x))

/-- Linear maps which intertwine the automorphism are multiples of the `R`-matrix. -/
theorem Coloring.unique (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R)))
    (C : Coloring ψ) {ν : Rˣ} (hν : (ν : R) = N) {T : Sq R N →ₗ[R] Sq R N}
    (hT : IsIntertwiner ψ C.toLogCrossing T) : ∃ s : R, T = s • C.rOp ν := by
  have hR := C.isIntertwiner ν
  obtain ⟨Q, hQ⟩ : ∃ Q : Sq R N →ₗ[R] Sq R N, Q ∘ₗ C.rOp ν = LinearMap.id :=
    ⟨(flip ∘ₗ C.mirror.rOp ν) ∘ₗ flip, C.mirror_comp hψ hν⟩
  have hQ' : C.rOp ν ∘ₗ Q = LinearMap.id := comp_eq_id_symm hQ
  have h : ∀ {X Y : Sq R N →ₗ[R] Sq R N}, C.rOp ν ∘ₗ X = Y ∘ₗ C.rOp ν → T ∘ₗ X = Y ∘ₗ T →
      (Q ∘ₗ T) ∘ₗ X = X ∘ₗ Q ∘ₗ T := fun {X Y} h1 h2 => by
    calc (Q ∘ₗ T) ∘ₗ X = Q ∘ₗ Y ∘ₗ (C.rOp ν ∘ₗ Q) ∘ₗ T := by
          rw [LinearMap.comp_assoc, h2, hQ', LinearMap.id_comp]
      _ = Q ∘ₗ (Y ∘ₗ C.rOp ν) ∘ₗ Q ∘ₗ T := by simp only [LinearMap.comp_assoc]
      _ = (Q ∘ₗ C.rOp ν) ∘ₗ X ∘ₗ Q ∘ₗ T := by rw [← h1]; simp only [LinearMap.comp_assoc]
      _ = X ∘ₗ Q ∘ₗ T := by rw [hQ, LinearMap.id_comp]
  have e : ∀ (a b : Rˣ), shift (a : R) (1, 0) ∘ₗ shift (b : R) ((0, 1) : ZMod N × ZMod N) =
      shift ((a * b : Rˣ) : R) (1, 1) := fun a b => by
    refine LinearMap.ext fun f => funext fun q => ?_
    simp [shift, mul_assoc, add_assoc]
  have hx : ∀ {S : Sq R N →ₗ[R] Sq R N}, S ∘ₗ shift (C.a₁ : R) (1, 0) ∘ₗ shift (C.a₂ : R) (0, 1) =
      shift (C.a₁' : R) (1, 0) ∘ₗ shift (C.a₂' : R) (0, 1) ∘ₗ S →
      S ∘ₗ shift ((C.a₁ * C.a₂ : Rˣ) : R) (1, 1) =
        (shift (C.a₁' : R) (1, 0) ∘ₗ shift (C.a₂' : R) (0, 1)) ∘ₗ S := fun {S} hS => by
    rw [← e, hS, LinearMap.comp_assoc]
  obtain ⟨s, hs⟩ := scalar_of_commute hψ (h hR.y₁ hT.y₁) (h hR.y₂ hT.y₂) (h hR.x₁ hT.x₁)
    (h (hx hR.x₂) (hx hT.x₂))
  refine ⟨s, ?_⟩
  calc T = (C.rOp ν ∘ₗ Q) ∘ₗ T := by rw [hQ', LinearMap.id_comp]
    _ = s • C.rOp ν := by rw [LinearMap.comp_assoc, hs, LinearMap.comp_smul, LinearMap.comp_id]

/-- A cyclic quantum dilogarithm exists when `w ^ N (1 - z ^ N) = 1`. -/
theorem exists_isDilog (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {z w : Rˣ}
    (h : (w : R) ^ N * (1 - (z : R) ^ N) = 1) : ∃ L, IsDilog ψ z w L := by
  have h1 : ∀ k : ZMod N, IsUnit ((w : R) * (1 - z * ψ k)) := fun k => by
    refine w.isUnit.mul (isUnit_of_dvd_unit 
      (dvd_prod_of_mem (fun k => 1 - (z : R) * ψ k) (mem_univ k)) ?_)
    rw [prod_one_sub hψ]
    exact IsUnit.of_mul_eq_one_right (b := _) _ h
  choose u hu using h1
  have h2 : ∏ k, u k = 1 := by
    apply Units.ext
    rw [Units.coe_prod, prod_congr rfl fun k _ => hu k, prod_mul_distrib, prod_one_sub hψ,
      prod_const, card_univ, ZMod.card, h, Units.val_one]
  have h3 : ∏ k ∈ range N, u (k : ZMod N) = 1 := by
    rw [← h2]
    refine prod_bij (fun k _ => (k : ZMod N)) (fun _ _ => mem_univ _) (fun a ha b hb hab => ?_)
      (fun b _ => ⟨b.val, mem_range.2 b.val_lt, by simp⟩) fun _ _ => rfl
    rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (mem_range.1 ha),
      Nat.mod_eq_of_lt (mem_range.1 hb)] at hab
    exact hab
  have h4 : ∀ m : ℕ, ∏ k ∈ range (m % N), u (k : ZMod N) = ∏ k ∈ range m, u (k : ZMod N) := by
    intro m
    have h5 : ∀ a b : ℕ, ∏ k ∈ range (N * a + b), u (k : ZMod N) =
        ∏ k ∈ range b, u (k : ZMod N) := by
      intro a b
      induction a with
      | zero => simp
      | succ a ih =>
        rw [show N * (a + 1) + b = N + (N * a + b) by ring, prod_range_add, h3, one_mul, ← ih]
        simp
    conv_rhs => rw [← Nat.div_add_mod m N, h5]
  refine ⟨fun n => (∏ k ∈ range (n.val + 1), u (k : ZMod N))⁻¹, fun n => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m : ℕ, n = (m + 1 : ℕ) := ⟨(n - 1).val, by simp⟩
  rw [← hu, ← Units.val_mul]
  congr 1
  dsimp only
  rw [prod_range_succ _ (((m + 1 : ℕ) : ZMod N).val), show ((m + 1 : ℕ) : ZMod N) - 1 = (m : ℕ) by
    push_cast; ring, prod_range_succ, ZMod.val_natCast, ZMod.val_natCast, h4, h4, prod_range_succ,
    ZMod.natCast_mod, ZMod.natCast_mod, mul_inv, mul_inv, mul_inv, inv_mul_cancel_right]

/-- **Theorem 4.5** of C. McPhail-Snyder, N. Reshetikhin, *The holonomy braiding for `U_ξ(sl₂)` in
terms of geometric quantum dilogarithms*, over any commutative ring in which `N` and the elements
`1 - ω ^ j` with `0 < j < N` are units.

1. The `R`-matrix of a positive crossing intertwines the automorphism of the Weyl algebra, and it is
   the only such linear map up to a scalar.
2. The braiding `τ R` of a positive crossing is the product of four operators, each with one quantum
   dilogarithm: `1/N Z_E (Z_N ⊗ Z_S) Z_W`.
3. The braiding of the opposite negative crossing is the inverse of `τ R`.
4. The map `R̄ τ` of a negative crossing is the product `1/N Z̄_E (Z̄_S ⊗ Z̄_N) Z̄_W`.

In (4) the source prints the powers `ω ^ {± (N-1)(ζ⁰ + ζ¹)}` in `Z̄_E`, `Z̄_N` and `Z̄_S` with the
opposite signs. With the printed signs the product is not the matrix of Definition 4.4 of the
source, and it is not the inverse in (3). The signs here are those of Definition 4.4.

Cited result: arxiv-2509.02354v2#theorem:4.5 -/
theorem holonomy_braiding_factorization
    (hψ : ∀ j : ZMod N, j ≠ 0 → IsUnit (1 - (ψ j : R))) {ν : Rˣ} (hν : (ν : R) = N) :
    (∀ C : Coloring ψ,
      (IsIntertwiner ψ C.toLogCrossing (C.rOp ν) ∧
        ∀ T, IsIntertwiner ψ C.toLogCrossing T → ∃ s : R, T = s • C.rOp ν) ∧
      flip ∘ₗ C.rOp ν = ((ν⁻¹ : Rˣ) : R) •
        (diag (fun n => (C.LE (n.1 - n.2))⁻¹) ∘ₗ
          tens (fun n n' => (C.LN (n' - n) : R)) (fun n n' => (C.LS (n - n') : R)) ∘ₗ
            diag (fun n => ((C.zW * C.wW) ^ (N - 1))⁻¹ * (ψ (n.2 - n.1) /
              C.LW (n.2 - n.1 - 1)))) ∧
      (flip ∘ₗ C.mirror.rOp ν) ∘ₗ (flip ∘ₗ C.rOp ν) = LinearMap.id ∧
      (flip ∘ₗ C.rOp ν) ∘ₗ (flip ∘ₗ C.mirror.rOp ν) = LinearMap.id) ∧
    ∀ D : NegColoring ψ,
      D.rOp ν ∘ₗ flip = ((ν⁻¹ : Rˣ) : R) •
        (diag (fun n => (D.zE' * D.wE') ^ (N - 1) * D.LE (n.1 - n.2 - 1)) ∘ₗ
          tens (fun n n' => (((D.zS' * D.wS') ^ (N - 1))⁻¹ * (D.LS (n' - n - 1))⁻¹ : Rˣ))
            (fun n n' => (((D.zN' * D.wN') ^ (N - 1))⁻¹ * (D.LN (n - n' - 1))⁻¹ : Rˣ)) ∘ₗ
            diag (fun n => ψ (n.2 - n.1) * D.LW (n.2 - n.1))) :=
  ⟨fun C => ⟨⟨C.isIntertwiner ν, fun _ hT => C.unique hψ hν hT⟩, C.factor ν,
    C.mirror_comp hψ hν, comp_eq_id_symm (C.mirror_comp hψ hν)⟩, fun D => D.factor ν⟩

end MathlibExt.HolonomyBraiding
