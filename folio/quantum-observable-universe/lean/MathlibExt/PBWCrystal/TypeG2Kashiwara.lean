import MathlibExt.PBWCrystal.TypeG2PBW
import MathlibExt.PBWCrystal.Kashiwara

/-!
# Kashiwara's operators on `U_q^-(G₂)`

**Theorem** (`exists_kashiwaraOps`, `f0_B`, `f1_B'`). Under the hypotheses of `TypeG2PBW`, Kashiwara's operators `f̃₁` and `f̃₂` exist on
`U_q^-(G₂)`. On the PBW basis of the word `(1,2,1,2,1,2)`, `f̃₁` adds one to the label of `F₁`; on that of `(2,1,2,1,2,1)`, `f̃₂` adds one to the label
of `F₂`.

*Proof.* `e'₁` multiplies `F₁₂, F₁₁₂₂₂, F₁₂₂, F₁₂₂₂, F₂` by powers of `q` when it passes them, so it vanishes on the monomials without `F₁`
(`e0_vanish`). In the same way `e'₂` vanishes on the reversed monomials without `F₂` (`e1_vanish`). ∎

*Missing for Saito's theorem in type `G₂`:* that the two bases span the same lattice and have the same classes modulo `q`; equivalently, how
`f̃₂` acts on the first basis at `q = 0`. For `B₂` this follows from two central elements and one product formula (`TypeB2`). For `G₂` the centre
again has two generators, of weights `4α₁+6α₂` and `2α₁+4α₂`, for six labels, so four free labels remain. Two routes are open. The invariant
bilinear form, for which both bases are orthogonal with norms `1` modulo `q`, gives the comparison up to signs. The signs, and the rule for `f̃₂`,
should follow from the crystal of tensor powers of the four-dimensional representation of the `sl₂` of `α₂`, spanned by `F₁, F₁₂, F₁₂₂, F₁₂₂₂`.

-- Ref: Kashiwara, Duke Math. J. 63 (1991); Lusztig, *Introduction to quantum groups*, 1.2
-/

namespace QuantumWeight.PBWCrystal.G2

open UqMinus UqSl2Mod

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "𝐪" => ((q : Kˣ) : K)
local notation "𝐩" => (((q⁻¹ : Kˣ)) : K)

/-! ### Kashiwara's operators -/

section Bos

variable {U : Type*} [Ring U] [Algebra K U] {q} {x y : U}

