import MathlibExt.PBWCrystal.TypeB2PBW
import MathlibExt.CitedPBWCrystal

/-!
# The two PBW bases of `U_q^-(B₂)` at `q = 0`

Lusztig data are read by roots, `c = (c₁, c₁₂, c₁₂₂, c₂)`, for the roots `α₁` (long), `α₁+α₂`, `α₁+2α₂`, `α₂`. `B c` is the
PBW monomial of the word `(1,2,1,2)` and `B' c` that of `(2,1,2,1)`.

**Theorem** (`isCrystalPair`; Salisbury–Schultze–Tingley Lemma 2.17, Berenstein–Zelevinsky Theorem 3.1). Both
families span `L(∞)`, each represents every element of `B(∞)` once, and the two labels `c`, `c'` of one element satisfy

  `c'₁ = c₁ + c₁₂ + c₁₂₂ − π₁`, `c'₁₂ = 2π₁ − π₂`, `c'₁₂₂ = π₂ − π₁`, `c'₂ = c₁₂ + 2c₁₂₂ + c₂ − π₂`,

  `π₁ = min(c₁ + c₁₂, c₁ + c₂, c₁₂₂ + c₂)`, `π₂ = min(2c₁ + c₁₂, 2c₁ + c₂, 2c₁₂₂ + c₂)`.

*Proof.* The centre of `U_q^-(B₂)` contains two elements

  `Γ = F₁₂F₂ − q²/(1−q²) [2] F₁₂₂`  and  `Δ = F₁F₁₂₂ − q²/(1+q²) F₁₂^{(2)}`,

both fixed by the anti-automorphism `σ` that exchanges `B` and `B'`. At `q = 0`, and after a power of `q` that
depends only on the weight, multiplication by `Γ` adds `1` to `c₁₂` and `c₂`, and multiplication by `Δ` adds `1` to `c₁`
and `c₁₂₂` (`lead_Gam`, `lead_Del`). This holds for both bases, and the formula for `c'` is compatible
with both shifts. So one may assume `c₁₂c₂ = 0` and `c₁c₁₂₂ = 0`. In these four cases one of the two monomials
is `F₂^{(n)}F₁^{(m)}` or its image under `σ`, and in
`F₂^{(n)}F₁^{(m)} = ∑ q^{2ad + bd + 2ac} F₁^{(a)}F₁₂^{(b)}F₁₂₂^{(c)}F₂^{(d)}` only the term with
`ad = bd = ac = 0` is left at `q = 0`. ∎
-/

namespace QuantumWeight.PBWCrystal.B2

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

/-! ### Two central elements -/

/-- `Γ = F₁₂F₂ − q²g [2]F₁₂₂`, where `g = 1/(1−q²)`. -/
noncomputable def Gam (g : K) : Uq q := x12 q * x2 q - (𝐪 ^ 2 * g) • Q q
/-- `[2]Δ = F₁ [2]F₁₂₂ − q²h F₁₂²`, where `h = 1/(1+q²)`. -/
noncomputable def Del (h : K) : Uq q := x1 q * Q q - (𝐪 ^ 2 * h) • (x12 q * x12 q)

section Central

variable {g h : K} (hg : (1 - (q : K) ^ 2) * g = 1) (hh : (1 + (q : K) ^ 2) * h = 1)

include hg in
theorem x1_Gam : x1 q * Gam q g = Gam q g * x1 q := by
  have e1 := x12_x1 q
  have a : x12 q * x2 q * x1 q = (𝐪 ^ 2 * 𝐩 ^ 2) • (x1 q * (x12 q * x2 q)) + x12 q * x12 q := by
    rw [mul_assoc, x2_x1, mul_add, mul_smul_comm, ← mul_assoc, e1, smul_mul_assoc, smul_smul, mul_assoc]
  rw [Gam, mul_sub, sub_mul, a, mul_smul_comm, smul_mul_assoc, Q_x1]
  have e2 := q2p2 q
  have e3 : 1 - 𝐪 ^ 2 * g * (𝐩 ^ 2 - 1) = 0 := by linear_combination (-g) * e2 - hg
  linear_combination (norm := module) (-e2) • (x1 q * (x12 q * x2 q)) - e3 • (x12 q * x12 q)

include hg in
theorem x2_Gam : x2 q * Gam q g = Gam q g * x2 q := by
  have a : x2 q * (x12 q * x2 q) = x12 q * x2 q * x2 q + Q q * x2 q := by
    rw [← mul_assoc, x2_x12, add_mul]
  rw [Gam, mul_sub, sub_mul, a, mul_smul_comm, smul_mul_assoc, x2_Q]
  have e3 : 1 - 𝐪 ^ 2 * g * 𝐩 ^ 2 + 𝐪 ^ 2 * g = 0 := by
    have e2 := q2p2 q
    linear_combination (-g) * e2 - hg
  linear_combination (norm := module) e3 • (Q q * x2 q)

include hh in
theorem x2_Del : x2 q * Del q h = Del q h * x2 q := by
  have a : x2 q * (x1 q * Q q) = (𝐪 ^ 2 * 𝐩 ^ 2) • (x1 q * Q q * x2 q) + x12 q * Q q := by
    rw [← mul_assoc, x2_x1, add_mul, smul_mul_assoc, mul_assoc (x1 q), x2_Q, mul_smul_comm, smul_smul,
      mul_assoc]
  have b : x2 q * (x12 q * x12 q) = x12 q * x12 q * x2 q + (1 + 𝐩 ^ 2) • (x12 q * Q q) := by
    rw [← mul_assoc, x2_x12, add_mul, mul_assoc (x12 q), x2_x12, Q_x12, mul_add, ← mul_assoc]; module
  rw [Del, mul_sub, sub_mul, a, mul_smul_comm, smul_mul_assoc, b]
  have e2 := q2p2 q
  have e3 : 1 - 𝐪 ^ 2 * h * (1 + 𝐩 ^ 2) = 0 := by linear_combination (-h) * e2 - hh
  linear_combination (norm := module) e2 • (x1 q * Q q * x2 q) + e3 • (x12 q * Q q)

include hh in
theorem x1_Del : x1 q * Del q h = Del q h * x1 q := by
  have a : x1 q * Q q * x1 q = x1 q * (x1 q * Q q) + (𝐩 ^ 2 - 1) • (x1 q * (x12 q * x12 q)) := by
    rw [mul_assoc, Q_x1, mul_add, mul_smul_comm]
  have b : x12 q * x12 q * x1 q = 𝐩 ^ 4 • (x1 q * (x12 q * x12 q)) := by
    rw [mul_assoc, x12_x1, mul_smul_comm, ← mul_assoc, x12_x1, smul_mul_assoc, smul_smul, mul_assoc]
    congr 1; ring
  rw [Del, mul_sub, sub_mul, a, mul_smul_comm, smul_mul_assoc, b]
  have e2 := q2p2 q
  have e3 : (𝐩 ^ 2 - 1) - 𝐪 ^ 2 * h * (𝐩 ^ 4 - 1) = 0 := by
    linear_combination (h - h * 𝐩 ^ 2) * e2 - (𝐩 ^ 2 - 1) * hh
  linear_combination (norm := module) (-e3) • (x1 q * (x12 q * x12 q))

