# All particles, arbitrary analytic vessels, and nowhere analytic paths

Companion to [the finite-stage proof](PROOF.md) for PC-10035. Local draft, 19 December 2026 UTC. Here $\Omega$ is any bounded connected planar domain with real analytic boundary. Prescribe arbitrary circulations around the inner walls. Let $X_f$ be the unique bounded-curl Euler flow with those circulations and let $P_n$ denote the normalized time derivatives as in the disk proof.

**Theorem.**

1. In every nonempty open ball $B$ compactly contained in $\Omega$ there is a bounded real initial curl supported in $B$ such that
$$
   \inf_{x\in\overline\Omega}\limsup_n
                    |P_n(f;x)|^{1/n}/n>0 .
$$
This holds also after adding a prescribed constant to the curl.
2. Fix any constant $c$, any positive $b_n=o(n)$, and any countable set $\mathcal T$ of real times. In the space of continuous real initial curls taking the value $c$ on the whole wall, with the uniform norm, a dense $G_\delta$ has the following property. For **every** initial label $x\in\overline\Omega$ and every $t\in\mathcal T$,
$$
 \limsup_n\frac1{b_n}
   \left|\frac{\partial_t^n X_f(t,x)}{n!}\right|^{1/n}=\infty .        \tag{A}
$$
With $\mathcal T=\mathbb Q$ and $b_n=n/\log(n+1)$, no trajectory, including any wall trajectory, is analytic on any nonempty open interval. In fact none is Gevrey of any order less than two on any open interval. All the conclusions concern genuine time derivatives, without assuming that a path equals its Taylor series.

The point of the extension is the order of the quantifiers. Each short perturbation affects a compact set of observers. Several perturbations at disjoint centers cover the **entire closed vessel**, including every perturbation center by the other stages. We give the details of the kernel, the observable, and the rough-data and category arguments.

## 1. The velocity and jets

With fixed circulations and curl $c+f$, the velocity is the sum of a fixed analytic field and a linear integral against $f$. The fixed field has curl $c$ and the prescribed circulations. The kernel $K$ of the linear part has zero inner circulations, and for source positions $y$ in any compact interior set it is of the form
$$
       K^+(x,y)=\frac{i}{2\pi(\bar x-\bar y)}+R^+(x,y)                 \tag{B}
$$
with $R^+$ real analytic jointly for $x$ on the closed vessel and $y$ in that set, including the diagonal. The minus component is the complex conjugate at real arguments. These are again continued independently. In each source variable pair $(y,\bar y)$, the regular part is harmonic, so locally a sum of holomorphic and antiholomorphic terms. The same properties hold for derivatives on smaller compact sets.

For detail, take the Dirichlet Green function for $\Delta$. The difference between this Green function and $(2\pi)^{-1}\log|x-y|$ is harmonic in $x$ with logarithmic boundary data separated from the pole. It is harmonic in $y$ as well, by harmonic extension of those data. Uniform interior analyticity in both variables follows from the Poisson formulas on small disks in the two variables successively. Near a wall, use a local holomorphic coordinate flattening its analytic arc and reflect the Green function oddly in the straight line, with sources away from the chart. The same two-variable argument applies in that extended chart. A finite cover gives uniform complex neighborhoods for the regular kernels. For the constant curl, subtract a quadratic particular solution locally, remove the analytic boundary values by a local harmonic extension, and use the same reflection. To prescribe periods add gradients rotated through a right angle of the harmonic measures of the inner walls. Their circulation matrix is invertible by the Dirichlet energy identity. The coefficients needed for (B) are linear combinations of harmonic measures in the source, by Green's formula, and bounded even as the source approaches the wall. This proves the assertions and leaves the direct coefficient in (B) unchanged.