theorem serre_four_bos_left (h : serre q 4 x y = 0) :
    serre q 4 (bos (𝐩 ^ 2) 1 x) (bos (𝐪 ^ 3) 0 y) = 0 := by
  rw [serre_four] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    linear_combination (norm := module) (𝐩 ^ 8 * 𝐪 ^ 3) • hu
      + (-𝐩 ^ 8 * 𝐪 ^ 2 - 𝐩 ^ 7 * 𝐪 - 𝐩 ^ 6 * 𝐪 ^ 2 - 𝐩 ^ 6 - 𝐩 ^ 5 * 𝐪 ^ 5 - 𝐩 ^ 5 * 𝐪 ^ 3 - 𝐩 ^ 5 * 𝐪
          - 𝐩 ^ 4 * 𝐪 ^ 4 - 𝐩 ^ 4 * 𝐪 ^ 2 - 𝐩 ^ 4 - 𝐩 ^ 3 * 𝐪 ^ 3 - 𝐩 ^ 3 * 𝐪 - 𝐩 ^ 2 * 𝐪 ^ 2 - 𝐩 ^ 2
          - 𝐩 * 𝐪 - 1) • (hq • (x * (x * (x * (y * v)))))
      + (𝐩 ^ 9 * 𝐪 ^ 2 + 𝐩 ^ 8 * 𝐪 + 2 * 𝐩 ^ 7 * 𝐪 ^ 2 + 𝐩 ^ 7 + 2 * 𝐩 ^ 6 * 𝐪 + 𝐩 ^ 5 * 𝐪 ^ 6
          + 𝐩 ^ 5 * 𝐪 ^ 4 + 3 * 𝐩 ^ 5 * 𝐪 ^ 2 + 2 * 𝐩 ^ 5 + 𝐩 ^ 4 * 𝐪 ^ 5 + 𝐩 ^ 4 * 𝐪 ^ 3 + 3 * 𝐩 ^ 4 * 𝐪
          + 𝐩 ^ 3 * 𝐪 ^ 6 + 2 * 𝐩 ^ 3 * 𝐪 ^ 4 + 2 * 𝐩 ^ 3 * 𝐪 ^ 2 + 2 * 𝐩 ^ 3 + 𝐩 ^ 2 * 𝐪 ^ 5
          + 2 * 𝐩 ^ 2 * 𝐪 ^ 3 + 2 * 𝐩 ^ 2 * 𝐪 + 𝐩 * 𝐪 ^ 4 + 𝐩 * 𝐪 ^ 2 + 𝐩 + 𝐪 ^ 3
          + 𝐪) • (hq • (x * (x * (y * (x * v)))))
      + (-𝐩 ^ 8 * 𝐪 ^ 2 - 𝐩 ^ 7 * 𝐪 - 2 * 𝐩 ^ 6 * 𝐪 ^ 2 - 𝐩 ^ 6 - 𝐩 ^ 5 * 𝐪 ^ 5 - 𝐩 ^ 5 * 𝐪 ^ 3
          - 2 * 𝐩 ^ 5 * 𝐪 - 𝐩 ^ 4 * 𝐪 ^ 4 - 3 * 𝐩 ^ 4 * 𝐪 ^ 2 - 2 * 𝐩 ^ 4 - 𝐩 ^ 3 * 𝐪 ^ 5
          - 2 * 𝐩 ^ 3 * 𝐪 ^ 3 - 3 * 𝐩 ^ 3 * 𝐪 - 𝐩 ^ 2 * 𝐪 ^ 4 - 3 * 𝐩 ^ 2 * 𝐪 ^ 2 - 3 * 𝐩 ^ 2 - 𝐩 * 𝐪 ^ 5
          - 𝐩 * 𝐪 ^ 3 - 2 * 𝐩 * 𝐪 - 𝐪 ^ 4 - 𝐪 ^ 2 - 2) • (hq • (x * (y * (x * (x * v)))))
      + (𝐩 ^ 5 * 𝐪 ^ 2 + 𝐩 ^ 4 * 𝐪 + 𝐩 ^ 3 * 𝐪 ^ 2 + 𝐩 ^ 3 + 𝐩 ^ 2 * 𝐪 + 𝐩 * 𝐪 ^ 2 + 𝐩
          + 𝐪) • (hq • (y * (x * (x * (x * v)))))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

theorem serre_four_bos_right (h : serre q 4 x y = 0) (c : K) :
    serre q 4 (bos (𝐪 ^ 3) 0 x) (bos c 1 y) = 0 := by
  rw [serre_four] at h ⊢
  have hq := qp q
  refine LinearMap.ext fun ⟨u, v⟩ => Prod.ext ?_ ?_
  · have hu := congrArg (· * u) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hu
    simp only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, Module.End.mul_apply,
      bos_apply, LinearMap.zero_apply, Prod.fst_add, Prod.fst_sub, Prod.smul_fst, Prod.fst_zero,
      mul_add, mul_smul_comm, zero_smul, add_zero, smul_add, one_smul]
    linear_combination (norm := module) (c * 𝐪 ^ 12) • hu
      + (𝐩 ^ 3 * 𝐪 ^ 5 - 𝐩 ^ 2 * 𝐪 ^ 8 + 𝐩 ^ 2 * 𝐪 ^ 4 - 𝐩 ^ 2 * 𝐪 ^ 2 - 𝐩 * 𝐪 ^ 7 + 𝐩 * 𝐪 ^ 5 + 𝐩 * 𝐪 ^ 3
          - 𝐩 * 𝐪 - 𝐪 ^ 8 - 𝐪 ^ 6 + 𝐪 ^ 4 - 1) • (hq • (x * (x * (x * (x * v)))))
  · have hv := congrArg (· * v) h
    simp only [sub_mul, add_mul, zero_mul, smul_mul_assoc, mul_assoc] at hv
    simpa only [LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply,
      Module.End.mul_apply, bos_apply, LinearMap.zero_apply, Prod.snd_add, Prod.snd_sub,
      Prod.smul_snd, Prod.snd_zero] using hv

end Bos

theorem chi00 : chi cartan q 0 0 = (((q ^ 3)⁻¹ : Kˣ) : K) ^ 2 := by
  have : -((cartan.d 0 : ℤ) * cartan.A 0 0) = -(6 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, val_cube_inv, ← inv_pow, Units.val_pow_eq_pow_val]; ring

