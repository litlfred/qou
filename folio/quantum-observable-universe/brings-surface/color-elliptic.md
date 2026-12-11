Let $z=x_0/x_1\in\mathbb{P}^1(\mathbb{C})$ be the projective spacetime ratio ([braid group action](#rem:braid-group-action)(i)). Let $h_3$ be the complete homogeneous symmetric cubic in three variables. On :refterm[Bring's surface]{#brings-surface} each color coordinate $x_i$, $i\in\{2,3,4\}$, satisfies $h_3(x_i,x_0,x_1)=0$. In the chart $x_1\neq0$, with color variable $X=x_i/x_1$, this is the cubic

```tex
\begin{equation}\label{eq:color-elliptic}
  X^3+(z+1)X^2+(z^2+z+1)X+(z^3+z^2+z+1)=0.
\end{equation}
```

The variable $X$ is so named because the geometry of the fibre is a weave of colorful twisted tubes with fractal boundary structure, capturing color, chirality, and rigidity. For fixed $z$ the cubic has three roots, $x_2/x_1$, $x_3/x_1$ and $x_4/x_1$, so the color fibre over $z$ consists of three points. Two elliptic curves arise from the cubic.

The algebra below holds over any integral domain $R$ in which $60$ is a unit, for instance $\mathbb{C}$ or any field of characteristic zero; the geometric language is that of $R = \mathbb{C}$.

1. **The color curve.** As $z$ varies, the cubic cuts out a single curve. Its projective closure $\mathcal{E}_{\mathrm{col}}=\{h_3(X,z,w)=0\}\subset\mathbb{P}^2$ is a smooth plane cubic, hence of genus $1$ by the classical degree–genus formula, with a single $j$-invariant. It is projectively equivalent to the Weierstrass curve $y^2+xy+y=x^3-x-2$, whose Cremona label is 50a1, by an explicit integer matrix whose inverse is integral after scaling by $5$. The projection $[X:z:w]\mapsto[z:w]$ exhibits it as a threefold cover of $\mathbb{P}^1$, branched over the zeros of the binary sextic $D(z,w)=16z^6+24z^5w+35z^4w^2+50z^3w^3+35z^2w^4+24zw^5+16w^6$: the discriminant of the cubic in $X$ is $-D(z,1)$, and two of the three colour roots coincide exactly when $D(z,w)=0$. The polynomial $D(z,1)$ is separable of degree $6$, so $D$ has six distinct zeros in $\mathbb{P}^1(\mathbb{C})$, none of them at $z=\infty$, since $D(1,0)=16$.
2. **The fibrewise curves.** For $z \in R$, the double cover $\mathcal{E}_z\colon y^2=F(X,z)$ of the $X$-line, branched over the three roots and $\infty$, is the Weierstrass curve with coefficients $[0,\,z+1,\,0,\,z^2+z+1,\,z^3+z^2+z+1]$. Here $F(X,z)$ is the left side of the cubic. Its discriminant is $-16\,D(z,1)$, so $\mathcal{E}_z$ is an elliptic curve exactly when $D(z,1)$ is a unit of $R$ (over a field, when $D(z,1)\neq0$), and then
$$
  j(\mathcal{E}_z)\cdot D(z,1) = 256\,(2z^2+z+2)^3 .
$$
So $j(\mathcal{E}_z) = 256\,(2z^2+z+2)^3/D(z,1)$ varies as a rational function of $z$, and $\mathcal{E}_z$ degenerates exactly at the six zeros of $D$.
