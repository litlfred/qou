# V = fundamental of U_q(sl2); Y = Sym^2 V as image of the q-symmetriser; braiding = cable of 4 crossings.
# exact rational check at two values of q (q = t^2 so the ribbon normalisation t^-1 is rational)
from fractions import Fraction as Q
import sympy as S
def run(t):
    q=S.Rational(t)**2; t=S.Rational(t)
    # Hecke braiding on V⊗V: eigenvalues q, -1/q ; SU(2) normalisation: times t^-1 (q^{-1/2})
    H=S.Matrix([[q,0,0,0],[0,q-1/q,1,0],[0,1,0,0],[0,0,0,q]])
    b=H/t
    I=S.eye; K=S.kronecker_product
    # b on V⊗4 : cable (12)(34)->(34)(12)
    s1=K(b,I(4)); s2=K(I(2),b,I(2)); s3=K(I(4),b)
    B=s2*s1*s3*s2
    P=(H+I(4)/q)/(q+1/q)            # projector to Sym^2
    im=S.Matrix.hstack(*P.columnspace()); left=(im.T*im).inv()*im.T
    J=K(im,im); L=K(left,left)
    beta=(L*B*J)                    # 9x9 braiding on Y⊗Y
    ev=beta.eigenvals()
    c=-1/q**2
    N9=(beta-c*I(9))
    b1=K(beta,I(3)); b2=K(I(3),beta)
    M=S.Matrix.vstack((b1.T-c*I(27)),(b2.T-c*I(27)))
    f=M.nullspace()                 # forms f with f∘β_i = c f
    b41,b42,b43=K(beta,I(9)),K(I(3),beta,I(3)),K(I(9),beta)
    print("q",q,"eigenvalues",ev,"dim forms deg3",len(f))
    # deg 4 antisymmetric forms
    A=S.Matrix.vstack(*(x.T-c*I(81) for x in(b41,b42,b43)))
    print(" deg4 forms:",81-A.rank())
    # coform and first derivatives
    M2=S.Matrix.vstack(b1-c*I(27),b2-c*I(27)); w=M2.nullspace()[0]
    rel=S.Matrix(3,9,lambda i,j:w[9*i+j]); print(" relations rank",rel.rank(),"= antisym part:",(beta*rel.T-c*rel.T).is_zero_matrix)
    # Hilbert series of quadratic algebra: dims in degree 3,4
    R=[rel.row(i) for i in range(3)]
    d=[]
    for n in(2,3,4):
        rows=[K(I(3**a),rel,I(3**(n-2-a))) for a in range(n-1)]
        d.append(3**n-S.Matrix.vstack(*rows).rank())
    print(" dims deg 2,3,4:",d,"(polynomial ring: 6,10,15)")
    # W2: twist of Y from  twist_V = t^3 : theta_Y = q^4 ; (-c)^2*theta
    th=(t**3)**2*(q/t)**2; print(" (-c)^(k-1)*s =",(-c)**2*th, " chiral:", not (beta*beta-I(9)).is_zero_matrix)
run(2)