theorem chi01 : chi cartan q 0 1 = ((q ^ 3 : Kˣ) : K) := by
  have : -((cartan.d 0 : ℤ) * cartan.A 0 1) = (3 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_natCast]

theorem chi11 : chi cartan q 1 1 = 𝐩 ^ 2 := by
  have : -((cartan.d 1 : ℤ) * cartan.A 1 1) = -(2 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

theorem chi10 : chi cartan q 1 0 = ((q ^ 3 : Kˣ) : K) := by
  have : -((cartan.d 1 : ℤ) * cartan.A 1 0) = (3 : ℕ) := by simp [cartan]
  rw [chi, this, zpow_natCast]

theorem serre_bos (i j k : Fin 2) (h : j ≠ k) :
    serreElt cartan q j k (bos (chi cartan q i j) (if i = j then 1 else 0) (F cartan q j))
      (bos (chi cartan q i k) (if i = k then 1 else 0) (F cartan q k)) = 0 := by
  have hd : q ^ cartan.d 1 = q := pow_one q
  have hl : cartan.serreLen 1 0 = 4 := by decide
  have e1 := serre01 q
  have e2 := serre10 q
  fin_cases j <;> fin_cases k
  · exact absurd rfl h
  · change serre (q ^ 3) 2 (bos (chi cartan q i 0) (if i = 0 then 1 else 0) (x1 q))
      (bos (chi cartan q i 1) (if i = 1 then 1 else 0) (x2 q)) = 0
    fin_cases i
    · change serre (q ^ 3) 2 (bos (chi cartan q 0 0) 1 (x1 q)) (bos (chi cartan q 0 1) 0 (x2 q)) = 0
      rw [chi00, chi01]; exact serre_two_bos_left e1
    · change serre (q ^ 3) 2 (bos (chi cartan q 1 0) 0 (x1 q)) (bos (chi cartan q 1 1) 1 (x2 q)) = 0
      rw [chi10]; exact serre_two_bos_right e1 _
  · change serre (q ^ cartan.d 1) (cartan.serreLen 1 0)
      (bos (chi cartan q i 1) (if i = 1 then 1 else 0) (x2 q))
      (bos (chi cartan q i 0) (if i = 0 then 1 else 0) (x1 q)) = 0
    rw [hd, hl]
    fin_cases i
    · change serre q 4 (bos (chi cartan q 0 1) 0 (x2 q)) (bos (chi cartan q 0 0) 1 (x1 q)) = 0
      rw [chi01, val_cube]; exact serre_four_bos_right e2 _
    · change serre q 4 (bos (chi cartan q 1 1) 1 (x2 q)) (bos (chi cartan q 1 0) 0 (x1 q)) = 0
      rw [chi10, chi11, val_cube]; exact serre_four_bos_left e2
  · exact absurd rfl h

variable {q}

/-- `e'₁` vanishes on the monomials without `F₁`. -/
theorem e0_vanish (hu : ∀ n, IsUnit (qInt q (n + 1))) {e : Uq q →ₗ[K] Uq q} (h1 : e 1 = 0)
    (hs : ∀ x, e (x1 q * x) = x + (((q ^ 3)⁻¹ : Kˣ) : K) ^ 2 • (x1 q * e x))
    (ho : ∀ x, e (x2 q * x) = ((q ^ 3 : Kˣ) : K) • (x2 q * e x)) (b c d m n : ℕ) :
    e (dp q (x12 q) b * (dp (q ^ 3) (x11222 q) c * (dp q (x122 q) d * (dp (q ^ 3) (x1222 q) m * dp q (x2 q) n)))) = 0 := by
  rw [val_cube_inv] at hs
  rw [val_cube] at ho
  have h3 := q3p3 q
  have hq := qp q
  have r12 : ∀ x, e (x12 q * x) = 𝐩 ^ 3 • (x12 q * e x) := by
    intro x
    simp only [x12, sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, hs, ho, mul_add,
      mul_smul_comm]
    linear_combination (norm := module) 𝐩 ^ 3 • (h3 • (x2 q * (x1 q * e x)))
      - (𝐪 ^ 3 * 𝐩 ^ 3) • (h3 • (x1 q * (x2 q * e x)))
  have r122 : ∀ x, e (x122 q * x) = (1 : K) • (x122 q * e x) := by
    intro x
    apply (hu 1).smul_left_cancel.1
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, two_smul_x122 hu]
    change e ((x2 q * x12 q - 𝐪 • (x12 q * x2 q)) * x) = (1 : K) • ((x2 q * x12 q - 𝐪 • (x12 q * x2 q)) * e x)
    simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r12, ho, mul_smul_comm]
    linear_combination (norm := module) h3 • (x2 q * (x12 q * e x)) - 𝐪 • (h3 • (x12 q * (x2 q * e x)))
  have r1222 : ∀ x, e (x1222 q * x) = 𝐪 ^ 3 • (x1222 q * e x) := by
    intro x
    apply (hu 2).smul_left_cancel.1
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, three_smul_x1222 hu]
    simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r122, ho, mul_smul_comm]
    module
  have r11222 : ∀ x, e (x11222 q * x) = 𝐩 ^ 3 • (x11222 q * e x) := by
    intro x
    simp only [x11222, sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r122, r12, mul_smul_comm]
    module
  have r2 : e (dp q (x2 q) n) = 0 := by
    have := e_dp_mul (q := q) ho n 1
    simpa [h1] using this
  rw [e_dp_mul r12, e_dp_mul r11222, e_dp_mul r122, e_dp_mul r1222, r2]; simp

