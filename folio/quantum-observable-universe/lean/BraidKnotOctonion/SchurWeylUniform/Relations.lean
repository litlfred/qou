import BraidKnotOctonion.HeckeSplittingUniform
import BraidKnotOctonion.QuantumGLWeightsRingEnd

/-!
# The relations of `E_i`, `F_i` and the weights on tensor space

`R` is a commutative ring and `q` a unit. On `V^{⊗n}`, `V = R^d`, let `E_i : e_i ↦ e_{i+1}` and
`F_i : e_{i+1} ↦ e_i` act by the iterated coproducts `raiseE`, `lowerE`, both with the tail weight
`κ_i`. In these conventions the relation of `U_q(gl_d)` between `E_i` and `F_j` reads:

* `raise_lower_same`: `(q² E_i F_i - F_i E_i) e_c = q² [c_{i+1} - c_i]_{q²} e_c`, where `c_x` is the
  number of letters `x` in the word `c` and `[x]_{q²}` is defined without division (`qz`);
* `raise_lower_of_ne`: `E_i F_j` is `F_j E_i` or `q F_j E_i` for `i ≠ j`.

No quotient by `q - q⁻¹` occurs, so the relations hold at `q² = 1` too, where they are those of
`gl_d`. The proof is an induction on `n`, one tensor factor at a time (`siteOpE_pre`).

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.UniformDuality

open QOU.IwahoriHecke.TensorEmbedGLEnd QOU.SchurWeyl.QuantumGLEnd
open QOU.SchurWeyl.UniformSplitting QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.QuantumGL (content)
open QOU.SchurWeyl.QuantumGLRing (Tensor)

noncomputable section

variable {R : Type*} [CommRing R] {d n : ℕ}

/-- The word `c` with the letter `x` put in front, as a map of tensor spaces. -/
def pre (x : Fin d) : Tensor R d n →ₗ[R] Tensor R d (n + 1) :=
  (Pi.basisFun R _).constr R fun c => δ (Fin.cons x c)

theorem pre_δ (x : Fin d) (c : Fin n → Fin d) :
    pre (R := R) x (δ c) = δ (Fin.cons x c) := by
  rw [pre, show (δ c : _ → R) = Pi.basisFun R _ c from (Pi.basisFun_apply R _ c).symm,
    Module.Basis.constr_basis]

/-- Operators of `V ⊗ V^{⊗n}` that agree after every `pre x` are equal. -/
theorem ext_pre {M : Type*} [AddCommMonoid M] [Module R M] {f g : Tensor R d (n + 1) →ₗ[R] M}
    (h : ∀ x, f ∘ₗ pre x = g ∘ₗ pre x) : f = g := by
  refine (Pi.basisFun R _).ext fun c => ?_
  have h1 := LinearMap.congr_fun (h (c 0)) (δ (Fin.tail c))
  rw [LinearMap.comp_apply, LinearMap.comp_apply, pre_δ, Fin.cons_self_tail] at h1
  rw [Pi.basisFun_apply]
  exact h1

theorem cartanE_pre (w : Fin d → R) (x : Fin d) :
    cartanE w ∘ₗ pre (n := n) x = w x • (pre x ∘ₗ cartanE w) := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change cartanE w (pre x (δ c)) = w x • pre x (cartanE w (δ c))
  rw [pre_δ, cartanE_δ, cartanE_δ, map_smul, pre_δ, smul_smul, Fin.prod_univ_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]

/-- **The coproduct, one factor at a time**: `Δ(X) = X ⊗ w + 1 ⊗ X`. -/
theorem siteOpE_pre (u v : Fin d) (w : Fin d → R) (x : Fin d) :
    siteOpE u v w ∘ₗ pre (n := n) x
      = (if x = u then pre v ∘ₗ cartanE w else 0) + pre x ∘ₗ siteOpE u v w := by
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change siteOpE u v w (pre x (δ c)) = (if x = u then pre v ∘ₗ cartanE w else 0) (δ c)
    + pre x (siteOpE u v w (δ c))
  rw [pre_δ, siteOpE, siteOpE, LinearMap.sum_apply, LinearMap.sum_apply, Fin.sum_univ_succ,
    map_sum]
  congr 1
  · rw [siteTermE_δ, Fin.cons_zero]
    split_ifs
    · rw [LinearMap.comp_apply, cartanE_δ, map_smul, pre_δ, Fin.Ioi_zero_eq_map,
        Finset.prod_map, Fin.update_cons_zero]
      rfl
    · rfl
  · refine Finset.sum_congr rfl fun s _ => ?_
    rw [siteTermE_δ, siteTermE_δ, Fin.cons_succ]
    split_ifs
    · rw [map_smul, pre_δ, ← Fin.map_succEmb_Ioi, Finset.prod_map, Fin.cons_update]
      rfl
    · rw [map_zero]

