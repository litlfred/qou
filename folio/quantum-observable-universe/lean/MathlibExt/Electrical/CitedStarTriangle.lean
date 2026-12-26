import MathlibExt.Electrical.NonabelianKron
import QOU.Core.RingInverse
import Mathlib.Tactic.LinearCombination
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

All statements are over a commutative ring `K` (§7c): a quotient `x/y` is `x · Ring.inverse y`, and
each denominator is assumed to be a unit. Over a field this is `y ≠ 0`.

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

open QOU.Core.RingInverse

variable {K : Type*} [CommRing K]

/-! ## Kennelly's Y–Δ (Lam–Pylyavskyy Prop. 2.2; Goncharov–Kenyon (49)–(50)) -/

/-- Star conductances `(a,b,c)` to triangle conductances `(A,B,C)`:
`A = bc/(a+b+c)`, `B = ac/(a+b+c)`, `C = ab/(a+b+c)`.
Ref: [lam-pylyavskyy2015] Prop. 2.2, p. 4. Cited result: arxiv-1103.3475v3#proposition:2.2 -/
noncomputable def kennellyYDelta (a b c : K) : K × K × K :=
  (b * c * Ring.inverse (a + b + c), a * c * Ring.inverse (a + b + c),
    a * b * Ring.inverse (a + b + c))

/-- Triangle conductances `(A,B,C)` to star conductances:
`a = (AB+AC+BC)/A`, `b = (AB+AC+BC)/B`, `c = (AB+AC+BC)/C`.
Ref: [lam-pylyavskyy2015] Prop. 2.2, p. 4. Cited result: arxiv-1103.3475v3#proposition:2.2 -/
noncomputable def kennellyDeltaY (A B C : K) : K × K × K :=
  ((A * B + A * C + B * C) * Ring.inverse A, (A * B + A * C + B * C) * Ring.inverse B,
    (A * B + A * C + B * C) * Ring.inverse C)

/-- Goncharov–Kenyon eq. (49): `α = bc/(a+b+c)`, `β = ac/(a+b+c)`, `γ = ab/(a+b+c)`.
Ref: [goncharov-kenyon2013] eq. (49), §5.1.4. Cited result: arxiv-1107.5588v2#equation:49-50 -/
noncomputable def gk49 (a b c : K) : K × K × K :=
  (b * c * Ring.inverse (a + b + c), a * c * Ring.inverse (a + b + c),
    a * b * Ring.inverse (a + b + c))

