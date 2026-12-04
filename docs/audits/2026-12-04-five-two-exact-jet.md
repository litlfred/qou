# 5₂ exact jet: plastic exceptional units, folding cancellation, Hessian prime 23

Date: 2026-12-04. Thread "Bound the 52 volume error exactly". Stacked on PR #11408
(the 4₁ exact-jet method, `QOU/Core/FourOneShapeDilogJet.lean`).

## Question

Apply the 4₁ exact-jet error method to the 5₂ volume: are the higher-order corrections of the
5₂ asymptotic closed forms in the shape field, does per-tetrahedron (inversion) parity give extra
cancellation, and how much of Ohtsuki's cited axiom does this shrink? Caveat raised up front:
the 5₂ shape field is cubic, so `1 − z` might not be a unit.

## Literature first

* Ohtsuki, *On the asymptotic expansion of the Kashaev invariant of the 5₂ knot*, Quantum Topol.
  7 (2016) (`library/ki52`, `library/104171-qt-83`): full Poincaré expansion, `κ_i` polynomials in
  `y₀` over `ℚ`, `κ₁ = (1650y₀² − 3498y₀ + 2197)/12696 + 1`.
* Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013),
  arXiv:1202.6268: the n-loop invariants lie in the trace field, with the 1-loop torsion as the
  only non-factorial denominator. Our Hessian-prime observation is the 5₂ instance of this shape.
* Andersen–Kashaev arXiv:1109.6295; Garoufalidis–Kashaev arXiv:2008.12465: the Faddeev jet
  `Σ ħ^{2n−1} B_{2n}(1/2)/(2n)! Li_{2−2n}(z)` (odd powers only). Cited, not formalised.
* Unit equation in the plastic field (`t³ = t + 1`, discriminant −23): its exceptional units are
  classical (Nagell). We use only the five instances below, each proved directly.

## Results (Lean, sorry-free: `QOU/Core/FiveTwoShapeDilogJet.lean`)

1. **The caveat dissolves.** With `t = y₀ − 1`, Ohtsuki's cubic becomes `t³ = t + 1` (the plastic
   number's polynomial). His five dilogarithm arguments are `xy = t`, `1/(xy) = t⁻¹`, `y = t³`,
   `1/y = t⁻³`, `1/x = t²` (`ohtsuki_args_*`), and
   `1 − t = −t⁻⁴`, `1 − t⁻¹ = t⁻⁵`, `1 − t³ = −t`, `1 − t⁻³ = t⁻²`, `1 − t² = −t⁻¹`
   (`oneSub_*`). All five are exceptional units, so every `Li_{−m}` coefficient lies in `ℤ[t]`
   with no denominator (`negPolylogUnit_spec`); explicit values for `m ≤ 8` (`liT_*` … `liTSq_*`).
2. **Folding cancels a whole slot pair at every order.** `(t, t⁻¹)` and `(t³, t⁻³)` are inversion
   pairs, `Li_{−m}(1/z) = (−1)^{m+1} Li_{−m}(z)`. Ohtsuki's potential takes them with signs
   `(+,+)` and `(+,−)`. At even `m ≥ 2` (the Faddeev orders `ħ^{2n−1}`, `n ≥ 2`) the `(t, t⁻¹)` pair
   cancels exactly and the jet is `2·Li_{−m}(t³) − Li_{−m}(t²)` (`ohtsukiJet_even_*`); at odd `m`
   the `(t³, t⁻³)` pair cancels (`ohtsukiJet_odd_*`). So the `xy`-pair is a folded pair in the
   4₁ sense: it feeds only the quadratic (Gaussian) term, never a higher order.
3. **Hessian prime.** `2y₀ + 1 = 2t + 3` has norm 23: `(2t + 3)(4t² − 6t + 5) = 23`
   (`hessian_norm`). This is the ramified prime over the discriminant, and it is the `23²` in
   `κ₁`'s denominator `12696 = 24·23²`.

Exact jet values (`a t² + b t + c`): m=2: `3t² + t − 2`; m=4: `75t² + 85t + 70`;
m=6: `7923t² + 11581t + 6478`; m=8: `1619355t² + 2093365t + 1175830`.

## Probes (numerical evidence, not proof): `computations/probes/five_two_exact_jet/`

* `jet_growth.py`: the exact `ℤ[t]` values agree with mpmath `polylog(−m, ·)` in the geometric
  embedding to 1e−33 or better, for all m ≤ 8. Nearest-branch radii `|log z + 2πik|`:
  t-pair 2.442, t³-pair 1.113, t² 1.436. In the geometric embedding the surviving `t³` slot sets the
  Gevrey rate, so the cancelled pair is not the dominant one there (it is in the real embedding,
  where the integers are huge: `Li_{−8}(t)` has coefficients ~10⁹, the jet ~10⁶).
* `kashaev_masbaum.py` + `ohtsuki_remainder.py`: `⟨5₂⟩_N` from Masbaum's cyclotomic formula
  (K₋₁ = 4₁ reproduces `Σ|(q)_n|²` exactly). `|⟨5₂⟩_N| / |e^{Nζ}N^{3/2}ω|` against
  `|1 + κ₁·2πi/N|`: `N²·(ratio − model) = −20.89, −21.11, −21.17, −21.20, −21.23` at
  `N = 50, 100, 150, 200, 300`. So the transcription of `ζ`, `ω²` and `κ₁` is right (including the
  sign of `Im κ₁`) and the remainder after `κ₁` is `O(1/N²)` with constant near −21.3.

## What this does not do

* **Ohtsuki's analytic input (`OhtsukiAsymptotic`) is not shrunk.** The algebra pins the arithmetic
  of the vertex part of the jet; it does not prove the asymptotic expansion exists. The five-slot
  jet is not claimed to equal `κ_i` (which also carry Gaussian/Feynman terms with the 23-prime).
* The 4₁ level cut used positivity of `|(q)_n|²`; 5₂ Masbaum terms are complex, so no positivity
  cut transfers (recorded already in the tetrahedra-level-cut thread).
* General-`m` parity is proved abstractly in the 4₁ file (`inversion_parity`); here it is
  instantiated by explicit values for `m ≤ 8`. A general-`m` palindromy of the Eulerian numerators
  in Lean is a clean follow-up.

## Next steps (to actually shrink (A))

1. qZeilberger certificate for the Masbaum double sum of 5₂ (inhomogeneous q-holonomic recursion,
   as `AJFigureEightAnnihilation` did for 4₁), division-free at roots of unity.
2. With the recursion: show the formal series `e^{Nζ}N^{3/2}ω(1 + Σκ_i(2πi/N)^i)` satisfies it to
   all orders (pins the `κ_i` algebraically, in `ℤ[t][1/(2t+3)] ⊗ ℚ`), leaving only the
   "actual sum is asymptotic to the formal solution" step as the analytic axiom.
3. Optimal truncation of the vertex jet: rate set by `|log y₀| = 1.113` (geometric embedding).