/-- A letter move changes the weight of a group-like diagonal by the ratio of the two letters. -/
theorem cartanE_siteOpE (w w' : Fin d → R) (u v : Fin d) :
    ∀ n : ℕ, w u • (cartanE w ∘ₗ siteOpE (n := n) u v w')
      = w v • (siteOpE u v w' ∘ₗ cartanE w)
  | 0 => by simp [siteOpE]
  | n + 1 => by
    have ih := cartanE_siteOpE w w' u v n
    have hc : cartanE (n := n) w ∘ₗ cartanE w' = cartanE w' ∘ₗ cartanE w := by
      refine (Pi.basisFun R _).ext fun c => ?_
      rw [Pi.basisFun_apply]
      change cartanE w (cartanE w' (δ c)) = cartanE w' (cartanE w (δ c))
      rw [cartanE_δ, cartanE_δ, map_smul, map_smul, cartanE_δ, cartanE_δ, smul_comm]
    refine ext_pre fun x => ?_
    have e1 : (cartanE w ∘ₗ siteOpE u v w') ∘ₗ pre (n := n) x
        = (if x = u then w v • (pre v ∘ₗ cartanE w ∘ₗ cartanE w') else 0)
          + w x • (pre x ∘ₗ cartanE w ∘ₗ siteOpE u v w') := by
      rw [LinearMap.comp_assoc, siteOpE_pre, LinearMap.comp_add, ← LinearMap.comp_assoc _ (pre x),
        cartanE_pre, LinearMap.smul_comp, LinearMap.comp_assoc]
      congr 1
      split_ifs
      · rw [← LinearMap.comp_assoc, cartanE_pre, LinearMap.smul_comp, LinearMap.comp_assoc]
      · rw [LinearMap.comp_zero]
    have e2 : (siteOpE u v w' ∘ₗ cartanE w) ∘ₗ pre (n := n) x
        = w x • ((if x = u then pre v ∘ₗ cartanE w' ∘ₗ cartanE w else 0)
          + pre x ∘ₗ siteOpE u v w' ∘ₗ cartanE w) := by
      rw [LinearMap.comp_assoc, cartanE_pre, LinearMap.comp_smul, ← LinearMap.comp_assoc,
        siteOpE_pre, LinearMap.add_comp, LinearMap.comp_assoc]
      congr 2
      split_ifs
      · rw [LinearMap.comp_assoc]
      · rw [LinearMap.zero_comp]
    rw [LinearMap.smul_comp, LinearMap.smul_comp, e1, e2]
    have ih' := congrArg (fun f => pre x ∘ₗ f) ih
    simp only [LinearMap.comp_smul] at ih'
    rw [smul_add, smul_comm (w u) (w x), ih', smul_comm (w v) (w x), smul_add, smul_add]
    congr 1
    split_ifs with hx
    · rw [hc, hx]
    · simp

theorem comp_siteOpE_pre (u v u' v' : Fin d) (w w' : Fin d → R) (x : Fin d) :
    (siteOpE u v w ∘ₗ siteOpE u' v' w') ∘ₗ pre (n := n) x
      = (if x = u' then (if v' = u then pre v ∘ₗ cartanE w ∘ₗ cartanE w' else 0)
            + pre v' ∘ₗ siteOpE u v w ∘ₗ cartanE w' else 0)
        + (if x = u then pre v ∘ₗ cartanE w ∘ₗ siteOpE u' v' w' else 0)
        + pre x ∘ₗ siteOpE u v w ∘ₗ siteOpE u' v' w' := by
  rw [LinearMap.comp_assoc, siteOpE_pre, LinearMap.comp_add, ← LinearMap.comp_assoc _ (pre x),
    siteOpE_pre, LinearMap.add_comp, ← add_assoc, LinearMap.comp_assoc]
  congr 1
  congr 1
  · split_ifs with h1 h2
    · rw [← LinearMap.comp_assoc, siteOpE_pre, if_pos h2, LinearMap.add_comp]
      simp only [LinearMap.comp_assoc]
    · rw [← LinearMap.comp_assoc, siteOpE_pre, if_neg h2, LinearMap.add_comp, LinearMap.zero_comp]
      simp only [LinearMap.comp_assoc]
    · rw [LinearMap.comp_zero]
  · split_ifs
    · rw [LinearMap.comp_assoc]
    · rw [LinearMap.zero_comp]

/-- **Two letter moves that do not meet commute up to a scalar.** -/
theorem siteOpE_comm {u v u' v' : Fin d} {w w' : Fin d → R} {b : R} (h1 : v' ≠ u) (h2 : v ≠ u')
    (hX : ∀ n, siteOpE (n := n) u v w ∘ₗ cartanE w' = b • (cartanE w' ∘ₗ siteOpE u v w))
    (hY : ∀ n, cartanE w ∘ₗ siteOpE (n := n) u' v' w' = b • (siteOpE u' v' w' ∘ₗ cartanE w)) :
    ∀ n : ℕ, siteOpE (n := n) u v w ∘ₗ siteOpE u' v' w'
      = b • (siteOpE u' v' w' ∘ₗ siteOpE u v w)
  | 0 => by simp [siteOpE]
  | n + 1 => by
    refine ext_pre fun x => ?_
    rw [LinearMap.smul_comp, comp_siteOpE_pre, comp_siteOpE_pre, if_neg h1, if_neg h2,
      siteOpE_comm h1 h2 hX hY n, hX, hY, zero_add, zero_add]
    simp only [smul_add, LinearMap.comp_smul]
    rw [add_comm (b • if x = u then _ else _)]
    congr 2
    · split_ifs <;> simp
    · split_ifs <;> simp

/-! ### Diagonal operators -/

/-- The diagonal operator `e_c ↦ g(c) e_c`. -/
def diagE (g : (Fin n → Fin d) → R) : Module.End R (Tensor R d n) where
  toFun v c := g c * v c
  map_add' v w := funext fun c => mul_add _ _ _
  map_smul' r v := funext fun c => by simp [mul_left_comm]

theorem diagE_δ (g : (Fin n → Fin d) → R) (c : Fin n → Fin d) :
    diagE g (δ c) = g c • (δ c : Tensor R d n) := by
  funext a
  change g a * (Pi.single c (1 : R) : Tensor R d n) a = g c * (Pi.single c (1 : R) : Tensor R d n) a
  by_cases h : a = c
  · rw [h]
  · rw [Pi.single_eq_of_ne h, mul_zero, mul_zero]

theorem weightEnd_eq_diagE (μ : Fin d → ℕ) :
    (QuantumGLRing.weightEnd μ : Module.End R (Tensor R d n))
      = diagE fun c => if content c = μ then 1 else 0 :=
  LinearMap.ext fun v => funext fun c => by
    change (if content c = μ then v c else 0) = (if content c = μ then (1 : R) else 0) * v c
    split_ifs <;> simp

theorem content_cons (x y : Fin d) (c : Fin n → Fin d) :
    content (Fin.cons x c : Fin (n + 1) → Fin d) y = (if x = y then 1 else 0) + content c y := by
  rw [QuantumGL.content_eq_sum, QuantumGL.content_eq_sum, Fin.sum_univ_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]

/-! ### `E_i` and `F_j` -/

variable {q : Rˣ}

theorem kap_i {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    kap (q : R) ((q⁻¹ : Rˣ) : R) i j i = ((q⁻¹ : Rˣ) : R) := by
  rw [kap, if_neg (fun h => by rw [← h] at hij; omega), if_pos rfl]

theorem kap_j (i j : Fin d) : kap (q : R) ((q⁻¹ : Rˣ) : R) i j j = q := by
  rw [kap, if_pos rfl]

theorem kap_of_ne {i j x : Fin d} (h1 : x ≠ i) (h2 : x ≠ j) :
    kap (q : R) ((q⁻¹ : Rˣ) : R) i j x = 1 := by
  rw [kap, if_neg h2, if_neg h1]

theorem isUnit_kap (i j x : Fin d) : IsUnit (kap (q : R) ((q⁻¹ : Rˣ) : R) i j x) := by
  unfold kap; split_ifs
  exacts [q.isUnit, (q⁻¹).isUnit, isUnit_one]

/-- The square of the tail weight of a word is `q^{2(c_j - c_i)}`. -/
theorem prod_kap_sq {i j : Fin d} (hij : (j : ℕ) = i + 1) : ∀ {n : ℕ} (c : Fin n → Fin d),
    (∏ k, kap (q : R) ((q⁻¹ : Rˣ) : R) i j (c k)) * ∏ k, kap (q : R) ((q⁻¹ : Rˣ) : R) i j (c k)
      = qpow2 q ((content c j : ℤ) - content c i)
  | 0, c => by simp [QuantumGL.content, qpow2_zero]
  | n + 1, c => by
    have hne : j ≠ i := fun h => by rw [h] at hij; omega
    have ih := prod_kap_sq hij (Fin.tail c)
    rw [← Fin.cons_self_tail c, content_cons, content_cons, Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ]
    have e : ∀ y : R, (y * ∏ k, kap (q : R) ((q⁻¹ : Rˣ) : R) i j (Fin.tail c k))
        * (y * ∏ k, kap (q : R) ((q⁻¹ : Rˣ) : R) i j (Fin.tail c k))
        = y * y * qpow2 q ((content (Fin.tail c) j : ℤ) - content (Fin.tail c) i) := fun y => by
      rw [← ih]; ring
    rw [e]
    have hq := q.inv_mul
    by_cases h1 : c 0 = j
    · rw [h1, kap_j, if_pos rfl, if_neg hne]
      push_cast
      rw [show (1 : ℤ) + content (Fin.tail c) j - (0 + content (Fin.tail c) i)
        = 1 + (content (Fin.tail c) j - content (Fin.tail c) i) by ring, qpow2_add, qpow2_one]
    · by_cases h2 : c 0 = i
      · rw [h2, kap_i hij, if_neg hne.symm, if_pos rfl]
        push_cast
        have h3 : qpow2 q (-1) = ((q⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) := by
          unfold qpow2
          rw [show (2 * (-1 : ℤ)) = -1 + -1 by ring, zpow_add, zpow_neg_one, Units.val_mul]
        rw [show (0 : ℤ) + content (Fin.tail c) j - (1 + content (Fin.tail c) i)
          = -1 + (content (Fin.tail c) j - content (Fin.tail c) i) by ring, qpow2_add, h3]
      · rw [kap_of_ne h2 h1, if_neg h1, if_neg h2]
        push_cast
        rw [zero_add, zero_add, one_mul, one_mul]

/-- `[c_j - c_i]_{q²}`, the diagonal operator of the relation of `E_i` and `F_i`. -/
def balE (q : Rˣ) (i j : Fin d) : Module.End R (Tensor R d n) :=
  diagE fun c => qz q ((content c j : ℤ) - content c i)

theorem balE_pre {i j : Fin d} (hij : (j : ℕ) = i + 1) (x : Fin d) :
    ((q : R) * q) • (balE q i j ∘ₗ pre (n := n) x)
      = ((q : R) * q) • (pre x ∘ₗ balE q i j)
        + ((if x = j then ((q : R) * q) • (pre x ∘ₗ cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) ∘ₗ
              cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)) else 0)
          - if x = i then pre x ∘ₗ cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) ∘ₗ
              cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) else 0) := by
  have hne : j ≠ i := fun h => by rw [h] at hij; omega
  refine (Pi.basisFun R _).ext fun c => ?_
  rw [Pi.basisFun_apply]
  change ((q : R) * q) • balE q i j (pre x (δ c)) =
    (((q : R) * q) • (pre x ∘ₗ balE q i j) + _) (δ c)
  have hK : (pre x ∘ₗ cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) ∘ₗ
      cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)) (δ c)
      = qpow2 q ((content c j : ℤ) - content c i) • (δ (Fin.cons x c) : Tensor R d (n + 1)) := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, cartanE_δ, map_smul, cartanE_δ, smul_smul,
      prod_kap_sq hij, map_smul, pre_δ]
  rw [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.comp_apply, balE,
    balE, diagE_δ, map_smul, pre_δ, diagE_δ, content_cons, content_cons]
  by_cases h1 : x = j
  · rw [if_pos h1, if_pos h1, if_neg (h1 ▸ hne), if_neg (h1 ▸ hne), LinearMap.smul_apply, hK,
      LinearMap.zero_apply, sub_zero, smul_smul, smul_smul, smul_smul, ← add_smul]
    congr 1
    push_cast
    rw [show (1 : ℤ) + content c j - (0 + content c i) = (content c j - content c i) + 1 by ring,
      qz_add_one]
    ring
  · by_cases h2 : x = i
    · rw [if_neg h1, if_neg h1, if_pos h2, if_pos h2, LinearMap.zero_apply, hK, zero_sub,
        smul_smul, smul_smul, ← neg_smul, ← add_smul]
      congr 1
      push_cast
      have h3 := qz_add_one q (((content c j : ℤ) - content c i) - 1)
      have h4 := qpow2_add q (((content c j : ℤ) - content c i) - 1) 1
      rw [sub_add_cancel] at h3 h4
      rw [show (0 : ℤ) + content c j - (1 + content c i) = (content c j - content c i) - 1 by ring,
        h3, h4, qpow2_one]
      ring
    · rw [if_neg h1, if_neg h1, if_neg h2, if_neg h2, LinearMap.zero_apply, sub_zero, add_zero]
      push_cast
      rw [zero_add, zero_add]

theorem kE {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) ∘ₗ raiseE (n := n) (q : R) ((q⁻¹ : Rˣ) : R) i j
      = ((q : R) * q) • (raiseE (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ
          cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)) := by
  have h := cartanE_siteOpE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)
    i j n
  rw [kap_i hij, kap_j] at h
  have h2 := congrArg (fun f => (q : R) • f) h
  simp only [smul_smul, Units.mul_inv, one_smul] at h2
  exact h2

theorem kF {i j : Fin d} (hij : (j : ℕ) = i + 1) :
    ((q : R) * q) • (cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) ∘ₗ
        lowerE (n := n) (q : R) ((q⁻¹ : Rˣ) : R) i j)
      = lowerE (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ cartanE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) := by
  have h := cartanE_siteOpE (kap (q : R) ((q⁻¹ : Rˣ) : R) i j) (kap (q : R) ((q⁻¹ : Rˣ) : R) i j)
    j i n
  rw [kap_i hij, kap_j] at h
  have h2 := congrArg (fun f => (q : R) • f) h
  simp only [smul_smul, Units.mul_inv, one_smul] at h2
  exact h2

/-- **The relation of `E_i` and `F_i`**: `q² E_i F_i = F_i E_i + q² [c_{i+1} - c_i]_{q²}`. -/
theorem raise_lower_same {i j : Fin d} (hij : (j : ℕ) = i + 1) : ∀ n : ℕ,
    ((q : R) * q) • (raiseE (n := n) (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ
        lowerE (q : R) ((q⁻¹ : Rˣ) : R) i j)
      = lowerE (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ raiseE (q : R) ((q⁻¹ : Rˣ) : R) i j
        + ((q : R) * q) • balE q i j
  | 0 => by
    refine (Pi.basisFun R _).ext fun c => ?_
    rw [Pi.basisFun_apply]
    rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply, balE]
    change _ = _ + ((q : R) * q) • diagE (fun c => qz q ((content c j : ℤ) - content c i)) (δ c)
    rw [diagE_δ]
    simp [raiseE, lowerE, siteOpE, QuantumGL.content]
  | n + 1 => by
    have hne : j ≠ i := fun h => by rw [h] at hij; omega
    have ih := raise_lower_same hij n
    have h1 := kE (q := q) (n := n) hij
    have h2 := kF (q := q) (n := n) hij
    unfold raiseE lowerE at ih ⊢
    unfold raiseE at h1
    unfold lowerE at h2
    refine ext_pre fun x => ?_
    have ih' := congrArg (fun f => pre x ∘ₗ f) ih
    simp only [LinearMap.comp_smul, LinearMap.comp_add] at ih'
    rw [LinearMap.smul_comp, LinearMap.add_comp, LinearMap.smul_comp, comp_siteOpE_pre,
      comp_siteOpE_pre, balE_pre hij, if_pos rfl, if_pos rfl, smul_add, smul_add, ih', h1, ← h2]
    by_cases hj : x = j
    · rw [if_pos hj, if_pos hj, if_pos hj, if_neg (hj ▸ hne), if_neg (hj ▸ hne), if_neg (hj ▸ hne),
        hj]
      simp only [LinearMap.comp_smul, smul_add, smul_zero]
      abel
    · by_cases hi : x = i
      · rw [if_neg hj, if_neg hj, if_neg hj, if_pos hi, if_pos hi, if_pos hi, hi]
        simp only [LinearMap.comp_smul, smul_zero]
        abel
      · rw [if_neg hj, if_neg hj, if_neg hj, if_neg hi, if_neg hi, if_neg hi]
        simp only [smul_zero]
        abel

/-- **`E_i` and `F_{i'}` commute up to a power of `q`** for `i ≠ i'`. -/
theorem raise_lower_of_ne {i j i' j' : Fin d} (hij : (j : ℕ) = i + 1) (hij' : (j' : ℕ) = i' + 1)
    (hne : i ≠ i') : ∃ u : Rˣ, ∀ n : ℕ,
    raiseE (n := n) (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ lowerE (q : R) ((q⁻¹ : Rˣ) : R) i' j'
      = (u : R) • (lowerE (q : R) ((q⁻¹ : Rˣ) : R) i' j' ∘ₗ
        raiseE (q : R) ((q⁻¹ : Rˣ) : R) i j) := by
  have hne' : (i : ℕ) ≠ i' := fun h => hne (Fin.ext h)
  have hjj : j ≠ j' := fun h => hne' (by have := congrArg Fin.val h; omega)
  have key : ∀ {u : R} {a b : R} {f g : ∀ n, Module.End R (Tensor R d n)}, u * a = b → IsUnit a →
      (∀ n, a • f n = b • g n) → ∀ n, f n = u • g n := fun {u a b f g} h ha hn n => by
    obtain ⟨c, hc⟩ := ha.exists_left_inv
    have := congrArg (fun y => c • y) (hn n)
    simp only [smul_smul, hc, one_smul, ← h] at this
    rw [this, show c * (u * a) = u * (c * a) by ring, hc, mul_one]
  -- the scalars: `κ' i / κ' j` and `κ i' / κ j'` are both `u`
  have main : ∀ u : Rˣ, (u : R) * kap (q : R) ((q⁻¹ : Rˣ) : R) i' j' j
      = kap (q : R) ((q⁻¹ : Rˣ) : R) i' j' i →
      (u : R) * kap (q : R) ((q⁻¹ : Rˣ) : R) i j j' = kap (q : R) ((q⁻¹ : Rˣ) : R) i j i' →
      ∀ n : ℕ, raiseE (n := n) (q : R) ((q⁻¹ : Rˣ) : R) i j ∘ₗ lowerE (q : R) ((q⁻¹ : Rˣ) : R) i' j'
      = (u : R) • (lowerE (q : R) ((q⁻¹ : Rˣ) : R) i' j' ∘ₗ raiseE (q : R) ((q⁻¹ : Rˣ) : R) i j) :=
    fun u h1 h2 => siteOpE_comm (Ne.symm hne) hjj
      (key h1 (isUnit_kap _ _ _) fun n => (cartanE_siteOpE _ _ i j n).symm)
      (key h2 (isUnit_kap _ _ _) fun n => cartanE_siteOpE _ _ j' i' n)
  have hv : ∀ {x y : Fin d}, (x : ℕ) ≠ y → x ≠ y := fun h e => h (congrArg Fin.val e)
  rcases eq_or_ne (i' : ℕ) (i + 1) with h | h
  · have e : i' = j := Fin.ext (by omega)
    refine ⟨q, main q ?_ ?_⟩
    · rw [← e, kap_i hij', kap_of_ne hne (hv (by omega)), Units.mul_inv]
    · rw [e, kap_j, kap_of_ne (hv (by omega)) hjj.symm, mul_one]
  · rcases eq_or_ne (i : ℕ) (i' + 1) with h' | h'
    · have e : i = j' := Fin.ext (by omega)
      refine ⟨q, main q ?_ ?_⟩
      · rw [e, kap_j, kap_of_ne (hv (by omega)) hjj, mul_one]
      · rw [← e, kap_i hij, kap_of_ne hne.symm (hv (by omega)), Units.mul_inv]
    · refine ⟨1, main 1 ?_ ?_⟩
      · rw [kap_of_ne (hv (by omega)) hjj, kap_of_ne hne (hv (by omega)), Units.val_one, mul_one]
      · rw [kap_of_ne (hv (by omega)) hjj.symm, kap_of_ne hne.symm (hv (by omega)), Units.val_one,
          mul_one]

end

end QOU.SchurWeyl.UniformDuality
