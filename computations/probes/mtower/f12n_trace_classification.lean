/-
F12n: the full classification of traces and states behind the mass tower, with the
multiplicity of each class. The owner (2026-12-01, verbatim): *"dont need conditional neccssary
if we know we have exhuasted all classes of traces. is ther cohomolgical argument that these
are it? missing one or two?"* and *"explore to see if we can clasify fully the missing
traces... formalize mass tower defn in this language."* Formalised first (#10604).

Conventions. H_n = H_n(q): generators T_i with T_i² = 1 + h T_i, h = q − q⁻¹ (eigenvalues q, −q⁻¹),
the convention of F12h. The Ocneanu/Markov trace tr_z: tr(x T_n) = z tr(x) for x ∈ H_{n-1}.
Convention D: z_D = q³/(q² + 1) (F12h `trz_e_D`).

Named premises (cited, not proved here):
* (IM) Iwahori–Matsumoto: H_3 has basis T_w (w ∈ S_3), and T_w T_s = T_{ws} if ℓ(ws) > ℓ(w),
  else T_{ws} + h T_w (and the mirror rule for T_s T_w). The 8 non-trivial equations
  t(T_w T_s) = t(T_s T_w) below are read off from it (and re-derived in exact sympy in
  `f12n_trace_classification_probe.py`). That checking generators suffices is proved here
  (`trace_of_generators`).
* (CF) the Jones–Wenzl content formula for Ocneanu weights (used only in §6; it is checked
  in exact sympy against the H_3 linear algebra for all three λ ⊢ 3,
  `f12n_trace_classification_probe.py`).
* (EO) Etingof–Ostrik (arXiv math/0302130, Thm "main" and §Examples) / Bichon
  (arXiv math/0111114): fibre functors on Rep U_q(sl₂), q not a root of unity, are the pairs
  (V, E), E nondegenerate with Tr(E (Eᵗ)⁻¹) = −q − q⁻¹, up to isomorphism of pairs; a pair is
  determined up to isomorphism by the conjugacy class of S_E = E(Eᵗ)⁻¹ (Bourbaki, cited by EO).
* (U) Aut_⊗(Id_C) ≅ Hom(U_C, k^×) for a semisimple rigid C, U_C the universal grading group,
  and pivotal structures form a torsor over Aut_⊗(Id_C) (EGNO). Here U_C = ℤ/2 because
  V_1 ⊗ V_{k+1} = V_{k+2} ⊕ V_k; this part is proved (`grading_char_classification`).

Proved here, sorry-free, standard axioms only.
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

namespace F12n

/-! ## §0 Traciality is checked on generators -/

