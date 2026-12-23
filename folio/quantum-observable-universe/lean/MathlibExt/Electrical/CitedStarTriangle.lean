import MathlibExt.Electrical.NonabelianKron
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Star–triangle: the cited forms and how they link (Kennelly, Lam–Pylyavskyy, KKS, Goncharov–Kenyon)

Four papers ingested for the M_tower fronts (F12, PR #10514) state the same star–triangle move in
four guises. This file states each one in its source's own normalisation, proves it where it is an
algebraic identity, and proves the identities between the guises.

## Cited results and their status here

| claim node | statement | status |
|---|---|---|
| `arxiv-1103.3475v3#proposition:2.2` (Lam–Pylyavskyy, Kennelly) | Y→Δ and Δ→Y parametrisations are mutually inverse | proved (`kennelly_DeltaY_YDelta`, `kennelly_YDelta_DeltaY`); the response-matrix half is `elim_star_center` |
| `arxiv-1107.5588v2#equation:49-50` (Goncharov–Kenyon) | the same Y–Δ law | identical definition (`gk_49_eq_kennelly`) |
| `arxiv-1103.3475v3#theorem:4.1` (Lam–Pylyavskyy) | electrical braid relation, item (3) | proved in the corpus as `electrical_braid`; restated through the KKS map (`electrical_braid_kks`) |
| `arxiv-solv-int-9801015v1#equation:7` (Kashaev–Korepanov–Sergeev) | the electric map is an involution | proved (`kksR_involutive`) |
| `arxiv-solv-int-9801015v1#equation:3` | the electric map solves the functional tetrahedron equation | proved (`kksR_functional_tetrahedron`) |
| `arxiv-1107.5588v2#lemma:5.11` (Goncharov–Kenyon) | Y–Δ is four cluster mutations | the face-coordinate part proved on the resistor locus (`gk_mutation_fixes_locus`, `gk_locus_is_kennelly_ratio`); the full commutative diagram is not stated |

## Linkages proved here

* **LP Thm 4.1(3) = KKS eq. (7).** The braid parameter map `(a,b,c) ↦ (bc/S, S, ab/S)`,
  `S = a + c + abc`, is the KKS electric map `(x₁,x₂,x₃) ↦ (x₁x₂/D, D, x₂x₃/D)` with its outputs
  read in reverse order (`lp_braid_params_eq_kks_reverse`).
* **Kennelly = star–mesh at degree three.** The Δ conductance between two terminals of a star is
  the star–mesh entry `c a u · c u b · d_u⁻¹` (`kennelly_is_starMesh`), the corpus's `starMesh`.
* **Goncharov–Kenyon eqs. (49)–(50) = Kennelly.** Same formulas (`gk_49_eq_kennelly`).
* **GK Lemma 5.11 on the resistor locus.** With `X₁ = C₂/C₃`, `X₂ = C₃/C₁`, `X₃ = C₁/C₂` (so
  `X₁X₂X₃ = 1`), the four-mutation formulas in the proof of Lemma 5.11 fix `X₁, X₂, X₃`, and these
  are the ratios of the Kennelly star conductances.

All statements are over a generic field `K` (§7c): they are rational identities.

## References

* A. E. Kennelly, Electrical World and Engineer 34 (1899) 413–414.
* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015)
  1401–1418, Prop. 2.2 (p. 4) and Thm. 4.1 (p. 6). [lam-pylyavskyy2015]
* R. M. Kashaev, I. G. Korepanov, S. M. Sergeev, *Functional tetrahedron equation*, Theor. Math.
  Phys. 117 (1998) 1402–1413, eqs. (3) and (7). [kashaev-korepanov-sergeev1998]
* A. B. Goncharov, R. Kenyon, *Dimers and cluster integrable systems*, Ann. Sci. ÉNS 46 (2013),
  eqs. (49)–(50), Lemma 5.11. [goncharov-kenyon2013]
-/

namespace MathlibExt.Electrical.Cited

variable {K : Type*} [Field K]

/-! ## Kennelly's Y–Δ (Lam–Pylyavskyy Prop. 2.2; Goncharov–Kenyon (49)–(50)) -/

/-- Star conductances `(a,b,c)` to triangle conductances `(A,B,C)`:
`A = bc/(a+b+c)`, `B = ac/(a+b+c)`, `C = ab/(a+b+c)`.
Ref: [lam-pylyavskyy2015] Prop. 2.2, p. 4. Cited result: arxiv-1103.3475v3#proposition:2.2 -/
def kennellyYDelta (a b c : K) : K × K × K :=
  (b * c / (a + b + c), a * c / (a + b + c), a * b / (a + b + c))

