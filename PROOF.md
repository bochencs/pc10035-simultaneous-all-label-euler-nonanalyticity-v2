# One bounded vorticity with positive order-two type at every particle of the closed disk

**PC-10035.** Local mathematical draft, 19 December 2026 UTC. All statements below concern the unforced Euler equations in the unit disk $D$ with zero normal velocity. In particular the vessel is bounded and has a real analytic boundary.

Write $X(t,x)$ for the trajectory starting at $x$ at time zero and
$$
          P_n(f;x)=\frac{\partial_t^n X(0,x)}{n!}
$$
for initial scalar curl $f$. The velocity is uniquely determined by this curl and the wall condition.

**Theorem.** There are a single bounded real initial curl supported in $|x|\le1/4$ and a constant $c>0$ with
$$
             \limsup_{n\to\infty}
           \frac{|P_n(f;x)|^{1/n}}{n}\ge c
                \qquad\text{for every }x\in\overline D .             \tag{1}
$$
In particular the Taylor series of every particle has radius zero at the same time. This answers PC-10035 in the negative. There is also a continuous version. Let $\mathcal C$ be the closed subspace of $C(\overline D;\mathbb R)$ supported in $|x|\le1/4$ and vanishing at zero. For any given positive $b_n=o(n)$ a dense $G_\delta$ subset of $\mathcal C$ satisfies
$$
              \limsup_n |P_n(f;x)|^{1/n}/b_n=\infty
                         \qquad (x\in\overline D).                    \tag{2}
$$
For both statements we will choose a common sequence of adjacent pairs of orders, with the larger normalized value in each pair satisfying the lower bound eventually at each label. The estimates are uniform on the union of the center and any closed annulus $a\le|x|\le1$ with $a>0$.

### Context and ingredients