/-- **Linkage.** Goncharov–Kenyon's (49) is Lam–Pylyavskyy's (Kennelly's) Y→Δ map.

Cited result: arxiv-1107.5588v2#equation:49 -/
theorem gk_49_eq_kennelly (a b c : K) : gk49 a b c = kennellyYDelta a b c := rfl

/-- **Lam–Pylyavskyy Prop. 2.2, the parametrisation half: Δ→Y undoes Y→Δ.**
Cited result: arxiv-1103.3475v3#proposition:2.2 (part; missing:
invariance of the response matrix of the network) -/
theorem kennelly_DeltaY_YDelta (a b c : K) (ha : IsUnit a) (hb : IsUnit b) (hc : IsUnit c)
    (hs : IsUnit (a + b + c)) :
    kennellyDeltaY (kennellyYDelta a b c).1 (kennellyYDelta a b c).2.1 (kennellyYDelta a b c).2.2
      = (a, b, c) := by
  have ea := Ring.mul_inverse_cancel a ha
  have eb := Ring.mul_inverse_cancel b hb
  have ec := Ring.mul_inverse_cancel c hc
  have es := Ring.mul_inverse_cancel _ hs
  simp only [kennellyDeltaY, kennellyYDelta]
  generalize Ring.inverse a = ia at ea
  generalize Ring.inverse b = ib at eb
  generalize Ring.inverse c = ic at ec
  generalize Ring.inverse (a + b + c) = i at es ⊢
  rw [inverse_eq_of_mul_eq_one (b := (a + b + c) * (ib * ic)) (a := b * c * i) (by grind),
    inverse_eq_of_mul_eq_one (b := (a + b + c) * (ia * ic)) (a := a * c * i) (by grind),
    inverse_eq_of_mul_eq_one (b := (a + b + c) * (ia * ib)) (a := a * b * i) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- **Lam–Pylyavskyy Prop. 2.2: Y→Δ undoes Δ→Y.**
Cited result: arxiv-1103.3475v3#proposition:2.2 (part; missing:
invariance of the response matrix of the network) -/
theorem kennelly_YDelta_DeltaY (A B C : K) (hA : IsUnit A) (hB : IsUnit B) (hC : IsUnit C)
    (hP : IsUnit (A * B + A * C + B * C)) :
    kennellyYDelta (kennellyDeltaY A B C).1 (kennellyDeltaY A B C).2.1 (kennellyDeltaY A B C).2.2
      = (A, B, C) := by
  have ea := Ring.mul_inverse_cancel A hA
  have eb := Ring.mul_inverse_cancel B hB
  have ec := Ring.mul_inverse_cancel C hC
  have eP := Ring.mul_inverse_cancel _ hP
  simp only [kennellyDeltaY, kennellyYDelta]
  generalize Ring.inverse A = ia at ea ⊢
  generalize Ring.inverse B = ib at eb ⊢
  generalize Ring.inverse C = ic at ec ⊢
  generalize Ring.inverse (A * B + A * C + B * C) = i at eP
  generalize hPP : A * B + A * C + B * C = P at eP ⊢
  rw [inverse_eq_of_mul_eq_one (b := A * B * C * i * i) (a := P * ia + P * ib + P * ic) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- **Linkage: Kennelly's Δ conductance is the corpus star–mesh entry.** For a star with centre
`u` and legs `c a u`, `c u b`, and terminals not joined directly (`c a b = 0`), the star–mesh
conductance between `a` and `b` is `c a u · c u b / d_u`; with legs `(a,b,c)` and `d_u = a+b+c`
this is the third component `ab/(a+b+c)` of `kennellyYDelta`. -/
theorem kennelly_is_starMesh {V : Type*} (cc : V → V → K) (u x y : V) (h0 : cc x y = 0) :
    starMesh cc u (Ring.inverse (cc x u + cc u y + cc u u)) x y
      = cc x u * cc u y * Ring.inverse (cc x u + cc u y + cc u u) := by
  simp [starMesh, h0]

/-- The degree-three instance: legs `a b c`, the star–mesh entry between the terminals carrying
`a` and `b` is the `C`-component of Kennelly's map. -/
theorem kennelly_component_C (a b c : K) :
    a * b * Ring.inverse (a + b + c) = (kennellyYDelta a b c).2.2 := rfl

/-! ## The Kashaev–Korepanov–Sergeev electric map (eq. (7)) -/

/-- KKS case (ε), eq. (7): `R(x₁,x₂,x₃) = (x₁x₂/D, D, x₂x₃/D)`, `D = x₁ + x₃ + x₁x₂x₃`.
Ref: [kashaev-korepanov-sergeev1998] §3.5, eq. (7), p. 12.
Cited result: arxiv-solv-int-9801015v1#equation:7 -/
noncomputable def kksR (x : K × K × K) : K × K × K :=
  let D := x.1 + x.2.2 + x.1 * x.2.1 * x.2.2
  (x.1 * x.2.1 * Ring.inverse D, D, x.2.1 * x.2.2 * Ring.inverse D)

/-- **KKS eq. (7): `R² = 1`.** Needs `D` and `x₂` to be units (the middle output of `R(R x)`'s `D`
is `x₂`). Cited result: arxiv-solv-int-9801015v1#equation:7 -/
theorem kksR_involutive (x₁ x₂ x₃ : K) (hD : IsUnit (x₁ + x₃ + x₁ * x₂ * x₃)) (h₂ : IsUnit x₂) :
    kksR (kksR (x₁, x₂, x₃)) = (x₁, x₂, x₃) := by
  have eD := Ring.mul_inverse_cancel _ hD
  have e2 := Ring.mul_inverse_cancel _ h₂
  simp only [kksR]
  generalize Ring.inverse (x₁ + x₃ + x₁ * x₂ * x₃) = i at eD ⊢
  rw [show x₁ * x₂ * i + x₂ * x₃ * i + x₁ * x₂ * i * (x₁ + x₃ + x₁ * x₂ * x₃) * (x₂ * x₃ * i) = x₂ by
    grind]
  generalize Ring.inverse x₂ = i₂ at e2 ⊢
  simp only [Prod.mk.injEq]
  refine ⟨?_, trivial, ?_⟩ <;> grind

/-- **Linkage: Lam–Pylyavskyy Thm 4.1(3) = KKS eq. (7).** The braid relation's new parameters
`(bc/S, S, ab/S)`, `S = a + c + abc`, are the KKS outputs at `(a,b,c)` in reverse order. -/
theorem lp_braid_params_eq_kks_reverse (a b c : K) :
    (b * c * Ring.inverse (a + c + a * b * c), a + c + a * b * c,
        a * b * Ring.inverse (a + c + a * b * c))
      = ((kksR (a, b, c)).2.2, (kksR (a, b, c)).2.1, (kksR (a, b, c)).1) := by
  rfl

/-- **Lam–Pylyavskyy Thm 4.1(3), written through the KKS map.** The corpus `electrical_braid`
(nilpotent realisation `e² = f² = 0`, `efe = e`, `fef = f`) with its parameters read off `kksR`:
`u_e(a) u_f(b) u_e(c) = u_f(R₃) u_e(R₂) u_f(R₁)`, `R = kksR (a,b,c)`.
Cited result: arxiv-1103.3475v3#theorem:4.1 (part; missing:
relations 1 and 2, and the general group EL_2n); arxiv-solv-int-9801015v1#equation:7 -/
theorem electrical_braid_kks {A : Type*} [Ring A] [Algebra K A] (e f : A) (he : e * e = 0)
    (hf : f * f = 0) (hefe : e * f * e = e) (hfef : f * e * f = f) (a b c : K)
    (hS : IsUnit (a + c + a * b * c)) :
    (1 + a • e) * (1 + b • f) * (1 + c • e)
      = (1 + (kksR (a, b, c)).2.2 • f) * (1 + (kksR (a, b, c)).2.1 • e)
          * (1 + (kksR (a, b, c)).1 • f) := by
  have h := electrical_braid (k := K) e f he hf hefe hfef a b c (Ring.inverse (a + c + a * b * c))
    (Ring.mul_inverse_cancel _ hS)
  rw [h]
  simp only [kksR]