The fixed-order jet argument of §1 of the disk proof still applies. For the wall, use a smooth defining function $\rho$ with nonzero gradient and expand $\rho(X)=0$ to determine the normal trace at every order. The lower-order products with smooth coefficients admit the same bulk lifting by extending the coefficients smoothly in a thin collar. The div-curl reconstruction now needs the periods. For any fixed smooth loop in the label domain, the integral of $(DX)^TX_t$ around that loop is its initial circulation, by the exact-differential identity. This determines the periods of each successive coefficient after subtracting the Neumann and Dirichlet pieces. To avoid any trace bound on derivatives of lower coefficients, average the loop identity in a fixed smooth collar of homologous loops with a unit-integral smooth transverse weight. The remaining harmonic periods are unchanged by this averaging, and all lower terms now involve only bulk integrals of first derivatives and bounded factors. For order one one can use the prescribed wall circulations directly on the velocity reconstruction. These formulas give the same uniform Sobolev bounds for finite jets and continuity under bounded $L^1$ approximation of the curl with circulations fixed.

The compactness passage to rough data is unchanged. To identify the circulation constraints in a limit, one may also reconstruct the velocity from the Dirichlet potential and the finite harmonic correction at each time. Its $W^{1,p}$ bound is uniform for each finite $p$. The energy projection estimate for time derivatives uses zero normal trace. Thus uniform velocity compactness and bounded-vorticity uniqueness apply. In particular the time derivatives used in (A) are the derivatives of the actual rough particle paths.

## 2. A finite choice of observation regions

Use the independent complex source coordinate $W_y$ corresponding to $\bar y$. Define, for real $x\ne y$,
$$
                     D(x,y)=\partial_{W_y}^2 K^+(x,y).
$$
For every $x\in\overline\Omega$ and every nonempty open ball $B\Subset\Omega$, some $p\in B$ distinct from $x$ satisfies $D(x,p)\ne0$.

For an interior $x$ this follows by connectedness of the punctured domain and real analyticity away from $x$. Near $y=x$ the first term of (B) has a nonzero third-order pole after differentiation, while the regular derivative stays bounded. At a wall point $x$ the velocity is tangent, so $K^+(x,y)$ is a fixed nonzero complex constant times a **real** harmonic function of $y$ in $\Omega$. If its second $W_y$ derivative vanished on $B$, both complex pure second derivatives would vanish throughout $\Omega$, and the mixed one vanishes by harmonicity. The function would be affine. This is impossible since the Dirichlet part is unbounded near $x$ and the harmonic correction is bounded. To see the unboundedness, take an interior disk tangent to the wall at $x$ and approach along its radius. The outward normal derivative of the vessel Green function at the common boundary point is at least that of the disk Green function by comparison on the disk (the Green functions for $\Delta$ are negative). The latter is the disk Poisson kernel and diverges. This proves the assertion at the wall.

By continuity and compactness, choose finitely many distinct centers $p_j\in B$ and compact sets $K_j\subset\overline\Omega$ covering the closed vessel so that
$$
       \operatorname{dist}(p_j,K_j)>0,\qquad
                        \inf_{x\in K_j}|D(x,p_j)|>0.                 \tag{C}
$$
One may first take open neighborhoods whose closures obey (C) and then a finite subcover. Use disjoint sufficiently small balls about the centers inside $B$.

## 3. The finite stage with a regular kernel correction

Take a fixed center $p_j$ and observer set $K_j$ as in (C). Suppose the old curl is $c+f_0$ with $f_0$ smooth, compactly supported in the interior and zero on a neighborhood of $p_j$. We claim precisely (3) in the disk proof with $K_j$ as target and with the new perturbation supported in any prescribed sufficiently small punctured ball about $p_j$.

Use coordinates relative to $p_j$. The old label chart is now the vessel with a smaller central ball removed, including the target and the support of $f_0$. The direct local estimate uses the same Sobolev extension on a smooth bounded set. All the other interactions involving the regular term of (B) are analytic on fixed complex neighborhoods of the required compact sets. A source patch integral of $R$ can use the two contour primitives of §3 of the disk proof, by the local harmonic decomposition in the source. Alternatively the real analytic function of $Z,W$ has an analytic primitive in $Z$ on a small bidisk and Green's formula applies. The subtraction at the patch center again gives the two powers of the radius. The fixed velocity field contributes $O((m\varepsilon)^{-1})$ with its derivatives in the rescaled equations. These facts verify every background and self-interaction estimate in §§3–5 of that proof. In particular all initial inner supports can be chosen inside the fixed regularity neighborhoods. The constants in the limiting strain construction and the integers $L,A$ are unchanged. The bound on how large $m$ must be can depend on the old data and geometry.

