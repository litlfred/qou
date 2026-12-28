import BraidKnotOctonion.SystoleTorusRepresentation
import Mathlib.Algebra.Quaternion

/-!
# The skein algebra of Bring's systole torus: every item

`systole_torus_every_item` states every item of the page over a commutative ring `K`.
-/

set_option autoImplicit false

namespace QOU.SystoleTorus

open QOU.BringSystoleSkein Quaternion

section Shears

variable {K : Type*} [CommRing K]

/-- The classical trace of the edge pair with square-root shears `u, v`. -/
def cl (u v : Kˣ) : K := u * v + ((u * v)⁻¹ : Kˣ) + (v / u : Kˣ)

set_option maxHeartbeats 1000000 in
/-- **Bring's square-root shears.** They are explicit in one square root `p` of the boundary multiplier. -/
theorem shears {φ p : K} (hφ : φ ^ 2 = φ + 1) (hp : (p ^ 2) ^ 2 - (648 + 1050 * φ) * p ^ 2 + 1 = 0) (hu : IsUnit (6270 : K)) :
    ∃ u v w : Kˣ, cl u v = 2 + 5 * φ ∧ cl v w = 2 + 5 * φ ∧ cl w u = 12 + 20 * φ ∧ (u : K) * v * w = p ∧
      285 * (u : K) = p * (481 + 1439 * φ + (79 * φ - 129) * p ^ 2) ∧
      285 * (v : K) = p * (3131 + 5564 * φ + (24 * φ - 44) * p ^ 2) ∧
      110 * (w : K) = p * (99 + 319 * φ + (19 * φ - 31) * p ^ 2) := by
  obtain ⟨t, ht⟩ := hu.exists_right_inv
  obtain ⟨c, hc⟩ : ∃ c : K, 285 * c = 1 := ⟨22 * t, by linear_combination ht⟩
  obtain ⟨d, hd⟩ : ∃ d : K, 110 * d = 1 := ⟨57 * t, by linear_combination ht⟩
  have hm : (p ^ 2) ^ 2 - (648 + 1050 * φ) * p ^ 2 + 1 = 0 := hp
  obtain ⟨m, hmp⟩ : ∃ m, m = p ^ 2 := ⟨_, rfl⟩
  rw [← hmp] at hm
  obtain ⟨A, hA⟩ : ∃ A : K, A = 481 + 1439 * φ + (79 * φ - 129) * m := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B : K, B = 3131 + 5564 * φ + (24 * φ - 44) * m := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R : K, R = 99 + 319 * φ + (19 * φ - 31) * m := ⟨_, rfl⟩
  have P : m * A * B * R = 285 ^ 2 * 110 := by
    rw [hA, hB, hR]
    linear_combination (36024*m^2*φ^3 - 183644*m^2*φ^2 + 311576*m^2*φ - 175956*m^2 + 37825200*m*φ^4 - 159870076*m*φ^3 + 181626471*m*φ^2 +
      26418816*m*φ - 100280611*m + 39716460000*φ^5 - 143352850200*φ^4 + 87415309950*φ^3 + 145202503250*φ^2 - 88556872550*φ -
      65070427550) * hm +
      (41702283000000*m*φ^4 - 83081943630000*m*φ^3 - 42486269937300*m*φ^2 + 83542249667000*m*φ + 42165387676700*m -
      39716460000*φ^3 + 103636390200*φ^2 - 23495379750*φ - 65061492800) * hφ
  have E1 : 110 * m * A * B + 285 ^ 2 * R + m * B ^ 2 * R = 285 ^ 2 * 110 * (2 + 5 * φ) := by
    rw [hA, hB, hR]
    linear_combination (10944*m^2*φ^3 - 57984*m^2*φ^2 + 102256*m^2*φ - 60016*m^2 + 11491200*m*φ^4 - 48533376*m*φ^3 + 54660256*m*φ^2 +
      8215296*m*φ - 29532976*m + 12065760000*φ^5 - 43513747200*φ^4 + 26617030000*φ^3 + 43718596800*φ^2 - 26758978175*φ -
      19515240625) * hm +
      (12669048000000*m*φ^4 - 25201774080000*m*φ^3 - 12781764256800*m*φ^2 + 25178747909200*m*φ + 12644712735850*m -
      12065760000*φ^3 + 31447987200*φ^2 - 7234802800*φ - 19505412400) * hφ
  have E2 : 110 * m * B * R + 110 ^ 2 * A + m * A * R ^ 2 = 285 * 110 ^ 2 * (2 + 5 * φ) := by
    rw [hA, hB, hR]
    linear_combination (28519*m^2*φ^3 - 139631*m^2*φ^2 + 227881*m^2*φ - 123969*m^2 + 29944950*m*φ^4 - 126655121*m*φ^3 + 144493819*m*φ^2 +
      19723061*m*φ - 78927829*m + 31442197500*φ^5 - 113583549450*φ^4 + 69671445700*φ^3 + 114328465600*φ^2 - 70131526750*φ -
      51160481800) * hm +
      (33014307375000*m*φ^4 - 65873875567500*m*φ^3 - 33306720196050*m*φ^2 + 66011663019250*m*φ + 33151876028600*m -
      31442197500*φ^3 + 82141351950*φ^2 - 18972291250*φ - 51159404900) * hφ
  have E3 : 285 ^ 2 * m * R * A + 285 ^ 2 * 110 * B + 110 * m * A ^ 2 * B = 285 ^ 3 * 110 * (12 + 20 * φ) := by
    rw [hA, hB, hR]
    linear_combination (16476240*m^2*φ^3 - 84014920*m^2*φ^2 + 142581120*m^2*φ - 80542440*m^2 + 17300052000*m*φ^4 - 73119085160*m*φ^3 +
      83185361055*m*φ^2 + 11691653320*m*φ - 45534721215*m + 18165054600000*φ^5 - 65564605722000*φ^4 + 40108066789750*φ^3 +
      66075926366250*φ^2 - 40424730905750*φ - 29552527654750) * hm +
      (19073307330000000*m*φ^4 - 37998573297300000*m*φ^3 - 19297677645970500*m*φ^2 + 38074839504216000*m*φ +
      19149909227790500*m - 18165054600000*φ^3 + 47399551122000*φ^2 - 10873570267750*φ - 29549945512000) * hφ
  have hA0 := hA; have hB0 := hB; have hR0 := hR
  clear hA hB hR hm hp
  -- `u = p a`, `v = p b`, `w = p r`
  obtain ⟨a, ha⟩ : ∃ a, a = c * A := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = c * B := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = d * R := ⟨_, rfl⟩
  have hA : A = 285 * a := by rw [ha]; linear_combination -A * hc
  have hB : B = 285 * b := by rw [hb]; linear_combination -B * hc
  have hR : R = 110 * r := by rw [hr]; linear_combination -R * hd
  rw [hA, hB, hR] at P E1 E2 E3
  have cancel : ∀ (k k' : K), k * k' = 1 → ∀ y z : K, k * y = k * z → y = z := fun k k' h y z e => by
    linear_combination k' * e - (y - z) * h
  have c2 : (285 : K) ^ 2 * 110 * (c ^ 2 * d) = 1 := by
    rw [show (285 : K) ^ 2 * 110 * (c ^ 2 * d) = (285 * c) ^ 2 * (110 * d) by ring, hc, hd]; ring
  have c3 : (285 : K) * 110 ^ 2 * (c * d ^ 2) = 1 := by
    rw [show (285 : K) * 110 ^ 2 * (c * d ^ 2) = (285 * c) * (110 * d) ^ 2 by ring, hc, hd]; ring
  have c4 : (285 : K) ^ 3 * 110 * (c ^ 3 * d) = 1 := by
    rw [show (285 : K) ^ 3 * 110 * (c ^ 3 * d) = (285 * c) ^ 3 * (110 * d) by ring, hc, hd]; ring
  have P' : m * a * b * r = 1 := cancel _ _ c2 _ _ (by linear_combination P)
  have F1 : m * a * b + r + m * b ^ 2 * r = 2 + 5 * φ := cancel _ _ c2 _ _ (by linear_combination E1)
  have F2 : m * b * r + a + m * a * r ^ 2 = 2 + 5 * φ := cancel _ _ c3 _ _ (by linear_combination E2)
  have F3 : m * r * a + b + m * a ^ 2 * b = 12 + 20 * φ := cancel _ _ c4 _ _ (by linear_combination E3)
  subst hmp
  let u : Kˣ := ⟨p * a, p * b * r, by linear_combination P', by linear_combination P'⟩
  let v : Kˣ := ⟨p * b, p * a * r, by linear_combination P', by linear_combination P'⟩
  let w : Kˣ := ⟨p * r, p * a * b, by linear_combination P', by linear_combination P'⟩
  refine ⟨u, v, w, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · change p * a * (p * b) + p * a * r * (p * b * r) + p * b * (p * b * r) = _
    linear_combination F1 + r * P'
  · change p * b * (p * r) + p * a * b * (p * a * r) + p * r * (p * a * r) = _
    linear_combination F2 + a * P'
  · change p * r * (p * a) + p * b * r * (p * a * b) + p * a * (p * a * b) = _
    linear_combination F3 + b * P'
  · change p * a * (p * b) * (p * r) = p
    linear_combination p * P'
  · change 285 * (p * a) = _
    linear_combination -p * hA + p * hA0
  · change 285 * (p * b) = _
    linear_combination -p * hB + p * hB0
  · change 110 * (p * r) = _
    linear_combination -p * hR + p * hR0

end Shears

section Main

universe u v

variable {K : Type u} [CommRing K]

/-- The commutative Weyl family at `h = 1` with edge values `x, y, z`. -/
def edgeWeyl (x y z : Kˣ) : Weyl (1 : Kˣ) K where
  e m := (lam x y z m : K)
  e_zero := by simp [lam]
  e_mul m n := by rw [lam_add]; simp

/-- The Chebyshev polynomial of the three traces in the representation. -/
theorem rep_chebyshev {N : ℕ} [NeZero N] {h : Kˣ} (ho : Odd N) (hc : (Polynomial.cyclotomic (2 * N) K).IsRoot (h : K))
    (hh : ((h : K) ^ 2) ^ N = 1) (α β γ : Kˣ) :
    Polynomial.aeval (X (rep hh α β γ)) (Polynomial.Chebyshev.C K N) = -(cl (α ^ N) (β ^ N)) • 1 ∧
    Polynomial.aeval (Y (rep hh α β γ)) (Polynomial.Chebyshev.C K N) = -(cl (β ^ N) (-γ ^ N)) • 1 ∧
    Polynomial.aeval (Z (rep hh α β γ)) (Polynomial.Chebyshev.C K N) = -(cl (-γ ^ N) (α ^ N)) • 1 := by
  obtain ⟨hN, h4, -⟩ := root_facts ho hc
  obtain ⟨c1, c2, c3⟩ := chebyshev (rep hh α β γ) ho.pos h4
  obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, ⟨d1, d2, d3⟩⟩ := corner (rep hh α β γ) ho hN
  obtain ⟨r1, r2, r3, r4, r5, r6, -⟩ := rep_central hh α β γ ho hN
  have key : ∀ a b : Kˣ, -((a * b : Kˣ) : K) + -((a⁻¹ * b⁻¹ : Kˣ) : K) + -((a⁻¹ * b : Kˣ) : K) = -cl a b := fun a b => by
    rw [cl, mul_inv, div_eq_mul_inv, mul_comm b a⁻¹, Units.val_mul]; ring
  refine ⟨?_, ?_, ?_⟩
  · rw [c1, a1, a2, a3, r1, r2, r3, r4]
    rw [← key, add_smul, add_smul, neg_smul, neg_smul, neg_smul]
    simp only [smul_mul_smul_comm, mul_one, ← Units.val_mul]
  · rw [c2, b1, b2, b3, r3, r4, r5, r6]
    rw [← key, add_smul, add_smul, neg_smul, neg_smul, neg_smul]
    simp only [smul_mul_smul_comm, mul_one, ← Units.val_mul]
  · rw [c3, d1, d2, d3, r1, r2, r5, r6]
    rw [← key, add_smul, add_smul, neg_smul, neg_smul, neg_smul]
    simp only [smul_mul_smul_comm, mul_one, ← Units.val_mul]

theorem edge_traces (x y z : Kˣ) :
    X (edgeWeyl x y z) = cl x y ∧ Y (edgeWeyl x y z) = cl y z ∧ Z (edgeWeyl x y z) = cl z x := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [X, Y, Z, edgeWeyl, lam, cl, div_eq_mul_inv, mul_inv] <;> simp <;> ring

/-- `C_N (x + x⁻¹) = x^N + x^(-N)`. -/
theorem cheb_eval (N : ℕ) (x : Kˣ) :
    (Polynomial.Chebyshev.C K N).eval ((x : K) + (x⁻¹ : Kˣ)) = (x : K) ^ N + ((x⁻¹ : Kˣ) : K) ^ N := by
  induction N using Nat.twoStepInduction with
  | zero => simp; norm_num
  | one => simp
  | more n a b =>
    push_cast at a b ⊢
    rw [Polynomial.Chebyshev.C_add_two, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_X, a, b]
    have := x.mul_inv
    linear_combination ((x : K) ^ n + ((x⁻¹ : Kˣ) : K) ^ n) * this

theorem cheb_neg (N : ℕ) : (Polynomial.Chebyshev.C K N).comp (-Polynomial.X) = (-1) ^ N * Polynomial.Chebyshev.C K N := by
  induction N using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more n a b =>
    push_cast at a b ⊢
    rw [Polynomial.Chebyshev.C_add_two, Polynomial.sub_comp, Polynomial.mul_comp, Polynomial.X_comp, a, b]
    ring

/-- The boundary multiplier of every solution. -/
theorem boundary {φ : K} (hφ : φ ^ 2 = φ + 1) (u v w : Kˣ) (h1 : cl u v = 2 + 5 * φ) (h2 : cl v w = 2 + 5 * φ)
    (h3 : cl w u = 12 + 20 * φ) : (((u : K) * v * w) ^ 2) ^ 2 - (648 + 1050 * φ) * ((u : K) * v * w) ^ 2 + 1 = 0 := by
  have r := (relations (edgeWeyl u v w)).2
  obtain ⟨e1, e2, e3⟩ := edge_traces u v w
  rw [e1, e2, e3, h1, h2, h3] at r
  have m1 : (edgeWeyl u v w).e (2, 2, 2) = ((u : K) * v * w) ^ 2 := by
    simp only [edgeWeyl, lam, zpow_ofNat, Units.val_mul, Units.val_pow_eq_pow_val]; ring
  have m2 : ((u : K) * v * w) ^ 2 * (edgeWeyl u v w).e (-2, -2, -2) = 1 := by
    rw [← m1, (edgeWeyl u v w).e_mul]; simp [edgeWeyl, lam, ω]
  rw [m1] at r
  simp only [one_zpow, Units.val_one, one_smul, one_pow, smul_eq_mul, mul_one] at r
  have f := bring_fricke φ hφ
  linear_combination ((u : K) * v * w) ^ 2 * r - m2 - ((u : K) * v * w) ^ 2 * f

/-- **The page.** -/
theorem systole_torus_every_item :
    -- two elements of Bring's group in the quaternion algebra `i² = -1`, `j² = φ`, as `A = a / 2`, `B = b / 2`
    (∀ φ : K, φ ^ 2 = φ + 1 →
      let a : ℍ[K, -1, φ] := ⟨2 + 5 * φ, -12 - 21 * φ, -1 - 3 * φ, 9 + 17 * φ⟩
      let b : ℍ[K, -1, φ] := ⟨2 + 5 * φ, 4 + 7 * φ, -1 - 3 * φ, -5 - 5 * φ⟩
      (a * star a = ⟨4, 0, 0, 0⟩ ∧ b * star b = ⟨4, 0, 0, 0⟩) ∧
      -- traces: `tr A = tr B = 2 + 5φ`, `tr AB = 12 + 20φ`, `tr [A, B] = -648 - 1050φ`
      (a.re = 2 + 5 * φ ∧ b.re = 2 + 5 * φ ∧ (a * b).re = 2 * (12 + 20 * φ) ∧
        (a * b * star a * star b).re = 8 * (-648 - 1050 * φ)) ∧
      -- `A` and `B` are congruent to `1` modulo `√5 = 2φ - 1` in the order spanned by `(1 + i + φj + φk)/2, i, j, k`
      (∃ xe xi xj xk : K, (a.re, a.imI, a.imJ, a.imK) = (2 + (2 * φ - 1) * xe, (2 * φ - 1) * (xe + 2 * xi),
        (2 * φ - 1) * (φ * xe + 2 * xj), (2 * φ - 1) * (φ * xe + 2 * xk))) ∧
      (∃ xe xi xj xk : K, (b.re, b.imI, b.imJ, b.imK) = (2 + (2 * φ - 1) * xe, (2 * φ - 1) * (xe + 2 * xi),
        (2 * φ - 1) * (φ * xe + 2 * xj), (2 * φ - 1) * (φ * xe + 2 * xk))) ∧
      -- Fricke's identity for these numbers
      (2 + 5 * φ) ^ 2 + (2 + 5 * φ) ^ 2 + (12 + 20 * φ) ^ 2 - (2 + 5 * φ) * (2 + 5 * φ) * (12 + 20 * φ) - 2 = -648 - 1050 * φ) ∧
    -- the quantum torus: a model with independent monomials, and in every algebra the cyclic relations and the central element
    (∀ h : Kˣ, (∃ W : Weyl h (Module.End K (Lat →₀ K)), LinearIndependent K W.e) ∧
      ∀ (A : Type v) [Ring A] [Algebra K A] (W : Weyl h A),
        ((((h ^ (-1 : ℤ) : Kˣ) : K) • (X W * Y W) - (h : K) • (Y W * X W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • Z W ∧
          ((h ^ (-1 : ℤ) : Kˣ) : K) • (Y W * Z W) - (h : K) • (Z W * Y W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • X W ∧
          ((h ^ (-1 : ℤ) : Kˣ) : K) • (Z W * X W) - (h : K) • (X W * Z W) = (((h ^ (-2 : ℤ) : Kˣ) : K) - (h : K) ^ 2) • Y W) ∧
        -(((h ^ (-1 : ℤ) : Kˣ) : K) • (X W * Y W * Z W)) + ((h ^ (-2 : ℤ) : Kˣ) : K) • (X W * X W) + (h : K) ^ 2 • (Y W * Y W) +
          ((h ^ (-2 : ℤ) : Kˣ) : K) • (Z W * Z W) =
          ((h : K) ^ 2 + ((h ^ (-2 : ℤ) : Kˣ) : K)) • (1 : A) - W.e (2, 2, 2) - W.e (-2, -2, -2)) ∧
        (∀ (c : ℤ) (m : Lat), W.e (c, c, c) * W.e m = W.e m * W.e (c, c, c)) ∧
        -- `h T_bc, T_ab` satisfy the relations of `AW(3)` with `B = D₀ = D₁ = 0`, and its Casimir element
        IsAW3 ((h : K) ^ 2) (((h⁻¹ : Kˣ) : K) ^ 2) 0 (((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2)
          ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) 0 0 ((h : K) • Y W) (X W) ∧
        awCasimir (h : K) ((h⁻¹ : Kˣ) : K) (((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2)
          ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) ((h : K) • Y W) (X W) =
          ((h : K) ^ 2 * ((h : K) ^ 2 - ((h⁻¹ : Kˣ) : K) ^ 2) ^ 2) •
            (((h : K) ^ 2 + ((h⁻¹ : Kˣ) : K) ^ 2) • (1 : A) - W.e (2, 2, 2) - W.e (-2, -2, -2))) ∧
    -- `q = 1`: the classical traces
    (∀ x y z : Kˣ, X (edgeWeyl x y z) = cl x y ∧ Y (edgeWeyl x y z) = cl y z ∧ Z (edgeWeyl x y z) = cl z x) ∧
    -- the spherical family: `B = D₀ = D₁ = 0` only at `s = s⁻¹`, `t = t⁻¹`; the constants there, and the Casimir value `m = -1`
    ((IsDomain K → ∀ h i s s' t t' : K, i * h = 1 → s * s' = 1 → t * t' = 1 → h ^ 2 ≠ 1 → h ^ 2 ≠ -1 → (2 : K) ≠ 0 →
        (((awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).1 = 0 ∧
          (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.1 = 0 ∧
          (awConst (h ^ 2) (i ^ 2) (-(h * s * t)) (-(h * s' * t')) (h * s * t') (h * s' * t)).2.2.2.2 = 0) ↔
          s - s' = 0 ∧ t - t' = 0)) ∧
      ∀ h i : K, i * h = 1 →
        awConst (h ^ 2) (i ^ 2) (-h) (-h) h h = (0, (h ^ 2 - i ^ 2) ^ 2, h ^ 2 * (h ^ 2 - i ^ 2) ^ 2, 0, 0) ∧
        awCasimirValue (h ^ 2) (i ^ 2) (-h) (-h) h h = (h ^ 2 * (h ^ 2 - i ^ 2) ^ 2) * (h ^ 2 + i ^ 2 - (-1) - (-1))) ∧
    -- roots of unity: every odd `N`, every root `h` of the cyclotomic polynomial, all central values
    (∀ (N : ℕ) [NeZero N] (h : Kˣ), Odd N → (Polynomial.cyclotomic (2 * N) K).IsRoot (h : K) → ∀ α β γ : Kˣ,
      ∃ W : Weyl h (Module.End K (ZMod N → K)),
        (W.e (N, 0, 0) = ((α ^ N : Kˣ) : K) • 1 ∧ W.e (0, N, 0) = ((β ^ N : Kˣ) : K) • 1 ∧ W.e (0, 0, N) = ((-γ ^ N : Kˣ) : K) • 1 ∧
          W.e (2 * N, 2 * N, 2 * N) = (((α ^ N * β ^ N * -γ ^ N) ^ 2 : Kˣ) : K) • 1) ∧
        (Polynomial.aeval (X W) (Polynomial.Chebyshev.C K N) = -(cl (α ^ N) (β ^ N)) • 1 ∧
          Polynomial.aeval (Y W) (Polynomial.Chebyshev.C K N) = -(cl (β ^ N) (-γ ^ N)) • 1 ∧
          Polynomial.aeval (Z W) (Polynomial.Chebyshev.C K N) = -(cl (-γ ^ N) (α ^ N)) • 1) ∧
        (IsUnit (N : K) → Submodule.span K (Set.range W.e) = ⊤ ∧
          (IsField K → ∀ P : Submodule K (ZMod N → K), (∀ m, ∀ x ∈ P, W.e m x ∈ P) → P = ⊥ ∨ P = ⊤))) ∧
    -- in every algebra with monomials: the Chebyshev identity before specialisation
    (∀ (N : ℕ) (h : Kˣ), 0 < N → (Polynomial.cyclotomic N K).IsRoot ((h : K) ^ 4) → ∀ (A : Type v) [Ring A] [Algebra K A] (W : Weyl h A),
      Polynomial.aeval (X W) (Polynomial.Chebyshev.C K N) = W.e (N, N, 0) + W.e (-N, -N, 0) + W.e (-N, N, 0) ∧
      Polynomial.aeval (Y W) (Polynomial.Chebyshev.C K N) = W.e (0, N, N) + W.e (0, -N, -N) + W.e (0, -N, N) ∧
      Polynomial.aeval (Z W) (Polynomial.Chebyshev.C K N) = W.e (N, 0, N) + W.e (-N, 0, -N) + W.e (N, 0, -N)) ∧
    -- `C_N (x + x⁻¹) = x^N + x^(-N)`, and `C_N` is odd for odd `N`
    ((∀ (N : ℕ) (x : Kˣ), (Polynomial.Chebyshev.C K N).eval ((x : K) + (x⁻¹ : Kˣ)) = (x : K) ^ N + ((x⁻¹ : Kˣ) : K) ^ N) ∧
      ∀ (N : ℕ), Odd N → (Polynomial.Chebyshev.C K N).comp (-Polynomial.X) = -Polynomial.Chebyshev.C K N) ∧
    -- Bring's square-root shears, from a square root `p` of the boundary multiplier; every solution has this boundary multiplier
    ∀ φ : K, φ ^ 2 = φ + 1 →
      (IsUnit (6270 : K) → ∀ p : K, (p ^ 2) ^ 2 - (648 + 1050 * φ) * p ^ 2 + 1 = 0 →
        ∃ u v w : Kˣ, cl u v = 2 + 5 * φ ∧ cl v w = 2 + 5 * φ ∧ cl w u = 12 + 20 * φ ∧ (u : K) * v * w = p ∧
          285 * (u : K) = p * (481 + 1439 * φ + (79 * φ - 129) * p ^ 2) ∧
          285 * (v : K) = p * (3131 + 5564 * φ + (24 * φ - 44) * p ^ 2) ∧
          110 * (w : K) = p * (99 + 319 * φ + (19 * φ - 31) * p ^ 2)) ∧
      ∀ u v w : Kˣ, cl u v = 2 + 5 * φ → cl v w = 2 + 5 * φ → cl w u = 12 + 20 * φ →
        (((u : K) * v * w) ^ 2) ^ 2 - (648 + 1050 * φ) * ((u : K) * v * w) ^ 2 + 1 = 0 := by
  refine ⟨fun φ hφ => ?_, fun h => ⟨⟨model h, model_independent h⟩, fun A _ _ W => ⟨relations W,
    fun c m => boundary_central W m c, aw_relations W, aw_casimir W⟩⟩, edge_traces, ⟨fun hK h i s s' t t' hi hs ht h1 h2 two => ?_,
    fun h i hi => ⟨?_, spherical_casimir hi⟩⟩, fun N _ h ho hc α β γ => ?_, fun N h hN hc A _ _ W => chebyshev W hN hc,
    ⟨cheb_eval, fun N ho => by rw [cheb_neg, ho.neg_one_pow, neg_one_mul]⟩, fun φ hφ => ⟨fun hu p hp => shears hφ hp hu, boundary hφ⟩⟩
  · intro a b
    refine ⟨⟨?_, ?_⟩, ⟨rfl, rfl, ?_, ?_⟩, ⟨2 + φ, -4 - 5 * φ, -1 - 2 * φ, 2 + 2 * φ, ?_⟩, ⟨2 + φ, φ, -1 - 2 * φ, -1 - 3 * φ, ?_⟩, ?_⟩
    · refine QuaternionAlgebra.ext ?_ ?_ ?_ ?_
      · simp [a]; linear_combination (-298 * φ - 144) * hφ
      · simp [a]; ring
      · simp [a]; ring
      · simp [a]; ring
    · refine QuaternionAlgebra.ext ?_ ?_ ?_ ?_
      · simp [b]; linear_combination (-34 * φ - 16) * hφ
      · simp [b]; ring
      · simp [b]; ring
      · simp [b]; ring
    · simp [a, b]; linear_combination (-76 * φ - 28) * hφ
    · simp [a, b]; linear_combination (1420 * φ ^ 4 - 11572 * φ ^ 3 - 25564 * φ ^ 2 - 18160 * φ - 8144) * hφ
    · simp only [Prod.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_⟩
      · linear_combination (-2) * hφ
      · linear_combination (18) * hφ
      · linear_combination (3 - 2 * φ) * hφ
      · linear_combination (-2 * φ - 13) * hφ
    · simp only [Prod.mk.injEq]
      refine ⟨?_, ?_, ?_, ?_⟩
      · linear_combination (-2) * hφ
      · linear_combination (-6) * hφ
      · linear_combination (3 - 2 * φ) * hφ
      · linear_combination (7 - 2 * φ) * hφ
    · linear_combination bring_fricke φ hφ
  · haveI := hK
    exact spherical_iff hi hs ht h1 h2 two
  · have e : (awConst (h ^ 2) (i ^ 2) (-h) (-h) h h) = (_, _, _, _, _) := rfl
    rw [e]
    simp only [Prod.mk.injEq]
    refine ⟨by ring, trivial, by linear_combination (h ^ 2 * (h ^ 2 - i ^ 2) ^ 2) * (i * h + 1) * hi, ?_, by ring⟩
    ring
  · obtain ⟨hN, -, hs⟩ := root_facts ho hc
    have hh : ((h : K) ^ 2) ^ N = 1 := by rw [← pow_mul, mul_comm, pow_mul, hN]; ring
    obtain ⟨r1, -, r3, -, r5, -, r7⟩ := rep_central hh α β γ ho hN
    refine ⟨rep hh α β γ, ⟨r1, r3, r5, ?_⟩, rep_chebyshev ho hc hh α β γ, fun hu => ⟨rep_span hh α β γ hs hu,
      fun hK P hP => rep_irreducible hh α β γ hK hs hu P hP⟩⟩
    rw [r7]
    congr 2
    rw [show (2 * N : ℤ) = ((2 * N : ℕ) : ℤ) by push_cast; ring, zpow_natCast, mul_neg, neg_sq, mul_comm 2 N, pow_mul]
    simp only [mul_pow]

end Main

end QOU.SystoleTorus