/-! ## The functional tetrahedron equation (KKS eq. (3)) -/

/-- `kksR` with its denominator and the inverse of it named: if `p + r + pqr = D` and `D i = 1`
then `R(p,q,r) = (pqi, D, qri)`. -/
theorem kksR_of {p q r D i : K} (hD : p + r + p * q * r = D) (hi : D * i = 1) :
    kksR (p, q, r) = (p * q * i, D, q * r * i) := by
  subst hD; simp only [kksR, inverse_eq_of_mul_eq_one hi]

/-- Left side of the FTE on `(x₀,…,x₅)` (0-based; KKS's `R₁₂₃ ∘ R₁₄₅ ∘ R₂₄₆ ∘ R₃₅₆` with
`R₃₅₆` acting first): `R` acts on coordinates `(2,4,5)`, then `(1,3,5)`, then `(0,3,4)`, then
`(0,1,2)`. The six outputs, in coordinate order. -/
noncomputable def fteLHS (x₀ x₁ x₂ x₃ x₄ x₅ : K) : K × K × K × K × K × K :=
  let r₁ := kksR (x₂, x₄, x₅)
  let r₂ := kksR (x₁, x₃, r₁.2.2)
  let r₃ := kksR (x₀, r₂.2.1, r₁.2.1)
  let r₄ := kksR (r₃.1, r₂.1, r₁.1)
  (r₄.1, r₄.2.1, r₄.2.2, r₃.2.1, r₃.2.2, r₂.2.2)