In the first-moment argument of §6 the direct interaction is unchanged. The regular term has the same estimates as the disk wall term by expansion around the center in the source position, with the constant term canceled by mass conservation and the linear term controlled by $P_1$. Its spatial derivatives on the old chart obey the same bounds. The fixed field contributes only a smooth evaluation term. The passive center is needed as a chart reference but never as an observer for this stage. The only new issue is the nonzero coefficient in (20). The first impulse has only $W$ components of opposite sign. Its immediate effect on the plus observer equation is now
$$
 -\frac{i r_*^3}{2\pi d e}
 \left[\partial_{W_y}K^+(X,Y_+)-
             \partial_{W_y}K^+(X,Y_-)\right].
$$
At $s=\zeta$ the $Z$ positions of the two sources coincide, and the $W$ difference divided by $r_*d$ stays bounded above and away from zero. The bracket is thus $(W_+-W_-)(D(x,p_j)+o(1))$ uniformly on $K_j$, since the observer tends to its initial label and both sources tend to $p_j$. This proves (21) with $D_x=r_*^4$. The conjugate-pole amplitude in the plus component can be arbitrary subject to the upper bound, exactly as in (22)–(23). The two successive orders separate it. Thus the entire coefficient argument, smoothing step and universal root lower bound in (3) hold. This proves the claim.

## 4. Assembly and time translation

For the first assertion take the centers in (C) inside a smaller ball with closure in $B$. Start from the fixed constant background. Perform the finite stages cyclically through these centers with $\varepsilon=1$, in successively smaller holes around each. At every finite step the old excess over the constant has compact support missing a neighborhood of each center. Use increasing orders. As in §1 of the disk proof, shrink future holes so that the combined area of all possible future changes is small enough to preserve the strict estimates already obtained, up to a factor two. Supports are disjoint and the sup norm is bounded. Every label is observed on at least one of the finitely many compact sets in every cycle, and the positive root constant is uniform. This proves the first assertion.

For the second assertion, first work at time zero. For integers $M,N\ge1$ require that each $x\in\overline\Omega$ have at least one $n\ge N$ with $|P_n(f;x)|^{1/n}>M b_n$. This is an open condition by compactness, the strict inequalities and the finite-order continuity. To prove density, approximate an arbitrary continuous curl with wall value $c$ by $c+f_0$ as above. Take a ball $B$ in the interior collar where $f_0=0$ and choose the finite cover (C) in this ball. One sweep of the finite stages suffices, with $\varepsilon$ arbitrarily small and with orders chosen arbitrarily large, since $b_n=o(n)$. The supports can be disjoint and each later perturbation can be confined to a small enough area to preserve the earlier inequalities. Thus the common requirement on **all** labels is dense. Intersect over $M,N$.

Finally the Yudovich time map of the curl is a homeomorphism on this continuous class with the circulations fixed. Transport preserves the constant wall trace. Under uniform convergence of the initial curls the velocities and flows converge uniformly on each finite time interval as in §1. The inverse spatial flow maps converge uniformly as well, by compactness and the homeomorphism property. Composing the initial curls with the inverse flow maps gives uniform convergence at the specified time. The inverse time map is the evolution back in time. Taking preimages of the preceding dense $G_\delta$ at the countably many prescribed times, followed by intersection, proves (A), since restarting the flow uses the actual transported particle label there. A bound of Gevrey order $s<2$ on any open interval would at its rational interior points bound the normalized roots by $O(n^{s-1})$, contrary to (A) for the specified $b_n$.