/-- Triangle conductances `(A,B,C)` to star conductances:
`a = (AB+AC+BC)/A`, `b = (AB+AC+BC)/B`, `c = (AB+AC+BC)/C`.
Ref: [lam-pylyavskyy2015] Prop. 2.2, p. 4. Cited result: arxiv-1103.3475v3#proposition:2.2 -/
def kennellyDeltaY (A B C : K) : K × K × K :=
  ((A * B + A * C + B * C) / A, (A * B + A * C + B * C) / B, (A * B + A * C + B * C) / C)

/-- Goncharov–Kenyon eq. (49): `α = bc/(a+b+c)`, `β = ac/(a+b+c)`, `γ = ab/(a+b+c)`.
Ref: [goncharov-kenyon2013] eq. (49), §5.1.4. Cited result: arxiv-1107.5588v2#equation:49-50 -/
def gk49 (a b c : K) : K × K × K :=
  (b * c / (a + b + c), a * c / (a + b + c), a * b / (a + b + c))

/-- **Linkage.** Goncharov–Kenyon's (49) is Lam–Pylyavskyy's (Kennelly's) Y→Δ map.

Cited result: arxiv-1107.5588v2#equation:49 -/
theorem gk_49_eq_kennelly (a b c : K) : gk49 a b c = kennellyYDelta a b c := rfl

/-- **Lam–Pylyavskyy Prop. 2.2, the parametrisation half: Δ→Y undoes Y→Δ.**
Cited result: arxiv-1103.3475v3#proposition:2.2 (part; missing:
invariance of the response matrix of the network) -/
theorem kennelly_DeltaY_YDelta (a b c : K) (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (hs : a + b + c ≠ 0) :
    kennellyDeltaY (kennellyYDelta a b c).1 (kennellyYDelta a b c).2.1 (kennellyYDelta a b c).2.2
      = (a, b, c) := by
  simp only [kennellyDeltaY, kennellyYDelta, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- **Lam–Pylyavskyy Prop. 2.2: Y→Δ undoes Δ→Y.**
Cited result: arxiv-1103.3475v3#proposition:2.2 (part; missing:
invariance of the response matrix of the network) -/
theorem kennelly_YDelta_DeltaY (A B C : K) (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0)
    (hP : A * B + A * C + B * C ≠ 0) :
    kennellyYDelta (kennellyDeltaY A B C).1 (kennellyDeltaY A B C).2.1 (kennellyDeltaY A B C).2.2
      = (A, B, C) := by
  simp only [kennellyDeltaY, kennellyYDelta, Prod.mk.injEq]
  have hsum : (A * B + A * C + B * C) / A + (A * B + A * C + B * C) / B
      + (A * B + A * C + B * C) / C = (A * B + A * C + B * C) ^ 2 / (A * B * C) := by
    field_simp; ring
  rw [hsum]
  generalize A * B + A * C + B * C = P at hP ⊢
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

/-- **Linkage: Kennelly's Δ conductance is the corpus star–mesh entry.** For a star with centre
`u` and legs `c a u`, `c u b`, and terminals not joined directly (`c a b = 0`), the star–mesh
conductance between `a` and `b` is `c a u · c u b / d_u`; with legs `(a,b,c)` and `d_u = a+b+c`
this is the third component `ab/(a+b+c)` of `kennellyYDelta`. -/
theorem kennelly_is_starMesh {V : Type*} (cc : V → V → K) (u x y : V) (h0 : cc x y = 0) :
    starMesh cc u (1 / (cc x u + cc u y + cc u u)) x y
      = cc x u * cc u y / (cc x u + cc u y + cc u u) := by
  simp [starMesh, h0, div_eq_mul_inv]

/-- The degree-three instance: legs `a b c`, the star–mesh entry between the terminals carrying
`a` and `b` is the `C`-component of Kennelly's map. -/
theorem kennelly_component_C (a b c : K) :
    a * b * (1 / (a + b + c)) = (kennellyYDelta a b c).2.2 := by
  simp [kennellyYDelta, div_eq_mul_inv]

/-! ## The Kashaev–Korepanov–Sergeev electric map (eq. (7)) -/

/-- KKS case (ε), eq. (7): `R(x₁,x₂,x₃) = (x₁x₂/D, D, x₂x₃/D)`, `D = x₁ + x₃ + x₁x₂x₃`.
Ref: [kashaev-korepanov-sergeev1998] §3.5, eq. (7), p. 12.
Cited result: arxiv-solv-int-9801015v1#equation:7 -/
def kksR (x : K × K × K) : K × K × K :=
  let D := x.1 + x.2.2 + x.1 * x.2.1 * x.2.2
  (x.1 * x.2.1 / D, D, x.2.1 * x.2.2 / D)

/-- **KKS eq. (7): `R² = 1`.** Needs `D ≠ 0` and `x₂ ≠ 0` (the middle output of `R(R x)`'s `D`
is `x₂`). Cited result: arxiv-solv-int-9801015v1#equation:7 -/
theorem kksR_involutive (x₁ x₂ x₃ : K) (hD : x₁ + x₃ + x₁ * x₂ * x₃ ≠ 0) (h₂ : x₂ ≠ 0) :
    kksR (kksR (x₁, x₂, x₃)) = (x₁, x₂, x₃) := by
  simp only [kksR]
  have hD' : x₁ * x₂ / (x₁ + x₃ + x₁ * x₂ * x₃) + x₂ * x₃ / (x₁ + x₃ + x₁ * x₂ * x₃)
      + x₁ * x₂ / (x₁ + x₃ + x₁ * x₂ * x₃) * (x₁ + x₃ + x₁ * x₂ * x₃)
        * (x₂ * x₃ / (x₁ + x₃ + x₁ * x₂ * x₃)) = x₂ := by
    field_simp
  simp only [hD', Prod.mk.injEq]
  refine ⟨?_, trivial, ?_⟩
  · field_simp
  · have hD2 : x₁ + x₃ + x₁ * x₃ * x₂ ≠ 0 := by
      rwa [show x₁ + x₃ + x₁ * x₃ * x₂ = x₁ + x₃ + x₁ * x₂ * x₃ by ring]
    field_simp

/-- **Linkage: Lam–Pylyavskyy Thm 4.1(3) = KKS eq. (7).** The braid relation's new parameters
`(bc/S, S, ab/S)`, `S = a + c + abc`, are the KKS outputs at `(a,b,c)` in reverse order. -/
theorem lp_braid_params_eq_kks_reverse (a b c : K) :
    (b * c / (a + c + a * b * c), a + c + a * b * c, a * b / (a + c + a * b * c))
      = ((kksR (a, b, c)).2.2, (kksR (a, b, c)).2.1, (kksR (a, b, c)).1) := by
  rfl

/-- **Lam–Pylyavskyy Thm 4.1(3), written through the KKS map.** The corpus `electrical_braid`
(nilpotent realisation `e² = f² = 0`, `efe = e`, `fef = f`) with its parameters read off `kksR`:
`u_e(a) u_f(b) u_e(c) = u_f(R₃) u_e(R₂) u_f(R₁)`, `R = kksR (a,b,c)`.
Cited result: arxiv-1103.3475v3#theorem:4.1 (part; missing:
relations 1 and 2, and the general group EL_2n); arxiv-solv-int-9801015v1#equation:7 -/
theorem electrical_braid_kks {A : Type*} [Ring A] [Algebra K A] (e f : A) (he : e * e = 0)
    (hf : f * f = 0) (hefe : e * f * e = e) (hfef : f * e * f = f) (a b c : K)
    (hS : a + c + a * b * c ≠ 0) :
    (1 + a • e) * (1 + b • f) * (1 + c • e)
      = (1 + (kksR (a, b, c)).2.2 • f) * (1 + (kksR (a, b, c)).2.1 • e)
          * (1 + (kksR (a, b, c)).1 • f) := by
  have h := electrical_braid (k := K) e f he hf hefe hfef a b c (a + c + a * b * c)⁻¹
    (mul_inv_cancel₀ hS)
  rw [h]
  simp only [kksR, div_eq_mul_inv]

/-! ## The functional tetrahedron equation (KKS eq. (3)) -/

/-- `kksR` with its denominator named: if `p + r + pqr = D` then `R(p,q,r) = (pq/D, D, qr/D)`. -/
theorem kksR_of {p q r D : K} (hD : p + r + p * q * r = D) :
    kksR (p, q, r) = (p * q / D, D, q * r / D) := by
  subst hD; rfl

/-- Left side of the FTE on `(x₀,…,x₅)` (0-based; KKS's `R₁₂₃ ∘ R₁₄₅ ∘ R₂₄₆ ∘ R₃₅₆` with
`R₃₅₆` acting first): `R` acts on coordinates `(2,4,5)`, then `(1,3,5)`, then `(0,3,4)`, then
`(0,1,2)`. The six outputs, in coordinate order. -/
def fteLHS (x₀ x₁ x₂ x₃ x₄ x₅ : K) : K × K × K × K × K × K :=
  let r₁ := kksR (x₂, x₄, x₅)
  let r₂ := kksR (x₁, x₃, r₁.2.2)
  let r₃ := kksR (x₀, r₂.2.1, r₁.2.1)
  let r₄ := kksR (r₃.1, r₂.1, r₁.1)
  (r₄.1, r₄.2.1, r₄.2.2, r₃.2.1, r₃.2.2, r₂.2.2)

/-- Right side of the FTE (`R₃₅₆ ∘ R₂₄₆ ∘ R₁₄₅ ∘ R₁₂₃`, `R₁₂₃` first): `R` on `(0,1,2)`, then
`(0,3,4)`, then `(1,3,5)`, then `(2,4,5)`. -/
def fteRHS (x₀ x₁ x₂ x₃ x₄ x₅ : K) : K × K × K × K × K × K :=
  let r₁ := kksR (x₀, x₁, x₂)
  let r₂ := kksR (r₁.1, x₃, x₄)
  let r₃ := kksR (r₁.2.1, r₂.2.1, x₅)
  let r₄ := kksR (r₁.2.2, r₂.2.2, r₃.2.2)
  (r₂.1, r₃.1, r₄.1, r₃.2.1, r₄.2.1, r₄.2.2)

/-- **KKS: the electric map solves the functional tetrahedron equation (3).** The five polynomials
that occur as denominators must be nonzero. KKS leave this check to the reader ("an easy
exercise"); it is done here in full.
Ref: [kashaev-korepanov-sergeev1998] eqs. (3), (7).
Cited result: arxiv-solv-int-9801015v1#equation:3; arxiv-solv-int-9801015v1#equation:7 -/
theorem kksR_functional_tetrahedron (x₀ x₁ x₂ x₃ x₄ x₅ : K)
    (ha : x₂ + x₅ + x₂ * x₄ * x₅ ≠ 0)
    (he : x₀ + x₂ + x₀ * x₁ * x₂ ≠ 0)
    (hb : x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ ≠ 0)
    (hd : x₀ * x₁ + x₀ * x₄ + x₂ * x₄ + x₀ * x₁ * x₂ * x₄ + x₀ * x₁ * x₃ * x₄ ≠ 0)
    (hc : x₀ + x₂ + x₅ + x₂ * x₄ * x₅
      + x₀ * (x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅) ≠ 0) :
    fteLHS x₀ x₁ x₂ x₃ x₄ x₅ = fteRHS x₀ x₁ x₂ x₃ x₄ x₅ := by
  -- name the five polynomials; every intermediate `D` is a ratio of them
  set a := x₂ + x₅ + x₂ * x₄ * x₅ with ha'
  set e := x₀ + x₂ + x₀ * x₁ * x₂ with he'
  set b := x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ with hb'
  set d := x₀ * x₁ + x₀ * x₄ + x₂ * x₄ + x₀ * x₁ * x₂ * x₄ + x₀ * x₁ * x₃ * x₄ with hd'
  set c := x₀ + x₂ + x₅ + x₂ * x₄ * x₅
      + x₀ * (x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅) with hc'
  -- left side, one step at a time
  have L₁ : kksR (x₂, x₄, x₅) = (x₂ * x₄ / a, a, x₄ * x₅ / a) := kksR_of rfl
  have L₂ : kksR (x₁, x₃, x₄ * x₅ / a) = (x₁ * x₃ / (b / a), b / a, x₃ * (x₄ * x₅ / a) / (b / a)) :=
    kksR_of (by field_simp; simp only [ha', hb']; ring)
  have L₃ : kksR (x₀, b / a, a) = (x₀ * (b / a) / c, c, b / a * a / c) :=
    kksR_of (by field_simp; simp only [ha', hb', hc']; ring)
  have L₄ : kksR (x₀ * (b / a) / c, x₁ * x₃ / (b / a), x₂ * x₄ / a)
      = (x₀ * (b / a) / c * (x₁ * x₃ / (b / a)) / (d / c), d / c,
          x₁ * x₃ / (b / a) * (x₂ * x₄ / a) / (d / c)) :=
    kksR_of (by field_simp; simp only [ha', hb', hc', hd']; ring)
  -- right side
  have R₁ : kksR (x₀, x₁, x₂) = (x₀ * x₁ / e, e, x₁ * x₂ / e) := kksR_of rfl
  have R₂ : kksR (x₀ * x₁ / e, x₃, x₄) = (x₀ * x₁ / e * x₃ / (d / e), d / e, x₃ * x₄ / (d / e)) :=
    kksR_of (by field_simp; simp only [hd', he']; ring)
  have R₃ : kksR (e, d / e, x₅) = (e * (d / e) / c, c, d / e * x₅ / c) :=
    kksR_of (by field_simp; simp only [hc', hd', he']; ring)
  have R₄ : kksR (x₁ * x₂ / e, x₃ * x₄ / (d / e), d / e * x₅ / c)
      = (x₁ * x₂ / e * (x₃ * x₄ / (d / e)) / (b / c), b / c,
          x₃ * x₄ / (d / e) * (d / e * x₅ / c) / (b / c)) :=
    kksR_of (by field_simp; simp only [hb', hc', hd', he']; ring)
  simp only [fteLHS, fteRHS, L₁, L₂, L₃, L₄, R₁, R₂, R₃, R₄, Prod.mk.injEq]
  clear_value a b c d e
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> first | trivial | rfl | field_simp

/-! ## Goncharov–Kenyon Lemma 5.11 on the resistor locus -/

/-- The new triangle-face coordinates after the four mutations of GK Lemma 5.11 (proof, p. 60):
`X₁⁽⁴⁾ = (1+X₁+X₁X₃)/(X₃(1+X₂+X₁X₂))` and cyclically.
Cited result: arxiv-1107.5588v2#lemma:5.11 -/
def gkFour (X₁ X₂ X₃ : K) : K × K × K :=
  ((1 + X₁ + X₁ * X₃) / (X₃ * (1 + X₂ + X₁ * X₂)),
   (1 + X₂ + X₁ * X₂) / (X₁ * (1 + X₃ + X₂ * X₃)),
   (1 + X₃ + X₂ * X₃) / (X₂ * (1 + X₁ + X₁ * X₃)))

/-- **GK Lemma 5.11, face part, on the resistor locus `X₁X₂X₃ = 1`: the four mutations fix the
three triangle-face coordinates** (hence also `X₁⁽⁴⁾X₂⁽⁴⁾X₃⁽⁴⁾ = 1`, as GK note). -/
theorem gk_mutation_fixes_locus (X₁ X₂ X₃ : K) (h₁ : X₁ ≠ 0) (h₃ : X₃ ≠ 0)
    (hX : X₁ * X₂ * X₃ = 1) (hn₁ : 1 + X₁ + X₁ * X₃ ≠ 0) :
    gkFour X₁ X₂ X₃ = (X₁, X₂, X₃) := by
  have h₂ : X₂ ≠ 0 := by rintro rfl; simp at hX
  have hX₂ : X₂ = 1 / (X₁ * X₃) := by field_simp; linear_combination hX
  subst hX₂
  have hn₂ : 1 + 1 / (X₁ * X₃) + X₁ * (1 / (X₁ * X₃)) ≠ 0 := by
    rw [show 1 + 1 / (X₁ * X₃) + X₁ * (1 / (X₁ * X₃)) = (1 + X₁ + X₁ * X₃) / (X₁ * X₃) by
      field_simp; ring]
    exact div_ne_zero hn₁ (mul_ne_zero h₁ h₃)
  have hn₃ : 1 + X₃ + 1 / (X₁ * X₃) * X₃ ≠ 0 := by
    rw [show 1 + X₃ + 1 / (X₁ * X₃) * X₃ = (1 + X₁ + X₁ * X₃) / X₁ by field_simp; ring]
    exact div_ne_zero hn₁ h₁
  simp only [gkFour, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp <;>
    first | ring1 | linear_combination mul_inv_cancel₀ hn₁

/-- **Linkage: on the resistor locus the face coordinates are Kennelly star ratios.** GK set
`X₁ = C₂/C₃`, `X₂ = C₃/C₁`, `X₃ = C₁/C₂` for the triangle conductances `C₁, C₂, C₃`; these are
`c/b`, `a/c`, `b/a` for the Kennelly star conductances `(a,b,c) = kennellyDeltaY C₁ C₂ C₃`. -/
theorem gk_locus_is_kennelly_ratio (C₁ C₂ C₃ : K) (h₁ : C₁ ≠ 0) (h₂ : C₂ ≠ 0) (h₃ : C₃ ≠ 0)
    (hP : C₁ * C₂ + C₁ * C₃ + C₂ * C₃ ≠ 0) :
    let s := kennellyDeltaY C₁ C₂ C₃
    (C₂ / C₃, C₃ / C₁, C₁ / C₂) = (s.2.2 / s.2.1, s.1 / s.2.2, s.2.1 / s.1) := by
  simp only [kennellyDeltaY]
  generalize C₁ * C₂ + C₁ * C₃ + C₂ * C₃ = P at hP ⊢
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

end MathlibExt.Electrical.Cited