/-- Right side of the FTE (`R₃₅₆ ∘ R₂₄₆ ∘ R₁₄₅ ∘ R₁₂₃`, `R₁₂₃` first): `R` on `(0,1,2)`, then
`(0,3,4)`, then `(1,3,5)`, then `(2,4,5)`. -/
noncomputable def fteRHS (x₀ x₁ x₂ x₃ x₄ x₅ : K) : K × K × K × K × K × K :=
  let r₁ := kksR (x₀, x₁, x₂)
  let r₂ := kksR (r₁.1, x₃, x₄)
  let r₃ := kksR (r₁.2.1, r₂.2.1, x₅)
  let r₄ := kksR (r₁.2.2, r₂.2.2, r₃.2.2)
  (r₂.1, r₃.1, r₄.1, r₃.2.1, r₄.2.1, r₄.2.2)

/-- **KKS: the electric map solves the functional tetrahedron equation (3).** The five polynomials
that occur as denominators must be units. KKS leave this check to the reader ("an easy
exercise"); it is done here in full.
Ref: [kashaev-korepanov-sergeev1998] eqs. (3), (7).
Cited result: arxiv-solv-int-9801015v1#equation:3; arxiv-solv-int-9801015v1#equation:7 -/
theorem kksR_functional_tetrahedron (x₀ x₁ x₂ x₃ x₄ x₅ : K)
    (ha : IsUnit (x₂ + x₅ + x₂ * x₄ * x₅))
    (he : IsUnit (x₀ + x₂ + x₀ * x₁ * x₂))
    (hb : IsUnit (x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅))
    (hd : IsUnit (x₀ * x₁ + x₀ * x₄ + x₂ * x₄ + x₀ * x₁ * x₂ * x₄ + x₀ * x₁ * x₃ * x₄))
    (hc : IsUnit (x₀ + x₂ + x₅ + x₂ * x₄ * x₅
      + x₀ * (x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅))) :
    fteLHS x₀ x₁ x₂ x₃ x₄ x₅ = fteRHS x₀ x₁ x₂ x₃ x₄ x₅ := by
  -- name the five polynomials and their inverses; every intermediate `D` is a ratio of them
  obtain ⟨ia, ea⟩ := ha.exists_right_inv
  obtain ⟨ie, ee⟩ := he.exists_right_inv
  obtain ⟨ib, eb⟩ := hb.exists_right_inv
  obtain ⟨iδ, ed⟩ := hd.exists_right_inv
  obtain ⟨ic, ec⟩ := hc.exists_right_inv
  generalize hc' : x₀ + x₂ + x₅ + x₂ * x₄ * x₅
      + x₀ * (x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅) = c at ec
  generalize ha' : x₂ + x₅ + x₂ * x₄ * x₅ = a at ea
  generalize he' : x₀ + x₂ + x₀ * x₁ * x₂ = e at ee
  generalize hb' : x₁ * x₂ + x₁ * x₅ + x₄ * x₅ + x₁ * x₂ * x₄ * x₅ + x₁ * x₃ * x₄ * x₅ = b at eb
  generalize hd' : x₀ * x₁ + x₀ * x₄ + x₂ * x₄ + x₀ * x₁ * x₂ * x₄ + x₀ * x₁ * x₃ * x₄ = d at ed
  -- the polynomial identities behind the eight steps
  have k₁ : x₁ * a + x₄ * x₅ + x₁ * x₃ * x₄ * x₅ = b := by rw [← ha', ← hb']; ring
  have k₂ : x₀ + a + x₀ * b = c := by rw [← ha', ← hb', ← hc']; ring
  have k₃ : x₀ * b + x₂ * x₄ * c + x₀ * x₁ * x₂ * x₃ * x₄ = d * a := by
    rw [← ha', ← hb', ← hc', ← hd']; ring
  have k₄ : x₀ * x₁ + x₄ * e + x₀ * x₁ * x₃ * x₄ = d := by rw [← he', ← hd']; ring
  have k₅ : e + x₅ + d * x₅ = c := by rw [← he', ← hd', ← hc']; ring
  have k₆ : x₁ * x₂ * c + d * x₅ + x₁ * x₂ * x₃ * x₄ * x₅ = b * e := by
    rw [← hb', ← hc', ← hd', ← he']; ring
  -- left side, one step at a time
  have L₁ : kksR (x₂, x₄, x₅) = (x₂ * x₄ * ia, a, x₄ * x₅ * ia) := kksR_of ha' ea
  have R₁ : kksR (x₀, x₁, x₂) = (x₀ * x₁ * ie, e, x₁ * x₂ * ie) := kksR_of he' ee
  clear ha' hb' hc' hd' he'
  have L₂ : kksR (x₁, x₃, x₄ * x₅ * ia)
      = (x₁ * x₃ * (a * ib), b * ia, x₃ * (x₄ * x₅ * ia) * (a * ib)) :=
    kksR_of (by linear_combination ia * k₁ - x₁ * ea) (by linear_combination b * ib * ea + eb)
  have L₃ : kksR (x₀, b * ia, a) = (x₀ * (b * ia) * ic, c, b * ia * a * ic) :=
    kksR_of (by linear_combination k₂ + x₀ * b * ea) ec
  have L₄ : kksR (x₀ * (b * ia) * ic, x₁ * x₃ * (a * ib), x₂ * x₄ * ia)
      = (x₀ * (b * ia) * ic * (x₁ * x₃ * (a * ib)) * (c * iδ), d * ic,
          x₁ * x₃ * (a * ib) * (x₂ * x₄ * ia) * (c * iδ)) :=
    kksR_of (by linear_combination ia * ic * k₃ - x₂ * x₄ * ia * ec + d * ic * ea
        + x₀ * x₁ * x₂ * x₃ * x₄ * ia * ic * (b * ib * ea + eb))
      (by linear_combination d * iδ * ec + ed)
  -- right side
  have R₂ : kksR (x₀ * x₁ * ie, x₃, x₄)
      = (x₀ * x₁ * ie * x₃ * (e * iδ), d * ie, x₃ * x₄ * (e * iδ)) :=
    kksR_of (by linear_combination ie * k₄ - x₄ * ee) (by linear_combination d * iδ * ee + ed)
  have R₃ : kksR (e, d * ie, x₅) = (e * (d * ie) * ic, c, d * ie * x₅ * ic) :=
    kksR_of (by linear_combination k₅ + d * x₅ * ee) ec
  have R₄ : kksR (x₁ * x₂ * ie, x₃ * x₄ * (e * iδ), d * ie * x₅ * ic)
      = (x₁ * x₂ * ie * (x₃ * x₄ * (e * iδ)) * (c * ib), b * ic,
          x₃ * x₄ * (e * iδ) * (d * ie * x₅ * ic) * (c * ib)) :=
    kksR_of (by linear_combination ie * ic * k₆ - x₁ * x₂ * ie * ec + b * ic * ee
        + x₁ * x₂ * x₃ * x₄ * x₅ * ie * ic * (d * iδ * ee + ed))
      (by linear_combination b * ib * ec + eb)
  simp only [fteLHS, fteRHS, L₁, L₂, L₃, L₄, R₁, R₂, R₃, R₄, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_, trivial, ?_, ?_⟩
  · linear_combination x₀ * x₁ * x₃ * iδ * (b * ib * a * ia * ec + b * ib * ea + eb - ee)
  · linear_combination -d * ic * ee
  · linear_combination x₁ * x₂ * x₃ * x₄ * ib * iδ * c * (ea - ee)
  · linear_combination b * ic * ea
  · linear_combination x₃ * x₄ * x₅ * ib * (ea - e * ie * d * iδ * ec - e * ie * ed - ee)

/-! ## Goncharov–Kenyon Lemma 5.11 on the resistor locus -/

/-- The new triangle-face coordinates after the four mutations of GK Lemma 5.11 (proof, p. 60):
`X₁⁽⁴⁾ = (1+X₁+X₁X₃)/(X₃(1+X₂+X₁X₂))` and cyclically.
Cited result: arxiv-1107.5588v2#lemma:5.11 -/
noncomputable def gkFour (X₁ X₂ X₃ : K) : K × K × K :=
  ((1 + X₁ + X₁ * X₃) * Ring.inverse (X₃ * (1 + X₂ + X₁ * X₂)),
   (1 + X₂ + X₁ * X₂) * Ring.inverse (X₁ * (1 + X₃ + X₂ * X₃)),
   (1 + X₃ + X₂ * X₃) * Ring.inverse (X₂ * (1 + X₁ + X₁ * X₃)))

/-- **GK Lemma 5.11, face part, on the resistor locus `X₁X₂X₃ = 1`: the four mutations fix the
three triangle-face coordinates** (hence also `X₁⁽⁴⁾X₂⁽⁴⁾X₃⁽⁴⁾ = 1`, as GK note). -/
theorem gk_mutation_fixes_locus (X₁ X₂ X₃ : K)
    (hX : X₁ * X₂ * X₃ = 1) (hn₁ : IsUnit (1 + X₁ + X₁ * X₃)) :
    gkFour X₁ X₂ X₃ = (X₁, X₂, X₃) := by
  obtain ⟨i, hi⟩ := hn₁.exists_right_inv
  simp only [gkFour]
  rw [inverse_eq_of_mul_eq_one (b := X₁ * i) (a := X₃ * (1 + X₂ + X₁ * X₂)) (by grind),
    inverse_eq_of_mul_eq_one (b := X₂ * X₃ * X₁ * i) (a := X₁ * (1 + X₃ + X₂ * X₃)) (by grind),
    inverse_eq_of_mul_eq_one (b := X₁ * X₃ * i) (a := X₂ * (1 + X₁ + X₁ * X₃)) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

/-- **Linkage: on the resistor locus the face coordinates are Kennelly star ratios.** GK set
`X₁ = C₂/C₃`, `X₂ = C₃/C₁`, `X₃ = C₁/C₂` for the triangle conductances `C₁, C₂, C₃`; these are
`c/b`, `a/c`, `b/a` for the Kennelly star conductances `(a,b,c) = kennellyDeltaY C₁ C₂ C₃`. -/
theorem gk_locus_is_kennelly_ratio (C₁ C₂ C₃ : K) (h₁ : IsUnit C₁) (h₂ : IsUnit C₂)
    (h₃ : IsUnit C₃) (hP : IsUnit (C₁ * C₂ + C₁ * C₃ + C₂ * C₃)) :
    let s := kennellyDeltaY C₁ C₂ C₃
    (C₂ * Ring.inverse C₃, C₃ * Ring.inverse C₁, C₁ * Ring.inverse C₂)
      = (s.2.2 * Ring.inverse s.2.1, s.1 * Ring.inverse s.2.2, s.2.1 * Ring.inverse s.1) := by
  have e₁ := Ring.mul_inverse_cancel _ h₁
  have e₂ := Ring.mul_inverse_cancel _ h₂
  have e₃ := Ring.mul_inverse_cancel _ h₃
  obtain ⟨i, eP⟩ := hP.exists_right_inv
  simp only [kennellyDeltaY]
  generalize C₁ * C₂ + C₁ * C₃ + C₂ * C₃ = P at eP ⊢
  generalize Ring.inverse C₁ = i₁ at e₁ ⊢
  generalize Ring.inverse C₂ = i₂ at e₂ ⊢
  generalize Ring.inverse C₃ = i₃ at e₃ ⊢
  rw [inverse_eq_of_mul_eq_one (b := C₂ * i) (a := P * i₂) (by grind),
    inverse_eq_of_mul_eq_one (b := C₃ * i) (a := P * i₃) (by grind),
    inverse_eq_of_mul_eq_one (b := C₁ * i) (a := P * i₁) (by grind)]
  simp only [Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

end MathlibExt.Electrical.Cited