/-- `e'₂` vanishes on the reversed monomials without `F₂`. -/
theorem e1_vanish (hu : ∀ n, IsUnit (qInt q (n + 1))) {e : Uq q →ₗ[K] Uq q} (h1 : e 1 = 0)
    (hs : ∀ x, e (x2 q * x) = x + 𝐩 ^ 2 • (x2 q * e x))
    (ho : ∀ x, e (x1 q * x) = ((q ^ 3 : Kˣ) : K) • (x1 q * e x)) (a b c d m : ℕ) :
    e (dp (q ^ 3) (x1222' q) m * (dp q (x122' q) d * (dp (q ^ 3) (x11222' q) c *
      (dp q (x12' q) b * dp (q ^ 3) (x1 q) a)))) = 0 := by
  rw [val_cube] at ho
  have hq := qp q
  have h2 : 𝐪 ^ 2 * 𝐩 ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have r12 : ∀ x, e (x12' q * x) = 𝐪 • (x12' q * e x) := by
    intro x
    simp only [x12', sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, hs, ho, mul_add,
      mul_smul_comm]
    linear_combination (norm := module) 𝐪 • (h2 • (x1 q * (x2 q * e x)))
      - 𝐪 ^ 4 • (h2 • (x2 q * (x1 q * e x)))
  have r122 : ∀ x, e (x122' q * x) = 𝐩 • (x122' q * e x) := by
    intro x
    have hQ : qInt q 2 • x122' q = x12' q * x2 q - 𝐪 • (x2 q * x12' q) := by
      rw [← sig_x122, ← map_smul, two_smul_x122 hu]
      change sig cartan q (x2 q * x12 q - 𝐪 • (x12 q * x2 q)) = _
      rw [map_sub, map_smul, sig_mul, sig_mul, sig_x12, sig_F]
    apply (hu 1).smul_left_cancel.1
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, hQ]
    simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r12, hs, mul_add, mul_smul_comm]
    linear_combination (norm := module) 𝐩 • (hq • (x12' q * (x2 q * e x))) - (𝐪 * 𝐩) • (hq • (x2 q * (x12' q * e x)))
  have r1222 : ∀ x, e (x1222' q * x) = 𝐩 ^ 3 • (x1222' q * e x) := by
    intro x
    have hR : qInt q 3 • x1222' q = x122' q * x2 q - 𝐩 • (x2 q * x122' q) := by
      rw [← sig_x1222, ← map_smul, three_smul_x1222 hu, map_sub, map_smul, sig_mul, sig_mul, sig_x122, sig_F]
    apply (hu 2).smul_left_cancel.1
    rw [smul_comm, ← map_smul, ← smul_mul_assoc, ← smul_mul_assoc, hR]
    simp only [sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r122, hs, mul_add, mul_smul_comm]
    module
  have r11222 : ∀ x, e (x11222' q * x) = (1 : K) • (x11222' q * e x) := by
    intro x
    simp only [x11222', sub_mul, smul_mul_assoc, mul_assoc, map_sub, map_smul, r122, r12, mul_smul_comm]
    linear_combination (norm := module) Ring.inverse (qInt q 3) • (hq • (x12' q * (x122' q * e x)))
      - (Ring.inverse (qInt q 3) * 𝐩) • (hq • (x122' q * (x12' q * e x)))
  have r1 : e (dp (q ^ 3) (x1 q) a) = 0 := by
    have := e_dp_mul (q := q ^ 3) ho a 1
    simpa [h1] using this
  rw [e_dp_mul r1222, e_dp_mul r122, e_dp_mul r11222, e_dp_mul r12, r1]; simp

/-- `f̃₁` adds one to the first label of the word `(1,2,1,2,1,2)`. -/
theorem f0_B (hu : ∀ n, IsUnit (qInt q (n + 1))) (k : KashiwaraOps cartan q 0) (a b c d m n : ℕ) :
    k.f (B q (a, b, c, d, m, n)) = B q (a + 1, b, c, d, m, n) := by
  have h0 := e0_vanish hu k.e_one
    (fun x => by have := k.e_F_mul 0 x; rw [if_pos rfl] at this; rw [← chi, chi00] at this; exact this)
    (fun x => by have := k.e_F_mul 1 x; rw [if_neg (by decide), zero_add] at this
                 rw [← chi, chi01] at this; exact this) b c d m n
  exact k.f_dp a _ h0

/-- `f̃₂` adds one to the first label of the word `(2,1,2,1,2,1)`. -/
theorem f1_B' (hu : ∀ n, IsUnit (qInt q (n + 1))) (k : KashiwaraOps cartan q 1) (a b c d m n : ℕ) :
    k.f (B' q (a, b, c, d, m, n)) = B' q (a, b, c, d, m, n + 1) := by
  have h0 := e1_vanish hu k.e_one
    (fun x => by have := k.e_F_mul 1 x; rw [if_pos rfl] at this; rw [← chi, chi11] at this; exact this)
    (fun x => by have := k.e_F_mul 0 x; rw [if_neg (by decide), zero_add] at this
                 rw [← chi, chi10] at this; exact this) a b c d m
  have h1 := k.f_dp n _ h0
  have hd : q ^ cartan.d 1 = q := pow_one q
  rw [hd] at h1
  exact h1

/-- **Kashiwara's operators exist** on `U_q^-(G₂)`, for both vertices. -/
theorem exists_kashiwaraOps (hu : ∀ n, IsUnit (qInt q (n + 1))) (hn : IsUnit (br q 1)) (i : Fin 2) :
    Nonempty (KashiwaraOps cartan q i) := by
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
    obtain ⟨f, hf⟩ := exists_fPart (hu3 hu hn) hself (coords hu hn).basis
      (fun n m => by simp [B])
      (fun m => by simpa [B] using e0_vanish hu (he1 0) hself hoth m.1 m.2.1 m.2.2.1 m.2.2.2.1 m.2.2.2.2)
    exact ⟨⟨_, f, he1 0, heF 0, hf⟩⟩
  · have hself := fun x => heF 1 1 x
    have hoth := fun x => heF 1 0 x
    simp only [if_true, chi11] at hself
    simp only [show ¬ ((1 : Fin 2) = 0) by decide, if_false, zero_add, chi10] at hoth
    let eq : Dat ≃ ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
      ⟨fun m => (m.2.2.2.2.2, m.2.2.2.2.1, m.2.2.2.1, m.2.2.1, m.2.1, m.1),
        fun m => (m.2.2.2.2.2, m.2.2.2.2.1, m.2.2.2.1, m.2.2.1, m.2.1, m.1), fun _ => rfl, fun _ => rfl⟩
    obtain ⟨f, hf⟩ := exists_fPart hu hself ((coords' hu hn).basis.reindex eq)
      (fun n m => by simp [B', eq])
      (fun m => by simpa [B', eq] using e1_vanish hu (he1 1) hself hoth m.2.2.2.2 m.2.2.2.1 m.2.2.1 m.2.1 m.1)
    have hd : q ^ cartan.d 1 = q := pow_one q
    exact ⟨⟨_, f, he1 1, heF 1, by
      change ∀ (n : ℕ) u, _ → f (dp (q ^ cartan.d 1) (F cartan q 1) n * u) =
        dp (q ^ cartan.d 1) (F cartan q 1) (n + 1) * u
      rw [hd]; exact hf⟩⟩

end QuantumWeight.PBWCrystal.G2