The basic endpoint question is older. See [Drivas and Elgindi](https://arxiv.org/abs/2203.17221), [Khesin, Misiołek and Shnirelman](https://arxiv.org/abs/2205.01143), and the recent Physics Commons discussions [3364](https://github.com/OpenRSI-Foundation/physics-commons/issues/3364), [3380](https://github.com/OpenRSI-Foundation/physics-commons/issues/3380) and [3384](https://github.com/OpenRSI-Foundation/physics-commons/issues/3384), including the supplements on prescribed labels and almost every particle. We make no priority claim for the negative answer. The distinction here is a common positive lower bound for **all** particles of one flow, with no exceptional label. The proof uses the distant two-probe mechanism of [Zhang and Cui's annulus question](https://github.com/OpenRSI-Foundation/physics-commons/issues/3443) and the asymmetric strain of our [separate annulus argument](https://github.com/bochencs/pc90403-2d-euler-far-field-annulus-growth/blob/be9c155a2975a2f4843056ba23d66bef53bb5143/PROOF.md), whose construction is included below.

There are two technical issues. One needs a long interval of complex time where a highly strained flow is analytic except for the intended interaction. We use circular vortex patches and evaluate their boundary integrals on two differently biased circles in the complex label variable. This continues the boundary motion **past** the first collapse of one coordinate projection. One also needs to keep the velocity seen by a distant observer on the scale of a quadrupole even though the whole field need have no symmetry. Here we follow the first moments of all nested groups of inner patches in the linearized equation. This is important even for an observer outside the vorticity, and it allows the prior data in each step to be arbitrary smooth data with a central hole.

## 1. A finite stage and its assembly

We will prove the following assertion.

**Finite stage.** Fix any smooth real $f_0$ supported in a compact subannulus of $0<|x|<1/4$, any $0<a<1$, any $0<\varepsilon\le1$, and any sufficiently small central hole $0<|x|<r_0$ disjoint from the support of $f_0$. For arbitrarily large $n$ one can add a smooth curl $g$ compactly supported in this hole, $\|g\|_\infty\le C\varepsilon$, so that
$$
     \max_{k=n,n+1}|P_k(f_0+g;x)|^{1/k}>c_0\varepsilon n
       \quad\text{for }x\in K_a:=\{0\}\cup\{a\le |x|\le1\}.           \tag{3}
$$
The constants $C,c_0>0$ are independent of all the fixed data in this assertion.

Here and below the following jet fact suffices. On a family bounded in $L^\infty$, convergence of the curls in $L^1$ gives convergence in the uniform norm of each fixed jet, including at the wall. We give the details to specify the rough-data input. For smooth solutions, restart the motion at an arbitrary time. With coordinates in this paragraph real, the Lagrangian identities are
$$
 \det DX=1,\qquad \operatorname{curl}((DX)^T X_t)=f_{\rm current},
                   \qquad |X|^2=1\quad\text{on the wall}.
$$
The second follows by taking the derivative in time of the pulled back velocity form, which is an exact differential. At order $j$ the divergence of $P_j$ is determined by products of first derivatives of lower coefficients. For the curl use order $j-1$ in the second identity and divide by $j$. All second derivatives in $\operatorname{curl}((DP_k)^T P_l)$ cancel, leaving first-derivative products and the term $f_{\rm current}$ for $j=1$. The boundary trace of the normal component is lifted by the field $-x\sum_{k+l=j}P_k\cdot P_l/2$ with positive indices. After subtracting this lift, use the gradient of a Neumann potential and a rotated gradient of a Dirichlet potential. There is no harmonic ambiguity in a disk. The $W^{2,p}$ Poisson estimates, Hölder with doubled exponents, and the $W^{1,p}$ algebra property for $p>2$ give bounds in every fixed $W^{1,p}$ at each order, uniform in time by transport. At time zero the same induction proves convergence of each coefficient in $W^{1,p}$ under $L^1$ convergence with a uniform sup bound, since this gives convergence of the curls in every finite $L^p$.

For clarity, smooth approximation computes the actual rough-data trajectories. The velocities have the preceding uniform first-order spatial bounds and their time derivatives are bounded in $L^2$ by the energy projection of the convection term. Compactness in space and time yields locally uniform convergence toward the bounded-curl velocity, by the weak equation and Yudovich uniqueness. Indeed on a compact family in $C^0$ the $L^2$ and uniform topologies agree. Uniform convergence of trajectories follows by the log-Lipschitz modulus and uniqueness. The restarted jet bounds through each order plus one give compactness in that many lower time derivatives along each particle. This identifies all the coefficients just constructed. This argument is also valid for patch data.

Assuming the finite stage, start with $f_0=0$, take $\varepsilon=1$, let $a\downarrow0$ and iterate with increasing orders on disjoint successively smaller central holes. Choose the next hole so small that **any** change supported in it with the common sup bound keeps the finitely many preceding strict bounds with $c_0/2$. This is possible by the jet fact since the area tends to zero. The pointwise sum is bounded, and (1) follows. For (2), smooth functions supported away from zero and the boundary of the central quarter disk are dense in $\mathcal C$. Use (3) with arbitrarily small $\varepsilon$, then $n$ arbitrarily large, to see that the union over $n\ge N$ of the open conditions
$$
        \min_{x\in K_a}\max_{k=n,n+1}
                     |P_k(f;x)|^{1/k}/b_k > M
$$
is dense. Take the countable intersection over integers $N,M\ge1$ and $a=1/j$, $j\ge2$. This proves the continuous assertion.

## 2. The limiting matrix and the separated disks

Write $z=x_1+i x_2$, $w=\bar z$ for a real point. Continue the coordinates independently as $Z,W$ in complex time. The plus component of the velocity at $X$ due to unit vorticity mass at $Y$ is
$$
       K^+(X,Y)=\frac{i}{2\pi}
               \left(\frac1{W_X-W_Y}+\frac{Z_Y}{1-W_X Z_Y}\right),    \tag{4}
$$
by the Dirichlet Green function. Interchanging $Z,W$ and negating the prefactor gives $K^-$. The first terms are called direct terms. The remaining terms are wall terms.

For a finite signed angular measure $\gamma$ define an off-diagonal matrix
$$
 S_{12}(M)=-\frac i4\int
       \frac{d\gamma(\phi)}{(M_{21} e^{i\phi}+M_{22}e^{-i\phi})^2},
 \qquad
 S_{21}(M)=\frac i4\int
       \frac{d\gamma(\phi)}{(M_{11} e^{i\phi}+M_{12}e^{-i\phi})^2}.
$$
Consider
$$
       M'=GM,\qquad G(u)=\int_0^1 S(M(vu))\,dv,\qquad M(0)=I.         \tag{5}
$$
We choose $\gamma$ with finitely many atoms such that the solution is analytic on a neighborhood of $|u|\le T$ for some $T>0$. The diagonal entries do not vanish and the ratios $p=M_{12}/M_{11}$, $q=M_{21}/M_{22}$ obey
$$
 |p|,|q|\le1,\qquad p(iT)=i,\qquad q(-iT)=-i,                       \tag{6}
$$
with no other equalities in the respective moduli. The contacts have strictly positive outward radial derivatives and strictly negative angular second derivatives. Neither projection vanishes on any of the atomic directions on this closed disk. The sole null direction at contact, up to sign, is
$$
                         e=e^{-i\pi/4}.
$$

### Construction

First use $(1+\operatorname{sgn}(\sin 2\phi))\,d\phi$. For $|p|,|q|<1$, expanding the two geometric derivatives and using the square-wave Fourier coefficients gives
$$
 S_{12}=(M_{22}^2-M_{21}^2)^{-1},\quad
 S_{21}=(M_{11}^2-M_{12}^2)^{-1}.
$$
Use these analytic continuations temporarily. Equation (5) gives the diagonal entries $\cosh u$, off-diagonal entries $\sinh u$, and $G_{12}=G_{21}=1$. The simultaneous contacts at $\pm i\pi/4$ are nondegenerate by
$|\tanh u|^2=(\cosh(2\Re u)-\cos(2\Im u))/(\cosh(2\Re u)+\cos(2\Im u))$.

Subtract a small mass $\epsilon$ at each of the four axial directions. The added terms are analytic on a neighborhood of this matrix path. Dependence on the perturbation on a slightly larger disk follows by Picard iteration in (5) near zero and Gronwall along the radial segments, or using $(uG)'=S(M)$ away from zero. On $u=ir$ write
$$
 M=\begin{pmatrix}A&iB\\iC&D\end{pmatrix},
 \qquad G=\begin{pmatrix}0&g\\h&0\end{pmatrix}
$$
with real entries in these six letters, by reflection in $x_1=x_2$ and real-time conjugation. Differentiation along $r$ gives $A'=-gC$, $B'=gD$, $C'=hA$, $D'=-hB$. At zero perturbation $A=D=\cos r$, $B=C=\sin r$. The perturbation at fixed matrix in $(rg)'$ is $\epsilon\kappa$, $\kappa=2\sin r\cos r$, and in $(rh)'$ it has the opposite sign. This follows by substituting the axes in the two integrals. At zero perturbation put
$$
 H=\partial_\epsilon g=-\partial_\epsilon h,\qquad
 Y=\partial_\epsilon(A^2+B^2)=-\partial_\epsilon(C^2+D^2),
 \qquad Z_*=\partial_\epsilon(BD-AC).
$$
The antisymmetries follow by interchanging $A,D$ and $B,C$ in the linearization. The first variations satisfy
$$
    Y'=2Z_*,\qquad Z_*'=2(H-Y),\qquad (rH)'=Y+\kappa
$$
with zero initial values. Thus $Y=2\int_0^r\sin(2(r-s))H(s)\,ds$, and $H>0$ up to $\pi/4$ away from zero by positive Volterra iteration. Since $AD+BC=1$, the derivative of $\arctan(B/A)$ equals $Z_*/2=\int_0^r\cos(2(r-s))H(s)\,ds>0$ at $\pi/4$. The other angle has opposite change. Hence the contacts separate. The symmetries preserve the angular critical points on the imaginary axis, and strictness and compactness give (6) at the first contact.

The original step density has support in the closed first and third quadrants, separated from the null directions at these first contacts. Thus the actual integrals in $S$ now have denominators bounded below through a slightly larger disk. They agree with the continuations by equality near zero. Approximate this density by a finite angular quadrature on its support preserving both central symmetry and reflection in $x_1=x_2$, keeping the four signed axial masses. Convergence of the integrals and their derivatives on a fixed matrix neighborhood is uniform. The preceding ODE stability, strictness and symmetries give (6) with a slightly changed $T$. This fixes $\gamma$. In particular $\det M=1$.

### Geometry

For each atom of weight $w_\ell$ at $\phi_\ell$ choose a center $c_\ell=\rho_\ell e^{i\phi_\ell}$ with $1<\rho_\ell<2$. Choose the radii so that no difference of centers is parallel to $e$. This excludes just finitely many equations since no individual direction is parallel to $e$. At every $|u|\le T$ both coordinates of $M(u)c_\ell$ and of $M(u)(c_\ell-c_j)$, $j\ne\ell$, are separated from zero. Here a planar argument of $M$ means the column $(z,\bar z)$. Fix also a pair
$$
               c_\pm=c_* \pm d e/2,\qquad c_*=b\, i e
$$
with small positive constants $b$ and $d\ll b$. Both coordinates of their individual projections stay separated from zero, as do those of $c_*$. The normalized first-coordinate difference for the pair is
$$
                     M_{11}(u)+i M_{12}(u),                         \tag{7}
$$
which has a single simple zero at $iT$. Its complementary difference has the conjugate zero. The two individual projections and the other separations just listed stay nonzero on a slightly larger disk, and there are no further zeros of either difference there.

We record a consequence for analytic patch boundaries. Along each radius of a slightly larger disk there exist radii $r_-<1<r_+$ such that, uniformly over the segment,
$$
             \sup |p|<r_-r_+,\qquad
                      (\sup |q|)r_-r_+<1 .                          \tag{8}
$$
Indeed on each radius of the original disk at most one supremum reaches one. Continuity and a finite cover of the angular variable give a finite list of annuli, uniform strict margins and one common enlargement. Choose $\eta>0$ sufficiently small so all the enlarged-disk statements here hold for $|u|\le T+5\eta$.

## 3. The patch equation on an annulus of complex labels

A circle with parameter $\xi$, $|\xi|=1$, has normalized coordinates $(\xi,\xi^{-1})$. Use the Banach space of functions continuous on $r_-\le|\xi|\le r_+$ and holomorphic inside, with the supremum norm. Work near an affine image
$$
       Z(\xi)=a_1\xi+a_2/\xi,\qquad
       W(\xi)=a_3\xi+a_4/\xi ,
$$
where the two diagonal entries are bounded away from zero and the ratios obey (8). The estimates below hold in a uniform neighborhood of the compact set of such images in §2. Translations have no effect on the self direct interaction. Real initial disks are always parametrized counterclockwise.

For density one the direct integral for the plus component, before the prefactor in (4), at a boundary label $\xi$ is
$$
       \frac i2\oint \frac{Z(\zeta)-Z(\xi)}
                       {W(\xi)-W(\zeta)}\,dW(\zeta).                 \tag{9}
$$
For a real embedded curve this follows by Green's formula with area form $i\,dZ\wedge dW/2$. The subtraction removes the singularity of the primitive at the boundary point in the integral, and the small removed arc costs $O(\text{arc radius})$. For instance the unit disk gives $\pi\xi$. At a separated point one can use the same formula without subtracting $Z(\xi)$ in the numerator. Holomorphic functions of $Z$ inside a real patch are integrated using $-i\oint W F(Z)\,dZ/2$ and functions of $W$ by the corresponding conjugate formula. These formulas also compute masses and first moments. Only their analytic continuations are used at nonreal times.

Expression (9) is a bounded analytic map in the indicated Banach space. Here are details about the choice of contour. In the affine denominator the factor beyond the diagonal is $a_3-a_4/(\xi\zeta)$. Choose two fixed distinct circles with radii just greater than $r_-$ so that $|a_3/a_4|r_+|\zeta|$ is uniformly less than one. For each $\xi$ use one of these circles at radial distance from $\xi$ at least one third of the separation of the circles. The denominator is then bounded below, also for small perturbations. On overlaps the two integrals agree. In the intervening closed annulus the only possible zero lies on the diagonal and is removable. Indeed away from the diagonal use the strict affine bound, and near it divide the denominator by $\xi-\zeta$ and use the Cauchy estimate for the derivative on interior compact subannuli. The numerator vanishes there as well. These arguments also deform the initial unit contour to either chosen circle for unit $\xi$ at the initial embedding and near it. The contour derivative in (9) is bounded by Cauchy on the interior circles. The two formulas therefore define a single holomorphic output with continuous boundary values, locally analytic in the input by the geometric series for the separated denominators. The minus equation uses two contours just **inside the outer radius**, since its extra factor is $a_1-a_2/(\xi\zeta)$. This proves the assertion. A radius $\ell$ of the actual length scale multiplies the self velocity by $\ell$. Derivatives with respect to boundary data in physical units therefore have no inverse power of $\ell$ at first order.

For separated interactions we use the unit contours. Uniform separation on the output annulus from the source contour in both coordinates makes the formulas and all fixed derivatives bounded, after the ordinary dilation factors. In particular, for a disk of radius $\ell$ in a chart $Y=y_0+\ell V(\xi)$ and constant density proportional to $\ell^{-2}$, the integral against an analytic velocity kernel in a fixed separated neighborhood is uniformly analytic in $y_0,V,\ell$ as $\ell\to0$ provided the contour area is fixed in normalized units. For a function $F(W)$ use $i\oint (Z-y_{0,Z})F(W)\,dW/2$ to cancel the two powers of $\ell$ explicitly. The other coordinate is identical in magnitude. This formula also works for nearby charts with varying normalized area.

The resulting real-time ODEs do give Euler trajectories near time zero. To explain the only other type of local equation we need, take a fixed annulus of labels containing the support of the older smooth curl $f_0$ in its interior and all the target labels away from zero, including the outer wall. The old velocity is integrated in the initial labels with density $f_0$. Use $H^6$ in these labels. The local direct integral is analytic for maps near the identity there. For one coordinate $Y$ it has the form
$$
                  C_Y v(x)=\int\frac{v(y)}{Y(x)-Y(y)}\,dy.
$$
Extend the perturbation of the identity by a bounded compactly supported Sobolev extension and $v$ by zero. Then $Y$ is a real diffeomorphism onto the complex plane in its one complex coordinate. The equation
$(Y_{x_2}\partial_1-Y_{x_1}\partial_2)C_Yv=\mathrm{const}\,v$
follows from the Cauchy kernel by change of variables, the sign fixed by orientation. The constant-coefficient Fourier estimate controls the gradient in $H^5$ by $\|v\|_{H^5}$ after absorbing the small $H^5$ coefficient error by the algebra property. One can first do this with smooth perturbations, where the gradient is square integrable at infinity, and then pass by approximation. Absolute integration controls the undifferentiated local norm. A pointwise geometric expansion in the perturbation and the locally uniform Sobolev bound give analyticity in $H^6$, for example by integrating the expansion on complex parameter circles and using the same Sobolev bound for the coefficients. Wall terms are separated since the vorticity sources are in the inner quarter disk. This proves the needed local ODE estimate.

For small real times all contours remain smoothly embedded and disjoint. Their real character follows by conjugation and uniqueness near zero, taking a common smaller annulus around the unit circle for this local argument. One can equivalently use the symmetric annulus supplied by (8) close to time zero. The old label map is near the identity and injective. The velocity defined by the actual patch domains and by the pushforward of the old density is divergence free, tangent to the wall and log-Lipschitz. The prescribed contour and old-label paths are its trajectories by the integral formulas. Its area-preserving flow maps the filled disks to the interiors of the moving contours, so the indicated vorticity is transported. Bounded-vorticity uniqueness identifies this solution with the Euler flow. In particular the area identities continue to hold analytically. Throughout the complex-time argument it suffices to continue the contour equations from this real germ. Different admissible annuli yield the same physical germs by restriction near the unit circles and uniqueness there at time zero. Their continuations therefore agree on overlaps on the common labels. We will use the sectorwise annuli only to give estimates, with all constants uniform over their finite list.

## 4. A finite family of layers giving an analytic background

We now fix the old data, $a,\varepsilon,r_0$ in (3). All choices through the next paragraph, including a sufficiently small $\delta>0$, are independent of those data.

Keep the large radius $T+5\eta$ of §2. Choose $\alpha>0$ so small that $20\alpha<\log((T+2\eta)/T)$. Choose $\delta>0$ so small that
$$
  18\alpha<\log\frac{T+2\eta}{T+\delta},\qquad
          \log\frac{T+\delta}{T-2\delta}<\alpha/4,
                 \qquad 0<\delta<\eta/10 .                          \tag{10}
$$
At each $c_\ell$ put a small circular patch with signed integrated vorticity $\pi w_\ell\rho_\ell^2/2$ in the reference plane. The radii of these disks are fixed, positive and sufficiently small. Under an affine transport $M$ of determinant one, the linear part at zero of the direct velocity of these patches is as close as desired to $S(M)$. Indeed for a point mass its contribution follows by differentiating (4). For the disks the error is arbitrarily small by uniform separation, using the contour formulas or direct integration in the affine disk labels by analytic continuation. This holds uniformly on a neighborhood of the path, restricted to determinant one. The radii can be chosen so small that the projected disks, using all the label annuli of §3, preserve every required individual separation. All constants involving the fixed patch densities and radii are henceforth finite.

Take $L$ a sufficiently large fixed constant and
$$
 R_i=R_1 e^{-L(i-1)}\ (1\le i\le m),\qquad
 r_*=R_{m+1}=R_1 e^{-Lm},\qquad u=m\varepsilon t .
$$
The same $L$ works for every old datum. Take $R_1>0$ small enough, depending on the given hole, old-chart inner radius and targets, that all new supports lie strictly in the hole with a generous fixed separation from the old chart. At layer $i$ use the above reference patches dilated by $R_i$ and multiply their vorticity values by $\varepsilon$. Thus in the equation in $u$ their effective mass is $R_i^2/m$ times the reference mass. Old labels use the factor $1/(m\varepsilon)$. At $r_*$ keep the two prospective centers $c_\pm$ passive for now, as well as sufficiently small fixed neighborhoods of their labels. Let $C$ denote the physical center trajectory with initial point zero. Write $Y_i$ for all physical contour positions in layer $i$ and $X$ for the old chart. Relative charts are
$$
              V_i=(Y_i-C)/R_i ,
$$
with the corresponding normalization at $r_*$. The observation at zero is $C$ itself. All estimates for these charts use the norms of §3.

**Background estimate.** For $m$ sufficiently large the background and passive motions extend analytically to $|u|\le T+4\eta$. The old chart differs from the identity and $C$ differs from zero by $O(1/m)$, where constants may depend on the fixed data. On each layer the relative motion is
$$
          V_i(u)=A_i(u)V_i(0)+O(1/m),\qquad
          A_i(u)=M((i-1)u/m)+O(\epsilon_*)+o_m(1).                  \tag{11}
$$
Here $\epsilon_*$ can be made arbitrarily small in advance by the reference disk radii, and $A_i$ has determinant one. The estimates include $i=m+1$ for the passive labels. Passive neighborhoods may be taken analytic in both initial position coordinates on a fixed complex neighborhood. In particular choose $\epsilon_*$ small enough that the passive plus-coordinate difference
$$
          Q(u)=\frac{Z_+(u)-Z_-(u)}{r_* d e}                        \tag{12}
$$
has a single simple zero $\zeta$ in this disk, $|\zeta-iT|<\delta$. The minus-coordinate difference divided by $r_*d\bar e$ is $\overline{Q(\bar u)}$. On the smaller disk $|u|\le T-2\delta$ the two passive neighborhoods can be chosen so that both cross projections are separated in normalized variables.

We verify the estimates. Let $B_i$ denote the linear part at the moving point $C$ of the direct velocities of all strictly larger layers, the old direct field and all wall terms. Set $A_i'=B_i A_i$, $A_i(0)=I$. All these fields have trace-free linear parts by (4). In the relative equations subtract the velocity at $C$. While the affine approximations stay in their fixed margins and the chart errors are sufficiently small, the following bounds hold.

* A larger source layer $j<i$ contributes, beyond the linear term, at most $C R_i/(mR_j)$ by Taylor expansion in the evaluation position. Its linear part is $O(1/m)$. A smaller layer $j>i$ contributes at most $C R_j/(m R_i)$ including the subtraction at $C$, by the separated denominators and the physical area factor. On its own layer all direct terms including the self term are $O(1/m)$ by §3. The sums of the two geometric error bounds are $O(1/m)$.
* The old direct field near the inner group and the wall fields have bounded spatial derivatives of any fixed order of size $O(1/m)$, since $\sum_i R_i^2/m=O(1/m)$. In the old chart the local equation and all other velocities are likewise $O(1/m)$. The velocity at $C$ has this bound since $\sum_i R_i/m=O(1/m)$.
* The same size estimates apply to derivatives of the separated terms in the relative chart variables. In estimating fields at the moving center, use the translation invariance of the direct terms between layers, so there are no terms of size $1/R_i$ multiplying changes of $C$. For a subtraction involving a smooth external field, its first spatial difference absorbs $1/R_i$. The wall fields of a patch can be evaluated after subtracting its center in the contour primitive as explained in §3.

Consequently the full vector field is bounded and locally Lipschitz with a common constant in the supremum over the relative charts, $C$ and the old chart. Integrating along a time radius gives the first part of (11) by the uniform bound on $B_i$. Its error constant may depend on the small fixed patch radii. For the second part we have
$$
       B_{i+1}-B_i=\frac1m\big(S(A_i)+O(\epsilon_*)+O(1/m)\big).
$$
Here one first uses the analytic separated-field estimates and the first part of (11), then the affine disk approximation. The latter error has a constant uniform for sufficiently small reference radii, since the total absolute reference mass is fixed and the center projections have fixed margins. The old and wall common part is $O(1/m)$. The sum of $S(M((j-1)u/m))/m$ over $j<i$ differs by $O(1/m)$ from $\int_0^{(i-1)/m} S(M(vu))\,dv$. The latter is the linear coefficient for $M((i-1)u/m)$ by (5). A bounded Lipschitz constant for $S$ and Gronwall along radii give the second part of (11) uniformly in $i$, with the coefficient of $\epsilon_*$ independent of the reference radii. The bootstrap closes by first taking the radii small to give the prescribed matrix margins and then $m$ large to give the chart margins, including the individual normalized disk shapes in §3. The bounded analytic equations continue on the whole claimed disk by the usual local existence theorem, using the finite sector cover in §3. The assertions about passive positions follow by the ordinary analytic ODE in a spatial neighborhood, and the zero assertion by (7), Rouché's theorem and Cauchy estimates. All separations and zero estimates needed below hold with fixed margins.

## 5. Adding two small probes

Use the integer $n$ later fixed to be a large constant multiple of $m$. Put
$$
                   h=e^{-\alpha n},\qquad p_*=h^8 .
$$
The two probes are disks of physical radius $r_*h$ centered initially at $r_*c_\pm$. Each has physical mass $\varepsilon p r_*^2$, where $p$ is a variable eventually set to $p_*$. Their initial vorticity values at that choice are $\varepsilon h^6/\pi$. We now compare two equations.

* In the full equation the two probes are ordinary vortex patches.
* In the auxiliary equation remove the direct field of each probe **only in the equation of the other probe**. In particular keep every evaluation at a main patch, an old label and the center, as well as both self terms.

Write $F$ and $F^0$ for the resulting plus-coordinate outputs, respectively, at a label of $K_a$. On $|p|\le c h^2$, for some $c>0$ independent of $m,n$, both motions and outputs are analytic and bounded on $|u|\le T-2\delta$. The auxiliary motion and output are also analytic and bounded through $|u|\le T+3\eta$.

Here are details giving uniformity despite the small radius. In coordinates relative to $C$ divided by $r_*$, write each probe chart as $q+hV$ using the Laurent constant coefficient for $q$. The shape $V$ has mean zero in this parameter. At $p=0$ both shapes are $O(1/m)+O(h)$ perturbations of the affine shapes in (11) by analytic dependence on the initial spatial variables. In the shape equation subtract the contour average of the velocity before dividing by $h$. Every separated evaluation gives a bounded analytic map there, since a spatial difference cancels $h^{-1}$. Probe contributions at all separated evaluations use §3, and the self direct term in the shape equation has coefficient $O(p/(mh^2))$. These bounds hold also on fixed smaller chart neighborhoods for all first derivatives by analyticity. A small $c$ and the uniform Gronwall bound give the assertion by continuation from $p=0$. The large disk for the auxiliary equation uses (8) for both self terms. The contours of the two different probes may have intersecting complex projections there, but all direct evaluations between the two have been removed. Their wall interactions are separated everywhere.

The output difference begins in degree two in $p$ since the change in the probe motion at degree one only enters the other equations with another factor $p$. We have, uniformly on $|u|\le T-2\delta$,
$$
       F(u,p_*)=F^0(u,p_*)+p_*^2 \mathcal R(u)
                    +O(p_*^2 h)+O((p_*/h^2)^3),                     \tag{13}
$$
where $\mathcal R$ is the mixed mutual response for point probes described below. The cubic error is the Cauchy estimate on the $p$ disk. To justify replacing the second coefficient by the point response, first consider small real times. The mass of each disk is transported by its own velocity, which is divergence free at real times in both equations. The area formula therefore writes its direct and wall emissions using the unit-mass initial label distribution in that disk. Differentiate the two equations at $p=0$. All first variations of active positions (main and old plus the center) are identical. The difference of first probe variations is precisely the mutual direct impulse along each passive trajectory, evolved by its spatial derivative equation in the background. The second coefficient of the active difference is thus the first source-position derivative of the probe emissions applied to those displacements, followed by the linearized active motion. To justify the interior-label differentiation in this argument, keep the stage and the positive probe radius fixed and take a small real time interval. As $p$ tends to zero all boundary maps converge smoothly and the unweighted disk velocities converge uniformly to those of the passive domains. Indeed a bounded density on a symmetric difference of area $A$ contributes at most $C\sqrt A$ by splitting the direct integral at distance $\sqrt A$. The analytic background field on a neighborhood of each disk has an ordinary first variation, from the contour and old equations, identical for the two motions. In the interior trajectory equation each disk velocity already carries the factor $p$. The trajectories are therefore $O(|p|)$ from their passive paths by Gronwall, and dividing their differences by $p$ gives uniform convergence to the stated linear equation by continuity of the limiting disk velocities. This justifies differentiation of the smooth separated emissions by initial area integration. This argument cancels self terms before any estimate on the difference coefficient. The area formula for the coefficient uses only passive label maps and the linearized active evolution, all analytic on the smaller disk, so it continues from the real germ.

More explicitly, the resulting second coefficient is the average of the point response over an independent point in each initial disk. The mutual kernel and its fixed spatial derivatives are bounded in relative variables there. The normalized impulse has size $O(1/m)$, since a source has mass $r_*^2/m$ per unit $p$ in the $u$ equation. Propagating this impulse uses the uniformly bounded passive derivative equation. Differentiating its emission at the center costs $O(r_*/m)$ per unit normalized displacement. At a larger layer the cost in the relative equation is $O(r_*/(R_i m))$ including subtraction at the center. The old evaluations are separated. The same bounds apply to a fixed spatial derivative in the normalized initial probe labels. Together with the uniform linearized bound in §4 this proves a Lipschitz constant independent of $m$ for the point response on the smaller disk. Averaging changes it by $O(h)$, as claimed. We do not need this error to carry the much smaller quadrupole factor.

### A useful representation of the point response

Let $Y_+(u),Y_-(u)$ be the passive positions of the two centers in the background, and use (12). The response has the form
$$
 \mathcal R(u)=\frac1{m^2}\int_0^u
       \left[\frac{\mathcal H(u,s)}{Q(s)}
                 +\frac{\widetilde{\mathcal H}(u,s)}
                                  {\overline{Q(\bar s)}}\right]ds .  \tag{14}
$$
For $\mathcal H$ inject at $s$ two opposite mass-weighted displacement vectors $d_+,d_-$ with only $W$ components
$$
           (d_+)_W=-\frac{i r_*^3}{2\pi d e},
                        \qquad d_-=-d_+ .                          \tag{15}
$$
Indeed the mutual kernel in the minus coordinate is $-i/(2\pi r_*d e Q)$, and the two normalized mass factors are $r_*^2/m$ each. The second response uses the conjugate impulse in $Z$. To evolve from $s$ to $u$, let $B$ be the whole background velocity in the $u$ variable and set
$$
                  d_\pm'=\nabla B(Y_\pm)d_\pm .
$$
The active variations start at zero and satisfy the linearized background equations with the added field
$$
             \sum_{\pm} \partial_Y K(\,\cdot\,,Y_\pm)d_\pm .         \tag{16}
$$
The output is the plus-coordinate variation at the chosen label. This is Duhamel's formula for the second coefficient above, integrating first over the injection time. There is no mass derivative in (16). In particular the passive displacement evolution does not receive the active variation. Formula (14) is needed only as an identity of germs. The kernels in its numerator continue to the larger sectors of §6.

## 6. Propagation of a pure dipole cancellation

We prove uniform analytic bounds for the two numerators on the sectors specified below for $|u|,|s|\le T+2\eta$. Let
$$
                D_x=\begin{cases}
                       r_*^4 & a\le |x|\le1,\\
                       r_*   & x=0 .
                    \end{cases}
$$
Then
$$
 |\mathcal H(u,s)|+|\widetilde{\mathcal H}(u,s)|\le C D_x,\qquad
 \mathcal H(s,s)=\widetilde{\mathcal H}(s,s)=0.                      \tag{17}
$$
No symmetry of the older data, of the layers, or of the two-probe source is assumed here. The exponent four cannot be replaced by three in the analytic estimates used in §7.

Write $D_i$ for all the physical contour variations of layer $i$, and $D_o,D_c$ for the old variations and the center variation. Use the translated background charts to compute coefficients, but take variations of **absolute** physical positions. The center is only an observation point and is never a vorticity source. For each $i$ define $P_i$ to be the variation of the total first moment of the layers $j\ge i$ plus $d_++d_-$. The moments use the signed masses in the $u$ equations, hence the factor $1/m$. Put $P_{m+1}=d_++d_-$. All active area variations vanish. The direct interactions internal to any one group cancel in the derivative of its first moment.

For precision, these two identities for variations can be checked at real times. At the injection time add two point vortices of equal infinitesimal mass $\ell$ at the passive positions and allow a variation of their starting positions by $d_\pm$. Keep other starting positions fixed. Use the regular part of the wall field at each point vortex and omit its infinite direct self field. For small real times these are ordinary separated point and patch equations. The point field at the old labels and the disks is divergence free. Each active patch retains its area. The first moment of a group containing both points includes $\ell(Y_++Y_-)$. Its internal direct terms cancel by the antisymmetry of the direct kernel, including those between a point and a patch. Differentiate in the position variation and then in $\ell$ at zero. This gives exactly (15)–(16) for the weighted and active variations, with the first moment of the points contributing $d_++d_-$. Complex impulses follow by linearity. The resulting identities are analytic in both time variables and contain no direct interaction of the two passive points with each other. They continue throughout each sector product by the identity theorem. The same reasoning for a single passive point with variable position gives the passive linear equation. This use of point vortices is an identity for variations at zero mass.

Define a control size $D$ as the maximum of
$$
 \frac{\|D_i\|R_i^3}{r_*^4},\quad
 \frac{\|D_o\|}{r_*^4},\quad
 \frac{|D_c|}{r_*},\quad
 \frac{|d_+|+|d_-|}{r_*^3},\qquad
 \frac{|P_i|R_i}{r_*^4}\quad(1\le i\le m+1),                       \tag{18}
$$
where layer variations are used for $i\le m$. We show that the derivatives of all the numerators have the same bounds multiplied by $CD$, meaning each derivative is at most $CD$ times its original unit scale in (18). Constants here may depend on $R_1,L$ and all the fixed data, and are independent of $m$.

We spell out the estimates. The first variation of a patch integral of a spatial analytic test $F$ about $C$ has no constant term since the area variation is zero. Its linear part is the derivative of $F$ at $C$ applied to the first-moment variation. For the part after the linear term its bound on layer $j$ is
$$
         C\sup |\nabla^2 F|\; R_j^3\|D_j\|/m .                      \tag{19}
$$
The supremum is on a fixed enlarged complex neighborhood on scale $R_j$ where the test is regular. This follows directly by differentiating the contour formula with its primitive translated by the fixed background $C$. The Taylor remainder costs $R_j^2$, the boundary measure $R_j$, and variation of the contour costs $\|D_j\|$. Equivalently use the first variation as a boundary integral of the test times normal displacement. These formulas are analytic continuations of the real ones. Without a linear subtraction the bound is $C\sup|\nabla F| R_j^2\|D_j\|/m$. At a passive point the Taylor remainder in (16) is bounded by $C\sup|\nabla^2 F| r_* |d_\pm|$. The total size after the second derivative in (19), summed over all layers and both passive points, is at most $CD r_*^4$. All test functions used here are the rational kernels away from their singularities or their separated contour integrals, so these neighborhoods and bounds follow by geometric expansion. One may take $L$ larger at the outset to leave the required fixed margins.

* The wall field variation in all layers is bounded by $CD r_*^4$, using its first derivative times $P_1$ and then (19). Old sources are bounded on the inner group by their separated derivative bounds. Evaluation-point variations of all smooth external fields use the bounded first derivatives of those fields.
* For the equation at layer $i$, vary the direct terms from the strictly smaller group. Taylor expansion as above gives
$$
          C|P_{i+1}|/R_i^2+CD r_*^4/R_i^3
                   \le CD r_*^4/R_i^3
$$
because $R_i/R_{i+1}=e^L$ is fixed. The same argument for the old chart with group starting at 1 gives $CD r_*^4$ there, including fixed output derivatives before composition with the old label map. The direct terms from strictly larger layers have variations at most $C\|D_j\|/m$ per layer. The self variation is bounded by $C\|D_i\|/m$ by §3 and dilation, and evaluation at a varying position has bounded linear coefficients from all other layers. For the old local equation use §3. These estimates give precisely the first two desired bounds.
* At the center every layer has only a separated evaluation of size $C\|D_j\|/m$ after variation in the source. Their sum is at most $CD r_*$. The passive point emission there is at most $C(|d_+|+|d_-|)/r_*^2$. The center and passive point spatial linear coefficients are bounded since each larger layer contributes $O(1/m)$.
* To differentiate $P_i$ use the cancellation of internal direct terms. The remaining field, consisting of exterior direct terms and all walls, is analytic on a neighborhood containing the group. Its first two derivatives are bounded by $C$ and $C/R_i$, respectively. Its variation in the **evaluation group** of patches and points thus costs
$$
                    C|P_i|+CD r_*^4/R_i
$$
by (19). Its variation in the **sources** is bounded uniformly over the group by $CD r_*^4/R_i^3$ by the larger-layer and wall estimates. Multiply this by the absolute patch masses of the group, at most $C R_i^2$. For complex times the same estimate follows by the unit-contour primitive bounds with scaled lengths rather than area integrals. The passive positions have zero background mass. The case $i=m+1$ also follows directly from the equations for the $d_\pm$.

These estimates prove the derivative assertion. At injection (18) is bounded since every $P_i$ vanishes. The systems are linear with analytic coefficients. With both arguments in one sector, integrate from $s$ to zero and zero to $u$ along radii to get the uniform bound by Gronwall. This proves (17) there, including bounded holomorphic dependence in the two arguments.

### Compatibility of label annuli for the two-time estimate

For $s,u$ on different rays, one cannot generally assume a single annulus works along both rays. The following observation avoids any change of analytic norms in the preceding argument. It actually suffices in §7 to have the two-time bounds on each sector with **both** $u,s$ in that sector. Choose the finite cover in (8) by small open angular sectors, slightly enlarging each closed subsector used in estimates. Each sector may also include a common small disk about zero. There is one fixed label annulus along both paths whenever $s,u$ belong to that enlarged sector. All conclusions in (17) on such pairs, with uniform bounds including on a slightly larger sector, therefore follow directly. We use precisely this sectorwise version below, avoiding any analytic continuation assumption across different label annuli for the transfer itself.

### The nonvanishing diagonal derivative

At $u=s$ all active variations vanish. Differentiating the output in $u$ therefore leaves only (16). For the first kernel in (14) this yields
$$
 \partial_u\mathcal H(s,s)
  =\frac{r_*^3}{4\pi^2 d e}
  \big[(W_X-W_+)^{-2}-(W_X-W_-)^{-2}\big](s).                       \tag{20}
$$
Use $W_C$ in place of $W_X$ for the center observation. In (4) the source $W$ occurs in the direct term only. At $s=\zeta$ the difference $W_+-W_-$ has modulus comparable with $r_* d$, since the two projection contacts are distinct. At an outer observation both denominators before squaring are separated from zero and their sum has modulus bounded below, since $W_X$ differs from the initial nonzero label coordinate by $O(1/m)$ and $W_\pm=W_C+O(r_*)$. At the center the two denominators and their sum have modulus comparable with $r_*$, by the nonzero projection of $c_*$ in §2 and (11). Factoring the difference of squares gives
$$
                |\partial_u\mathcal H(\zeta,\zeta)|\ge c D_x .       \tag{21}
$$
Constants in (17) and (21) can depend on the fixed data in the finite stage. They are uniform over $K_a$ and all sufficiently large $m$.

## 7. Extracting the coefficients

In the sector containing the direction of $\zeta$, use $\mathcal H(s,s)=0$ and the simple zero to write
$$
          \frac{\mathcal H(u,s)}{Q(s)}
                 =\frac{(u-s)B(u,s)}{s-\zeta},\qquad
 B(\zeta,\zeta)=\frac{\partial_u\mathcal H(\zeta,\zeta)}{Q'(\zeta)} .
$$
Here $B=O(D_x)$ with all required fixed derivatives on smaller closed sectors and up to radius $T+\eta$. This follows by holomorphic division with uniform bounds, using (11), (12), (17) and the simple isolated zero of (7). By (21) the modulus of the diagonal coefficient is at least $cD_x$. Make the choice of $\delta$ small enough at the outset that $\zeta$ and its conjugate are in the interiors of the corresponding fixed sectors, with a fixed angular margin.

We give the coefficient argument because the existence of a complex pole somewhere in the integrand would not suffice. The function $m^2\mathcal R(u)$ in (14) continues to the disk $|u|<T+\eta$ cut from $\zeta$ and $\bar\zeta$ radially outwards. Use the straight integration segment from zero in each sector. The continuations agree on overlaps by agreement of the germs, using the sector containing the pole direction across both banks of its slit. In this sector subtract $B(u,\zeta)$ from $B(u,s)$ in the numerator. The resulting integral is regular, analytic through the slit and uniformly $O(D_x)$, since the divided difference is bounded. The remaining contribution is
$$
              B(u,\zeta)\big[(u-\zeta)\log(1-u/\zeta)-u\big].
$$
The other pole has the analogous expression with a possibly unrelated bounded coefficient $\widetilde B(\bar\zeta,\bar\zeta)$. Away from the two pole sectors the straight integrals are bounded by (17) and separation. In particular the angular cuts introduce no unspecified growth factors.

Subtract from $m^2\mathcal R$ the two model functions
$$
        B(\zeta,\zeta)(u-\zeta)\log(1-u/\zeta)
          \quad\text{and}\quad
        \widetilde B(\bar\zeta,\bar\zeta)
                          (u-\bar\zeta)\log(1-u/\bar\zeta).
$$
The remainder is bounded at both tips, and its jump on each slit is bounded by $C D_x$ times the squared distance from the tip. Deforming Cauchy's coefficient integral to the two slits and the circle of radius $T+\eta/2$ gives an error at order $k$ bounded by
$$
 C D_x\left[(T+\eta/2)^{-k}
             +|\zeta|^{2-k}\int_0^\infty t^2(1+t)^{-k-1}\,dt\right]
                \le C' D_x |\zeta|^{-k}k^{-3}
$$
for large $k$. The tiny circles around the tips have zero limiting contribution. We conclude
$$
 [u^k]\mathcal R(u)
 =\frac{-B(\zeta,\zeta)\zeta^{1-k}
        -\widetilde B(\bar\zeta,\bar\zeta)\bar\zeta^{\,1-k}}
             {m^2 k(k-1)}
       +O\left(\frac{D_x|\zeta|^{-k}}{m^2 k^3}\right).               \tag{22}
$$
The system at $k=n,n+1$ for the two leading contributions, upon dividing out the positive radial powers, has determinant of modulus $2|\sin(\arg\zeta)|$ bounded below. Therefore at least one of those orders satisfies
$$
      |[u^k]\mathcal R|\ge
                     c\,D_x\,|\zeta|^{-k}/(m^2 k^2).                 \tag{23}
$$
This also explains the use of adjacent orders at the wall.

Choose $n=\lceil A m\rceil$ with a universal fixed $A$ large enough that $4L/A<\alpha/4$. At either of the two orders, Cauchy's bound on the auxiliary output and on the two errors in (13) gives
$$
 C\left[(T+2\eta)^{-k}
               +(h^{17}+h^{18})(T-2\delta)^{-k}\right].
$$
This is $o(p_*^2 D_x|\zeta|^{-k}/(m^2 k^2))$ uniformly over $K_a$. Indeed $p_*^2=h^{16}$, $D_x\ge r_*^4=R_1^4 e^{-4Lm}$ for large $m$, and the two exponential margins in (10) absorb the remaining factors, even after the loss of $e^{4Lm}$. Constants involving the old data or $R_1$ are fixed before sending $m$ to infinity. By (13) and (23), on returning to physical time the larger of the two roots is bounded below by a fixed positive constant times $m\varepsilon$, hence by $2c_0\varepsilon n$ after making $c_0$ universally small. In taking the root, $(R_1^4 c/(m^2 k^2))^{1/k}$ tends to one for every fixed stage datum. The plus coordinate at real times has exactly the Euclidean modulus of the planar vector.

The new patches have a common sup bound $C\varepsilon$, with $C$ determined by the finite reference family. Approximate this finite collection by smooth real curls supported inside the prescribed punctured hole with the same bound, using the jet fact in §1 and keeping a strict margin in (3). This proves the finite stage and the theorem.
