# `conj:p-vs-np-qou`: can BQP_q be given a precise definition?

Thread "Drain the open-conjectures milestones", 2027-01-02. This note is a check on a branch and changes no page.

## The page

The page speaks of "a posited class BQP_q of decision problems solvable using polynomial skein resources over a Reeb period Ω_q ≍ ε⁻¹". Here q = 1 + ε, with ε the positive infinitesimal of ℝ(ε) ⊂ **No**. It posits P ≠ NP as the failure of BQP_q to compress into P under the standard-part map. No definition of the class is given.

## Literature

- **Roots of unity.** At a primitive root of unity e^{2πi/k} with k ≥ 5 and k ≠ 6, additively approximating the Jones polynomial of a plat closure is BQP-complete (Freedman–Kitaev–Wang; Aharonov–Jones–Landau; Aharonov–Arad).
- **Value-dependent approximation.** At non-lattice roots of unity, any value-dependent approximation is #P-hard. This follows from PostBQP = PP (Kuperberg, *How hard is it to approximate the Jones polynomial?*, Theory of Computing 11 (2015), arXiv:0908.0512; Aaronson, quant-ph/0412187).
- **Real parameters.** For real q > 1 the braid representation is not unitary, and we found no BQP-type theorem at such points.

## The natural precise definition

Fix a parameter point and a threshold a > b > 0.

**Definition.** A language A is in C(s, a, b) if a polynomial-time machine maps each input x to a braid β_x on poly(|x|) strands, with poly(|x|) crossings, such that:
- if x ∈ A, then |V_{β̂_x}(s)| / N(β_x) ≥ a;
- if x ∉ A, then |V_{β̂_x}(s)| / N(β_x) ≤ b.

Here V is the Jones polynomial in t = s², and N is the fixed normalisation of Aharonov–Jones–Landau, for example the quantum dimension to the power of the number of strands.

Two readings of the page then give precise answers.

1. **Infinitesimal parameter, read through the standard part.**
   - Take s = 1 + ε, and accept through st(·).
   - V_{β̂}(s) is a Laurent polynomial in s with integer coefficients, so st(V_{β̂}(1 + ε)) = V_{β̂}(1) = (−2)^{c−1}, where c is the number of components. The normalisation has standard part (−2)^{n}.
   - So the test depends only on c and n, which a polynomial-time algorithm reads off the braid. Hence C(1 + ε, a, b) ⊆ P.
   - **Under this reading the class compresses into P, and "failure to compress" is false.**
2. **Fixed real parameter s₀ > 1, s₀ rational.**
   - The Kauffman state sum has 2^{#crossings} states. Each weight is a product of polynomially many rationals, computable in polynomial time, so V_{β̂}(s₀) times a fixed denominator is a GapP function. A threshold test on a GapP function is in PP, so C(s₀, a, b) ⊆ PP.
   - Whether C(s₀, a, b) = PP at real s₀ is not known to us. Kuperberg's hardness is proved at roots of unity. Either way, "C ⊄ P" would follow from P ≠ PP, which is weaker than P ≠ NP. It would not give P ≠ NP.

## Verdict

- A precise definition is within reach, and it takes a few lines.
- With it, the statement no longer expresses P ≠ NP. Under the standard-part reading it is false, because the class lies in P. At a fixed real point it lies in PP, and its non-compression is at most a P ≠ PP type statement.
- So the page can be:
  - restated with the definition and the two facts above (an open question remains: is C(s₀, a, b) PP-hard for real s₀ > 1?); or
  - made a remark that records why the heuristic carries no P vs NP content.
- P vs NP itself stays open either way.