/-- A linear functional that commutes with every generator is a trace on the whole algebra.
This makes the H_3 equations (`IsTraceH3`, products with T_1, T_2 only) exhaustive. -/
theorem trace_of_generators {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (t : A →ₗ[R] R) (S : Set A) (hS : Algebra.adjoin R S = ⊤)
    (h : ∀ x : A, ∀ s ∈ S, t (x * s) = t (s * x)) : ∀ x y : A, t (x * y) = t (y * x) := by
  intro x y
  have hy : y ∈ Algebra.adjoin R S := by rw [hS]; trivial
  revert x
  induction hy using Algebra.adjoin_induction with
  | mem s hs => exact fun x => h x s hs
  | algebraMap r => intro x; simp [Algebra.commutes]
  | add a b _ _ ha hb => intro x; simp [mul_add, add_mul, map_add, ha x, hb x]
  | mul a b _ _ ha hb =>
    intro x
    rw [← mul_assoc, hb (x * a), ← mul_assoc, ha (b * x), mul_assoc]

variable {K : Type*} [Field K]

/-! ## §1 All traces on H_2 and H_3: dimension p(n) -/

/-- H_2 is commutative, so every functional is a trace (dimension 2 = p(2)). Its Gram
determinant on the basis {1, T}: the trace is a symmetrising form iff t(T) ∉ {q t(1), −q⁻¹ t(1)},
i.e. iff both character weights are nonzero. -/
theorem H2_gram_det (q t1 tT : K) (hq : q ≠ 0) :
    t1 * ((q - q⁻¹) * tT + t1) - tT * tT = -((tT - q * t1) * (tT + q⁻¹ * t1)) := by
  field_simp; ring

/-- Values of a functional on the basis T_e, T_1, T_2, T_12, T_21, T_121 of H_3. -/
structure H3Val (K : Type*) where
  (e a b ab ba aba : K)

/-- The trace equations t(T_w T_s) = t(T_s T_w), s ∈ {T_1, T_2}, read off from (IM); the
trivial ones (w = e, w = s) are omitted. -/
def IsTraceH3 (q : K) (t : H3Val K) : Prop :=
  t.ab = t.ba ∧                              -- w = 1,  s = 2  (and w = 2, s = 1)
  t.aba = (q - q⁻¹) * t.ab + t.b ∧           -- w = 12, s = 1
  (q - q⁻¹) * t.ab + t.a = t.aba ∧           -- w = 12, s = 2
  (q - q⁻¹) * t.ba + t.b = t.aba ∧           -- w = 21, s = 1
  t.aba = (q - q⁻¹) * t.ba + t.a ∧           -- w = 21, s = 2
  t.ab = t.ba                                -- w = 121, s = 1, 2

/-- The trace with free values (e, a, ab). -/
def mkTrace (q e a ab : K) : H3Val K := ⟨e, a, a, ab, ab, (q - q⁻¹) * ab + a⟩

theorem mkTrace_isTrace (q e a ab : K) : IsTraceH3 q (mkTrace q e a ab) := by
  show (ab = ab) ∧ ((q - q⁻¹) * ab + a = (q - q⁻¹) * ab + a) ∧
    ((q - q⁻¹) * ab + a = (q - q⁻¹) * ab + a) ∧ ((q - q⁻¹) * ab + a = (q - q⁻¹) * ab + a) ∧
    ((q - q⁻¹) * ab + a = (q - q⁻¹) * ab + a) ∧ (ab = ab)
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **(1) Exhaustion on H_3.** Every trace is `mkTrace q e a ab`: the trace space is K³,
dimension 3 = p(3) = #classes of S_3 (T_1 ~ T_2, T_12 ~ T_21, T_121 determined). -/
theorem trace_H3_classification (q : K) (t : H3Val K) (ht : IsTraceH3 q t) :
    t = mkTrace q t.e t.a t.ab := by
  obtain ⟨h1, h2, h3, -, -, -⟩ := ht
  obtain ⟨e, a, b, ab, ba, aba⟩ := t
  simp only at h1 h2 h3
  have hb : b = a := by linear_combination -h3 - h2
  have hba : ba = ab := h1.symm
  have haba : aba = (q - q⁻¹) * ab + a := by linear_combination h2 + hb
  subst hb hba haba
  rfl

/-- The three irreducible characters (values on T_e, T_1, T_12): trivial, sign, standard. -/
def chi3 (q : K) : H3Val K := mkTrace q 1 q (q ^ 2)
def chi111 (q : K) : H3Val K := mkTrace q 1 (-q⁻¹) (q⁻¹ ^ 2)
def chi21 (q : K) : H3Val K := mkTrace q 2 (q - q⁻¹) (-1)

theorem chi3_aba (q : K) (hq : q ≠ 0) : (chi3 q).aba = q ^ 3 := by
  simp [chi3, mkTrace]; field_simp; ring
theorem chi111_aba (q : K) (hq : q ≠ 0) : (chi111 q).aba = -(q⁻¹) ^ 3 := by
  simp [chi111, mkTrace]; field_simp; ring
theorem chi21_aba (q : K) : (chi21 q).aba = 0 := by simp [chi21, mkTrace]

/-- χ_21 is the character of a genuine 2-dim representation: T_1, T_2 below satisfy the Hecke
relation and the braid relation, and their traces are (2, h, −1, 0). -/
def rT1 (q : K) : Matrix (Fin 2) (Fin 2) K := !![q, 0; 0, -q⁻¹]
def rT2 (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![-(1 / (q * (q ^ 2 + 1))), 1; (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2, q ^ 3 / (q ^ 2 + 1)]

theorem rep21_relations (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    rT1 q * rT1 q = 1 + (q - q⁻¹) • rT1 q ∧
    rT2 q * rT2 q = 1 + (q - q⁻¹) • rT2 q ∧
    rT1 q * rT2 q * rT1 q = rT2 q * rT1 q * rT2 q := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [rT1, rT2, Matrix.mul_apply, Fin.sum_univ_two] <;> field_simp <;> ring

theorem rep21_traces (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    Matrix.trace (rT1 q) = q - q⁻¹ ∧ Matrix.trace (rT2 q) = q - q⁻¹ ∧
    Matrix.trace (rT1 q * rT2 q) = -1 ∧ Matrix.trace (rT1 q * rT2 q * rT1 q) = 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [rT1, rT2, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two] <;>
    field_simp <;> ring

/-- Character weights of a trace (coordinates in the basis χ_3, χ_21, χ_111). -/
def D3 (q : K) : K := (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1)
def W3 (q e a ab : K) : K := (e + a * q * (q ^ 2 + 2) + ab * q ^ 2 * (q ^ 2 + 1)) / D3 q
def W21 (q e a ab : K) : K := q * (e * q + a * (q ^ 2 - 1) - ab * q) / (q ^ 4 + q ^ 2 + 1)
def W111 (q e a ab : K) : K := q ^ 2 * (e * q ^ 4 - a * q * (2 * q ^ 2 + 1) + ab * (q ^ 2 + 1)) / D3 q

/-- **Every trace on H_3 is a unique combination of the three irreducible characters**
(generic q: q ≠ 0, q² + 1 ≠ 0, q⁴ + q² + 1 ≠ 0). Together with `trace_H3_classification`
this is (HH₀ H_3)* = span{χ_λ}, dimension p(3) = 3. -/
theorem trace_H3_char_decomp (q e a ab : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    e = W3 q e a ab + 2 * W21 q e a ab + W111 q e a ab ∧
    a = q * W3 q e a ab + (q - q⁻¹) * W21 q e a ab - q⁻¹ * W111 q e a ab ∧
    ab = q ^ 2 * W3 q e a ab - W21 q e a ab + q⁻¹ ^ 2 * W111 q e a ab := by
  unfold W3 W21 W111 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_, ?_⟩ <;> (field_simp; subst hP hQ; ring)

/-- Independence: the weights of a character are its indicator (so the χ_λ are a basis). -/
theorem chars_independent (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    (W3 q 1 q (q ^ 2), W21 q 1 q (q ^ 2), W111 q 1 q (q ^ 2)) = (1, 0, 0) ∧
    (W3 q 2 (q - q⁻¹) (-1), W21 q 2 (q - q⁻¹) (-1), W111 q 2 (q - q⁻¹) (-1)) = (0, 1, 0) ∧
    (W3 q 1 (-q⁻¹) (q⁻¹ ^ 2), W21 q 1 (-q⁻¹) (q⁻¹ ^ 2), W111 q 1 (-q⁻¹) (q⁻¹ ^ 2)) = (0, 0, 1) := by
  unfold W3 W21 W111 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_, ?_⟩ <;> simp only [Prod.mk.injEq] <;> refine ⟨?_, ?_, ?_⟩ <;>
    (field_simp; subst hP hQ; ring)

/-! ## §2 Tower-coherent traces: the Ocneanu Markov family -/

/-- Markov condition on H_3 (normalised, t(1) = 1): tr(T_1) = z (from H_2),
tr(1·T_2) = z·tr(1), tr(T_1 T_2) = z·tr(T_1). -/
def IsMarkovH3 (z : K) (t : H3Val K) : Prop :=
  t.e = 1 ∧ t.a = z ∧ t.b = z * t.e ∧ t.ab = z * t.a

/-- **(2) The Markov condition cuts the 3-dim trace space to one curve**: for each z there is
exactly one Markov trace on H_3, t = (1, z, z, z², z², hz² + z) (Ocneanu, at n = 3). -/
theorem markov_H3_unique (q z : K) (t : H3Val K) (ht : IsTraceH3 q t) (hm : IsMarkovH3 z t) :
    t = mkTrace q 1 z (z ^ 2) := by
  rw [trace_H3_classification q t ht]
  obtain ⟨he, ha, -, hab⟩ := hm
  rw [he, ha, hab, ha]; ring_nf

theorem markov_H3_exists (q z : K) :
    IsTraceH3 q (mkTrace q 1 z (z ^ 2)) ∧ IsMarkovH3 z (mkTrace q 1 z (z ^ 2)) := by
  refine ⟨mkTrace_isTrace q 1 z (z ^ 2), ?_⟩
  simp [IsMarkovH3, mkTrace]; ring

/-- The Ocneanu weights on H_3 in closed form. -/
theorem markov_weights (q z : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W3 q 1 z (z ^ 2) = (q * z + 1) * (q ^ 3 * z + q * z + 1) / D3 q ∧
    W21 q 1 z (z ^ 2) = q * (q - z) * (q * z + 1) / (q ^ 4 + q ^ 2 + 1) ∧
    W111 q 1 z (z ^ 2) = q ^ 2 * (q - z) * (q ^ 3 - (q ^ 2 + 1) * z) / D3 q := by
  unfold W3 W21 W111 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_, ?_⟩ <;> (field_simp; subst hP hQ; ring)

/-- Location of z_D: the Temperley–Lieb point. W_111(z) = 0 iff z = q (trivial quotient) or
z = z_D = q³/(q²+1) (convention D, the SU(2)/TL quotient). -/
theorem W111_zero_iff (q z : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W111 q 1 z (z ^ 2) = 0 ↔ z = q ∨ z = q ^ 3 / (q ^ 2 + 1) := by
  rw [(markov_weights q z hq h2 h4).2.2]
  have hD : D3 q ≠ 0 := by unfold D3; exact mul_ne_zero h2 h4
  rw [div_eq_zero_iff, or_iff_left hD]
  constructor
  · intro h
    rcases mul_eq_zero.1 h with h | h
    · rcases mul_eq_zero.1 h with h | h
      · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h) hq
      · left; linear_combination -h
    · right; field_simp; linear_combination -h
  · rintro (h | h)
    · rw [h]; ring
    · rw [h]; field_simp; ring

/-- The point z = 0 is τ₀: the Markov trace at z = 0 is t(T_w) = δ_{w,1}. -/
theorem markov_zero_is_tau0 (q : K) : mkTrace q 1 0 (0 ^ 2) = ⟨1, 0, 0, 0, 0, 0⟩ := by
  simp [mkTrace]

/-- **Uniqueness of τ₀ among Markov traces**: the only Markov trace vanishing on T_1 is τ₀. -/
theorem tau0_unique_markov (q z : K) (t : H3Val K) (ht : IsTraceH3 q t) (hm : IsMarkovH3 z t)
    (hT : t.a = 0) : t = ⟨1, 0, 0, 0, 0, 0⟩ := by
  have hz : z = 0 := by rw [← hm.2.1, hT]
  rw [markov_H3_unique q z t ht hm, hz, markov_zero_is_tau0]

/-- The row/column automorphism σ (T ↦ −T⁻¹) acts on the Markov family by z ↦ h − z and
transposes the weights: W_3(h − z) = W_111(z), W_21(h − z) = W_21(z). So τ₀∘σ is the Markov
trace at z = h, and σ(z_D) = h − z_D = −1/(q(q²+1)). -/
theorem sigma_transposes (q z : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W3 q 1 (q - q⁻¹ - z) ((q - q⁻¹ - z) ^ 2) = W111 q 1 z (z ^ 2) ∧
    W21 q 1 (q - q⁻¹ - z) ((q - q⁻¹ - z) ^ 2) = W21 q 1 z (z ^ 2) := by
  unfold W3 W21 W111 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_⟩ <;> (field_simp; subst hP hQ; ring)

theorem sigma_zD (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) :
    q - q⁻¹ - q ^ 3 / (q ^ 2 + 1) = -(1 / (q * (q ^ 2 + 1))) := by
  field_simp; ring

/-- The mirror point z̄_D = z_D − h equals −σ(z_D) = 1/(q(q²+1)); it is the convention-D value
with q ↦ q⁻¹, z_D(q⁻¹). -/
theorem zbarD_eq (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h2' : 1 + q ^ 2 ≠ 0) :
    q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹) = 1 / (q * (q ^ 2 + 1)) ∧
    q⁻¹ ^ 3 / (q⁻¹ ^ 2 + 1) = 1 / (q * (q ^ 2 + 1)) := by
  refine ⟨?_, ?_⟩
  · field_simp; ring
  · have : q⁻¹ ^ 2 + 1 ≠ 0 := by
      rw [inv_pow]; intro h; apply h2'; field_simp at h; linear_combination h
    field_simp; ring

/-- Positivity on H_3 at real q > 1: for every z in [0, h], all three weights are > 0
(the faithful positive segment; endpoints τ₀ and τ₀∘σ). -/
theorem markov_H3_pos_segment (q z : ℝ) (hq : 1 < q) (hz0 : 0 ≤ z) (hzh : z ≤ q - q⁻¹) :
    0 < W3 q 1 z (z ^ 2) ∧ 0 < W21 q 1 z (z ^ 2) ∧ 0 < W111 q 1 z (z ^ 2) := by
  have hq0 : (0 : ℝ) < q := by linarith
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  have h4 : q ^ 4 + q ^ 2 + 1 ≠ 0 := by positivity
  obtain ⟨e3, e21, e111⟩ := markov_weights q z hq0.ne' h2 h4
  have hinv : 0 < q⁻¹ := inv_pos.2 hq0
  have hzq : z < q := by linarith
  have hD : 0 < D3 q := by unfold D3; positivity
  -- z ≤ h < z_D, i.e. (q² + 1) z < q³
  have hzD : (q ^ 2 + 1) * z < q ^ 3 := by
    have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
    nlinarith [mul_le_mul_of_nonneg_left hzh (by positivity : (0:ℝ) ≤ q ^ 2 + 1)]
  rw [e3, e21, e111]
  refine ⟨by positivity, ?_, ?_⟩
  · apply div_pos _ (by positivity)
    exact mul_pos (mul_pos hq0 (by linarith)) (by positivity)
  · apply div_pos _ hD
    exact mul_pos (mul_pos (by positivity) (by linarith)) (by linarith)

/-! ## §3 Pivotal structures: a torsor over Hom(ℤ/2, k^×), so exactly two -/

/-- A monoidal automorphism of the identity acts by a scalar ε k on V_k; compatibility with
V_1 ⊗ V_{k+1} = V_{k+2} ⊕ V_k on both summands. -/
def IsGradingChar (ε : ℕ → K) : Prop :=
  ε 0 = 1 ∧ ∀ k, ε 1 * ε (k + 1) = ε (k + 2) ∧ ε 1 * ε (k + 1) = ε k

/-- **(3) Exactly two**: ε k = ε₁^k with ε₁² = 1, so ε₁ = ±1 (universal grading group ℤ/2). -/
theorem grading_char_classification (ε : ℕ → K) (hε : IsGradingChar ε) :
    (ε 1 = 1 ∨ ε 1 = -1) ∧ ∀ k, ε k = ε 1 ^ k := by
  obtain ⟨h0, hcg⟩ := hε
  have hsq : ε 1 ^ 2 = 1 := by
    have := (hcg 0).2; rw [h0] at this; rw [sq]; simpa using this
  refine ⟨?_, ?_⟩
  · have : (ε 1 - 1) * (ε 1 + 1) = 0 := by linear_combination hsq
    rcases mul_eq_zero.1 this with h | h
    · left; linear_combination h
    · right; linear_combination h
  · intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      match k, ih with
      | 0, _ => simp [h0]
      | 1, _ => simp
      | n + 2, ih =>
        rw [← (hcg n).1, ih (n + 1) (by omega)]; ring

theorem grading_char_exist (s : K) (hs : s ^ 2 = 1) : IsGradingChar (fun k => s ^ k) := by
  refine ⟨by simp, fun k => ⟨by ring, ?_⟩⟩
  show s ^ 1 * s ^ (k + 1) = s ^ k
  calc s ^ 1 * s ^ (k + 1) = s ^ k * s ^ 2 := by ring
    _ = s ^ k := by rw [hs, mul_one]

/-- Chebyshev q-integers (as F12k): [0] = 0, [1] = 1, [n+2] = δ[n+1] − [n]. -/
def qi (δ : K) : ℕ → K
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

/-- The twisted pivotal structure has dimension function (−1)^k [k+1]: qi(−δ)(n) = (−1)^(n+1) qi δ n. -/
theorem qi_neg (δ : K) : ∀ n, qi (-δ) n = (-1) ^ (n + 1) * qi δ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi]
    | m + 2, ih =>
      show -δ * qi (-δ) (m + 1) - qi (-δ) m = (-1) ^ (m + 3) * (δ * qi δ (m + 1) - qi δ m)
      rw [ih (m + 1) (by omega), ih m (by omega)]; ring

/-- **The two pivotal structures give the SAME normalised trace on V_1^{⊗n}**: the sector V_k
occurs only for k ≡ n (mod 2), and d₋(V_k)/d₋(V_1)^n = d₊(V_k)/d₊(V_1)^n there. So the second
pivotal structure is invisible to every normalised state; it only flips the unnormalised loop
value to −[2] (the Kauffman-bracket sign). -/
theorem twisted_pivotal_same_normalised (δ : K) (m j : ℕ) :
    qi (-δ) (m + 1) / (qi (-δ) 2) ^ (m + 2 * j) = qi δ (m + 1) / (qi δ 2) ^ (m + 2 * j) := by
  have e2 : qi (-δ) 2 = -(qi δ 2) := by simp [qi]
  have e : qi (-δ) (m + 1) = (-1) ^ m * qi δ (m + 1) := by rw [qi_neg]; ring
  have hs : ((-1 : K) ^ (m + 2 * j)) = (-1) ^ m := by
    rw [pow_add, pow_mul]; norm_num
  rw [e, e2, neg_pow (qi δ 2), hs]
  exact mul_div_mul_left _ _ (pow_ne_zero m (neg_ne_zero.2 one_ne_zero))

/-! ## §3b Ring states on K₀ = ℤ[V_1] and positivity -/

/-- Positivity: for δ ≥ 2 every [k]_δ ≥ 0, monotone in k. -/
theorem qi_pos_mono (δ : ℝ) (hδ : 2 ≤ δ) : ∀ n, 0 ≤ qi δ n ∧ qi δ n ≤ qi δ (n + 1) := by
  intro n
  induction n with
  | zero => simp [qi]
  | succ n ih =>
    obtain ⟨h0, h1⟩ := ih
    refine ⟨le_trans h0 h1, ?_⟩
    show qi δ (n + 1) ≤ δ * qi δ (n + 1) - qi δ n
    nlinarith

/-- The pivotal value [2]_q = q + q⁻¹ ≥ 2 for q > 0, so the pivotal state is positive. -/
theorem two_le_qtwo (q : ℝ) (hq : 0 < q) : 2 ≤ q + q⁻¹ := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq.ne'
  nlinarith [sq_nonneg (q - 1), inv_pos.2 hq, sq_nonneg (q - q⁻¹)]

/-- The twisted pivotal structure has dim V_1 = −[2]_q < 0: positivity selects ε = +1. -/
theorem twisted_dim_neg (q : ℝ) (hq : 0 < q) : qi (-(q + q⁻¹)) 2 < 0 := by
  show -(q + q⁻¹) * 1 - 0 < 0
  have := inv_pos.2 hq; linarith

/-! ## §4 Fibre functors (Etingof–Ostrik / Bichon) and their dimension states -/

/-- The standard 2-dim fibre functor: E = antidiag(1, −q⁻¹), Tr(E⁻¹ Eᵗ) = −(q + q⁻¹). -/
def Estd (q : K) : Matrix (Fin 2) (Fin 2) K := !![0, 1; -q⁻¹, 0]
def EstdInv (q : K) : Matrix (Fin 2) (Fin 2) K := !![0, -q; 1, 0]

theorem Estd_fibre (q : K) (hq : q ≠ 0) :
    Estd q * EstdInv q = 1 ∧ Matrix.trace (EstdInv q * (Estd q).transpose) = -(q + q⁻¹) := by
  refine ⟨?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [Estd, EstdInv, Matrix.mul_apply, hq]
  · have hT : (Estd q).transpose = !![0, -q⁻¹; 1, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    rw [hT, Matrix.trace_fin_two]
    simp [EstdInv, Matrix.mul_apply, Fin.sum_univ_two]; ring

/-- Dimension 1 is impossible at generic q: for E = (e), Tr(E (Eᵗ)⁻¹) = 1, so 1 = −q − q⁻¹ forces
q² + q + 1 = 0 (q a primitive cube root of unity). Hence dim F(V_1) ≥ 2 for every fibre functor. -/
theorem fibre_dim_one (q e : K) (hq : q ≠ 0) (he : e ≠ 0) (h : e * e⁻¹ = -(q + q⁻¹)) :
    q ^ 2 + q + 1 = 0 := by
  rw [mul_inv_cancel₀ he] at h; field_simp at h; linear_combination h

/-- The cosquare always has determinant 1. -/
theorem cosquare_det {n : Type*} [Fintype n] [DecidableEq n] (E : Matrix n n K)
    (hE : IsUnit E.det) : (E⁻¹ * E.transpose).det = 1 := by
  rw [Matrix.det_mul, Matrix.det_nonsing_inv, Matrix.det_transpose, Ring.inverse_mul_cancel _ hE]

/-- **Dimension 2: the fibre functor is unique.** For a 2×2 invertible E with Tr = −[2] the
cosquare has det 1 and trace −[2], so its characteristic polynomial is (X + q)(X + q⁻¹); for
q² ≠ 1 its eigenvalues are distinct, so its conjugacy class, hence (EO/Bourbaki) the fibre
functor, is unique. Lean: the characteristic data are forced. -/
theorem dim2_cosquare_charpoly (q : K) (hq : q ≠ 0) (S : Matrix (Fin 2) (Fin 2) K) (hdet : S.det = 1)
    (htr : S.trace = -(q + q⁻¹)) (x : K) :
    x ^ 2 - S.trace * x + S.det = (x + q) * (x + q⁻¹) := by
  rw [hdet, htr]; field_simp; ring

/-- Dimension 3 exists (and generalises to every n ≥ 2 by E = B ⊕ I_{n−2}): with
B = antidiag(1, x), Tr = x + x⁻¹ + 1, so any root x of x² + (1 + q + q⁻¹)x + 1 = 0 gives a 3-dim
fibre functor, with dimension state δ = 3. -/
def E3 (x : K) : Matrix (Fin 3) (Fin 3) K := !![0, 1, 0; x, 0, 0; 0, 0, 1]
def E3Inv (x : K) : Matrix (Fin 3) (Fin 3) K := !![0, x⁻¹, 0; 1, 0, 0; 0, 0, 1]

theorem E3_fibre (q x : K) (hq : q ≠ 0) (hx : x ≠ 0)
    (hroot : x ^ 2 + (1 + q + q⁻¹) * x + 1 = 0) :
    E3 x * E3Inv x = 1 ∧ Matrix.trace (E3Inv x * (E3 x).transpose) = -(q + q⁻¹) := by
  refine ⟨?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [E3, E3Inv, Matrix.mul_apply, Fin.sum_univ_three, hx]
  · have hT : (E3 x).transpose = !![0, x, 0; 1, 0, 0; 0, 0, 1] := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    rw [hT, Matrix.trace_fin_three]
    simp [E3Inv, Matrix.mul_apply, Fin.sum_univ_three]
    have hx' : x * x⁻¹ = 1 := mul_inv_cancel₀ hx
    linear_combination x⁻¹ * hroot - (x + 1 + q + q⁻¹) * hx'

/-! ## §5 Symmetrising forms -/

/-- On H_2 a normalised trace (t(1) = 1, t(T) = z) is a symmetrising form iff z ≠ q and
z ≠ −q⁻¹ (`H2_gram_det`). Among Markov traces the non-symmetrising points on H_3 add
z = z_D (`W111_zero_iff`) and its σ-image; on the whole tower they are exactly z_N and h − z_N
(the SU(N) quotients and their transposes), by (CF). The faithful positive Markov traces at
real q > 1 are exactly the segment [0, h]. -/
theorem H2_symmetrising_iff (q z : K) (hq : q ≠ 0) :
    1 * ((q - q⁻¹) * z + 1) - z * z ≠ 0 ↔ z ≠ q ∧ z ≠ -q⁻¹ := by
  rw [H2_gram_det q 1 z hq]
  simp only [mul_one, neg_ne_zero, mul_ne_zero_iff, sub_ne_zero, ne_eq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1, fun h => h2 (by rw [h]; ring)⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, fun h => h2 (by linear_combination h)⟩

/-! ## §6 The mirror point z̄_D is NOT a positive trace at q₀ -/

/-- Content-formula weight (premise CF) of the column λ = (1^m) at a² = A:
Π_{j<m}(A q^{−j} − q^{j}) · h^m / (Π_{i=1}^{m}(q^i − q^{−i}) · (A − 1)^m). -/
def colW (q A : K) (m : ℕ) : K :=
  (∏ j ∈ Finset.range m, (A * q⁻¹ ^ j - q ^ j)) * (q - q⁻¹) ^ m /
    ((∏ i ∈ Finset.range m, (q ^ (i + 1) - q⁻¹ ^ (i + 1))) * (A - 1) ^ m)

/-- **z̄_D is not positive at q₀.** At q = 1.10998 (the probes' q₀; exact rational), the
Ocneanu trace at z̄_D = z_D − h has a negative weight on the column λ = (1⁵) (H_5). Here
A = a² = z̄_D/(z̄_D − h) = 1/(2 − q⁴). Every other point the paper uses (z_D, 0) is positive. -/
theorem zbarD_column5_neg :
    let q : ℚ := 110998 / 100000
    colW q (1 / (2 - q ^ 4)) 5 < 0 := by
  intro q
  simp only [colW, Finset.prod_range_succ, Finset.prod_range_zero, q]
  norm_num

/-- The same A from the definition: z̄_D/(z̄_D − h) = 1/(2 − q⁴). -/
theorem zbarD_A (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h24 : 2 - q ^ 4 ≠ 0) :
    (1 / (q * (q ^ 2 + 1))) / (1 / (q * (q ^ 2 + 1)) - (q - q⁻¹)) = 1 / (2 - q ^ 4) := by
  have : 1 / (q * (q ^ 2 + 1)) - (q - q⁻¹) = (2 - q ^ 4) / (q * (q ^ 2 + 1)) := by
    field_simp; ring
  rw [this]; field_simp

/-! ## §7 The Koide weight (X = 1) against the classification -/

section Koide
variable [CharZero K]

/-- The X = 1 (untwisted, fibre-functor dim 2) point on H_3: the ordinary trace of
(k²)^{⊗3} = 4·V_{3/2} ⊕ 2·V_{1/2}, normalised: weights (W_3, W_21, W_111) = (1/2, 1/4, 0). -/
def koideTrace (q : K) : H3Val K :=
  mkTrace q 1 (q / 2 + (q - q⁻¹) / 4) (q ^ 2 / 2 - 1 / 4)

theorem koideTrace_weights (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W3 q 1 (q / 2 + (q - q⁻¹) / 4) (q ^ 2 / 2 - 1 / 4) = 1 / 2 ∧
    W21 q 1 (q / 2 + (q - q⁻¹) / 4) (q ^ 2 / 2 - 1 / 4) = 1 / 4 ∧
    W111 q 1 (q / 2 + (q - q⁻¹) / 4) (q ^ 2 / 2 - 1 / 4) = 0 := by
  unfold W3 W21 W111 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_, ?_⟩ <;> (field_simp; subst hP hQ; ring)

/-- **Tower coherence (Markov) EXCLUDES the Koide weight at q² ≠ 1**: if the X = 1 point is a
Markov trace for any z, then q² = 1. -/
theorem koide_not_markov (q z : K) (hq : q ≠ 0)
    (h : koideTrace q = mkTrace q 1 z (z ^ 2)) : q ^ 2 = 1 := by
  simp only [koideTrace, mkTrace, H3Val.mk.injEq] at h
  obtain ⟨-, ha, -, hab, -, -⟩ := h
  have hz : z = q / 2 + (q - q⁻¹) / 4 := ha.symm
  rw [hz] at hab
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have : (q - q⁻¹) ^ 2 = 0 := by linear_combination (-16) * hab + 4 * hqq
  have h0 : q - q⁻¹ = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
  field_simp at h0; linear_combination h0

/-- At z_D the pivotal (X = K) weight is W_3 = (q⁴+1)/(q²+1)² = [4]/[2]³; it equals the Koide
1/2 iff (q² − 1)² = 0 (the pivotal symmetric weight exceeds the Koide 1/2 by (q²−1)²/(2(q²+1)²)). -/
theorem pivotal_vs_koide (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W3 q 1 (q ^ 3 / (q ^ 2 + 1)) ((q ^ 3 / (q ^ 2 + 1)) ^ 2) - 1 / 2
      = (q ^ 2 - 1) ^ 2 / (2 * (q ^ 2 + 1) ^ 2) := by
  unfold W3 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  field_simp; subst hP hQ; ring

end Koide

/-! ## §8 The mass tower in this language -/

/-- The three state choices of `def:mass-tower-colour-fidelity`, each a point of a classified
family: the K₀ ring state δ for the colour weights w_k = [k+1]_δ/δ^k and the coloured fidelity
states; the pivotal sign ε (§3); the Markov parameter of the slot trace (Molien = τ₀, F12i). -/
structure MassTowerStates (K : Type*) where
  (δ ε zSlot : K)

/-- The paper's choice: δ = [2]_q (pivotal), ε = +1, slot at z = 0 (τ₀ = Molien). -/
noncomputable def paperTower (q : K) : MassTowerStates K := ⟨q + q⁻¹, 1, 0⟩

def colourWeight (S : MassTowerStates K) (k : ℕ) : K := qi S.δ (k + 1) / S.δ ^ k

/-- **Each paper choice is forced by a named axiom, within its classified family**:
(i) pivotal: δ = ε·[2]_q with ε a grading character value (§3, so ε = ±1);
(ii) positive dimensions: δ > 0 (§3b), which forces ε = +1;
(iii) the slot trace is the Markov trace vanishing on T_1 (Frobenius normalisation,
`tau0_unique_markov`), so zSlot = 0.
Then S = paperTower q. -/
theorem paper_tower_forced (q : ℝ) (hq : 0 < q) (S : MassTowerStates ℝ)
    (hpiv : S.δ = S.ε * (q + q⁻¹)) (hε : S.ε = 1 ∨ S.ε = -1) (hpos : 0 < S.δ)
    (hslot : S.zSlot = 0) : S = paperTower q := by
  have hi := inv_pos.2 hq
  rcases hε with h | h
  · obtain ⟨δ, ε, z⟩ := S
    simp only at hpiv h hslot
    simp [paperTower, hpiv, h, hslot]
  · exfalso; rw [hpiv, h] at hpos; linarith

/-- The paper's colour weights are w_k = [k+1]_q/[2]_q^k (the pivotal Markov value of P_k). -/
theorem paper_colourWeight (q : K) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) (k : ℕ) :
    colourWeight (paperTower q) k =
      ((q ^ (k + 1) - (q ^ (k + 1))⁻¹) / (q - q⁻¹)) / (q + q⁻¹) ^ k := by
  unfold colourWeight paperTower
  congr 1
  -- qdim bridge (F12k S2), re-proved for this local `qi`
  have key : ∀ n, qi (q + q⁻¹) n = (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      match n, ih with
      | 0, _ => simp [qi]
      | 1, _ => simp [qi, div_self hd]
      | m + 2, ih =>
        show (q + q⁻¹) * qi (q + q⁻¹) (m + 1) - qi (q + q⁻¹) m = _
        rw [ih (m + 1) (by omega), ih m (by omega)]
        field_simp; ring
  exact key (k + 1)

/-! ## §9 Does any paper structure force rank τ(V₁) = 2?  (lead's items (4)/(7))

(a) **Braided** fibre functors: none at q⁴ ≠ 1. A braided functor to Vect sends the braiding
c = λ·T (any normalisation λ) to a symmetric flip, so both eigenvalues λq and −λq⁻¹ square to 1.
(b) **Unitary** (dagger, positive-definite) fibre functors: by Bichon–De Rijdt–Vaes
(arXiv math/0502018, Cor. "moneqao", "largemult"; premise BDV), they are the A_o(F₁) with
F₁F̄₁ = c·1, c < 0 for q > 0 (normalised |c| = 1) and Tr(F₁*F₁) = q + q⁻¹. The eigenvalues of
F₁*F₁ are positive with product |det F₁|² = 1, so n ≤ Tr = [2]_q (`n_le_sum_of_prod_one`), and
c < 0 with c^n = |det F₁|² > 0 forces n even (`even_of_neg_pow_pos`). With 2 ≤ n (EO), any
q with [2]_q < 4 forces **n = 2** (`unitary_rank_two`); q₀ qualifies (`q0_qtwo_lt_four`).
-/

/-- AM–GM in the form needed: positive reals with product 1 sum to at least their number. -/
theorem n_le_sum_of_prod_one {n : ℕ} (x : Fin n → ℝ) (hx : ∀ i, 0 < x i)
    (hp : ∏ i, x i = 1) : (n : ℝ) ≤ ∑ i, x i := by
  have hlog : ∑ i, Real.log (x i) = 0 := by
    rw [← Real.log_prod Finset.univ x (fun i _ => (hx i).ne'), hp, Real.log_one]
  have : ∑ i, Real.log (x i) ≤ ∑ i, (x i - 1) :=
    Finset.sum_le_sum fun i _ => Real.log_le_sub_one_of_pos (hx i)
  rw [hlog, Finset.sum_sub_distrib] at this
  simpa using this

/-- c < 0 and c^n > 0 (c^n = |det F|²) force n even. -/
theorem even_of_neg_pow_pos {c : ℝ} (hc : c < 0) {n : ℕ} (h : 0 < c ^ n) : Even n := by
  rcases Nat.even_or_odd n with he | ho
  · exact he
  · exact absurd h (not_lt.2 (Odd.pow_nonpos ho hc.le))

/-- **Unitarity forces rank 2 whenever [2]_q < 4.** -/
theorem unitary_rank_two (n : ℕ) (q : ℝ) (h2 : 2 ≤ n) (he : Even n)
    (hle : (n : ℝ) ≤ q + q⁻¹) (h4 : q + q⁻¹ < 4) : n = 2 := by
  have : (n : ℝ) < 4 := lt_of_le_of_lt hle h4
  have hn : n < 4 := by exact_mod_cast this
  obtain ⟨k, rfl⟩ := he
  omega

theorem q0_qtwo_lt_four : (110998 / 100000 : ℝ) + (110998 / 100000 : ℝ)⁻¹ < 4 := by norm_num

/-- (a) A braided fibre functor needs (λq)² = 1 and (λq⁻¹)² = 1, hence q⁴ = 1. -/
theorem braided_fibre_forces (q l : K) (hq : q ≠ 0) (h1 : (l * q) ^ 2 = 1)
    (h2 : (l * q⁻¹) ^ 2 = 1) : q ^ 4 = 1 := by
  have hl : l ^ 2 = q⁻¹ ^ 2 := by
    have := h1; rw [mul_pow] at this
    field_simp; linear_combination this
  rw [mul_pow, hl] at h2
  have h4 : q⁻¹ ^ 4 = 1 := by rw [← h2]; ring
  have := congrArg (·⁻¹) h4
  simpa [inv_pow] using this

/-! ## §10 Further classes (lead's list) -/

/-- dim HH₀(TL_n) = #{two-row shapes} = ⌊n/2⌋ + 1 (TL_n is the 2-row quotient of H_n). -/
theorem TL_HH0_dim (n : ℕ) :
    ((Finset.range (n + 1)).filter (fun j => 2 * j ≤ n)).card = n / 2 + 1 := by
  have : (Finset.range (n + 1)).filter (fun j => 2 * j ≤ n) = Finset.range (n / 2 + 1) := by
    ext j; simp only [Finset.mem_filter, Finset.mem_range]; omega
  rw [this, Finset.card_range]

/-- The derivative trace at z_D: W_111 has a SIMPLE zero at z_D, so d/dz tr_z |_{z_D} has a
nonzero weight on the ℓ(λ) = 3 block. At generic q it is an ordinary trace (a point of the
p(n)-dim space), a choice, not a modified trace. -/
theorem W111_simple_zero (q z : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W111 q 1 z (z ^ 2) = q ^ 2 * (q ^ 2 + 1) * (q - z) * (q ^ 3 / (q ^ 2 + 1) - z) / D3 q ∧
    q - q ^ 3 / (q ^ 2 + 1) = q / (q ^ 2 + 1) := by
  refine ⟨?_, ?_⟩
  · rw [(markov_weights q z hq h2 h4).2.2]
    unfold D3
    generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
    generalize hQ : q ^ 2 + 1 = Q at *
    field_simp; try (subst hP hQ; ring)
  · field_simp; ring

/-! ## §11 Which state Koide uses: block weights on TL₃ ≅ M₁ ⊕ M₂ (lead, 2026-12-01)

For a trace t = W₃χ₃ + W₂₁χ₂₁ (+ W₁₁₁χ₁₁₁), its value on the central idempotent of the block λ is
W_λ·d_λ (d₃ = 1, d₂₁ = 2). These are the Koide sector weights w_s = t(Π_sym) = W₃ and
w_m = t(Π_mixed) = 2W₂₁, and Q = (w_s + w_m)/(3w_s) (KoideQVersion.koide_Q). So Q = 2/3 iff the
two BLOCK weights are EQUAL. -/

/-- Koide quotient from the character weights. -/
noncomputable def koideQ (W3v W21v : K) : K := (W3v + 2 * W21v) / (3 * W3v)

section KoideBlocks
variable [CharZero K]

/-- Q = 2/3 iff equal block weights W₃ = 2W₂₁. -/
theorem koideQ_two_thirds_iff (a b : K) (ha : a ≠ 0) : koideQ a b = 2 / 3 ↔ a = 2 * b := by
  unfold koideQ
  rw [div_eq_div_iff (mul_ne_zero (by norm_num) ha) (by norm_num)]
  constructor
  · intro h; linear_combination (-1 / 3 : K) * h
  · intro h; linear_combination (-3 : K) * h

/-- The untwisted (X = 1, fibre rank 2) point: W = (1/2, 1/4), block weights (1/2, 1/2): Q = 2/3. -/
theorem koideQ_untwisted : koideQ (1 / 2 : K) (1 / 4) = 2 / 3 := by unfold koideQ; norm_num

/-- "Plain matrix rank" weights (block weights ∝ d_λ = 1, 2): Q = 1, NOT 2/3. -/
theorem koideQ_rank_weights : koideQ (1 : K) 1 = 1 := by unfold koideQ; norm_num

/-- "Dimension squared" (Plancherel / τ₀ at q = 1: block weights ∝ d_λ² = 1, 4; W_λ = d_λ/6):
Q = 5/3 (= KoideQVersion.koide_molien_at_one), NOT 2/3. -/
theorem koideQ_plancherel : koideQ (1 / 6 : K) (2 / 6) = 5 / 3 := by unfold koideQ; norm_num

/-- The pivotal Markov trace at z_D: W₃ = (q⁴+1)/(q²+1)², W₂₁ = q²/(q²+1)²,
so Q = (q²+1)²/(3(q⁴+1)) = [2]²/(3[2]_{q²}) (= KoideQVersion.koide_pivotal). -/
theorem koideQ_pivotal (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + 1 ≠ 0) :
    koideQ ((q ^ 4 + 1) / (q ^ 2 + 1) ^ 2) (q ^ 2 / (q ^ 2 + 1) ^ 2)
      = (q ^ 2 + 1) ^ 2 / (3 * (q ^ 4 + 1)) := by
  unfold koideQ
  generalize hQ : q ^ 2 + 1 = Q at *
  generalize hR : q ^ 4 + 1 = R at *
  field_simp
  subst hQ hR; ring

omit [CharZero K] in
/-- The z_D weights quoted above are the Ocneanu weights. -/
theorem markov_zD_weights (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0) (h4 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    W3 q 1 (q ^ 3 / (q ^ 2 + 1)) ((q ^ 3 / (q ^ 2 + 1)) ^ 2) = (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ∧
    W21 q 1 (q ^ 3 / (q ^ 2 + 1)) ((q ^ 3 / (q ^ 2 + 1)) ^ 2) = q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  unfold W3 W21 D3
  generalize hP : q ^ 4 + q ^ 2 + 1 = P at *
  generalize hQ : q ^ 2 + 1 = Q at *
  refine ⟨?_, ?_⟩ <;> (field_simp; try (subst hP hQ; ring))

end KoideBlocks

/-! ## §12 Woronowicz Haar state = the pivotal X = K trace (up to K ↔ K⁻¹)

The Haar state of SU_q(2) restricts, by Peter–Weyl and the Woronowicz orthogonality relations,
to tr(F_k ·)/Tr(F_k) on End(V_k), with F_k the Woronowicz matrix (= K^{±1} in the convention where
K|V₁ = diag(q, q⁻¹), i.e. K^{±2} in the half-weight convention): cited (Woronowicz 1987). Its
normaliser Tr F_k = [k+1]_q is the quantum dimension, the pivotal one. The orientation K vs K⁻¹
(q ↔ q⁻¹) does not matter on the commutant End_C(V₁^{⊗n}), where every mass and Koide weight
lives: there the trace is Σ_λ (dim of the multiplicity space)·[dim V_λ]_q, and the quantum
integers are invariant under q ↦ q⁻¹. So the Haar state gives NO new state on the commutant: its
n–p split is the existing X = K split. -/
theorem qint_inv_invariant (q : K) (n : ℕ) :
    (q⁻¹ ^ n - (q⁻¹ ^ n)⁻¹) / (q⁻¹ - q⁻¹⁻¹) = (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹) := by
  rw [inv_inv, inv_pow, inv_inv, ← neg_sub (q ^ n), ← neg_sub q, neg_div_neg_eq]

end F12n