/-- A central element, from its commutation with the generators. -/
theorem central_of {z : Uq q} (h1 : x1 q * z = z * x1 q) (h2 : x2 q * z = z * x2 q) (x : Uq q) :
    x * z = z * x := by
  have : LinearMap.mulRight K z = LinearMap.mulLeft K z := by
    refine linear_ext cartan q (by simp) fun i y hy => ?_
    simp only [LinearMap.mulRight_apply, LinearMap.mulLeft_apply] at hy ⊢
    have hi : F cartan q i * z = z * F cartan q i := by
      fin_cases i
      · exact h1
      · exact h2
    rw [mul_assoc, hy, ← mul_assoc, hi, mul_assoc]
  exact LinearMap.congr_fun this x

include hg in
theorem sig_Gam : sig cartan q (Gam q g) = Gam q g := by
  simp only [Gam, Q, rt2, map_sub, map_smul, sig_mul, ← x12_eq, sig_x12, sig_F]
  simp only [x12, x12', sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  have e : 1 - (1 - 𝐪 ^ 2) * g = 0 := by linear_combination -hg
  linear_combination (norm := module)
    𝐪 ^ 2 • (e • (x1 q * (x2 q * x2 q))) - 𝐪 ^ 2 • (e • (x2 q * (x2 q * x1 q)))

include hh in
theorem sig_Del : sig cartan q (Del q h) = Del q h := by
  have hS := (serre_iff₁ q (x := x1 q) (y := x2 q)).2 (x12_x1 q)
  rw [serre_two, val_sq, val_sq_inv] at hS
  have hl := congrArg (x2 q * ·) hS
  have hr := congrArg (· * x2 q) hS
  simp only [sub_mul, add_mul, mul_sub, mul_add, zero_mul, mul_zero, smul_mul_assoc, mul_smul_comm,
    mul_assoc] at hl hr
  simp only [Del, Q, rt2, map_sub, map_smul, sig_mul, ← x12_eq, sig_x12, sig_F]
  simp only [x12, x12', sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_assoc]
  have e4 : (1 + 𝐪 ^ 2) - 𝐪 ^ 2 * h * (1 - 𝐪 ^ 4) - 𝐪 ^ 2 * (𝐪 ^ 2 + 𝐩 ^ 2) = 0 := by
    linear_combination (-(𝐪 ^ 2 * (1 - 𝐪 ^ 2))) * hh - q2p2 q
  linear_combination (norm := module) 𝐪 ^ 2 • hl - 𝐪 ^ 2 • hr
    - e4 • (x2 q * (x1 q * (x2 q * x1 q))) + e4 • (x1 q * (x2 q * (x1 q * x2 q)))

end Central

/-! ### Leading terms -/

theorem ρ_Gam_apply (g : K) (hg : (1 - 𝐪 ^ 2) * g = 1) (f : Dat → K) (a b c d : ℕ) :
    ρ q (Gam q g) f (a, b, c, d) = 𝐩 ^ (2 * c) * qInt q b * qInt q d * f (a, b - 1, c, d - 1)
      - 𝐪 ^ 2 * g * qInt q (2 * c) * f (a, b, c - 1, d) := by
  simp only [Gam, map_sub, map_mul, map_smul, ρ_x12, ρ_x2, ρ_Q, LinearMap.sub_apply,
    LinearMap.smul_apply, Module.End.mul_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, W_apply,
    T2_apply, V_apply]
  have h0 := qpn q (2 * a)
  have h2 := q2p2 q
  have e3 : 1 - 𝐪 ^ 2 * g * (𝐩 ^ 2 - 1) = 0 := by linear_combination (-g) * h2 - hg
  rcases b with _ | b
  · simp only [qInt_zero]; ring
  · simp only [Nat.add_sub_cancel, show b + 1 - 2 = b - 1 by omega]
    have hb := sub_mul_qInt q (b + 1)
    have h1 := qp q
    have h3 := qpn q b
    have key : 𝐩 ^ b * qInt q (b + 1) - 𝐪 ^ 2 * g * 𝐩 ^ (2 * (b + 1)) + 𝐪 ^ 2 * g = 0 := by
      linear_combination (-(𝐩 ^ b * qInt q (b + 1))) * hg - (𝐪 * g * 𝐩 ^ b) * hb
        - (g * 𝐩 ^ b * qInt q (b + 1) + 𝐪 * g * 𝐩 ^ (2 * b + 1)) * h1 - (𝐪 ^ 2 * g) * h3
    linear_combination (𝐩 ^ (2 * a) * qInt q (b + 1) * qInt q b * f (a + 1, b - 1, c, d)) * e3
      + (qInt q (b + 1) * qInt q (2 * c) * 𝐩 ^ b * f (a, b + 1, c - 1, d)
        + 𝐩 ^ (2 * c) * qInt q (b + 1) * qInt q d * f (a, b, c, d - 1)) * h0
      + (qInt q (2 * c) * f (a, b + 1, c - 1, d)) * key

theorem ρ_Del_apply (h : K) (hh : (1 + 𝐪 ^ 2) * h = 1) (f : Dat → K) (a b c d : ℕ) :
    ρ q (Del q h) f (a, b, c, d) =
      𝐩 ^ (2 * b) * qInt (q ^ 2) a * qInt q (2 * c) * f (a - 1, b, c - 1, d)
      - 𝐪 ^ 2 * h * qInt q b * qInt q (b - 1) * f (a, b - 2, c, d) := by
  simp only [Del, map_sub, map_mul, map_smul, ρ_x12, ρ_x1, ρ_Q, LinearMap.sub_apply,
    LinearMap.smul_apply, Module.End.mul_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, W_apply,
    T1_apply, V_apply, Nat.sub_sub, show 1 + 1 = 2 from rfl]
  rcases a with _ | a
  · simp only [qInt_zero, mul_zero, pow_zero]; ring
  · simp only [Nat.add_sub_cancel]
    have ha := sub_mul_qInt (q ^ 2) (a + 1)
    rw [val_sq, val_sq_inv, ← pow_mul, ← pow_mul] at ha
    have h0 := qpn q (2 * (a + 1))
    have h2 := q2p2 q
    have key : (𝐩 ^ 2 - 1) * 𝐩 ^ (2 * a) * qInt (q ^ 2) (a + 1)
        - 𝐪 ^ 2 * h * 𝐩 ^ (2 * (a + 1)) * 𝐩 ^ (2 * (a + 1)) + 𝐪 ^ 2 * h = 0 := by
      linear_combination (-(𝐪 ^ 2 * h)) * h0 - (𝐪 ^ 2 * h * 𝐩 ^ (2 * (a + 1))) * ha
        - (h * 𝐩 ^ (2 * (a + 1)) * qInt (q ^ 2) (a + 1)) * h2
        + ((𝐪 ^ 2 - 1) * 𝐩 ^ (2 * (a + 1)) * qInt (q ^ 2) (a + 1)) * hh
        + (𝐩 ^ (2 * a) * qInt (q ^ 2) (a + 1)) * h2
    linear_combination (qInt q b * qInt q (b - 1) * f (a + 1, b - 2, c, d)) * key

section Lead

variable {q} {S : Subring K} (hS : AtZero S q)
include hS

theorem hu1 : ∀ n, IsUnit (qInt q (n + 1)) := isUnit_qInt hS
theorem hu2 : ∀ n, IsUnit (qInt (q ^ 2) (n + 1)) := isUnit_qInt hS.sq

theorem exists_g : ∃ g ∈ S, (1 - 𝐪 ^ 2) * g = 1 := by
  obtain ⟨g, hg, h⟩ := hS.inv (-𝐪) (S.neg_mem hS.mem)
  exact ⟨g, hg, by linear_combination h⟩

theorem exists_h : ∃ h ∈ S, (1 + 𝐪 ^ 2) * h = 1 := by
  obtain ⟨g, hg, h⟩ := hS.inv 𝐪 hS.mem
  exact ⟨g, hg, by linear_combination h⟩

theorem qn_eq (n : ℕ) : ∃ s ∈ S, qn q (n + 1) = 1 + 𝐪 * s :=
  ⟨𝐪 * qn q n, S.mul_mem hS.mem (qn_mem hS n), by rw [qn_succ]; ring⟩

omit hS in
/-- A leading term from a two-term formula. -/
theorem lead_two {x : Uq q} {c c' : Dat} {s t : K} (hs : s ∈ S) (ht : t ∈ S) (hw : wt c' = wt c)
    (h : x = (1 + 𝐪 * s) • B q c + (𝐪 * t) • B q c') : Lead S q (B q) wt x c := by
  refine ⟨s • B q c + t • B q c', Submodule.add_mem _ (smul_mem' _ hs (B_mem_Lh S (B q) wt c))
    (smul_mem' _ ht (hw ▸ B_mem_Lh S (B q) wt c')), ?_⟩
  rw [h]; module

/-- **Multiplication by `Γ` at `q = 0`** adds `(0,1,0,1)` to the label. -/
theorem lead_Gam {g : K} (hgS : g ∈ S) (hg : (1 - 𝐪 ^ 2) * g = 1) (a b c d : ℕ) :
    Lead S q (B q) wt (𝐪 ^ (b + 2 * c + d) • (Gam q g * B q (a, b, c, d))) (a, b + 1, c, d + 1) := by
  obtain ⟨s, hs, h1⟩ := qn_eq hS b
  obtain ⟨t, ht, h2⟩ := qn_eq hS d
  refine lead_two (c' := (a, b, c + 1, d)) (s := s + t + 𝐪 * s * t)
    (t := -(𝐪 ^ (b + d) * g * qn q (2 * c + 1 + 1))) ?_ ?_ ?_ ?_
  · exact S.add_mem (S.add_mem hs ht) (S.mul_mem (S.mul_mem hS.mem hs) ht)
  · exact S.neg_mem (S.mul_mem (S.mul_mem (hS.pow_mem _) hgS) (qn_mem hS _))
  · simp only [wt, Prod.mk.injEq]; omega
  · have e : 1 + 𝐪 * (s + t + 𝐪 * s * t) = qn q (b + 1) * qn q (d + 1) := by rw [h1, h2]; ring
    rw [e]
    have hc := coords (hu1 hS) (hu2 hS)
    apply hc.injective
    rw [map_smul, map_add, map_smul, map_smul, co_mul, hc.co_B, hc.co_B, hc.co_B]
    funext ⟨a', b', c', d'⟩
    simp only [Pi.smul_apply, Pi.add_apply, ρ_Gam_apply q g hg, single_apply', smul_eq_mul,
      Prod.mk.injEq]
    have t1 : 𝐪 ^ (b + 2 * c + d) * (𝐩 ^ (2 * c') * qInt q b' * qInt q d' *
        (if a' = a ∧ b' - 1 = b ∧ c' = c ∧ d' - 1 = d then 1 else 0)) =
        qn q (b + 1) * qn q (d + 1) *
          (if a' = a ∧ b' = b + 1 ∧ c' = c ∧ d' = d + 1 then 1 else 0) := by
      cases b' with
      | zero => simp
      | succ b' =>
        cases d' with
        | zero => simp
        | succ d' =>
          simp only [Nat.add_sub_cancel, Nat.succ_inj]
          split_ifs with h
          · obtain ⟨rfl, rfl, rfl, rfl⟩ := h
            rw [← pow_mul_qInt, ← pow_mul_qInt]
            linear_combination (𝐪 ^ b' * qInt q (b' + 1) * 𝐪 ^ d' * qInt q (d' + 1)) * qpn q (2 * c')
          · simp
    have t2 : 𝐪 ^ (b + 2 * c + d) * (𝐪 ^ 2 * g * qInt q (2 * c') *
        (if a' = a ∧ b' = b ∧ c' - 1 = c ∧ d' = d then 1 else 0)) =
        𝐪 * (𝐪 ^ (b + d) * g * qn q (2 * c + 1 + 1)) *
          (if a' = a ∧ b' = b ∧ c' = c + 1 ∧ d' = d then 1 else 0) := by
      cases c' with
      | zero => simp
      | succ c' =>
        simp only [Nat.add_sub_cancel, Nat.succ_inj]
        split_ifs with h
        · obtain ⟨rfl, rfl, rfl, rfl⟩ := h
          rw [← pow_mul_qInt, show 2 * (c' + 1) = 2 * c' + 1 + 1 by ring]; ring
        · simp
    linear_combination t1 - t2

/-- **Multiplication by `Δ` at `q = 0`** adds `(1,0,1,0)` to the label. The factor `qh` is `1/[2]`. -/
theorem lead_Del {h : K} (hhS : h ∈ S) (hh : (1 + 𝐪 ^ 2) * h = 1) (a b c d : ℕ) :
    Lead S q (B q) wt (𝐪 ^ (2 * (a + b + c)) • ((𝐪 * h) • Del q h * B q (a, b, c, d)))
      (a + 1, b, c + 1, d) := by
  obtain ⟨s, hs, h1⟩ := qn_eq hS.sq a
  obtain ⟨t, ht, h2⟩ := qn_eq hS.sq c
  rw [val_sq] at h1 h2
  refine lead_two (c' := (a, b + 2, c, d)) (s := 𝐪 * (s + t + 𝐪 ^ 2 * s * t))
    (t := -(𝐪 ^ (2 * a + 2 * c + 1) * h * h * qn q (b + 1 + 1) * qn q (b + 1))) ?_ ?_ ?_ ?_
  · exact S.mul_mem hS.mem
      (S.add_mem (S.add_mem hs ht) (S.mul_mem (S.mul_mem (hS.pow_mem 2) hs) ht))
  · exact S.neg_mem (S.mul_mem (S.mul_mem (S.mul_mem (S.mul_mem (hS.pow_mem _) hhS) hhS)
      (qn_mem hS _)) (qn_mem hS _))
  · simp only [wt, Prod.mk.injEq]; omega
  · have e : 1 + 𝐪 * (𝐪 * (s + t + 𝐪 ^ 2 * s * t)) = qn (q ^ 2) (a + 1) * qn (q ^ 2) (c + 1) := by
      rw [h1, h2]; ring
    rw [e]
    have hc := coords (hu1 hS) (hu2 hS)
    apply hc.injective
    rw [map_smul, map_add, map_smul, map_smul, smul_mul_assoc, map_smul, co_mul, hc.co_B, hc.co_B,
      hc.co_B]
    funext ⟨a', b', c', d'⟩
    simp only [Pi.smul_apply, Pi.add_apply, ρ_Del_apply q h hh, single_apply', smul_eq_mul,
      Prod.mk.injEq]
    have h12 : 𝐪 * h * qInt q 2 = 1 := by
      rw [qInt_two]; linear_combination hh + h * qp q
    have t1 : 𝐪 ^ (2 * (a + b + c)) * (𝐪 * h * (𝐩 ^ (2 * b') * qInt (q ^ 2) a' * qInt q (2 * c') *
        (if a' - 1 = a ∧ b' = b ∧ c' - 1 = c ∧ d' = d then 1 else 0))) =
        qn (q ^ 2) (a + 1) * qn (q ^ 2) (c + 1) *
          (if a' = a + 1 ∧ b' = b ∧ c' = c + 1 ∧ d' = d then 1 else 0) := by
      cases a' with
      | zero => simp
      | succ a' =>
        cases c' with
        | zero => simp
        | succ c' =>
          simp only [Nat.add_sub_cancel, Nat.succ_inj]
          split_ifs with h
          · obtain ⟨rfl, rfl, rfl, rfl⟩ := h
            rw [← pow_mul_qInt, ← pow_mul_qInt, qInt_two_mul, val_sq, ← pow_mul, ← pow_mul]
            have e1 := qpn q (2 * b')
            linear_combination (𝐪 ^ (2 * a') * 𝐪 ^ (2 * c') * qInt (q ^ 2) (a' + 1)
              * qInt (q ^ 2) (c' + 1)) * (h12 + 𝐪 * h * qInt q 2 * e1)
          · simp
    have t2 : 𝐪 ^ (2 * (a + b + c)) * (𝐪 * h * (𝐪 ^ 2 * h * qInt q b' * qInt q (b' - 1) *
        (if a' = a ∧ b' - 2 = b ∧ c' = c ∧ d' = d then 1 else 0))) =
        𝐪 * (𝐪 ^ (2 * a + 2 * c + 1) * h * h * qn q (b + 1 + 1) * qn q (b + 1)) *
          (if a' = a ∧ b' = b + 2 ∧ c' = c ∧ d' = d then 1 else 0) := by
      rcases b' with _ | _ | b'
      · simp
      · simp
      · simp only [Nat.add_sub_cancel, show b' + 1 + 1 - 2 = b' by omega, Nat.succ_inj]
        split_ifs with h
        · obtain ⟨rfl, rfl, rfl, rfl⟩ := h
          rw [← pow_mul_qInt, ← pow_mul_qInt]; ring
        · simp
    linear_combination t1 - t2

/-- The leading term of `F₂^{(n)} F₁^{(m)}`: the only label of its weight with `ad = bd = ac = 0`. -/
theorem lead_x2_x1 {n m a b c d : ℕ} (h1 : a + b + c = m) (h2 : b + 2 * c + d = n)
    (h3 : (a = 0 ∧ b = 0) ∨ (d = 0 ∧ (a = 0 ∨ c = 0))) :
    Lead S q (B q) wt (dp q (x2 q) n * dp (q ^ 2) (x1 q) m) (a, b, c, d) := by
  refine (coords (hu1 hS) (hu2 hS)).lead ?_ ?_
  · rintro ⟨a', b', c', d'⟩
    rw [co_x2_x1 (hu1 hS) (hu2 hS)]
    by_cases h : a' + b' + c' = m ∧ b' + 2 * c' + d' = n
    · rw [if_pos h]
      by_cases h0 : 2 * a' * d' + b' * d' + 2 * a' * c' = 0
      · have h4 : (a' = 0 ∨ d' = 0) ∧ (b' = 0 ∨ d' = 0) ∧ (a' = 0 ∨ c' = 0) := by
          refine ⟨?_, ?_, ?_⟩ <;> refine Nat.mul_eq_zero.1 ?_ <;> nlinarith
        have h5 : a' = a ∧ b' = b ∧ c' = c ∧ d' = d := by omega
        rw [h0, if_pos (by simpa only [Prod.mk.injEq] using h5)]
        exact ⟨0, S.zero_mem, by simp⟩
      · have h5 : ¬ (a' = a ∧ b' = b ∧ c' = c ∧ d' = d) := by
          rintro ⟨rfl, rfl, rfl, rfl⟩
          apply h0
          rcases h3 with ⟨rfl, rfl⟩ | ⟨rfl, rfl | rfl⟩ <;> simp
        rw [if_neg (by simpa only [Prod.mk.injEq] using h5)]
        refine ⟨𝐪 ^ (2 * a' * d' + b' * d' + 2 * a' * c' - 1), hS.pow_mem _, ?_⟩
        rw [zero_add, ← pow_succ', Nat.sub_add_cancel (Nat.pos_of_ne_zero h0)]
    · rw [if_neg h, if_neg]
      · exact ⟨0, S.zero_mem, by simp⟩
      · simp only [Prod.mk.injEq]; omega
  · rintro ⟨a', b', c', d'⟩ h
    rw [co_x2_x1 (hu1 hS) (hu2 hS), if_neg]
    simp only [wt, ne_eq, Prod.mk.injEq] at h
    omega

/-- `c` and `c'` are the labels of the leading terms of `θ` and of `σ(θ)`, for some `θ`. -/
def Link (S : Subring K) (q : Kˣ) (c c' : Dat) : Prop :=
  wt c = wt c' ∧ ∃ θ, Lead S q (B q) wt θ c ∧ Lead S q (B q) wt (sig cartan q θ) c'

omit hS in
theorem Link.symm {c c' : Dat} (h : Link S q c c') : Link S q c' c := by
  obtain ⟨h0, θ, h1, h2⟩ := h
  exact ⟨h0.symm, sig cartan q θ, h2, by rwa [sig_sig]⟩

theorem link_base {n m a b c d : ℕ} (h1 : a + b + c = m) (h2 : b + 2 * c + d = n)
    (h3 : (a = 0 ∧ b = 0) ∨ (d = 0 ∧ (a = 0 ∨ c = 0))) :
    Link S q (a, b, c, d) (m, 0, 0, n) := by
  refine ⟨by simp only [wt, Prod.mk.injEq]; omega, _, lead_x2_x1 hS h1 h2 h3, ?_⟩
  have : sig cartan q (dp q (x2 q) n * dp (q ^ 2) (x1 q) m) = B q (m, 0, 0, n) := by
    simp [B, sig_mul, sig_dp]
  rw [this]; exact Cong.refl _ _

/-- A central element fixed by `σ`, whose multiplication shifts leading terms, shifts linked labels. -/
theorem Link.shift_of {z : Uq q} (hz : ∀ x, x * z = z * x) (hσ : sig cartan q z = z) (e : ℕ × ℕ → ℕ)
    (s : Dat → Dat) (hs : ∀ d d', wt d = wt d' → wt (s d) = wt (s d'))
    (hl : ∀ d, Lead S q (B q) wt (𝐪 ^ e (wt d) • (z * B q d)) (s d)) {c c' : Dat}
    (h : Link S q c c') : Link S q (s c) (s c') := by
  obtain ⟨h0, θ, h1, h2⟩ := h
  refine ⟨hs _ _ h0, 𝐪 ^ e (wt c) • (z * θ), ?_, ?_⟩
  · exact h1.shift hS (𝐪 ^ e (wt c) • LinearMap.mulLeft K z) s (fun d hd => hs _ _ hd)
      (fun d hd => by rw [← hd]; exact hl d)
  · rw [map_smul, sig_mul, hσ, hz]
    exact h2.shift hS (𝐪 ^ e (wt c) • LinearMap.mulLeft K z) s (fun d hd => hs _ _ hd)
      (fun d hd => by rw [h0, ← hd]; exact hl d)

theorem Link.shift_Gam {a b c d a' b' c' d' : ℕ} (h : Link S q (a, b, c, d) (a', b', c', d')) :
    Link S q (a, b + 1, c, d + 1) (a', b' + 1, c', d' + 1) := by
  obtain ⟨g, hgS, hg⟩ := exists_g hS
  exact Link.shift_of hS (z := Gam q g) (central_of q (x1_Gam q hg) (x2_Gam q hg)) (sig_Gam q hg)
    (fun w => w.2) (fun d => (d.1, d.2.1 + 1, d.2.2.1, d.2.2.2 + 1))
    (fun d d' h => by simp only [wt, Prod.mk.injEq] at h ⊢; omega)
    (fun d => lead_Gam hS hgS hg d.1 d.2.1 d.2.2.1 d.2.2.2) h

theorem Link.shift_Del {a b c d a' b' c' d' : ℕ} (h : Link S q (a, b, c, d) (a', b', c', d')) :
    Link S q (a + 1, b, c + 1, d) (a' + 1, b', c' + 1, d') := by
  obtain ⟨k, hkS, hk⟩ := exists_h hS
  refine Link.shift_of hS (z := (𝐪 * k) • Del q k) ?_ ?_
    (fun w => 2 * w.1) (fun d => (d.1 + 1, d.2.1, d.2.2.1 + 1, d.2.2.2))
    (fun d d' h => by simp only [wt, Prod.mk.injEq] at h ⊢; omega)
    (fun d => lead_Del hS hkS hk d.1 d.2.1 d.2.2.1 d.2.2.2) h
  · intro x
    rw [mul_smul_comm, smul_mul_assoc, central_of q (x1_Del q hk) (x2_Del q hk)]
  · rw [map_smul, sig_Del q hk]

/-- `π₁ = min(c₁ + c₁₂, c₁ + c₂, c₁₂₂ + c₂)`. -/
def pi1 (c : Dat) : ℕ := min (min (c.1 + c.2.1) (c.1 + c.2.2.2)) (c.2.2.1 + c.2.2.2)
/-- `π₂ = min(2c₁ + c₁₂, 2c₁ + c₂, 2c₁₂₂ + c₂)`. -/
def pi2 (c : Dat) : ℕ :=
  min (min (2 * c.1 + c.2.1) (2 * c.1 + c.2.2.2)) (2 * c.2.2.1 + c.2.2.2)

/-- The transition map, by roots (all subtractions are exact, see `M_eq`). -/
def M (c : Dat) : Dat :=
  (c.1 + c.2.1 + c.2.2.1 - pi1 c, 2 * pi1 c - pi2 c, pi2 c - pi1 c,
    c.2.1 + 2 * c.2.2.1 + c.2.2.2 - pi2 c)

omit hS in
theorem M_shift_Gam (a b c d : ℕ) : M (a, b + 1, c, d + 1) =
    ((M (a, b, c, d)).1, (M (a, b, c, d)).2.1 + 1, (M (a, b, c, d)).2.2.1, (M (a, b, c, d)).2.2.2 + 1) := by
  simp only [M, pi1, pi2, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

omit hS in
theorem M_shift_Del (a b c d : ℕ) : M (a + 1, b, c + 1, d) =
    ((M (a, b, c, d)).1 + 1, (M (a, b, c, d)).2.1, (M (a, b, c, d)).2.2.1 + 1, (M (a, b, c, d)).2.2.2) := by
  simp only [M, pi1, pi2, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

omit hS in
theorem M_eq_of {a b c d a' b' c' d' : ℕ} (h : (M (a, b, c, d)).1 = a' ∧ (M (a, b, c, d)).2.1 = b' ∧
    (M (a, b, c, d)).2.2.1 = c' ∧ (M (a, b, c, d)).2.2.2 = d') : M (a, b, c, d) = (a', b', c', d') := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h; rfl

theorem link : ∀ (n a b c d : ℕ), a + b + c + d = n → Link S q (a, b, c, d) (M (a, b, c, d)) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro a b c d hn
    by_cases h1 : 0 < b ∧ 0 < d
    · obtain ⟨⟨b, rfl⟩, ⟨d, rfl⟩⟩ :=
        And.intro (Nat.exists_eq_add_of_lt h1.1) (Nat.exists_eq_add_of_lt h1.2)
      simp only [zero_add] at hn ⊢
      rw [M_shift_Gam]
      exact Link.shift_Gam hS (ih (a + b + c + d) (by omega) a b c d rfl)
    by_cases h2 : 0 < a ∧ 0 < c
    · obtain ⟨⟨a, rfl⟩, ⟨c, rfl⟩⟩ :=
        And.intro (Nat.exists_eq_add_of_lt h2.1) (Nat.exists_eq_add_of_lt h2.2)
      simp only [zero_add] at hn ⊢
      rw [M_shift_Del]
      exact Link.shift_Del hS (ih (a + b + c + d) (by omega) a b c d rfl)
    by_cases h3 : b = 0 ∧ c = 0
    · -- `F₁^{(a)} F₂^{(d)} = σ(F₂^{(d)} F₁^{(a)})`
      obtain ⟨rfl, rfl⟩ := h3
      refine (link_base hS (a := (M (a, 0, 0, d)).1) (b := (M (a, 0, 0, d)).2.1)
        (c := (M (a, 0, 0, d)).2.2.1) (d := (M (a, 0, 0, d)).2.2.2) ?_ ?_ ?_).symm <;>
      · simp only [M, pi1, pi2]; omega
    · have e : M (a, b, c, d) = (a + b + c, 0, 0, b + 2 * c + d) := by
        apply M_eq_of
        simp only [M, pi1, pi2]
        refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
      rw [e]
      exact link_base hS rfl rfl (by omega)

end Lead

/-! ### Kashiwara's operators -/

theorem chi00 : chi cartan q 0 0 = (((q ^ 2)⁻¹ : Kˣ) : K) ^ 2 := by
  have : -((cartan.d 0 : ℤ) * cartan.A 0 0) = -(4 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, val_sq_inv, ← inv_pow, Units.val_pow_eq_pow_val]; ring

theorem chi01 : chi cartan q 0 1 = ((q ^ 2 : Kˣ) : K) := by
  have : -((cartan.d 0 : ℤ) * cartan.A 0 1) = (2 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_natCast]

theorem chi11 : chi cartan q 1 1 = 𝐩 ^ 2 := by
  have : -((cartan.d 1 : ℤ) * cartan.A 1 1) = -(2 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

theorem chi10 : chi cartan q 1 0 = ((q ^ 2 : Kˣ) : K) := by
  have : -((cartan.d 1 : ℤ) * cartan.A 1 0) = (2 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_natCast]

theorem serre_bos (i j k : Fin 2) (h : j ≠ k) :
    serreElt cartan q j k (bos (chi cartan q i j) (if i = j then 1 else 0) (F cartan q j))
      (bos (chi cartan q i k) (if i = k then 1 else 0) (F cartan q k)) = 0 := by
  have hd : q ^ cartan.d 1 = q := pow_one q
  have hl : cartan.serreLen 1 0 = 3 := by decide
  have e1 := serre01 q
  have e2 := serre10 q
  fin_cases j <;> fin_cases k
  · exact absurd rfl h
  · change serre (q ^ 2) 2 (bos (chi cartan q i 0) (if i = 0 then 1 else 0) (x1 q))
      (bos (chi cartan q i 1) (if i = 1 then 1 else 0) (x2 q)) = 0
    fin_cases i
    · change serre (q ^ 2) 2 (bos (chi cartan q 0 0) 1 (x1 q)) (bos (chi cartan q 0 1) 0 (x2 q)) = 0
      rw [chi00, chi01]; exact serre_two_bos_left e1
    · change serre (q ^ 2) 2 (bos (chi cartan q 1 0) 0 (x1 q)) (bos (chi cartan q 1 1) 1 (x2 q)) = 0
      rw [chi10]; exact serre_two_bos_right e1 _
  · change serre (q ^ cartan.d 1) (cartan.serreLen 1 0)
      (bos (chi cartan q i 1) (if i = 1 then 1 else 0) (x2 q))
      (bos (chi cartan q i 0) (if i = 0 then 1 else 0) (x1 q)) = 0
    rw [hd, hl]
    fin_cases i
    · change serre q 3 (bos (chi cartan q 0 1) 0 (x2 q)) (bos (chi cartan q 0 0) 1 (x1 q)) = 0
      rw [chi01, val_sq]; exact serre_three_bos_right e2 _
    · change serre q 3 (bos (chi cartan q 1 1) 1 (x2 q)) (bos (chi cartan q 1 0) 0 (x1 q)) = 0
      rw [chi10, chi11, val_sq]; exact serre_three_bos_left e2
  · exact absurd rfl h

section Ops

variable {q}

/-- The rules for `e'₁` on `F₁₂` and `F₁₂₂`, from its rules on `F₁` and `F₂`. -/
theorem e0_vanish (hu : ∀ n, IsUnit (qInt q (n + 1))) {e : Uq q →ₗ[K] Uq q} (h1 : e 1 = 0)
    (hs : ∀ x, e (x1 q * x) = x + (((q ^ 2)⁻¹ : Kˣ) : K) ^ 2 • (x1 q * e x))
    (ho : ∀ x, e (x2 q * x) = ((q ^ 2 : Kˣ) : K) • (x2 q * e x)) (b c d : ℕ) :
    e (dp q (x12 q) b * (dp (q ^ 2) (x122 q) c * (dp q (x2 q) d * 1))) = 0 := by
  rw [val_sq_inv] at hs
  rw [val_sq] at ho
  have h2 := q2p2 q
  have r12 : ∀ x, e (x12 q * x) = 𝐩 ^ 2 • (x12 q * e x) := by
    intro x
    simp only [x12, sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, hs, ho, mul_add,
      mul_smul_comm]
    linear_combination (norm := module) 𝐩 ^ 2 • (h2 • (x2 q * (x1 q * e x)))
      - (𝐪 ^ 2 * 𝐩 ^ 2) • (h2 • (x1 q * (x2 q * e x)))
  have rQ : ∀ x, e (Q q * x) = (1 : K) • (Q q * e x) := by
    intro x
    have : Q q = x2 q * x12 q - x12 q * x2 q := rfl
    simp only [this, sub_mul, mul_assoc, map_sub, r12, ho, mul_smul_comm]
    linear_combination (norm := module) h2 • (x2 q * (x12 q * e x)) - h2 • (x12 q * (x2 q * e x))
  have r122 : ∀ x, e (x122 q * x) = (1 : K) • (x122 q * e x) := by
    intro x
    apply two_cancel hu
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, two_smul_x122 hu, rQ]
  rw [e_dp_mul r12, e_dp_mul r122, e_dp_mul ho, h1]; simp

/-- The rules for `e'₂` on `F₂₁` and `F₂₂₁`. -/
theorem e1_vanish (hu : ∀ n, IsUnit (qInt q (n + 1))) {e : Uq q →ₗ[K] Uq q} (h1 : e 1 = 0)
    (hs : ∀ x, e (x2 q * x) = x + 𝐩 ^ 2 • (x2 q * e x))
    (ho : ∀ x, e (x1 q * x) = ((q ^ 2 : Kˣ) : K) • (x1 q * e x)) (a b c : ℕ) :
    e (dp (q ^ 2) (x122' q) c * (dp q (x12' q) b * (dp (q ^ 2) (x1 q) a * 1))) = 0 := by
  rw [val_sq] at ho
  have h2 := q2p2 q
  have r12 : ∀ x, e (x12' q * x) = (1 : K) • (x12' q * e x) := by
    intro x
    simp only [x12', sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, hs, ho, mul_add,
      mul_smul_comm]
    linear_combination (norm := module) h2 • (x1 q * (x2 q * e x))
      - 𝐪 ^ 2 • (h2 • (x2 q * (x1 q * e x)))
  have r122 : ∀ x, e (x122' q * x) = 𝐩 ^ 2 • (x122' q * e x) := by
    intro x
    have hQ : qInt q 2 • x122' q = x12' q * x2 q - x2 q * x12' q := by
      rw [← sig_x122, ← map_smul, two_smul_x122 hu]
      have : Q q = x2 q * x12 q - x12 q * x2 q := rfl
      rw [this, map_sub, sig_mul, sig_mul, sig_x12, sig_F]
    apply two_cancel hu
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, hQ]
    simp only [sub_mul, mul_assoc, map_sub, r12, hs, mul_add, mul_smul_comm]
    module
  rw [e_dp_mul r122, e_dp_mul r12, e_dp_mul ho, h1]; simp

theorem f0_B (hu : ∀ n, IsUnit (qInt q (n + 1))) (k : KashiwaraOps cartan q 0) (a b c d : ℕ) :
    k.f (B q (a, b, c, d)) = B q (a + 1, b, c, d) := by
  have h0 := e0_vanish hu k.e_one
    (fun x => by have := k.e_F_mul 0 x; rw [if_pos rfl] at this; rw [← chi, chi00] at this; exact this)
    (fun x => by have := k.e_F_mul 1 x; rw [if_neg (by decide), zero_add] at this
                 rw [← chi, chi01] at this; exact this) b c d
  have h1 := k.f_dp a _ h0
  have hd : q ^ cartan.d 0 = q ^ 2 := rfl
  rw [hd] at h1
  simpa only [B, mul_assoc, mul_one] using h1

theorem f1_B' (hu : ∀ n, IsUnit (qInt q (n + 1))) (k : KashiwaraOps cartan q 1) (a b c d : ℕ) :
    k.f (B' q (a, b, c, d)) = B' q (a, b, c, d + 1) := by
  have h0 := e1_vanish hu k.e_one
    (fun x => by have := k.e_F_mul 1 x; rw [if_pos rfl] at this; rw [← chi, chi11] at this; exact this)
    (fun x => by have := k.e_F_mul 0 x; rw [if_neg (by decide), zero_add] at this
                 rw [← chi, chi10] at this; exact this) a b c
  have h1 := k.f_dp d _ h0
  have hd : q ^ cartan.d 1 = q := pow_one q
  rw [hd] at h1
  simpa only [B', mul_assoc, mul_one] using h1

variable (hu : ∀ n, IsUnit (qInt q (n + 1))) (hu2 : ∀ n, IsUnit (qInt (q ^ 2) (n + 1)))
include hu hu2

/-- The PBW basis of the word `(2,1,2,1)`. -/
theorem coords' : Coords (B' q) (co q ∘ₗ sig cartan q) :=
  Coords.sig cartan q (coords hu hu2) (sig_B q)

/-- **Kashiwara's operators exist** on `U_q^-(B₂)`, for both vertices. -/
theorem exists_kashiwaraOps (i : Fin 2) : Nonempty (KashiwaraOps cartan q i) := by
  have he1 : ∀ i, ePart cartan q (i := i) (fun j k h => serre_bos q i j k h) 1 = 0 :=
    fun i => ePart_one cartan q _
  have heF : ∀ i j x, ePart cartan q (i := i) (fun j k h => serre_bos q i j k h) (F cartan q j * x)
      = (if i = j then x else 0) + chi cartan q i j •
        (F cartan q j * ePart cartan q (i := i) (fun j k h => serre_bos q i j k h) x) :=
    fun i => ePart_F_mul cartan q _
  fin_cases i
  · have hself := fun x => heF 0 0 x
    have hoth := fun x => heF 0 1 x
    simp only [if_true, chi00] at hself
    simp only [show ¬ ((0 : Fin 2) = 1) by decide, if_false, zero_add, chi01] at hoth
    obtain ⟨f, hf⟩ := exists_fPart hu2 hself (coords hu hu2).basis
      (fun n m => by simp [B, mul_assoc])
      (fun m => by simpa [B, mul_assoc] using e0_vanish hu (he1 0) hself hoth m.1 m.2.1 m.2.2)
    exact ⟨⟨_, f, he1 0, heF 0, hf⟩⟩
  · have hself := fun x => heF 1 1 x
    have hoth := fun x => heF 1 0 x
    simp only [if_true, chi11] at hself
    simp only [show ¬ ((1 : Fin 2) = 0) by decide, if_false, zero_add, chi10] at hoth
    let eq : ℕ × ℕ × ℕ × ℕ ≃ ℕ × ℕ × ℕ × ℕ :=
      ⟨fun m => (m.2.2.2, m.2.2.1, m.2.1, m.1), fun m => (m.2.2.2, m.2.2.1, m.2.1, m.1),
        fun _ => rfl, fun _ => rfl⟩
    obtain ⟨f, hf⟩ := exists_fPart hu hself ((coords' hu hu2).basis.reindex eq)
      (fun n m => by simp [B', eq, mul_assoc])
      (fun m => by simpa [B', eq, mul_assoc] using e1_vanish hu (he1 1) hself hoth m.2.2 m.2.1 m.1)
    have hd : q ^ cartan.d 1 = q := pow_one q
    exact ⟨⟨_, f, he1 1, heF 1, by
      change ∀ (n : ℕ) u, _ → f (dp (q ^ cartan.d 1) (F cartan q 1) n * u) =
        dp (q ^ cartan.d 1) (F cartan q 1) (n + 1) * u
      rw [hd]; exact hf⟩⟩

end Ops

/-! ### The theorem -/

/-- The subtractions in `M` are exact. -/
theorem M_exact (c : Dat) : (M c).1 + pi1 c = c.1 + c.2.1 + c.2.2.1 ∧ (M c).2.1 + pi2 c = 2 * pi1 c ∧
    (M c).2.2.1 + pi1 c = pi2 c ∧ (M c).2.2.2 + pi2 c = c.2.1 + 2 * c.2.2.1 + c.2.2.2 := by
  obtain ⟨a, b, c, d⟩ := c
  simp only [M, pi1, pi2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

theorem pi1_M (c : Dat) : pi1 (M c) = c.2.1 + c.2.2.1 := by
  obtain ⟨h1, h2, h3, h4⟩ := M_exact c
  generalize M c = c' at *
  obtain ⟨a', b', c', d'⟩ := c'
  obtain ⟨a, b, c, d⟩ := c
  simp only [pi1, pi2] at *
  rcases min_choice (a + b) (a + d) with e | e <;> omega

theorem pi2_M (c : Dat) : pi2 (M c) = c.2.1 + 2 * c.2.2.1 := by
  obtain ⟨h1, h2, h3, h4⟩ := M_exact c
  generalize M c = c' at *
  obtain ⟨a', b', c', d'⟩ := c'
  obtain ⟨a, b, c, d⟩ := c
  simp only [pi1, pi2] at *
  rcases min_choice (a + b) (a + d) with e | e <;> omega

theorem M_M (c : Dat) : M (M c) = c := by
  have h1 := M_exact c
  have h2 := M_exact (M c)
  rw [pi1_M, pi2_M] at h2
  generalize pi1 c = p₁ at *
  generalize pi2 c = p₂ at *
  generalize M (M c) = c₂ at *
  generalize M c = c₁ at *
  obtain ⟨a, b, c, d⟩ := c
  obtain ⟨a₁, b₁, c₁, d₁⟩ := c₁
  obtain ⟨a₂, b₂, c₂, d₂⟩ := c₂
  simp only [Prod.mk.injEq] at *
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

theorem wt_M (c : Dat) : wt (M c) = wt c := by
  obtain ⟨a, b, c, d⟩ := c
  simp only [wt, M, pi1, pi2, Prod.mk.injEq]
  refine ⟨?_, ?_⟩ <;> omega

theorem wt_finite (μ : ℕ × ℕ) : {c | wt c = μ}.Finite := by
  refine (Set.finite_Iic ((μ.1, μ.1, μ.1, μ.2) : Dat)).subset ?_
  rintro ⟨a, b, c, d⟩ rfl
  simp only [Set.mem_Iic, wt, Prod.mk_le_mk]; omega

/-- **Salisbury–Schultze–Tingley, Lemma 2.17** (Berenstein–Zelevinsky, Theorem 3.1). Let `K` be a commutative ring,
`q` a unit of `K`, and `S` a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `f̃₁`, `f̃₂` be Kashiwara's operators
on `U_q^-(B₂)`. Then the PBW basis of each of the two reduced words spans `L(∞)` over `S`; its classes
modulo `q L(∞)` are the elements of `B(∞)`, each once; and the two Lusztig data of one element of `B(∞)`
are related by `M`.
Cited result: arxiv-1606.01978v2#lemma:2.17 (part; missing:
the last sentence, on a braid move inside a longer reduced word) -/
theorem isCrystalPair [Nontrivial K] {S : Subring K} {q : Kˣ} (hS : AtZero S q)
    (k : ∀ i, KashiwaraOps cartan q i) :
    IsCrystalPair S q (fun i => (k i).f) 1 (B q) (B' q) M := by
  have hB0 : B q (0, 0, 0, 0) = 1 := by simp [B]
  rw [← hB0]
  refine crystal_of_compare hS wt_finite (coords (hu1 hS) (hu2 hS)).linearIndependent
    ⟨fun c d h => by rw [← M_M c, h, M_M], fun c => ⟨M c, M_M c⟩⟩ wt_M ?_
    (s₀ := fun c => (c.1 + 1, c.2.1, c.2.2.1, c.2.2.2))
    (s₁ := fun c => (c.1, c.2.1, c.2.2.1, c.2.2.2 + 1))
    (fun c => f0_B (hu1 hS) (k 0) _ _ _ _) (fun c => f1_B' (hu1 hS) (k 1) _ _ _ _)
    (fun c => by simp only [wt, Prod.mk_add_mk, Prod.mk.injEq]; omega)
    (fun c => by simp only [wt, Prod.mk_add_mk, Prod.mk.injEq]; omega) ?_
  · rintro ⟨a, b, c, d⟩
    obtain ⟨-, θ, h1, h2⟩ := link hS _ a b c d rfl
    exact ⟨θ, h1, Lead.sig cartan q (sig_B q) h2⟩
  · rintro ⟨a, b, c, d⟩
    rcases a with _ | a
    · rcases Nat.eq_zero_or_pos (b + c + d) with h | h
      · left
        obtain ⟨rfl, rfl, rfl⟩ : b = 0 ∧ c = 0 ∧ d = 0 := by omega
        rfl
      · right; right
        refine ⟨((M (0, b, c, d)).1, (M (0, b, c, d)).2.1, (M (0, b, c, d)).2.2.1,
          (M (0, b, c, d)).2.2.2 - 1), M_eq_of ⟨rfl, rfl, rfl, ?_⟩⟩
        simp only [M, pi2]; omega
    · right; left; exact ⟨(a, b, c, d), rfl⟩

/-- The map `M` in the form of the paper, over `ℤ`. -/
theorem M_eq (c₁ c₁₂ c₁₂₂ c₂ : ℕ) : let c' := M (c₁, c₁₂, c₁₂₂, c₂)
    let p₁ : ℤ := min (min ((c₁ : ℤ) + c₁₂) (c₁ + c₂)) (c₁₂₂ + c₂)
    let p₂ : ℤ := min (min (2 * (c₁ : ℤ) + c₁₂) (2 * c₁ + c₂)) (2 * c₁₂₂ + c₂)
    (c'.1 : ℤ) = c₁ + c₁₂ + c₁₂₂ - p₁ ∧ (c'.2.1 : ℤ) = 2 * p₁ - p₂ ∧
      (c'.2.2.1 : ℤ) = p₂ - p₁ ∧ (c'.2.2.2 : ℤ) = c₁₂ + 2 * c₁₂₂ + c₂ - p₂ := by
  simp only [M, pi1, pi2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega

/-- `M` is the positional transition map `moveB2` read by roots. -/
theorem M_eq_moveB2 (a b c d : ℕ) :
    MathlibExt.CitedPBWCrystal.moveB2 (a, b, c, d) =
      (((M (a, b, c, d)).2.2.2 : ℤ), ((M (a, b, c, d)).2.2.1 : ℤ), ((M (a, b, c, d)).2.1 : ℤ),
        ((M (a, b, c, d)).1 : ℤ)) := by
  obtain ⟨h1, h2, h3, h4⟩ := M_eq a b c d
  rw [h1, h2, h3, h4]; rfl

end QuantumWeight.PBWCrystal.B2
