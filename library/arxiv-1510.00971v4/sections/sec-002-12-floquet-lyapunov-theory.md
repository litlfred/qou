---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-002-12-floquet-lyapunov-theory
section_title: "Floquet-Lyapunov theory"
section_number: 1.2
pages: 4-6
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
the case of systems with periodic coeﬃcients.
1.2. Floquet-Lyapunov theory. Let us consider a linear system of
ODEs
(1.3)
dx
dt = A(t)x, t ∈R, x ∈Cn,
with a 1-periodic n × n matrix function A(t). As promised before, we
will not dwell here on imposing weakest conditions on the entries of
the matrix [400, Ch. II], assuming that they are continuous. Let X(t)
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
5
be the n × n matrix fundamental solution of (1.3). In other words,
if
ej = (0, . . . , 0,
1
|{z}
jth entry
, 0, . . . , 0)
is the standard basis of Cn and xj(t) - the solution of (1.3) such that
xj(0) = ej, then X(t) has each xj(t) as the jth column. One thinks
of X(t) as the operator that shifts by time t along the trajectories. In
particular, when the value of t coincides with the period (i.e., is equal
to 1 under our assumption), we introduce the following
Deﬁnition 1.2. The matrix
(1.4)
M := X(1)
of the shift by the period 1 along the trajectories of the system is said
to be the monodromy matrix of the equation (1.3).
The main result of the Floquet theory is the following
Theorem 1.3. Floquet theorem
There exists a 1-periodic matrix function P(t) and a constant matrix
C, such that
(1.5)
X(t) = P(t)eCt.
Remark 1.4. Notice that
(1.6)
M = X(1) = eC.
Corollary 1.5. Any solution of (1.3) is a linear combination of Flo-
quet (or Floquet-Bloch) solutions
(1.7)
x(t) = eikt X
j∈Z+
pj(t)tj,
where the sum is ﬁnite, coeﬃcients pj(t) are 1-periodic, and eik are the
eigenvalues of the monodromy matrix M.
When the monodromy matrix does not have Jordan blocks, only the
term with j = 0 is present. In this case, the solution is x(t) = eiktp(t)
with a 1-periodic function p(t) and is sometimes called a Bloch solu-
tion.
Deﬁnition 1.6. The eigenvalues z := eik of the monodromy matrix M
are called Floquet multipliers and numbers k - quasimomenta or
crystal momenta (the latter names coming from solid state physics
[12]).
6
PETER KUCHMENT
Remark 1.7. One notices that the value of a quasimomentum k is de-
ﬁned only modulo 2πZ-shifts2.
In fact, the following, stronger than Theorem 1.3, result holds:
Theorem 1.8. Lyapunov reduction theorem. There exists a pe-
riodic invertible matrix-function B(t) such that the substitution x(t) =
B(t)y(t) reduces the system (1.3) to the one with a constant matrix C:
dy
dt = Cy(t).
