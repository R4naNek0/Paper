© 2025 Elsevier Inc. All rights are reserved, including those for text and data mining, AI training, and similar technologies. 

# Multi-dimensional super-linear backward stochastic Volterra integral equations ✩

Shengjun Fan <sup>a</sup>, Tianxiao Wang <sup>b,∗</sup>, Jiongmin Yong <sup>c</sup> 

<sup>a</sup> School ofMathematics, China University ofMining and Technology, China <sup>b</sup> School ofMathematics, Sichuan University, Chengdu, China 

<sup>c</sup> Department ofMathematics, University ofCentral Florida, Orlando, USA 

Received 15 June 2024; revised 12 March 2025; accepted 13 April 2025 

## Abstract

In this paper, a systematic investigation is carried out for the general solvability of multi-dimensional backward stochastic Volterra integral equations (BSVIEs) with the generators being super-linear in the adjustment variable Z. Two major situations are discussed: (i) When the terminal term is bounded with the dependence of the generator on Z being of <sup>``</sup>diagonally strictly<sup>''</sup> quadratic growth and being sub quadratically coupled with off-diagonal components; (ii) When the terminal term is unbounded having exponential moments of arbitrary order with the dependence of the generator on Z being diagonally no more than quadratic and being independent of off-diagonal components. Besides, for the case that the gen erator is super-quadratic in Z, some negative results are presented. 

Keywords: Backward stochastic Volterra integral equations; Multi-dimensional systems; Unbounded free terms; Diagonally quadratic generator; Sub-quadratic growth 

## 1. Introduction

Let $( \Omega , { \mathcal { F } } , \mathbb { F } , \mathbb { P } )$ be a filtered complete probability space on which a standard onedimensional Brownian motion $W ( \cdot )$ is defined with $\mathbb { F } = \{ \mathcal { F } _ { t } \} _ { t \geqslant 0 }$ being its natural filtration augmented by all the P -null sets in $\mathcal { F }$ . Consider the following backward stochastic Volterra integral equation (BSVIE, for short): 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, Y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ],\tag{1.1}
$$

where $g : \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { m } \times \mathbb { R } ^ { m } \times \Omega  \mathbb { R } ^ { m }$ , satisfying proper conditions, is called the generator of BSVIE (1.1), with $\Delta ^ { * } [ 0 , T ] = \{ ( t , s ) \in [ 0 , T ] ^ { 2 } \mid 0 \leqslant t < s \leqslant T \}$ being the upper triangle domain within the square domain $[ 0 , T ] ^ { 2 }$ , and $\psi ( \cdot )$ is called a free term. The unknown is a pair $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ of processes having certain properties, called an adapted solution. For convenience, we refer to $Y ( \cdot )$ as the backward term and refer to $Z ( \cdot , \cdot )$ as the adjustment term (since such a term makes it possible to have adaptiveness of $Y ( \cdot ) )$ 

The above BSVIE (1.1) is closely related to the two other important systems. The first is the forward stochastic Volterra integral equation (FSVIE, for short): 

$$
X (t) = \varphi (t) + \int_ {0} ^ {t} b (t, s, X (s)) d s + \int_ {0} ^ {t} \sigma (t, s, X (s)) d W (s), t \in [ 0, T ],\tag{1.2}
$$

for the adapted process $X ( \cdot )$ , where $b , \sigma : \Delta _ { * } [ 0 , T ] \times \mathbb { R } ^ { m } \times \Omega  \mathbb { R } ^ { m }$ is called the drift and diffusion of FSVIE (1.2), respectively, with $\Delta _ { * } [ 0 , T ] = \{ ( t , s ) \in [ 0 , T ] ^ { 2 } \mid 0 \leqslant s \leqslant t \leqslant T \}$ being the lower triangle domain within the square domain $[ 0 , T ] ^ { 2 }$ , and $\varphi ( \cdot )$ is called a (forward) free term. The other related system is the case of (1.1) when $g ( t , s , y , z ) \equiv g ( s , y , z ) , Z ( t , s ) \equiv Z ( s )$ and $\boldsymbol { \psi } ( t ) \equiv \boldsymbol { \xi }$ are independent of t. Then (1.1) is reduced to the following backward stochastic differential equation (BSDE, for short) (of the integral form): 

$$
Y (t) = \xi + \int_ {t} ^ {T} g (s, Y (s), Z (s)) d s - \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ],\tag{1.3}
$$

for the adapted processes $Y ( \cdot )$ and $Z ( \cdot )$ , with g and $\xi$ being called the generator and the terminal state, respectively. 

It is well-known that (deterministic) Volterra integral equations (VIEs, for short)<sup>1</sup> were introduced by Italian mathematician Vito Volterra at the end of 1800 ([41]), and they have brought people important theories, including Volterra operator theory. For the stochastic extension of type (1.2), it can be dated back to Tsokos–Padgett [40], Itô [28], Berger–Mizel [5] in 1970--1980s. It is still an active research topic, see Abi Jaber–Miller--Pham [1] and Zhang [59], to mention a couple. To see some interesting applications of FSVIEs (1.2) which will be studied in the current paper in mathematical finance, one is referred to the so-called quadratic rough Heston model (QRHM, for short) proposed by Gatheral–Jusselin--Rosenbaum [20], and one can find such FSVIEs are used in pricing SP 500 Index (SPX) options and volatility index (VIX) options in continuous time. For reader’s convenience, we would like to elaborate the background a little bit more. 

VIX was introduced in 1993 by the Chicago Board Options Exchange. Since 2003, it has been redefined as the square root of the price of a specific basket of options on the SPX with maturity 30 days. Therefore, VIX is by definition the derivatives of SPX. Finding a model which jointly calibrates the prices of SPX and VIX options is known to be very challenging, especially for short maturities. In fact, it is indicated in Guyon [21] that <sup>``</sup>the very negative skew of shortterm SPX options, which in continuous models implies a very large volatility of volatility, seems inconsistent with the comparatively low levels of VIX implied volatilities<sup>''</sup>. Through numerical examples, Gatheral–Jusselin--Rosenbaum [20] showed the powerfulness of the QRHM in pricing simultaneously SPX and VIX options. In quadratic rough Heston model, the spot variance of the asset price under risk-neutral measure take the following quadratic form 

$$
\mathcal {V} (t) = a \big (\mathcal {Z} (t) - b \big) ^ {2} + c, t \in [ 0, T ],\tag{1.4}
$$

where $a , b , c$ are positive constants, and $\mathcal { Z } ( \cdot )$ is defined as 

$$
\mathcal {Z} (t) = \int_ {0} ^ {t} \lambda \frac {(t - s) ^ {\alpha - 1}}{\Gamma (\alpha)} \left[ \theta (s) - \mathcal {Z} (s) \right] d s + \int_ {0} ^ {t} \eta \frac {(t - s) ^ {\alpha - 1}}{\Gamma (\alpha)} \sqrt {\mathcal {V} (s)} d W (s), t \in [ 0, T ].\tag{1.5}
$$

Here $\alpha \in ( \textstyle { \frac { 1 } { 2 } } , 1 ) , \lambda , \eta > 0 , \theta ( \cdot )$ is a deterministic function, and all of them need to be calibrated to market data. Plugging the second equality of (1.4) into (1.5), we then end up with a particular FSVIE of type (1.2), whose solvability can be found in e.g. Wang–Zheng [51]. The feedback effect of past price trends on future volatility, which is called Zumbach effect in the literature, is not reflected in the rough Heston model while the above QRHM does. This is an advantage o the QRHM in contrast with the rough volatility paradigm which is now widely accepted by both practitioners and academics. 

Next, linear BSDE was introduced by Bismut in 1973 ([4]) and the general nonlinear version was introduced by Pardoux–Peng in 1990 ([33]) where the well-posedness was established under uniform Lipschitz condition of the map $( y , z ) \mapsto g ( s , y , z )$ . Among a huge number of relevant papers, we mention El Karoui–Peng--Quenez [13] and the books by Ma–Yong [32], Yong–Zhou [57], and Zhang [58] (and the references cited therein). In 2000, Kobylanski studied one-dimensional BSDEs having a quadratic growth of the map $z \mapsto g ( s , y , z )$ (QBSDE, for short) with a bounded terminal term ([30]). This work was extended by Briand–Hu [7,8] allowing the terminal term to be unbounded (having exponential moments). Further, Delbaen–Hu--Bao ([9]) and Fan–Hu ([14]) respectively investigated the (one-dimensional) cases with $z \mapsto g ( s , y , z )$ being super-quadratic and sub-quadratic. For multi-dimensional situations, some extensions for QBSDEs were carried out by Hu–Tang ([27]), and Fan–Hu--Tang ([16]) for either $z \mapsto g ( s , y , z )$ being diagonal, or so-called diagonally strictly quadratic (see below for a precise definition). We refer to Delbaen–Hu--Richou [10,11] for more details on quadratic BSDEs 

Now let us return to BSVIE (1.1). Study of BSVIEs was begun with the work of Lin in 2002 ([31]). For general theory of BSVIEs, the readers are referred to Yong [53,55], Wang–Zhang [52], Shi–Wang [36], Djordjevic´--Jankovic´ [12], Hu–Oksendal [26], Popier [34] for the well-posedness of BSVIEs, to Wang–Yong [49] for comparison theorems, to Shi–Wang--Yong [37] for some extensions to meanfield BSVIEs, to Shi–Wen--Xiong [38] for doubly BSVIEs, to Hamaguchi [22] for infinite horizonal BSVIEs, to Wang–Zheng [51] for singular BSVIEs in infinite dimensional space, to Wang [42] for extended BSVIEs, to Wang–Yong [44], Hernández [24], Hernández-- Possamai [25] for BSVIEs with $Z ( s , s )$ appears, to Agram–Djehiche [3] for reflected BSVIEs, to Yong [56], Wang–Yong [50], Wang [42], Wang–Yong--Zhang [45] for connections with PDEs, to Yong [53,55], Wang–Zhang [48], Wang [46] for applications in stochastic optimal control theory, to Yong [54], Wang–Shi [47], Agram [2], Beissner–Rosazza Gianin [6], Wang–Sun--Yong [43] for connections with mathematical finance, and to Wang–Yong [44], Hamaguchi [23] for applications to time-inconsistent stochastic optimal controls. It is well-known by now that the well-posedness of BSVIE (1.1) can be established under the uniform Lipschitz conditions of $( y , z ) \mapsto g ( t , s , y , z )$ for the general multi-dimensional cases. For the case of $z \mapsto g ( t , s , y , z )$ being quadratic, the one-dimensional well-posedness was established by Wang–Sun--Yong [43] with bounded free terms, and the multi-dimensional case was studied in Hernández [24] with essentially small bounded free terms. To our best knowledge, it is completely blank for the genera multi-dimensional super-linear BSVIEs (including sub-quadratic, strictly quadratic, and superquadratic growth of $z \mapsto g ( t , s , y , z ) )$ with bounded/unbounded free terms. From mathematical point of view, it will be good to fill these blanks for BSVIEs, and to explore further, even for BSDEs. This is a major motivation of the current paper. Our main results can be briefly summarized as follows. Let us emphasis that all results are for multi-dimensional BSVIEs. Also, although we only consider the case of one-dimensional Brwonian motion, all the results hold for multi-dimensional Brownian motions, just with some modification of notations. 

(i) For the case of bounded free term, the well-posedness of BSVIEs will be established when $z \mapsto g ( t , s , y , z )$ is diagonally strictly quadratic, allowing off-diagonal components of $z$ appear sub-quadratically (see a later section for the precise meaning). Moreover, our results allow the generator to have a mixture of quadratic and linear growth components. Note tha in the literature, the results for QBSDEs do not cover those BSDEs with mixture growths ([27,15]). Hence, this part of the results are new even for BSDEs. 

(ii) For the case of certain unbounded free terms, the well-posedness of BSVIEs will be established for $z \mapsto g ( t , s , y , z )$ being diagonal, allowing its growth to be no more than quadratic. Some componentwise extended convexity/concavity of $z \mapsto g ( t , s , y , z )$ will be assumed. This part of results are also new for BSDEs because only one-dimensional sub-quadratic BSDEs were studied in the literature ([14]). 

(iii) For the case $z \mapsto g ( t , s , y , z )$ being super-quadratic, we will establish some negative results on the well-posedness, either no existence, or no uniqueness. In some sense, these results are extensions of similar ones for BSDEs ([9]). 

Now, let us present another important motivation of the current paper. 

A given random variable $\xi \in L _ { \mathcal { F } _ { T } } ^ { 1 } ( \Omega ; \mathbb { R } )$ can represent the return of some asset position at some future time T. A standard dynamic entropic risk measure of $\xi$ with a risk aversion parameter $\gamma > 0$ is defined by 

$$
\rho_ {t} ^ {1} (\xi) = \frac {1}{\gamma} \log \mathbb {E} _ {t} \big [ e ^ {- \gamma \xi} \big ], t \in [ 0, T ],\tag{1.6}
$$

where $\mathbb { E } _ { t } [ \cdot ] = \mathbb { E } [ \cdot | \mathcal { F } _ { t } ] \left( [ 1 3 ] \right)$ . It is known ([19,18]) that the above is a convex risk measure (not coherent), on the set 

$$
\mathscr {E} _ {\gamma} ^ {1} = \left\{\xi \in L _ {\mathcal {F} _ {T}} ^ {1} (\Omega ; \mathbb {R})   \Big |   \sup _ {t \in [ 0, T ]} \mathbb {E} _ {t} \left[ e ^ {- \gamma \xi} \right] <   \infty \right\}.
$$

Clearly, $L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; \mathbb { R } )$ is a proper subset of $\mathcal { E } _ { \gamma } ^ { 1 }$ , as the latter also contains some unbounded random variables, besides bounded ones. Let us consider the following BSDE (of integral form) 

$$
Y (t) = - \xi + \int_ {t} ^ {T} \frac {\gamma}{2} | Z (s) | ^ {2} d s - \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ].\tag{1.7}
$$

Suppose $( Y ( \cdot ) , Z ( \cdot ) )$ is the adapted solution of this BSDE. Then, a straightforward calculation shows that 

$$
Y (t) = \frac {1}{\gamma} \log \mathbb {E} _ {t} \big [ e ^ {- \gamma \xi} \big ] = \rho_ {t} ^ {1} (\xi).
$$

This means that the backward term $Y ( \cdot )$ of the adapted solution $( Y ( \cdot ) , Z ( \cdot ) )$ to the BSDE (1.7) can be exactly taken as a dynamic entropic risk measure for ξ , as long as $\xi \in \mathcal { E } _ { \gamma } ^ { 1 }$ 

Next, we want to extend the above dynamic entropic risk measure to a larger set than $\mathcal { E } _ { \gamma } ^ { 1 }$ . To this end, for any $\alpha > 0$ , we define 

$$
\xi^ {\{\alpha \}} = (\xi^ {+}) ^ {\alpha} - (\xi^ {-}) ^ {\alpha} \equiv \left\{ \begin{array}{l l} \xi^ {\alpha}, & \xi \geqslant 0, \\ - | \xi | ^ {\alpha}, & \xi <   0. \end{array} \right.
$$

This is the odd extension of $\xi ^ { \alpha } , \xi \geqslant 0$ to R, symmetric with respect to the origin, which is well-defined on R and is strictly increasing. Now, for $\alpha , \gamma > 0$ , we introduce 

$$
\mathcal {E} _ {\gamma} ^ {\alpha} = \Bigl \{\xi \in L _ {\mathcal {F} _ {T}} ^ {1} (\Omega ; \mathbb {R})   \big |   \sup _ {t \in [ 0, T ]} \mathbb {E} _ {t} \big [ e ^ {- \gamma \xi^ {\{\alpha \}}} \big ] <   \infty \Bigr \}.
$$

Since 

$$
\mathbb {E} _ {t} \left[ e ^ {- \gamma \xi^ {\{\alpha \}}} \right] = \mathbb {E} _ {t} \left[ e ^ {- \gamma \xi^ {\alpha}} I _ {(\xi \geqslant 0)} \right] + \mathbb {E} _ {t} \left[ e ^ {\gamma | \xi | ^ {\alpha}} I _ {(\xi <   0)} \right], \quad 0 \leqslant \mathbb {E} _ {t} \left[ e ^ {- \gamma \xi^ {\alpha}} I _ {(\xi \geqslant 0)} \right] \leqslant 1,
$$

we see that 

$$
\mathcal {E} _ {\gamma} ^ {\alpha} = \Bigl \{\xi \in L _ {\mathcal {F} _ {T}} ^ {1} (\Omega ; \mathbb {R})   \big |   \sup _ {t \in [ 0, T ]} \mathbb {E} _ {t} \big [ e ^ {\gamma | \xi | ^ {\alpha}} I _ {(\xi <   0)} \big ] <   \infty \Bigr \}.
$$

Clearly, both $\alpha \mapsto \mathcal { E } _ { \gamma } ^ { \alpha }$ and $\gamma \mapsto \mathcal { E } _ { \gamma } ^ { \alpha }$ are (strictly) decreasing, in particular, 

$$
\mathcal {E} _ {\gamma} ^ {1} \subsetneqq \mathcal {E} _ {\gamma} ^ {\alpha}, \alpha \in (0, 1).
$$

Now, for the return $\xi \in \mathcal { E } _ { \gamma } ^ { \alpha } \setminus \mathcal { E } _ { \gamma } ^ { 1 }$ , inspired by (1.6), we may try to define an extended dynamic entropic risk measure of such $\mathbf { a } \xi$ by the following: 

$$
\rho_ {t} ^ {\alpha} (\xi) = \left(\frac {1}{\gamma} \log \mathbb {E} _ {t} \left[ e ^ {- \gamma \xi^ {\{\alpha \}}} \right]\right) ^ {\{\frac {1}{\alpha} \}}, t \in [ 0, T ].\tag{1.8}
$$

However, the above only satisfies the monotonicity, and it does not even have the translation invariance. Hence, this is not a good dynamic risk measure. To have a reasonable entropic type dynamic risk measure for $\xi \in \mathcal { E } _ { \gamma } ^ { \alpha }$ , suggested by the case of $\mathcal { E } _ { \gamma } ^ { 1 }$ , we consider the following BSDE: 

$$
Y (t) = - \xi + \int_ {t} ^ {T} \frac {\gamma}{\kappa} | Z (s) | ^ {\frac {2}{2 - \alpha}} d s + \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ],\tag{1.9}
$$

for some $\kappa > 1$ , whose generator has a sub-quadratic growth in $Z$ (since $\frac { 2 } { 2 - \alpha } \in ( 1 , 2 ) )$ ). According to Fan–Hu [14], for any $\xi \in \mathcal { E } _ { \gamma } ^ { \alpha \alpha }$ , the above BSDE admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot ) )$ satisfying 

$$
e ^ {\frac {\gamma}{\kappa} | Y (t) | ^ {\alpha}} I _ {(Y (t) > 0)} \leqslant K \mathbb {E} _ {t} \left[ e ^ {\gamma | \xi | ^ {\alpha}} I _ {(\xi <   0)} \right]\tag{1.10}
$$

for some $K > 1$ . In the current case, the map $\xi \mapsto Y ( t ) \equiv Y ( t ; \xi )$ satisfies the monotonicity, translation invariance, and convex. Hence, we may take such a map as an extended entropic dynamic risk measure on the set $\mathcal { E } _ { \gamma } ^ { \alpha }$ . This leads to the study of BSDEs with the generators being sub-quadratic in $Z .$ 

Next, according to Yong [54], Wang–Sun--Yong [43], in the one-dimensional case, if instead of the return $\xi$ at the terminal time $T _ { \ast }$ , one has an $\mathcal { F } _ { T }$ -measurable position process $\psi ( \cdot )$ (not necessarily F-adapted), to dynamically measure the risk, it will be more proper to consider the following BSVIE: 

$$
Y (t) = - \psi (t) + \int_ {t} ^ {T} g (t, s, Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ],\tag{1.11}
$$

for a proper generator $g _ { \cdot }$ , where $z \mapsto g ( t , s , z )$ could be of linear, super-linear (which includes sub-quadratic, quadratic, or even super-quadratic). If $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ is an adapted solution of BSVIE (1.11), we can call $Y ( \cdot )$ an equilibrium dynamical (entropic) risk measure of $\psi ( \cdot )$ . In the case that $\psi ( \cdot )$ is bounded, and $z \mapsto g ( t , s , z )$ is quadratic, (the one-dimensional BSVIE) (1.11) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ so that we have an equilibrium entropic dynamical risk measure for $\psi ( \cdot )$ ([43]). 

It is common that there are more than one position processes that have to be measured their dynamic risks individually. For example, for a (commercial and/or investment) bank, there migh be some loan positions which have quite different features. They are closely related (coupled) and the dynamical risks should be measured separately. Therefore, we naturally have the vectorvalued (equilibrium) dynamical risk measure process which satisfies a multi-dimensional BSDEs or BSVIEs. This consideration gives us a motivation of studying multi-dimensional BSVIEs with the generator g having various types of growth in z. From this, people might see the application potential contained in the main results of the current paper. 

The rest of the paper is organized as follows. Some preliminary is presented in Section 2, including the revisit of relevant BSDE results and some crucial lemmas to be used later. Section 3 is devoted to the case of bounded free terms for diagonally strictly quadratic case and the mixed linear and quadratic case. In Section 4, we discuss BSVIEs with unbounded free terms for the generators having no more than quadratic growth. Some negative results are presented in Section 5 when the generator is super-quadratic in Z. Finally, some concluding remarks are collected in Section 6. 

## 2. Preliminaries

## 2.1. Some spaces

Let us first introduce some basic spaces. For each $t \in [ 0 , T ]$ and any Euclidean space H with the norm | · | which could be $\mathbb { R } ^ { n } , \mathbb { R } ^ { n \times d }$ , etc., we define the following basic space: 

$$
L _ {\mathcal {F} _ {t}} ^ {p} (\Omega ; \mathbb {H}) = \Bigl \{\xi : \Omega \to \mathbb {H} \bigm | \xi \text {is} \mathcal {F} _ {t} \text {-measurable}, \| \xi \| _ {p} \equiv \left(\mathbb {E} | \xi | ^ {p}\right) ^ {\frac {1}{p}} <   \infty \Bigr \}, \quad p \in [ 1, \infty).
$$

In an obvious way, we can define $L _ { \mathcal { F } _ { t } } ^ { \infty } ( \Omega ; \mathbb { H } )$ . Clearly, $L _ { \mathcal { F } _ { t } } ^ { p } ( \Omega ; \mathbb { H } )$ is a Banach space under the norm $\| \cdot \| _ { p }$ , for all $p \in [ 1 , \infty ]$ F F<sub>. When the range space H is clear from the context and</sub> is not necessarily to be emphasized, we will omit H. In particular, we will denote $L _ { \mathcal { F } _ { T } } ^ { p } ( \Omega ) =$ $L _ { \mathcal { F } _ { T } } ^ { p } ( \Omega ; \mathbb { H } )$ 

F <sub>Next, we introduce spaces of stochastic processes. In order to avoid repetition, all processes</sub> $( t , \omega ) \mapsto \varphi ( t , \omega )$ are assumed to be at least $B [ 0 , T ] \otimes { \mathcal { F } } _ { T }$ -measurable without further mentioning, where $B [ 0 , T ]$ is the Borel σ field of $[ 0 , T ]$ . For $p , q \in [ 1 , \infty )$ 

$$
\begin{array}{l} L _ {\mathcal {F} _ {T}} ^ {p} (\Omega ; L ^ {q} (0, T; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H} \big |   \mathbb {E} \Big (\int_ {0} ^ {T} | \varphi (t) | ^ {q} d t \Big) ^ {\frac {p}{q}} <   \infty \Big \}, \\ L _ {\mathcal {F} _ {T}} ^ {p} (\Omega ; L ^ {\infty} (0, T; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H} \big |   \mathbb {E} \Big (\underset {t \in [ 0, T ]} {\operatorname{esssup}} | \varphi (t) | ^ {p} \Big) <   \infty \Big \} \\ L _ {\mathcal {F} _ {T}} ^ {p} (\Omega ; C ([ 0, T ]; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H} \big |   t \mapsto \varphi (t, \omega) \text {is continuous}, \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \mathbb {E} \Big (\underset {t \in [ 0, T ]} {\sup} | \varphi (t) | ^ {p} \Big) <   \infty \Big \}, \\ L _ {\mathcal {F} _ {T}} ^ {q} (0, T; L ^ {p} (\Omega ; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H} \big |   \int_ {0} ^ {T} \Big (\mathbb {E} | \varphi (t) | ^ {p} \Big) ^ {\frac {q}{p}} d t <   \infty \Big \}, \\ L _ {\mathcal {F} _ {T}} ^ {\infty} (0, T; L ^ {p} (\Omega ; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H} \big |   \underset {t \in [ 0, T ]} {\operatorname{esssup}} \Big (\mathbb {E} | \varphi (t) | ^ {p} \Big) ^ {\frac {1}{p}} <   \infty \Big \}, \\ C _ {\mathcal {F} _ {T}} ([ 0, T ]; L ^ {p} (\Omega ; \mathbb {H})) = \Big \{\varphi : [ 0, T ] \times \Omega \to \mathbb {H}   |   t \mapsto \varphi (t, \omega)   \text {is continuous}, \\ \qquad \qquad \qquad \qquad \qquad \qquad \underset {t \in [ 0, T ]} {\sup}   \Big (\mathbb {E} | \varphi (t) | ^ {p}   \Big) ^ {\frac {1}{p}} <   \infty   \Big \}. \end{array}
$$

The spaces $L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; L ^ { \infty } ( 0 , T ; \mathbb { H } ) ) , L _ { \mathcal { F } _ { T } } ^ { \infty } ( 0 , T ; L ^ { \infty } ( \Omega ; \mathbb { H } ) ) , L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; C ( [ 0 , T ] ; \mathbb { H } ) )$ ), as well as $C _ { \mathcal { F } _ { T } } ( [ 0 , T ] ; L ^ { \infty } ( \Omega ; \mathbb { H } ) )$ can be defined in obvious ways. For all $p \in [ 1 , \infty )$ ), we denote 

$$
L _ {\mathcal {F} _ {T}} ^ {p} (0, T; \mathbb {H}) \equiv L _ {\mathcal {F} _ {T}} ^ {p} (0, T; L ^ {p} (\Omega ; \mathbb {H})) = L _ {\mathcal {F} _ {T}} ^ {p} (\Omega ; L ^ {p} (0, T; \mathbb {H})) = L ^ {p} ((0, T) \times \Omega ; \mathbb {H}).\tag{2.1}
$$

We point out that when $p = \infty$ , the last two equalities in the above might not be true withou certain type of measurability (see Example 5.0.10 in [17] and Example 1.42 in [35]). Therefore, we do not mention the above with $p = \infty$ to avoid some technicalities. Note that processes in the above spaces are not necessarily F-adapted. The subset of, say, $L _ { \mathcal { F } _ { T } } ^ { p } ( \Omega ; L ^ { q } ( 0 , \bar { T } ; \mathbb { H } ) )$ ), consisting of all $\mathbb { F }$ -progressively measurable processes, is denoted by $L _ { \mathbb { F } } ^ { p } ( \Omega ; L ^ { q } ( 0 , T ; \mathbb { H } ) )$ ) (having subscript $\mathbb { F }$ instead of $\mathcal { F } _ { T } )$ . All the $\mathbb { F }$ -progressively measurable version of the other spaces listed in the above can be denoted similarly; for example, $C _ { \mathbb { F } } ( [ 0 , T ] ; L ^ { p } ( \Omega ; \mathbb { H } ) )$ , and so on. Finally, in the above, $[ 0 , T ]$ can be replaced by any $[ t , T ]$ , and again, when the range space H is clear from the context, we will omit H; for example, $L _ { \mathbb { F } } ^ { p } ( \Omega ; C [ t , T ] )$ ), and so on. 

For each $t \in [ 0 , T ] , \mu , \theta > 0 , q \geq 1$ , we also introduce the following spaces of processes: 

$$
\begin{array}{l} \mathcal {E} _ {\mathcal {F} _ {t}} ^ {\mu , \theta} (\Omega ; \mathbb {R} ^ {n}) = \Big \{\xi \in L _ {\mathcal {F} _ {t}} ^ {1} (\Omega ; \mathbb {R} ^ {n})   \big |   \mathbb {E} \big [ \exp \big (\mu | \xi | ^ {\theta} \big) \big ] <   \infty \Big \}, \\ \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; L ^ {q} (t, T; \mathbb {R} ^ {n})) = \Big \{\varphi (\cdot) \in L _ {\mathcal {F} _ {T}} ^ {q} (t, T; \mathbb {R} ^ {n})   \big |   \varphi (\cdot) \text {is} \mathcal {B} [ t, T ] \otimes \mathcal {F} _ {T} \text {-measurable}, \\ \qquad \qquad \qquad \qquad \qquad \qquad \left(\int_ {t} ^ {T} | \varphi (s) | ^ {q} d s\right) ^ {\frac {1}{q}} \in \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; \mathbb {R}) \Big \}, \\ \mathcal {E} _ {\mathbb {F}} ^ {\mu , \theta} (\Omega ; L ^ {q} (t, T; \mathbb {R} ^ {n})) = \Big \{\varphi (\cdot) \in \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; L ^ {q} (t, T; \mathbb {R} ^ {n}))   \big |   \varphi (\cdot) \text {is} \mathbb {F} \text {-progressively measurable} \Big \}. \end{array}
$$

The spaces $\mathcal { E } _ { \mathcal { F } _ { T } } ^ { \mu , \theta } ( \Omega ; L ^ { \infty } ( t , T ; \mathbb { R } ^ { n } ) )$ and $\mathcal { E } _ { \mathbb { F } } ^ { \mu , \theta } ( \Omega ; L ^ { \infty } ( t , T ; \mathbb { R } ^ { n } ) )$ can be defined in an obvious way. Further, 

$$
\begin{array}{l} \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n})) = \Big \{\varphi (\cdot) \in \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; L ^ {\infty} (t, T; \mathbb {R} ^ {n})) \big |   \varphi (\cdot) \text {is continuous on} [ t, T ] \Big \}, \\ \mathcal {E} _ {\mathbb {F}} ^ {\mu , \theta} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n})) = \Big \{\varphi (\cdot) \in \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \theta} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n})) \big |   \varphi (\cdot) \text {is F - progressively measurable} \Big \}. \end{array}
$$

Note that for each $t \in [ 0 , T ]$ 

$$
L _ {\mathcal {F} _ {t}} ^ {\infty} (\Omega ; \mathbb {R} ^ {n}) \subsetneq \mathcal {E} _ {\mathcal {F} _ {t}} ^ {\mu , \theta} (\Omega ; \mathbb {R} ^ {n}) \subsetneq \bigcap_ {p \geqslant 1} L _ {\mathcal {F} _ {t}} ^ {p} (\Omega ; \mathbb {R} ^ {n}), \quad \forall \mu , \theta > 0,\tag{2.2}
$$

and $\mathcal { E } _ { \mathcal { F } _ { t } } ^ { \mu , \theta } ( \Omega ; \mathbb { R } ^ { n } )$ is decreasing in $\mu$ and $\theta _ { ; }$ , respectively. Similar inclusions and monotonicity also F <sub>hold for the other spaces defined above with parameters</sub> $\mu$ and $\theta .$ 

Next, for each $t \in [ 0 , T )$ , denote 

$$
\Delta^ {*} [ t, T ] = \left\{(r, s) \in [ t, T ] ^ {2} \mid 0 \leqslant t \leqslant r <   s \leqslant T \right\}.
$$

For $p , q \in [ 1 , + \infty )$ , we introduce the following space for $Z ( \cdot , \cdot )$ 

$$
\begin{array}{l} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {q} (\Delta^ {*} [ t, T ]; \mathbb {R} ^ {n})) \\ = \Big \{\zeta : \Delta^ {*} [ t, T ] \times \Omega \to \mathbb {R} ^ {n} \big |   \forall r \in [ t, T ],   \zeta (r, \cdot) \in L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {q} (r, T; \mathbb {R} ^ {n})), \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \mathbb {E} \int_ {t} ^ {T} \left(\int_ {r} ^ {T} | \zeta (r, s) | ^ {q} d s\right) ^ {\frac {p}{q}} d r <   \infty \Big \}. \end{array}
$$

Also, we let 

$$
\begin{array}{l} L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {q} (\cdot , T; \mathbb {R} ^ {n}))) \\ = \Big \{\varphi : \Delta^ {*} [ 0, T ] \times \Omega \to \mathbb {R} ^ {n} \big |   \forall t \in [ 0, T ],   \varphi (t, \cdot) \in L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {q} (t, T; \mathbb {R} ^ {n})), \\ \underset {t \in [ 0, T ]} {\text { esssup }} \mathbb {E} \Big (\int_ {t} ^ {T} | \varphi (t, s) | ^ {q} d s \Big) ^ {\frac {p}{q}} <   \infty \Big \}. \end{array}
$$

The case that $p$ and/or $q$ is equal to $\infty$ can be defined in an obvious way. Further, for each $t \in [ 0 , T ]$ , denote by $\mathcal { T } [ t , T ]$ the set of all F-stopping times τ valued in [t, T]. A uniformly integrable F-martingale $M = \{ M ( t ) : 0 \leqslant t \leqslant T \}$ with $M _ { 0 } = 0$ is called a BMO martingale on [0, T] if 

$$
\| M (\cdot) \| _ {\mathrm{BMO} [ 0, T ]} ^ {2} \triangleq \sup _ {\tau \in \mathcal {T} [ 0, T ]} \left\| \mathbb {E} _ {\tau} \big [ | M (T) - M (\tau) | ^ {2} \big ] \right\| _ {\infty} <   \infty .
$$

It is known (see [29]) that for any given $K > 0 ,$ , there are constants $c _ { 1 } , c _ { 2 } > 0$ depending only on K such that for any BMO martingale $N ( \cdot )$ with 

$$
\left\| N (\cdot) \right\| _ {\mathrm{BMO} _ {\mathbb {P}} [ 0, T ]} \leqslant K,
$$

by setting 

$$
\begin{array}{l} d \widetilde {\mathbb {P}} \stackrel {{\triangle}} {{=}} \exp \Big \{\int_ {0} ^ {T} N (t) d W (t) - \frac {1}{2} \int_ {0} ^ {T} | N (t) | ^ {2} d t \Big \} d \mathbb {P}, \\ \widetilde {M} (\cdot) \stackrel {{\triangle}} {{=}} M (\cdot) - \langle M, N \rangle (\cdot), \end{array}
$$

one has that $\widetilde M ( \cdot )$ is a BMO martingale under $\widetilde { \mathbb { P } }$ , and 

$$
c _ {1} \left\| M (\cdot) \right\| _ {\mathrm{BMO} _ {\mathbb {P}} [ 0, T ]} \leqslant \left\| \widetilde {M} (\cdot) \right\| _ {\mathrm{BMO} _ {\widetilde {\mathbb {P}}} [ 0, T ]} \leqslant c _ {2} \left\| M (\cdot) \right\| _ {\mathrm{BMO} _ {\mathbb {P}} [ 0, T ]}.\tag{2.3}
$$

This means that the BMO norm of the BMO martingale $M ( \cdot )$ under $\mathbb { P }$ is equivalent to that of BMO martingale $\widetilde M ( \cdot )$ under $\widetilde { \mathbb { P } }$ . We now introduce 

$$
\begin{array}{l} \overline {{\mathrm{BMO}}} ([ t, T ]; \mathbb {R} ^ {n}) \\ \triangleq \Big \{\varphi : [ t, T ] \times \Omega \to \mathbb {R} ^ {n} \mid \varphi (\cdot) \text {is} \mathbb {F} \text {-progressively measurable and} \\ \Big \| \varphi (\cdot) \Big \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} = \sup _ {\tau \in \mathcal {T} [ t, T ]} \Big \| \mathbb {E} _ {\tau} \Big [ \int_ {\tau} ^ {T} | \varphi (s) | ^ {2} d s \Big ] \Big \| _ {\infty} <   \infty \Big \}, \end{array}
$$

and 

$$
\begin{array}{c} \overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ]; \mathbb {R} ^ {n}) \\ \triangleq \Big \{\varphi : \Delta^ {*} [ 0, T ] \times \Omega \to \mathbb {R} ^ {n} \big |   \varphi (t, \cdot) \text {is} \mathbb {F} \text {-progressively measurable on} [ t, T ], \text {a.s.} t \in [ 0, T ] \\ \Big \| \varphi (\cdot , \cdot) \Big \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} ^ {2} = \underset {t \in [ 0, T ]} {\operatorname{esssup}} \Big \| \varphi (t, \cdot) \Big \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} <   \infty \Big \}. \end{array}
$$

Clearly, for any element $\overline { { \mathbf { B M O } } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ , the corresponding stochastic integral (w.r.t. W(·)) constitute a BMO martingale aforementioned. In addition, 

$$
\overline {{\mathrm{BMO}}} ([ t, T ]; \mathbb {R} ^ {n}) \supseteq L _ {\mathbb {F}} ^ {\infty} (\Omega ; L ^ {2} (t, T; \mathbb {R} ^ {n})).\tag{2.4}
$$

On the other hand, for good enough process $\varphi ( \cdot , \cdot )$ , we have 

$$
\begin{array}{l} \| \varphi \| _ {L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {2} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n})))} ^ {2} = \underset {t \in [ 0, T ]} {\text { esssup }} \mathbb {E} \int_ {t} ^ {T} | \varphi (t, s) | ^ {2} d s = \underset {t \in [ 0, T ]} {\text { esssup }} \mathbb {E} \Big [ \mathbb {E} _ {t} \Big (\int_ {t} ^ {T} | \varphi (t, s) | ^ {2} d s \Big) \Big ] \\ \leqslant \underset {t \in [ 0, T ]} {\text { esssup }} \Big \| \mathbb {E} _ {t} \Big [ \int_ {t} ^ {T} | \varphi (t, s) | ^ {2} d s \Big ] \Big \| _ {\infty} \leqslant \underset {t \in [ 0, T ]} {\text { esssup }} \underset {\tau \in \mathcal {T} [ t, T ]} {\text { sup }} \Big \| \mathbb {E} _ {\tau} \Big [ \int_ {\tau} ^ {T} | \varphi (t, s) | ^ {2} d s \Big ] \Big \| _ {\infty} \\ = \| \varphi (\cdot , \cdot) \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} ^ {2}. \end{array}\tag{2.5}
$$

Hence, 

$$
\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ]; \mathbb {R} ^ {n}) \subseteq L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {2} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n}))).\tag{2.6}
$$

At the moment, it is not clear if the equalities in (2.4) and (2.6) hold. They will again be related to the question we faced for (2.1) with $p = \infty$ . Fortunately it is irrelevant whether there are such equalities. 

In what follows, for simplicity of the presentation, we will misuse the same notation for different range spaces which can be easily identified from the contexts 

Definition 2.1. A pair $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { 1 } ( 0 , T ; \mathbb { R } ^ { n } ) \times L _ { \mathbb { F } } ^ { 2 } ( \Omega ; L ^ { 2 } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } ) )$ ) is called an adapted solution of BSVIE (1.1) if the equation is satisfied in the usual Itô’s sense. 

Note that although in the above definition, we only require $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ to be in a very large space, in our main results, under proper conditions, our adapted solutions will have much better regularity/integrability. 

Finally, throughout the whole paper, for each $i = 1 , \cdots , n$ , we always let $\Pi ^ { i }$ and $\Pi ^ { \cdots ; i }$ represent the i-th component/row of vector/matrix Π and $\Pi ^ { \cdots }$ , respectively, without a special illustration. 

## 2.2. Resultsfor BSDEs revisited

In this subsection, we recall some relevant results for BSDEs. Consider the following BSDE of integral form (which could be one-dimensional or multi-dimensional): 

$$
Y (t) = \xi + \int_ {t} ^ {T} f (s, Y (s), Z (s)) d s - \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ].\tag{2.7}
$$

We look at the following classes of problems. 

(i) Quadratic BSDEs with bounded terminal terms. 

The main feature of such a BSDE is that $z \mapsto f ( t , y , z )$ has a quadratic growth. Because of this, such an equation is called a quadratic BSDE (QBSDE, for short). We introduce the following hypothesis. 

(H2.1) The map $f : [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \times \Omega \to \mathbb { R } ^ { n }$ is measurable such that $t \mapsto f ( t , y , z )$ is F - progressively measurable, for all $( y , z ) \in \mathbb { R } ^ { n } \times \mathbb { R } ^ { n }$ . There exists a non-negative valued process $\alpha ( \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } ) )$ , a continuous, monotone increasing function $\phi : [ 0 , \infty )  [ 0 , \infty )$ with $\phi ( 0 ) = 0$ , and constants $\beta , \lambda , \bar { \lambda } \geqslant 0 , \gamma \geqslant \bar { \gamma } > 0 , \delta \in ( 0 , 1 )$ such that 

$$
\left\{ \begin{array}{l} | f ^ {i} (t, y, z) | \leqslant \alpha (t) + \phi (| y |) + \bar {\lambda} \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + \frac {\gamma}{2} | z ^ {i} | ^ {2}, \\ \operatorname{sgn} \left(y ^ {i}\right) f ^ {i} (t, y, z) \leqslant \alpha (t) + \beta | y | + \lambda \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + \frac {\gamma}{2} | z ^ {i} | ^ {2}, \\ \qquad \qquad \qquad \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}, \quad 1 \leqslant i \leqslant n, \end{array} \right.\tag{2.8}
$$

and either 

$$
\begin{array}{c} - \alpha (t) - \beta | y | - \lambda \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + \frac {\bar {\gamma}}{2} | z ^ {i} | ^ {2} \leqslant f ^ {i} (t, y, z), \\ \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}, \quad 1 \leqslant i \leqslant n, \end{array}\tag{2.9}
$$

or 

$$
\begin{array}{c} \alpha (t) + \beta | y | + \lambda \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} - \frac {\bar {\gamma}}{2} | z ^ {i} | ^ {2} \geqslant f ^ {i} (t, y, z), \\ \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}, \quad 1 \leqslant i \leqslant n. \end{array}\tag{2.10}
$$

Further, it holds that 

$$
\begin{array}{c} | f ^ {i} (t, y, z) - f ^ {i} (t, \bar {y}, \bar {z}) | \\ \leqslant \phi (| y | \vee | \bar {y} |) \Big [ \big (1 + | z | + | \bar {z} | \big) \big (| y - \bar {y} | + | z ^ {i} - \bar {z} ^ {i} | \big) + \big (1 + | z | ^ {\delta} + | \bar {z} | ^ {\delta} \big) \sum_ {j \neq i} | z ^ {j} - \bar {z} ^ {j} | \Big ], \\ \forall t \in [ 0, T ], y, \bar {y}, z, \bar {z} \in \mathbb {R} ^ {n}, i = 1, 2, \dots , n. \end{array}\tag{2.11}
$$

Note that in the whole paper, we use the notation sgn $( x ) : = I _ { ( x > 0 ) } - I _ { ( x \leqslant 0 ) }$ . Condition (2.9)--(2.10) are referred to as the diagonally strictly quadratic condition for the generator f in z. This condition excludes the case that $z ^ { i } \mapsto f ^ { i } ( t , y , z )$ is of linear growth. The following is Theorems 2.4-2.5 of Fan–Hu--Tang [16] which gives the existence and uniqueness of adapted solutions to QBSDEs with bounded terminal terms. 

Proposition 2.2. Let (H2.1) hold. Then for any $\xi \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; \mathbb { R } ^ { n } )$ ), BSDE (2.7) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ 0 , T ] ; \mathbb { R } ^ { n } ) ) \times \mathbf { \bar { B } } \mathbf { M } \mathbf { O } ( [ 0 , T ] ; \mathbb { R } ^ { n } )$ . Moreover, ifthe constant $\lambda$ in (2.8) vanishes, then the diagonally strictly quadratic condition (2.9)--(2.10) can be eliminated in the above conclusion. 

It is very natural to ask what happens if the terminal state is unbounded for QBSDEs. This leads to the second situation as follows. 

(ii) QBSDEs with unbounded terminal terms. 

For such a situation, to get a positive result, the following hypothesis has been assumed in the literature. 

(H2.2) Let the measurability condition in (H2.1) hold for $f : [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \times \Omega \to$ $\mathbb { R } ^ { n }$ . For each $i = 1 , 2 , \cdots , n , \ f ^ { i }$ only depends on $( t , y , z ^ { i } , \omega )$ (independent of $z ^ { j } , \ j \neq$ $i )$ and $z ^ { i } \mapsto f ^ { i } ( t , y , z ^ { i } )$ is convex for all $( t , y ) \in [ 0 , T ] \times \mathbb { R } ^ { n }$ . There exists some $\alpha ( \cdot ) \in$ $\bigcap _ { \mathbf { x } } \mathcal { E } _ { \mathbb { F } } ^ { \mu , 1 } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } ) )$ ) and constants $\beta , \gamma > 0$ , such that μ⩾1 

$$
\left| f ^ {i} (t, y, z ^ {i}) \right| \leqslant \alpha (t) + \beta | y | + \frac {\gamma}{2} \left| z ^ {i} \right| ^ {2}, \quad \forall (t, y, z ^ {i}) \in [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R}\tag{2.12}
$$

and 

$$
| f (t, y, z) - f (t, \bar {y}, z) | \leqslant \beta | y - \bar {y} |, \quad \forall t \in [ 0, T ], y, \bar {y}, z \in \mathbb {R} ^ {n}.\tag{2.13}
$$

The following is Theorem 2.9 of Fan–Hu--Tang [16]. 

Proposition 2.3. Let (H2.2) hold. Then, for any $\xi \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathcal { F } _ { T } } ^ { \mu , 1 } ( \Omega ; \mathbb { R } ^ { n } )$ , BSDE (2.7) admits a unique adapted solution 

$$
(Y (\cdot), Z (\cdot)) \in \left[ \bigcap_ {\mu \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {\mu , 1} (\Omega ; C (0, T ]; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (0, T; \mathbb {R} ^ {n})) \right].
$$

By (2.2), we see that the terminal term in the above could be unbounded. However, the conditions assumed for the generator $f$ in (H2.2) is much stronger than that assumed in (H2.1), especially $f ^ { i }$ has to be independent of $z ^ { j } , j \neq i$ , although the condition on $\alpha ( \cdot )$ in (H2.2) is a little weaker. Also, due to the assumption that $z \mapsto f ( t , y , z )$ is diagonally dependent, the diagonally strictly quadratic growth condition (which is used to take care the sub-quadratic growth of off-diagonal component) is not necessary. 

Next, if $z \mapsto f ( t , y , z )$ is growing superlinearly but subquadratically, and diagonally dependent, then Proposition 2.3 should still be true. It is expected that we might be able to relax the condition on the terminal term. This will lead to the third situation. 

(iii) Sub-quadratic BSDEs with unbounded terminal term. 

For such a situation, there were only some results for one-dimensional BSDEs, under the following hypothesis: 

(H2.3) Let the measurability condition in (H2.1) hold for $f : [ 0 , T ] \times \mathbb { R } \times \mathbb { R } \times \Omega $ R. There exist some constants $\delta \in ( 0 , 1 ) , \beta \geqslant 0 , \gamma > 0$ , and $\alpha ( \cdot ) \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } ) )$ such that 

$$
| f (t, y, z) | \leqslant \alpha (t) + \beta | y | + \gamma | z | ^ {1 + \delta}, \quad \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R}.\tag{2.14}
$$

Moreover, $( y , z ) \mapsto f ( t , y , z )$ is convex for all $t \in [ 0 , T ]$ 

The following is from Theorem 3.9 in Fan-Hu [14]. 

Proposition 2.4. Let (H2.3) hold. Then for any $\xi \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathcal { F } _ { T } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; \mathbb { R } )$ , BSDE (2.7) admits a unique adapted solution 

$$
(Y (\cdot), Z (\cdot)) \in \left[ \bigcap_ {\mu \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {\mu , \frac {2 \delta}{1 + \delta}} (\Omega ; C ([ 0, T ]; \mathbb {R})) \right] \times \left[ \bigcap_ {p \geqslant 1} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (0, T; \mathbb {R})) \right].
$$

Since for $\delta \in ( 0 , 1 )$ , one has $\begin{array} { r } { \frac { 2 \delta } { 1 + \delta } < 1 } \end{array}$ . Consequently, 

$$
\mathcal {E} _ {\mathbb {F}} ^ {\mu , 1} (\Omega ; L ^ {1} (0, T; \mathbb {R})) \subseteq \mathcal {E} _ {\mathbb {F}} ^ {\mu , \frac {2 \delta}{1 + \delta}} (\Omega ; L ^ {1} (0, T; \mathbb {R})).
$$

This implies that the condition on $\alpha ( \cdot )$ assumed in (H2.3) is weaker than that in (H2.2). Also, 

$$
\mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , 1} (\Omega ; \mathbb {R}) \subseteq \mathcal {E} _ {\mathcal {F} _ {T}} ^ {\mu , \frac {2 \delta}{1 + \delta}} (\Omega ; \mathbb {R}).
$$

Hence, the condition assumed for $\xi$ in Proposition 2.4 is weaker than that in Proposition 2.3. The trade-off is that Proposition 2.4 is only for one-dimensional BSDEs 

Furthermore, we note that for one-dimensional BSDEs with the dependence of the generator on $Z$ being no more than quadratic, in Fan-Hu-Tang [15] and Fan-Hu [14], the authors also proved a general existence and uniqueness result under the following hypothesis: 

(H2.4) Let the measurability condition in (H2.1) hold for $f : [ 0 , T ] \times \mathbb { R } \times \mathbb { R } \times \Omega $ R. There exist some constants $\beta \geqslant 0 , \gamma > 0 , \delta \in ( 0 , 1 ]$ , and $\alpha ( \cdot ) \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } ) )$ such that 

$$
| f (t, y, z) | \leqslant \alpha (t) + \beta | y | + \gamma | z | ^ {1 + \delta}, \quad \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R},\tag{2.15}
$$

$$
| f (t, y, z) - f (t, \bar {y}, z) | \leqslant \beta | y - \bar {y} |, \quad \forall (t, y, \bar {y}, z) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R} \times \mathbb {R}\tag{2.16}
$$

and 

$$
\begin{array}{c} f (t, y, (1 - \theta) z + \theta \bar {z}) - \theta f (t, y, \bar {z}) \leqslant (1 - \theta) \big (\alpha (t) + \beta | y | + \gamma | z | ^ {1 + \delta} \big), \\ \forall (t, y, z, \bar {z}) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R} \times \mathbb {R},   \theta \in (0, 1). \end{array}\tag{2.17}
$$

Moreover, $z \mapsto f ( t , y , z )$ is continuous for all $( t , y ) \in [ 0 , T ] \times \mathbb { R }$ 

Observe that if (2.16) and (2.17) hold, then for each $( t , y _ { 1 } , y _ { 2 } , z _ { 1 } , z _ { 2 } ) \in [ 0 , T ] \times \mathbb { R } \times \mathbb { R } \times \mathbb { R } \times \times$ R and each $\theta \in ( 0 , 1 )$ , we have 

$$
\begin{array}{l} f (t, y _ {1}, z _ {1}) - \theta f g (t, y _ {2}, z _ {2}) \\ \leqslant | f (t, y _ {1}, z _ {1}) - f (t, y _ {2}, z _ {1}) | + f (t, y _ {2}, (1 - \theta) \hat {z} _ {\theta} + \theta z _ {2}) - \theta f (t, y _ {2}, z _ {2}) \\ \leqslant \beta | y _ {1} - y _ {2} | + (1 - \theta) (\alpha (t) + \beta | y _ {2} | + \gamma | \hat {z} _ {\theta} | ^ {1 + \delta}) \\ \leqslant (1 - \theta) (\beta | \hat {y} _ {\theta} | + \beta | y _ {2} | + \alpha (t) + \beta | y _ {2} | + \gamma | \hat {z} _ {\theta} | ^ {1 + \delta}) \\ = (1 - \theta) (\alpha (t) + 2 \beta | y _ {2} | + \beta | \hat {y} _ {\theta} | + \gamma | \hat {z} _ {\theta} | ^ {1 + \delta}), \end{array}
$$

where 

$$
\hat {y} _ {\theta} \triangleq \frac {y _ {1} - \theta y _ {2}}{1 - \theta} \quad \text { and } \quad \hat {z} _ {\theta} \triangleq \frac {z _ {1} - \theta z _ {2}}{1 - \theta}.
$$

Then, by virtue of (i) of Theorem 5 in Fan-Hu-Tang [15] for the case $\delta = 1$ and Theorem 3.9 in Fan-Hu [14] for the case $\delta \in ( 0 , 1 )$ , the following proposition follows immediately. 

Proposition 2.5. Let (H2.4) hold. Then for any $\xi \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathcal { F } _ { T } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; \mathbb { R } )$ , BSDE (2.7) admits a unique adapted solution 

$$
(Y (\cdot), Z (\cdot)) \in \left[ \bigcap_ {\mu \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {\mu , \frac {2 \delta}{1 + \delta}} (\Omega ; C ([ 0, T ]; \mathbb {R})) \right] \times \left[ \bigcap_ {p \geqslant 1} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (0, T; \mathbb {R})) \right].
$$

Remark 2.6. If the generator $f$ satisfies assumption (H2.4) with (2.17) replaced with 

$$
\begin{array}{r} f (t, y, (1 - \theta) z + \theta \bar {z}) - \theta f (t, y, \bar {z}) \geqslant - (1 - \theta) \big (\alpha (t) + \beta | y | + \gamma | z | ^ {1 + \delta} \big), \\ \forall (t, y, z, \bar {z}) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R} \times \mathbb {R},   \theta \in (0, 1), \end{array}\tag{2.18}
$$

then it is easy to verify that $\bar { f }$ must satisfy assumption (H2.4), where 

$$
\bar {f} (t, y, z) \stackrel {\triangle} {=} - f (t, - y, - z), \quad \forall (t, y, z) \in [ 0, T ] \times \mathbb {R} \times \mathbb {R}.
$$

Consequently, when (2.17) in (H2.4) is replaced with (2.18), the conclusion of Proposition 2.5 still holds. 

Furthermore, it is well known that a convex function with linear growth must be a Lipschitz function. And, it is not hard to check that if $z \mapsto f ( t , y , z )$ is convex for all $( t , y ) \in [ 0 , T ] \times \mathbb { R }$ and (2.15) holds, then (2.17) is also true. Then, (H2.4) is weaker than (H2.3) and (H2.2) in the one-dimensional setting. Hence, Proposition 2.5 generalizes Proposition 2.4 and Proposition 2.3 for the one-dimensional case. 

In addition, in this paper we will show that (2.17) (also (2.18)) can imply the continuity of $g$ with respect to z in (H2.4), see Section 4 for details. 

In what follows, we will substantially extend the above results to BSVIEs, by which we mean that some of the extensions are new even for BSDEs. 

## 2.3. A crucial lemma

We now present a lemma which has played a crucial rule in proving the above results, and i will play some important role below when we discuss the situation of unbounded free terms. 

Lemma 2.7. Suppose that $\xi$ is an ${ \mathcal { F } } _ { T }$ -measurable random variable and randomfield $f : [ 0 , T ] \times$ $\mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \times \Omega \to \mathbb { R } ^ { n }$ is measurable such that for each $( y , z ) \in \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } , t \mapsto f ( t , y , z )$ is $\mathbb { F } .$ progressively measurable. Let $( Y ( \cdot ) , Z ( \cdot ) )$ ) be an adapted solution ofBSDE (2.7) such that $Y ( \cdot ) \in$ $\bigcap _ { \mu \geqslant 1 } \mathcal E _ { \mathbb { F } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; C ( [ 0 , T ] ; \mathbb { R } ^ { n } ) )$ and 

$$
\operatorname{sgn} \left(Y ^ {i} (s)\right) f ^ {i} (s, Y (s), Z (s)) \leqslant \alpha_ {0} (s) + \beta | Z ^ {i} (s) | ^ {1 + \delta}, \quad s \in [ 0, T ], 1 \leqslant i \leqslant n,\tag{2.19}
$$

for some constants $\beta > 0 , \delta \in ( 0 , 1 ]$ , and some map $x _ { 0 } ( \cdot ) \in \bigcap _ { \mu \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { \mu , \frac { 2 \delta } { 1 + \delta } } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } _ { + } ) )$ ). Then there exists a constant $K > 0$ depending only on $( \delta , \beta , T )$ such thatfor each $i = 1 , \cdots , n$ 

$$
e ^ {| Y ^ {i} (t) | ^ {\frac {2 \delta}{1 + \delta}}} + \mathbb {E} _ {t} \left[ \int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \right] \leqslant K \mathbb {E} _ {t} \left[ e ^ {K \left(| \xi^ {i} | + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau\right) ^ {\frac {2 \delta}{1 + \delta}}} \right], t \in [ 0, T ],\tag{2.20}
$$

andfor each $p > 0$ , there exists a constant $K _ { p } > 0$ depending only on $( \delta , \beta , T )$ and $p$ such that for each $i = 1 , \cdots , n$ 

$$
\mathbb {E} \left[ \sup _ {s \in [ t, T ]} e ^ {p | Y ^ {i} (s) | ^ {\frac {2 \delta}{1 + \delta}}} \right] + \mathbb {E} \left[ \left(\int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s\right) ^ {\frac {p}{2}} \right] \leqslant K _ {p} \mathbb {E} \left[ e ^ {K _ {p} \left(| \xi^ {i} | + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau\right) ^ {\frac {2 \delta}{1 + \delta}}} \right], t \in [ 0, T ].\tag{2.21}
$$

Proof. Let $t \in [ 0 , T )$ be fixed, $( Y ( \cdot ) , Z ( \cdot ) )$ be the adapted solution of BSDE (2.7). Let 

$$
\varphi (r, \rho) = e ^ {\mu (r) \rho^ {\theta}}, \qquad (r, \rho) \in [ t, T ] \times [ \rho_ {0}, \infty),
$$

with $\mu ( \cdot ) \geqslant 1 , \mu ^ { \prime } ( r ) > 0 , \rho _ { 0 } > 1$ , and $\theta \in ( 0 , 1 ]$ , all being undetermined. Note that the smaller the $\theta .$ , the smaller the $\varphi ( r , \rho )$ . We calculate 

$$
\varphi_ {r} (r, \rho) = \varphi (r, \rho) \mu^ {\prime} (r) \rho^ {\theta},
$$

$$
\varphi_ {\rho} (r, \rho) = \varphi (r, \rho) \theta \mu (r) \rho^ {\theta - 1},
$$

$$
\begin{array}{c} \varphi_ {\rho \rho} (r, \rho) = \varphi (r, \rho) \Big (\theta^ {2} \mu (r) ^ {2} \rho^ {2 \theta - 2} + \theta (\theta - 1) \mu (r) \rho^ {\theta - 2} \Big) \\ = \varphi (r, \rho) \theta \mu (r) \rho^ {\theta - 2} \Big (\theta \mu (r) \rho^ {\theta} - (1 - \theta) \Big) \\ \geqslant \varphi (r, \rho) \theta \mu (r) \rho^ {\theta - 2} (\theta \rho_ {0} ^ {\theta} - 1) > 0, \end{array}
$$

provided $\rho _ { 0 } > \theta ^ { - \frac { 1 } { \theta } }$ . For such a case, $\rho \mapsto \varphi ( r , \rho )$ is strictly convex on $[ \rho _ { 0 } , \infty )$ . Note that lim $\theta ^ { - { \frac { 1 } { \theta } } } = + \infty$ . Thus, in this approach, when $\theta$ is getting small, $\rho _ { 0 }$ is getting large. For $\theta \downarrow 0$ $i = 1 , \cdots , n$ , define 

$$
\mathcal {Y} ^ {i} (r) = | Y ^ {i} (r) | + k + \int_ {t} ^ {r} \alpha_ {0} (s) d s, r \in [ t, T ],
$$

with $k \geqslant \rho _ { 0 }$ , and let $L ^ { i } ( \cdot )$ denote the local time of $Y ^ { i } ( \cdot )$ at 0. In view of (2.19), applying Itô- Tanaka’s formula to $s \mapsto \varphi ( s , \mathcal { Y } ^ { i } ( s ) )$ ), one has 

$$
\begin{array}{l} d \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) = \Big (\varphi_ {s} \big (s, \mathcal {Y} ^ {i} (s) \big) + \varphi_ {\rho} \big (s, \mathcal {Y} ^ {i} (s) \big) \big (- \operatorname{sgn} \big (Y ^ {i} (s) \big) f ^ {i} (s, Y (s), Z (s)) + \alpha_ {0} (s) \big) \\ \qquad + \frac {1}{2} \varphi_ {\rho \rho} \big (s, \mathcal {Y} ^ {i} (s) \big) | Z ^ {i} (s) | ^ {2} \Big) d s + \varphi_ {\rho} \big (s, \mathcal {Y} ^ {i} (s) \big) d L ^ {i} (s) \\ \qquad + \varphi_ {\rho} \big (s, \mathcal {Y} ^ {i} (s) \big) \operatorname{sgn} \big (Y ^ {i} (s) \big) Z ^ {i} (s) d W (s) \\ \geqslant \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \Big [ \mu^ {\prime} (s) \mathcal {Y} ^ {i} (s) ^ {\theta} - \theta   \mu (s) \mathcal {Y} ^ {i} (s) ^ {\theta - 1}   \beta | Z ^ {i} (s) | ^ {1 + \delta} \\ \qquad + \frac {\theta   \mu (s)}{2} \mathcal {Y} ^ {i} (s) ^ {\theta - 2}   \Big (\theta   \mu (s) \mathcal {Y} ^ {i} (s) ^ {\theta} - (1 - \theta) \Big) | Z ^ {i} (s) | ^ {2} \Big ] d s \\ \qquad + \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \theta   \mu (s) \mathcal {Y} ^ {i} (s) ^ {\theta - 1}   \operatorname{sgn} \big (Y ^ {i} (s) \big) Z ^ {i} (s) d W (s), s \in [ t, T ]. \end{array}
$$

For each $r \in [ t , T ]$ and $m \geqslant 1$ , define the following stopping time: 

$$
\sigma_ {m} ^ {r} \stackrel {\triangle} {=} \inf \left\{s \in [ r, T ] \mid | Y (s) | + \int_ {r} ^ {s} | Z (\tau) | ^ {2} d \tau \geqslant m \right\} \wedge T
$$

with the convention inf $\varnothing = + \infty$ . Then, by integrating on $[ r , \sigma _ { m } ^ { r } ]$ we get that for each $m \geqslant 1$ and $r \in [ t , T ]$ 

$$
\begin{array}{l} \varphi (r, \mathcal {Y} ^ {i} (r)) + X _ {r} ^ {m} \leqslant \varphi (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r})) + \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi (s, \mathcal {Y} ^ {i} (s)) \Big [ - \mu^ {\prime} (s) \mathcal {Y} ^ {i} (s) ^ {\theta} \\ \qquad + \frac {\theta \mu (s)}{2} \mathcal {Y} ^ {i} (s) ^ {\theta - 2} \Big (2 \beta \mathcal {Y} ^ {i} (s) | Z ^ {i} (s) | ^ {1 + \delta} - \theta \mu (s) \mathcal {Y} ^ {i} (s) ^ {\theta} | Z ^ {i} (s) | ^ {2} \\ \qquad + (1 - \theta) | Z ^ {i} (s) | ^ {2} \Big) \Big ] d s, \end{array}\tag{2.22}
$$

where 

$$
X _ {r} ^ {m} \triangleq \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi (s, \mathcal {Y} ^ {i} (s)) \theta \mu (s) \mathcal {Y} ^ {i} (s) ^ {\theta - 1} \operatorname{sgn} (Y ^ {i} (s)) Z ^ {i} (s) d W (s).
$$

We split the rest into two cases. 

Case 1. For $\delta \in ( 0 , 1 )$ , one has 

$$
\begin{array}{l} 2 \beta \mathcal {Y} ^ {i} (s) | Z ^ {i} (s) | ^ {1 + \delta} = 2 \beta \Big (\mathcal {Y} ^ {i} (s) ^ {\theta} | Z ^ {i} (s) | ^ {2} \Big) ^ {\frac {1 + \delta}{2}} \mathcal {Y} ^ {i} (s) ^ {1 - \theta \frac {1 + \delta}{2}} \\ \leqslant \frac {\theta}{2} \mathcal {Y} ^ {i} (s) ^ {\theta} | Z ^ {i} (s) | ^ {2} + K _ {0} \mathcal {Y} ^ {i} (s) ^ {(1 - \theta \frac {1 + \delta}{2}) \frac {2}{1 - \delta}} = \frac {\theta}{2} \mathcal {Y} ^ {i} (s) ^ {\theta} | Z ^ {i} (s) | ^ {2} + K _ {0} \mathcal {Y} ^ {i} (s) ^ {\frac {2 - \theta (1 + \delta)}{1 - \delta}}, s \in [ t, T ]. \end{array}
$$

In the above, $K _ { 0 } > 0$ is an absolute constant, only depending on $\beta , \delta , \theta$ . We now require that 

$$
\frac {2 - \theta (1 + \delta)}{1 - \delta} \leqslant 2,
$$

which is equivalent to $\begin{array} { r } { \theta \geqslant \frac { 2 \delta } { 1 + \delta } } \end{array}$ . Hence, the best possibility is to choose $\begin{array} { r } { \theta = \frac { 2 \delta } { 1 + \delta } } \end{array}$ . Then with such a θ, we have (noting $\mu ( s ) \geqslant 1$ and $\mathcal { V } ^ { i } ( s ) \geqslant k )$ that for each m $\geqslant 1$ and $r \in [ t , T ]$ 

$$
\begin{array}{l} \varphi (r, \mathcal {Y} ^ {i} (r)) + X _ {r} ^ {m} \leqslant \varphi \big (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r}) \big) + \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \mathcal {Y} ^ {i} (s) ^ {\theta} \Big [ - \Big (\mu^ {\prime} (s) - \frac {\theta K _ {0}}{2} \mu (s) \Big) \\ \qquad \qquad - \frac {\theta \mu (s)}{2} \Big (\frac {\theta}{2} \mathcal {Y} ^ {i} (s) ^ {\theta} - (1 - \theta) \Big) | Z ^ {i} (s) | ^ {2} \Big) \Big ] d s \\ \leqslant \varphi \big (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r}) \big) + \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \mathcal {Y} ^ {i} (s) ^ {{\theta}} \Big [ - \Big (\mu^ {\prime} (s) - \frac {\theta K _ {0}}{2} \mu (s) \Big) \Big) \\ \qquad \qquad - \frac {\theta \mu (s)}{2} \Big (\frac {\theta}{2} k ^ {\theta} - 1 \Big) | Z ^ {i} (s) | ^ {2} \Big) \Big ] d s. \end{array}
$$

Now, we choose $k \geqslant 1 + \theta ^ { - { \frac { 1 } { \theta } } }$ and $\mu ( \cdot ) \geqslant 1$ so that 

(2.23) 

$$
\frac {\theta}{2} \left(\frac {\theta}{2} k ^ {\theta} - 1\right) \geqslant 1, \quad \mu^ {\prime} (s) \geqslant \frac {\theta K _ {0}}{2} \mu (s), \quad s \in [ t, T ].\tag{2.24}
$$

Then, for each $m \geqslant 1$ and $r \in [ t , T ]$ , in view of $\mathbb { E } _ { r } [ X _ { r } ^ { m } ] = 0$ , by taking conditional expectation with respect to $\mathcal { F } _ { r }$ in (2.23) we can obtain that 

$$
\varphi (r, \mathcal {Y} ^ {i} (r)) + \mathbb {E} _ {r} \left[ \int_ {r} ^ {\sigma_ {m} ^ {r}} | Z ^ {i} (s) | ^ {2} d s \right] \leqslant \mathbb {E} _ {r} \left[ \varphi \left(\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r})\right) \right],\tag{2.25}
$$

with k depending on δ. By Fatou’s lemma and Lebesgue’s dominated convergence theorem, as well as the integrability of $Y ( \cdot )$ and $\alpha _ { 0 } ( \cdot )$ , sending m to infinity in (2.24) yields the following 

$$
\begin{array}{l} e ^ {\mu (r) \big (| Y ^ {i} (r) | + k + \int_ {t} ^ {r} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} + \mathbb {E} _ {r} \Big [ \int_ {r} ^ {T} | Z ^ {i} (s) | ^ {2} d s \Big ] \\ \leqslant \mathbb {E} _ {r} \Big [ e ^ {\mu (T) \big (| \xi^ {i} | + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ], r \in [ t, T ], \end{array}
$$

which is just the following resul 

$$
e ^ {\mu (t) \left(| Y ^ {i} (t) | + k\right) ^ {\frac {2 \delta}{1 + \delta}}} + \mathbb {E} _ {t} \left[ \int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \right] \leqslant \mathbb {E} _ {t} \left[ e ^ {\mu (T) \left(| \xi^ {i} | + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau\right) ^ {\frac {2 \delta}{1 + \delta}}} \right]\tag{2.26}
$$

for the case $\delta \in ( 0 , 1 )$ when $r = t$ . Furthermore, it follows from Doob’s martingale inequality that for each $p > 1$ 

$$
\begin{array}{c} \mathbb {E} \Big [ \sup _ {r \in [ t, T ]} e ^ {p \mu (r) \big (| Y ^ {i} (r) | + k + \int_ {t} ^ {r} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ] \leqslant \mathbb {E} \Big [ \sup _ {r \in [ t, T ]} \Big \{\mathbb {E} _ {r} \Big [ e ^ {\mu (T) \big (| \xi^ {i} | + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ] \Big \} ^ {p} \Big ] \\ \leqslant \big (\frac {p}{p - 1} \big) ^ {p} \mathbb {E} \Big [ e ^ {p \mu (T) \big (| \xi^ {i} | + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ]. \end{array}\tag{2.27}
$$

On the other hand, by (2.23) and (2.24) we can deduce that for each $m \geqslant 1$ and $p > 1$ 

$$
\mathbb {E} \left[ \left(\int_ {r} ^ {\sigma_ {m} ^ {r}} | Z ^ {i} (s) | ^ {2} d s\right) ^ {\frac {p}{2}} \right] \leqslant 2 ^ {p - 1} \left\{\mathbb {E} \left[ \left(\varphi \left(\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r})\right)\right) ^ {\frac {p}{2}} \right] + \mathbb {E} \left[ | X _ {r} ^ {m} | ^ {\frac {p}{2}} \right] \right\}, r \in [ t, T ].
$$

By virtue of $\mathbf { B D G } ^ { \prime } \mathbf { s }$ inequality, the definition of $X _ { r } ^ { m }$ and Hölder’s inequality and in view of $\mathcal { V } ^ { i } ( s ) \geqslant k \geqslant 1$ and $\theta \in ( 0 , 1 )$ , observe that 

$$
\begin{array}{l} 2 ^ {p - 1} \mathbb {E} \Big [ | X _ {r} ^ {m} | ^ {\frac {p}{2}} \Big ] \\ \leqslant 2 ^ {p - 1} (\mu (T)) ^ {\frac {p}{2}} \mathbb {E} \Big [ \Big (\int_ {r} ^ {\sigma_ {m} ^ {r}} \big [ \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big ] ^ {2} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{4}} \Big ] \\ \leqslant 2 ^ {p - 1} (\mu (T)) ^ {\frac {p}{2}} \mathbb {E} \Big [ \sup _ {s \in [ r, \sigma_ {m} ^ {r} ]} \big [ \big (\varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big) ^ {\frac {p}{2}} \big ] \Big (\int_ {r} ^ {\sigma_ {m} ^ {r}} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{4}} \Big ] \\ \leqslant 2 ^ {2 p - 3} (\mu (T)) ^ {p} \mathbb {E} \Big [ \sup _ {s \in [ r, \sigma_ {m} ^ {r} ]} \big (\varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big) ^ {p} \Big ] + \frac {1}{2} \mathbb {E} \Big [ \Big (\int_ {r} ^ {\sigma_ {m} ^ {r}} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ], r \in [ t, T ]. \end{array}
$$

We have 

$$
\begin{array}{l} \mathbb {E} \Big [ \Big (\int_ {r} ^ {\sigma_ {m} ^ {r}} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant 2 ^ {p} \mathbb {E} \Big [ \big (\varphi \big (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r}) \big) \big) ^ {\frac {p}{2}} \Big ] + 2 ^ {2 p - 2} (\mu (T)) ^ {p} \mathbb {E} \Big [ \sup _ {s \in [ r, \sigma_ {m} ^ {r} ]} \big (\varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big) ^ {p} \Big ] \\ \leqslant (8 \mu (T)) ^ {p} \mathbb {E} \Big [ \sup _ {s \in [ r, \sigma_ {m} ^ {r} ]} \big (\varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big) ^ {p} \Big ], \qquad r \in [ t, T ], \end{array}
$$

and then (letting $m \to \infty$ and $r = t )$ 

$$
\begin{array}{c} \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \leqslant (8 \mu (T)) ^ {p} \mathbb {E} \Big [ \sup _ {s \in [ t, T ]} \big (\varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \big) ^ {p} \Big ] \\ = (8 \mu (T)) ^ {p} \mathbb {E} \Big [ \sup _ {r \in [ t, T ]} e ^ {p \mu (r) \big (| Y ^ {i} (r) | + k + \int_ {t} ^ {r} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ]. \end{array}\tag{2.28}
$$

Combining (2.27) and (2.28) yields 

$$
\begin{array}{l} \mathbb {E} \Big [ \sup _ {s \in [ t, T ]} e ^ {p \mu (s) \big (| Y ^ {i} (s) | + k + \int_ {t} ^ {s} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ] + \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant \big (\frac {p}{p - 1} \big) ^ {p} \big ((8 \mu (T)) ^ {p} + 1 \big) \mathbb {E} \Big [ e ^ {p \mu (T) \big (| \xi^ {i} | + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau \big) ^ {\frac {2 \delta}{1 + \delta}}} \Big ], \forall p > 1, \end{array}\tag{2.29}
$$

for the case $\delta \in ( 0 , 1 )$ . Finally, (2.20) and (2.21) follow from (2.26) and (2.29) as well for the case of $\delta \in ( 0 , 1 )$ 

Case 2. For $\delta = 1$ , we have that $\begin{array} { r } { \theta = \frac { 2 \delta } { 1 + \delta } = 1 } \end{array}$ , and it follows from (2.22) that for each $m \geqslant 1$ and $r \in [ t , T ]$ 

$$
\begin{array}{l} \varphi (r, \mathcal {Y} ^ {i} (r)) + X _ {r} ^ {m} \leqslant \varphi \big (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r}) \big) + \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \Big [ - \mathcal {Y} ^ {i} (s) \mu^ {\prime} (s) \\ \qquad + \frac {\mu (s)}{2} \mathcal {Y} ^ {i} (s) ^ {- 1} \Big (2 \beta \mathcal {Y} ^ {i} (s) | Z ^ {i} (s) | ^ {2} - \mu (s) \mathcal {Y} ^ {i} (s) | Z ^ {i} (s) | ^ {2} \Big) \Big ] d s \\ = \varphi \big (\sigma_ {m} ^ {r}, \mathcal {Y} ^ {i} (\sigma_ {m} ^ {r}) \big) + \int_ {r} ^ {\sigma_ {m} ^ {r}} \varphi \big (s, \mathcal {Y} ^ {i} (s) \big) \Big [ - \mathcal {Y} ^ {i} (s) \mu ' (s) + \frac {\mu (s)}{2} \big (2 \beta - \mu (s) \big) | Z ^ {i} (s) | ^ {2} \Big ] d s. \end{array}\tag{2.30}
$$

Hence, by choosing 

$$
\mu^ {\prime} (s) > 0, \quad \frac {\mu (s)}{2} (\mu (s) - 2 \beta) \geqslant 1, \quad s \in [ 0, T ],
$$

and taking conditional expectation with respect to $\mathcal { F } _ { r }$ in (2.30) we get (2.25) for the case $\delta = 1$ and sending m to infinity and letting $r = t$ yields (2.26) for the case $\delta = 1$ . Then, a similar argument to that from (2.27) to (2.28) yields (2.29) for the case $\delta = 1$ . Finally, (2.20) and (2.21) follow from (2.26) and (2.29) as well for the case of $\delta = 1 . \quad \sqcup$ 

Remark 2.8. The following assertion can be obtained by a similar proof to above. Let the assumptions in Lemma 2.7 hold with (2.19) replaced by 

$$
I _ {(Y ^ {i} (s) > 0)} f ^ {i} (s, Y (s), Z (s)) \leqslant \alpha_ {0} (s) + \beta | Z ^ {i} (s) | ^ {1 + \delta}, \quad \text { a.s. }.
$$

Then there exist a $k \geqslant 1$ and a differentiable function $\mu : [ 0 , T ] \to [ 1 , \infty )$ such that for each $i = 1 , \cdots , n$ , and $t \in [ 0 , T ]$ 

$$
e ^ {\mu (t) \left((Y ^ {i} (t)) ^ {+} + k\right) ^ {\frac {2 \delta}{1 + \delta}}} + \mathbb {E} _ {t} \left[ \int_ {t} ^ {T} I _ {(Y ^ {i} (s) > 0)} | Z ^ {i} (s) | ^ {2} d s \right] \leqslant \mathbb {E} _ {t} \left[ e ^ {\mu (T) \left((\xi^ {i}) ^ {+} + k + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau\right) ^ {\frac {2 \delta}{1 + \delta}}} \right].
$$

Consequently, there exists a constant $K > 0$ depending only on $( \delta , \beta , T )$ such that for each $i = 1 , \cdots , n$ 

$$
e ^ {[ (Y ^ {i} (t)) ^ {+} ] ^ {\frac {2 \delta}{1 + \delta}}} + \mathbb {E} _ {t} \left[ \int_ {t} ^ {T} I _ {(Y ^ {i} (s) > 0)} | Z ^ {i} (s) | ^ {2} d s \right] \leqslant K \mathbb {E} _ {t} \left[ e ^ {K ((\xi^ {i}) ^ {+} + \int_ {t} ^ {T} \alpha_ {0} (\tau) d \tau) ^ {\frac {2 \delta}{1 + \delta}}} \right], t \in [ 0, T ].
$$

## 3. BSVIEs with bounded free terms

For convenience, we rewrite BSVIE (1.1) here 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, Y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), \quad t \in [ 0, T ].\tag{3.1}
$$

In this section, we consider the case of coupled multi-dimensional BSVIEs with bounded free terms. In what follows, we use $K > 0$ to represent a generic constant which could be different from line to line. 

## 3.1. Diagonally strictly quadratic case

Let us begin with the following hypothesis on the generator $g$ of BSVIE (3.1) which is com parable with (H2.1) for BSDEs. 

(H3.1) Map $g : \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \times \Omega  \mathbb { R } ^ { n }$ is measurable so that $s \mapsto g ( t , s , y , z )$ is F-progressively measurable on $[ t , T ]$ for each $( t , y , z ) \in [ 0 , T ) \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n }$ . There exist a nonnegative valued process $\alpha ( \cdot , \cdot ) \in L ^ { \infty } ( 0 , T ; L _ { \mathbb { F } } ^ { \infty } ( \Omega ; L ^ { 1 } ( \cdot , T ; \mathbb { R } ) ) )$ , a continuous, monotone increasing function $\phi : [ 0 , \infty )  [ 0 , \infty )$ with $\phi \bar { ( 0 ) } = 0$ , and constants $\beta \geqslant \gamma > 0 , \delta \in [ 0 , 1 )$ ) such that 

$$
\begin{array}{c} - \alpha (t, s) - \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} \Big) + \gamma | z ^ {i} | ^ {2} \leqslant g ^ {i} (t, s, y, z) \\ \leqslant \alpha (t, s) + \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + | z ^ {i} | ^ {2} \Big), \\ \forall (t, s, y, z) \in \Delta^ {*} [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n},   i = 1, 2, \dots , n. \end{array}
$$

(3.2) 

Further, it holds that 

$$
\begin{array}{c} | g ^ {i} (t, s, y, z) - g ^ {i} (t, s, \bar {y}, \bar {z}) | \leqslant \phi (| y | \vee | \bar {y} |) \Big [ \big (1 + | z | + | \bar {z} | \big) \big (| y - \bar {y} | + | z ^ {i} - \bar {z} ^ {i} | \big) \\ \qquad \qquad \qquad + \big (1 + | z | ^ {\delta} + | \bar {z} | ^ {\delta} \big) \sum_ {j \neq i} | z ^ {j} - \bar {z} ^ {j} | \Big ], \\ \forall (t, s) \in \Delta^ {*} [ 0, T ], y, \bar {y}, z, \bar {z} \in \mathbb {R} ^ {n}, i = 1, 2, \dots , n. \end{array}\tag{3.3}
$$

Let us introduce the following seemingly a little more general hypothesis than the above (H3.1). 

(H3.1)<sup></sup> Let (H3.1) hold with (3.2) replaced by the following: For each $i = 1 , 2 , \cdots , n$ , either 

$$
\begin{array}{l} - \alpha (t, s) - \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} \Big) + \gamma | z ^ {i} | ^ {2} \leqslant g ^ {i} (t, s, y, z) \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \leqslant \alpha (t, s) + \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + | z ^ {i} | ^ {2} \Big), \\ \qquad \qquad \qquad \qquad \forall (t, s, y, z) \in \Delta^ {*} [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}, \end{array}\tag{3.4}
$$

or 

$$
\begin{array}{l} \alpha (t, s) + \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} \Big) - \gamma | z ^ {i} | ^ {2} \geqslant g ^ {i} (t, s, y, z) \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \geqslant - \alpha (t, s) - \beta \Big (| y | + \sum_ {j \neq i} | z ^ {j} | ^ {1 + \delta} + | z ^ {i} | ^ {2} \Big), \\ \qquad \qquad \qquad \qquad \forall (t, s, y, z) \in \Delta^ {*} [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}. \end{array}\tag{3.5}
$$

We claim that (H3.1) and (H3.1)<sup></sup> are essentially equivalent. In fact, if (H3.1)<sup></sup> holds, by relabeling, we may assume that for some $k = 0 , 1 , 2 , \cdots , n$ , one has (3.4) holds for $1 \leqslant i \leqslant k$ , and (3.5) holds for $k + 1 \leqslant i \leqslant n$ . If $k = n$ , it means that for all $i = 1 , 2 , \cdots , n , ( 3 . 4 )$ holds, and if $k = 0$ , it means that for all $i = 1 , 2 , \cdots , n$ , (3.5) holds. Now, we define 

$$
\begin{array}{l} \bar {z} \equiv (\bar {z} ^ {1}, \dots , \bar {z} ^ {k}, \bar {z} ^ {k + 1}, \dots , \bar {z} ^ {n}) ^ {\top} = (z ^ {1}, \dots , z ^ {k}, - z ^ {k + 1}, \dots , - z ^ {n}) ^ {\top}, \\ \bar {y} \equiv (\bar {y} ^ {1}, \dots , \bar {y} ^ {k}, \bar {y} ^ {k + 1}, \dots , \bar {y} ^ {n}) ^ {\top} = (y ^ {1}, \dots , y ^ {k}, - y ^ {k + 1}, \dots , - y ^ {n}) ^ {\top}, \\ \bar {g} ^ {i} (t, s, y, z) = g ^ {i} (t, s, y, z), \qquad 1 \leqslant i \leqslant k, \\ \bar {g} ^ {i} (t, s, y, z) = - g ^ {i} (t, s, \bar {y}, \bar {z}), \qquad k + 1 \leqslant i \leqslant n. \end{array}
$$

Then (H3.1) holds for $\bar { g } ( t , s , y , z )$ . Thus, (H3.1) and $( \mathrm { H } 3 . 1 ) ^ { \prime }$ are equivalent in such a sense. In what follows, we will use (H3.1) instead of (H3.1)<sup></sup>. 

Next, condition (3.2) means that the i-th component $g ^ { i }$ of the generator g has exactly quadratic growth in the i-th component $z ^ { i }$ of $z ,$ and has sub-quadratical growth in the other components of z. Such a condition is referred to as the diagonally strictly quadratic condition of $z \mapsto g ( t , s , y , z )$ , which was introduced for BSDEs the first time in [15]. Roughly speaking, (3.2) amounts to saying that 

$$
0 <   \gamma \leqslant \varliminf_ {| z ^ {i} | \rightarrow \infty} \frac {g ^ {i} (t , s , y , z)}{| z ^ {i} | ^ {2}} \leqslant \varlimsup_ {| z ^ {i} | \rightarrow \infty} \frac {g ^ {i} (t , s , y , z)}{| z ^ {i} | ^ {2}} \leqslant \beta .
$$

Hypothesis (H3.1) is satisfied by many examples. Here is a typical one: 

$$
g ^ {i} (t, s, y, z) = \sqrt {(| y | + 1) (| z | + 1)} + | z | \cos | z ^ {i} | - | z | ^ {1 + \delta} + | z ^ {i} | ^ {2}, i = 1, \dots , n.
$$

To establish the existence and uniqueness of adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ to our BSVIE (1.1), we first present the following result. 

Proposition 3.1. Let (H3.1) hold. Then, for each $\psi ( \cdot ) \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) , \ y ( \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ thefollowing BSVIE 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ]\tag{3.6}
$$

admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { R } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathrm { B M O } } } ( \Delta ^ { * } [ 0 ,$ T]; R<sup>n</sup>). Furthermore, there exists a constant $K _ { 0 } > 0$ depending on $( \psi ( \cdot ) , \alpha ( \cdot , \cdot ) , \beta , \gamma , \delta , n , T )$ such that if 

$$
\| y (t) \| _ {\infty} \leqslant K _ {0} e ^ {K _ {0} (T - t)}, \quad \text { a.e. } t \in [ 0, T ],\tag{3.7}
$$

then 

$$
\| Y (t) \| _ {\infty} \leqslant K _ {0} e ^ {K _ {0} (T - t)}, \quad \text { a.e. } t \in [ 0, T ],\tag{3.8}
$$

and 

$$
\| Z (\cdot , \cdot) \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} \leqslant \sqrt {n K _ {0}} \exp \left(K _ {0} e ^ {K _ {0} T}\right) \equiv \bar {K} _ {0}.\tag{3.9}
$$

Proof. For given $\psi ( \cdot ) \in L _ { \mathcal { F } _ { r } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ and $y ( \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ , it follows from Proposi-FT <sub>tion 2.2 (or [16, Theorem 2.5]) that for</sub> $\mathrm { a . e . } t \in [ 0 , T ]$ , the following BSDE 

$$
\eta (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \zeta (t, s)) d s - \int_ {r} ^ {T} \zeta (t, s) d W (s), r \in [ t, T ]\tag{3.10}
$$

admits a unique adapted solution $( \eta ( t , \cdot ) , \zeta ( t , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \times \mathbf { \bar { B } } \mathbf { M } \mathbf { \bar { O } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ 1 Moreover, there exists a constant $K > 0$ depending on $( \alpha ( \cdot , \cdot ) , \beta , \gamma , \delta , n , T )$ and $\| y ( \cdot ) \| _ { L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) }$ such that 

$$
\| \eta (t, \cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n}))} + \| \zeta (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} \leqslant K, \quad \text { a.e. } t \in [ 0, T ].\tag{3.11}
$$

Let 

$$
Y (t) = \eta (t, t), \qquad Z (t, s) = \zeta (t, s), \qquad (t, s) \in \Delta [ 0, T ].
$$

Then $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathbf { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ is an adapted solution of BSVIE (3.6). 1 

Suppose now that $( \widetilde { Y } ( \cdot ) , \widetilde { Z } ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathbf { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ is another adapted  solution of BSVIE (3.6). That is, 

$$
\widetilde {Y} (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), \widetilde {Z} (t, s)) d s - \int_ {t} ^ {T} \widetilde {Z} (t, s) d W (s), t \in [ 0, T ].\tag{3.12}
$$

With the given $( \widetilde { Y } ( \cdot ) , \widetilde { Z } ( \cdot , \cdot ) )$ , for a.e. $t \in [ 0 , T ]$ , the following BSDE: 

$$
\widetilde {\eta} (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \widetilde {Z} (t, s)) d s - \int_ {r} ^ {T} \widetilde {\zeta} (t, s) d W (s), r \in [ t, T ]\tag{3.13}
$$

admits a unique solution $( \widetilde { \eta } ( t , \cdot ) , \widetilde { \zeta } ( t , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \times \overline { { \mathrm { B M O } } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ (see Proposition 2.2 or [16, Theorem 2.5]). By (3.12) and (3.13), it is immediate that for a.e. $t \in [ 0 , T ]$ 

$$
\widetilde {Y} (t) = \mathbb {E} _ {t} \left[ \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), \widetilde {Z} (t, s)) d s \right] = \widetilde {\eta} (t, t)\tag{3.14}
$$

and 

$$
\int_ {t} ^ {T} \widetilde {Z} (t, s) d W (s) = \int_ {t} ^ {T} \widetilde {\zeta} (t, s) d W (s),
$$

which implies 

$$
\widetilde {Z} (t, s) = \widetilde {\zeta} (t, s), \text { a.e. } s \in (t, T ].\tag{3.15}
$$

It then follows from (3.13) that for a.e. $t \in [ 0 , T ]$ 

$$
\widetilde {\eta} (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \widetilde {\zeta} (t, s)) d s - \int_ {r} ^ {T} \widetilde {\zeta} (t, s) d W (s), r \in [ t, T ],
$$

which means that $( \widetilde { \eta } ( t , \cdot ) , \widetilde { \zeta } ( t , \cdot ) )$ ) is an adapted solution of BSDE (3.10) in $L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ $\mathbf { \sigma } \times \overline { { \mathbf { B M O } } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ , and then 

$$
\widetilde {\eta} (t, \cdot) = \eta (t, \cdot), \qquad \widetilde {\zeta} (t, \cdot) = \zeta (t, \cdot).\tag{3.16}
$$

Combining (3.14), (3.15) and (3.16) yields that 

$$
\widetilde {Y} (t) = \eta (t, t), \qquad \widetilde {Z} (t, s) = \zeta (t, s), \qquad \text { a.e. } (t, s) \in \Delta^ {*} [ 0, T ].
$$

Hence, BSVIE (3.6) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \times$ BMO $( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ . 

We now turn to the proof of the second part of Proposition 3.1. The rest proof is divided into three steps. 

Step 1. An estimate inferredfrom Lemma 2.7. 

First of all, for any given $k \geqslant 1$ , by Young’s inequality that 

$$
k n ^ {1 + \delta} | \zeta (t, s) | ^ {1 + \delta} \leqslant \frac {1}{\widetilde {M}} | \zeta (t, s) | ^ {2} + K, s \in [ t, T ],\tag{3.17}
$$

where K is a constant depending on $\widetilde { M } , \delta$ and $k .$ , and 

$$
\widetilde {M} \triangleq 2 \sup _ {1 \leqslant i \leqslant n} \operatorname{esssup} _ {t \in [ 0, T ]} \operatorname{esssup} _ {\tau} \left\| \mathbb {E} _ {\tau} \int_ {\tau} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s \right\| _ {\infty} <   \infty ,
$$

Define process $\widetilde { \zeta } ^ { i } ( t , \cdot )$ as $\textstyle { \frac { 1 } { \sqrt { M } } } \zeta ^ { i } ( t , \cdot )$ on $[ t , T ]$ , we see that $\begin{array} { r } { \left\| \widetilde { \zeta } ^ { i } ( t , \cdot ) \right\| _ { \overline { { \mathrm { B M O } } } [ t , T ] } \leqslant \frac { 1 } { 2 } } \end{array}$ . By John- Nirenberg inequality, we see that 

$$
\mathbb {E} _ {t} \left[ \exp \left(\frac {1}{\widetilde {M}} \int_ {t} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \right] \leqslant 2.
$$

Therefore, for any $k \geqslant 1$ 

$$
\begin{array}{l} \mathbb {E} _ {t} \left[ \exp \left(k \int_ {t} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s\right) \right] \leqslant \mathbb {E} _ {t} \left[ \exp \left(k n ^ {\delta} \sum_ {i = 1} ^ {n} \int_ {t} ^ {T} | \zeta^ {i} (t, s) | ^ {1 + \delta} d s\right) \right] \\ = \mathbb {E} _ {t} \left[ \prod_ {i = 1} ^ {n} \exp \left(k n ^ {\delta} \int_ {t} ^ {T} | \zeta^ {i} (t, s) | ^ {1 + \delta} d s\right) \right] \leqslant \prod_ {i = 1} ^ {n} \left\{\mathbb {E} _ {t} \left[ \exp \left(k n ^ {1 + \delta} \int_ {t} ^ {T} | \zeta^ {i} (t, s) | ^ {1 + \delta} d s\right) \right] \right\} ^ {\frac {1}{n}} \\ \leqslant \prod_ {i = 1} ^ {n} \left\{\mathbb {E} _ {t} \left[ \exp \left(\int_ {t} ^ {T} \frac {| \zeta^ {i} (t , s) | ^ {2}}{\widetilde {M}} d s\right) \right] \right\} ^ {\frac {1}{n}} e ^ {K} \leqslant 2 e ^ {K} <   \infty . \end{array}
$$

By the integrability of $\alpha ( t , \cdot ) , y ( \cdot )$ , we have $\begin{array} { r } { \alpha _ { 0 } ( t , \cdot ) \in \bigcap _ { \mu \geqslant 1 } \mathcal E _ { \mathbb F } ^ { \mu , 1 } ( \Omega ; L ^ { 1 } ( t , T ; \mathbb R _ { + } ) ) } \end{array}$ , where 

$$
\alpha_ {0} (t, s) \stackrel {\triangle} {=} \alpha (t, s) + \beta \big (| y (s) | + | \zeta (t, s) | ^ {1 + \delta} \big),
$$

Taking into account (H3.1), together with BSDE (3.10), by virtue of Lemma 2.7 (or [15, Proposition 2.1]), we have for each $i = 1 , 2 , \cdots , n , \mathrm { a . e . } t \in [ 0 , T ]$ and each $r \in [ t , T ]$ , noting tha $\psi ( \cdot )$ is bounded, 

$$
\begin{array}{l} \exp \left(\gamma | \eta^ {i} (t, r) |\right) + \mathbb {E} _ {r} \left[ \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s \right] \\ \leqslant K \mathbb {E} _ {r} \left[ \exp \left(K | \psi^ {i} (t) | + K \int_ {r} ^ {T} \left[ \alpha (t, s) + \beta (| y (s) | + | \zeta (t, s) | ^ {1 + \delta}) \right] d s\right) \right] \end{array}\tag{3.18}
$$

$$
\leqslant K \exp \left(K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s\right) \mathbb {E} _ {r} \left[ \exp \left(K \int_ {r} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s\right) \right].
$$

Note that on the right-hand side, the term $\begin{array} { r } { \int _ { r } ^ { T } | \zeta ( t , s ) | ^ { 1 + \delta } d s } \end{array}$ appears in the exponent, which cannot be directly controlled by the term $\textstyle \int _ { r } ^ { T } | \zeta ( t , s ) | ^ { 2 } d s$ . We now make use of the diagonally strictly quadratic condition (3.2). 

## Step 2. An estimate deduced by the diagonally strictly quadratic condition.

Let $i = 1 , \cdots , n$ , and $m \geqslant 1$ . For almost every $t \in [ 0 , T ]$ and each $r \in [ t , T ]$ , we define the following F-stopping time 

$$
\sigma_ {m} ^ {t, r, i} = \inf \left\{\tau \in [ r, T ] \mid \int_ {r} ^ {\tau} | \zeta^ {i} (t, s) | ^ {2} d s \geqslant m \right\} \wedge T,
$$

with the convention inf $\mathcal { D } = + \infty$ , and define 

$$
X _ {m} ^ {t, r, i} = \eta^ {i} (t, r) - \eta^ {i} (t, \sigma_ {m} ^ {t, r, i}) + \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} \left[ \alpha (t, s) + \beta \big (| y (s) | + | \zeta (t, s) | ^ {1 + \delta} \big) \right] d s.
$$

Then it follows from the first inequality in (3.2) and BSDE (3.10) that 

$$
\begin{array}{l} \gamma \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s \leqslant \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} \left[ \alpha (t, s) + \beta \big (| y (s) | + | \zeta (t, s) | ^ {1 + \delta} \big) + g ^ {i} (t, s, y (s), \zeta (t, s)) \right] d s \\ = X _ {m} ^ {t, r, i} + \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} \zeta^ {i} (t, s) d W (s), r \in [ t, T ]. \end{array}\tag{3.19}
$$

This yields that for each $\varepsilon > 0$ 

$$
\begin{array}{l} \exp \left(\gamma \varepsilon \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right) \leqslant \exp \left(\varepsilon X _ {m} ^ {t, r, i}\right) \cdot \exp \left(\frac {3}{2} \varepsilon^ {2} \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right) \\ \cdot \exp \left(\varepsilon \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} \zeta^ {i} (t, s) d W (s) - \frac {3}{2} \varepsilon^ {2} \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right), r \in [ t, T ]. \end{array}\tag{3.20}
$$

Observe that the process 

$$
H _ {m} ^ {t, r, i} (\tau) \triangleq \exp \left(3 \varepsilon \int_ {r} ^ {\tau \wedge \sigma_ {m} ^ {t, r, i}} \zeta^ {i} (t, s) d W (s) - \frac {9}{2} \varepsilon^ {2} \int_ {r} ^ {\tau \wedge \sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right)
$$

is a positive martingale with $H _ { m } ^ { t , r , i } ( r ) = 1$ . Taking conditional expectation on both sides of (3.20) and applying Hölder’s inequality, we obtain that for each $r \in [ t , T ]$ 1 

$$
\begin{array}{l} \mathbb {E} _ {r} \left[ \exp \left(\gamma \varepsilon \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right) \right] \\ \leqslant \left(\mathbb {E} _ {r} \left[ \exp \left(3 \varepsilon X _ {m} ^ {t, r, i}\right) \right]\right) ^ {\frac {1}{3}} \left(\mathbb {E} _ {r} \left[ \exp \left(\frac {9}{2} \varepsilon^ {2} \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right) \right]\right) ^ {\frac {1}{3}}. \end{array}
$$

Consequently, for $\begin{array} { r } { \varepsilon \leqslant \frac { 2 \gamma } { 9 } } \end{array}$ , we have 

$$
\left. \right.\left\{\mathbb {E} _ {r} \left[ \exp \left(\gamma \varepsilon \int_ {r} ^ {\sigma_ {m} ^ {t, r, i}} | \zeta^ {i} (t, s) | ^ {2} d s\right)\right]\right\} ^ {\frac {2}{3}} \leqslant \left\{\mathbb {E} _ {r} \left[ \exp \left(3 \varepsilon X _ {m} ^ {t, r, i}\right)\right]\right\} ^ {\frac {1}{3}}, r \in [ t, T ].
$$

In view of the definitions of $\sigma _ { m } ^ { t , r , i }$ and $X _ { m } ^ { t , r , i }$ , sending $m \to \infty$ in the above inequality yields that for each $\begin{array} { r } { \varepsilon \in ( 0 , \frac { 2 \gamma } { 9 } ] } \end{array}$ and almost every $t \in [ 0 , T ] , r \in [ t , T ]$ 

$$
\begin{array}{l} \left\{\mathbb {E} _ {r} \Big [ \exp \Big (\gamma \varepsilon \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s \Big) \Big ] \right\} ^ {2} \leqslant \lim _ {m \to \infty} \mathbb {E} _ {r} \Big [ \exp \Big (3 \varepsilon X _ {m} ^ {t, r, i} \Big) \Big ] \\ = \mathbb {E} _ {r} \Big \{\exp \Big [ 3 \varepsilon \Big (\eta^ {i} (t, r) - \psi^ {i} (t) + \int_ {r} ^ {T} \big [ \alpha (t, s) + \beta \big (| y (s) | + | \zeta (t, s) | ^ {1 + \delta} \big) \big ] d s \Big) \Big ] \Big \} \\ \leqslant K \exp \Big \{3 \varepsilon \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big \} \mathbb {E} _ {r} \Big [ \exp \Big (3 \varepsilon \beta \int_ {r} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s \Big) \Big ]. \end{array}\tag{3.21}
$$

Thus, it follows from Hölder’s inequality that for almost every $t \in [ 0 , T ]$ , with $\begin{array} { r } { \varepsilon _ { 0 } : = \frac { 2 \gamma } { 9 } } \end{array}$ 

$$
\begin{array}{l} \left\{\mathbb {E} _ {r} \Big [ \exp \left(\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s\right) \Big ] \right\} ^ {2} = \left\{\mathbb {E} _ {r} \Big [ \exp \left(\frac {\gamma \varepsilon_ {0}}{n} \sum_ {i = 1} ^ {n} \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \Big ] \right\} ^ {2} \\ = \left\{\mathbb {E} _ {r} \Big [ \prod_ {i = 1} ^ {n} \exp \left(\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \Big ] \right\} ^ {2} \\ \leqslant \left\{\prod_ {i = 1} ^ {n} \left\{\mathbb {E} _ {r} \Big [ \exp \left(\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \Big ] ^ {n} \right\} ^ {\frac {1}{n}} \right\} ^ {2} \\ = \left\{\prod_ {i = 1} ^ {n} \left\{\mathbb {E} _ {r} \Big [ \exp \left(\gamma \varepsilon_ {0} \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \Big ] \right\} ^ {\frac {1}{n}} \right\} ^ {2} \end{array}\tag{3.22}
$$

$$
\leqslant K \exp \left[ 3 \varepsilon_ {0} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \right] \left\{\mathbb {E} _ {r} \left[ \exp \left(3 \varepsilon_ {0} \beta \int_ {r} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s\right) \right] \right\},
$$

with $r \in [ t , T ]$ . By Young’s inequality that 

$$
3 \varepsilon_ {0} \beta | \zeta (t, s) | ^ {1 + \delta} \leqslant \frac {\gamma \varepsilon_ {0}}{n} | \zeta (t, s) | ^ {2} + K, s \in [ t, T ].\tag{3.23}
$$

Coming back to (3.22), by (3.23) we deduce that for a.e. $t \in [ 0 , T ]$ , 

$$
\begin{array}{l} \left\{\mathbb {E} _ {r} \Big [ \exp \Big (\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s \Big) \Big ] \right\} ^ {2} \\ \leqslant K \exp \Big (3 \varepsilon_ {0} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big) \mathbb {E} _ {r} \Big [ \exp \Big (\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s \Big) \Big ], r \in [ t, T ], \end{array}\tag{3.24}
$$

which leads to 

$$
\mathbb {E} _ {r} \left[ \exp \left(\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s\right) \right] \leqslant K \exp \left(3 \varepsilon_ {0} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s\right), r \in [ t, T ].\tag{3.25}
$$

Therefore, for any $\nu > 0$ , noting (by Young’s inequality again) 

$$
\nu | \zeta (t, s) | ^ {1 + \delta} \leqslant \frac {\gamma \varepsilon_ {0}}{n ^ {2}} | \zeta (t, s) | ^ {2} + K,
$$

by Hölder’s inequality and (3.25) we have 

$$
\begin{array}{l} \mathbb {E} _ {r} \Big [ \exp \Big (\nu \int_ {r} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s \Big) \Big ] \leqslant K \mathbb {E} _ {r} \Big [ \exp \Big (\frac {\gamma \varepsilon_ {0}}{n ^ {2}} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s \Big) \Big ] \\ \leqslant K \Big \{\mathbb {E} _ {r} \Big [ \exp \Big (\frac {\gamma \varepsilon_ {0}}{n} \int_ {r} ^ {T} | \zeta (t, s) | ^ {2} d s \Big) \Big ] \Big \} ^ {\frac {1}{n}} \\ \leqslant K \exp \Big [ \frac {3 \varepsilon_ {0}}{n} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big ], r \in [ t, T ]. \end{array}\tag{3.26}
$$

Step 3. Combination ofthe above two estimates. 

It follows from (3.18) and (3.26) that for $i = 1 , \cdots , n$ and a.e. $t \in [ 0 , T ]$ 

$$
\begin{array}{l} \exp \Big (\gamma | \eta^ {i} (t, r) | \Big) + \mathbb {E} _ {r} \Big [ \int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s \Big ] \\ \leqslant K \exp \Big (K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big) \mathbb {E} _ {r} \Big [ \exp \Big (K \int_ {r} ^ {T} | \zeta (t, s) | ^ {1 + \delta} d s \Big) \Big ] \\ \leqslant K \exp \Big (K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big) \exp \Big [ \frac {3 \varepsilon_ {0}}{n} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big ] \\ \leqslant K \exp \Big (\frac {3 \varepsilon_ {0}}{n} \| \eta (t, r) \| _ {\infty} + K \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s \Big), r \in [ t, T ]. \end{array}\tag{3.27}
$$

Note that $\begin{array} { r } { 3 \varepsilon _ { 0 } = \frac { 2 \gamma } { 3 } < \gamma } \end{array}$ . The above leads to 

$$
\| \eta (t, r) \| _ {\infty} \leqslant K _ {0} \left(1 + \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s\right), r \in [ t, T ],\tag{3.28}
$$

for some absolute constant $K _ { 0 } > 0$ , independent of $y ( \cdot )$ , in particular. Also, by enlarging $K _ { 0 } > 0$ if necessary, we have that (see (3.27)) 

$$
\mathbb {E} _ {r} \left(\int_ {r} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d s\right) \leqslant K _ {0} \exp \left(2 K _ {0} \int_ {r} ^ {T} \| y (s) \| _ {\infty} d s\right), r \in [ t, T ].\tag{3.29}
$$

Now, if 

$$
\| y (s) \| _ {\infty} \leqslant K _ {0} e ^ {K _ {0} (T - s)}, \quad \text { a.e. } s \in [ 0, T ],
$$

then it follows from (3.28) that for $\mathbf { a . e . } t \in [ 0 , T ]$ , 

$$
\| \eta (t, r) \| _ {\infty} \leqslant K _ {0} + K _ {0} \int_ {r} ^ {T} K _ {0} e ^ {K _ {0} (T - s)} d s = K _ {0} e ^ {K _ {0} (T - r)}, r \in [ t, T ].\tag{3.30}
$$

Then, (3.8) follows by letting $r = t$ in (3.30). Furthermore, in view of (3.29), one has that for $\mathrm { a . e . } t \in [ 0 , T ]$ 

$$
\left\| \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant n K _ {0} \exp \left(2 K _ {0} e ^ {K _ {0} (T - t)}\right).
$$

Hence, (3.9) holds since 

$$
\left\| Z (\cdot , \cdot) \right\| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} = \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \left\| \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} \leqslant \sqrt {n K _ {0}} \exp \Big (K _ {0} e ^ {K _ {0} T} \Big).
$$

The proof of Proposition 3.1 is then complete. 

Remark 3.2. The underlying idea in the proof of the above step 2 is lent from [15, Proposition 2]. It is evident that the diagonally strictly quadratic condition (3.2) of assumption (H3.1) (in particular, $\gamma > 0 )$ plays a key role in this idea. In fact, under the condition that the constant $\beta$ appearing in (H3.1) is positive, if $\gamma$ is non-positive, then the core estimate similar to (3.26) does not hold in general. This is the main reason to suppose $\gamma > 0$ in (3.2) of assumption (H3.1). 

We are now ready to state and prove the main result of this section. 

Theorem 3.3. Let (H3.1) hold. Thenfor any ψ $( \cdot ) \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ , BSVIE (1.1) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathbf { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ 

Proof. Let $K _ { 0 } , \bar { K } _ { 0 } > 0$ be the constants in the above proposition. Let 

$$
\begin{array}{c} \mathcal {B} \triangleq \Big \{(U (\cdot), V (\cdot , \cdot)) \in L _ {\mathbb {F}} ^ {\infty} (0, T; \mathbb {R} ^ {n}) \times \overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ]; \mathbb {R} ^ {n})   \big | \\ \| U (t) \| _ {\infty} \leqslant K _ {0} e ^ {K _ {0} (T - t)} \text {a.e.} t \in [ 0, T ] \text {and} \| V (\cdot , \cdot) \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} \leqslant \bar {K} _ {0} \Big \} \end{array}
$$

which is a convex closed set in the Banach space $L _ { \mathbb { R } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathrm { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ ). By Proposition 3.1 we know that for each $( y ( \cdot ) , z ( \cdot , \cdot ) ) \in \bar { \mathcal { B } }$ , the following BSVIE 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ]\tag{3.31}
$$

admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in \mathcal { B }$ . That is to say, the map 

$$
\Gamma \big (y (\cdot), z (\cdot , \cdot) \big) \triangleq \big (Y (\cdot), Z (\cdot , \cdot) \big), \quad \big (y (\cdot), z (\cdot , \cdot) \big) \in \mathscr {B}
$$

is well-defined and maps from $\mathcal { B }$ to itself. In order to prove the desired result, it suffices to prove that for some $k > 0$ , the map Γ is contract in $\mathcal { B }$ with the following equivalent norm: 

$$
\left\| \big (U (\cdot), V (\cdot , \cdot) \big) \right\| _ {\mathcal {B} _ {k}} \triangleq \sqrt {\operatorname * {e s s s u p} _ {t \in [ 0 , T ]} \Big (\left\| e ^ {\frac {k t}{2}} U (t) \right\| _ {\infty} ^ {2} + \left\| e ^ {\frac {k \cdot}{2}} V (t , \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t , T ]} ^ {2} \Big)}.\tag{3.32}
$$

Now, for any $( y ( \cdot ) , z ( \cdot , \cdot ) ) , ( \widetilde { y } ( \cdot ) , \widetilde { z } ( \cdot , \cdot ) ) \in \mathcal { B }$ , set 

$$
(Y (\cdot), Z (\cdot , \cdot)) = \Gamma (y (\cdot), z (\cdot , \cdot)), \qquad (\widetilde {Y} (\cdot), \widetilde {Z} (\cdot , \cdot)) = \Gamma (\widetilde {y} (\cdot), \widetilde {z} (\cdot , \cdot)).
$$

It follows from Proposition 3.1 that 

$$
Y (t) = \eta (t, t), Z (t, s) = \zeta (t, s), \widetilde {Y} (t) = \widetilde {\eta} (t, t), \widetilde {Z} (t, s) = \widetilde {\zeta} (t, s), (t, s) \in \Delta^ {*} [ 0, T ],\tag{3.33}
$$

where for almost every $t \in [ 0 , T ] , ( \eta ( t , \cdot ) , \zeta ( t , \cdot ) )$ and $( \widetilde { \eta } ( t , \cdot ) , \widetilde { \zeta } ( t , \cdot ) )$ ) are respectively the unique solutions of the following BSDEs in $L _ { \mathbb { F } } ^ { \infty } ( t , T ; \mathbb { R } ^ { n } ) \times { \overline { { \mathbf { B M O } } } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ 

$$
\left\{ \begin{array}{l} \eta (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \zeta (t, s)) d s - \int_ {r} ^ {T} \zeta (t, s) d W (s), r \in [ t, T ], \\ \widetilde {\eta} (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, \widetilde {y} (s), \widetilde {\zeta} (t, s)) d s - \int_ {r} ^ {T} \widetilde {\zeta} (t, s) d W (s), r \in [ t, T ]. \end{array} \right.
$$

By the definition of $\mathcal { B }$ and (3.33), for almost every $t \in [ 0 , T ]$ , we have 

$$
\phi (| y (t) |) \leqslant \phi (| y (t) | \vee | \widetilde {y} (t) |) \leqslant \phi \left(K _ {0} e ^ {K _ {0} (T - t)}\right) \leqslant \phi \left(K _ {0} e ^ {K _ {0} T}\right)\tag{3.34}
$$

and 

$$
\left\| \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]}, \left\| \widetilde {\zeta} (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} \leqslant \bar {K} _ {0}.\tag{3.35}
$$

The rest of the proof is divided into three steps. 

Step 1. Girsanov’s transform. 

For $( t , s ) \in { \Delta ^ { * } } [ 0 , T ]$ , denote 

$$
\begin{array}{l} \Delta y (s) = y (s) - \widetilde {y} (s), \quad \Delta \eta (t, s) = \eta (t, s) - \widetilde {\eta} (t, s), \quad \Delta \zeta (t, s) = \zeta (t, s) - \widetilde {\zeta} (t, s), \\ \Delta \eta^ {i} (t, s) = \eta^ {i} (t, s) - \widetilde {\eta} ^ {i} (t, s), \quad \Delta \zeta^ {i} (t, s) = \zeta^ {i} (t, s) - \widetilde {\zeta} ^ {i} (t, s), \quad 1 \leqslant i \leqslant n. \end{array}
$$

Let 

$$
\widehat {\zeta_ {i}} (t, s) = \left(\zeta^ {1} (t, s), \dots , \zeta^ {i - 1} (t, s), \widetilde {\zeta} ^ {i} (t, s), \zeta^ {i + 1} (t, s), \dots , \zeta^ {n} (t, s)\right) ^ {\top}, \quad 1 \leqslant i \leqslant n.
$$

Then 

$$
\begin{array}{l} \zeta (t, s) - \widehat {\zeta} _ {i} (t, s) = (0, \dots , 0, \Delta \zeta^ {i} (t, s), 0, \dots , 0) ^ {\top}, \\ \widehat {\zeta} _ {i} (t, s) - \widetilde {\zeta} (t, s) = (\Delta \zeta^ {1} (t, s), \dots , \Delta \zeta^ {i - 1} (t, s), 0, \Delta \zeta^ {i + 1} (t, s), \dots , \Delta \zeta^ {n} (t, s)) ^ {\top}. \end{array}
$$

Observe that 

$$
\begin{array}{r l} & g ^ {i} (t, s, y (s), \zeta (t, s)) - g ^ {i} (t, s, \widetilde {y} (s), \widetilde {\zeta} (t, s)) \\ & = g ^ {i} (t, s, y (s), \zeta (t, s)) - g ^ {i} (t, s, y (s), \widehat {\zeta_ {i}} (t, s)) + g ^ {i} (t, s, y (s), \widehat {\zeta_ {i}} (t, s)) - g ^ {i} (t, s, \widetilde {y} (s), \widetilde {\zeta} (t, s)) \\ & = g _ {z} ^ {i} (t, s) \Delta \zeta^ {i} (t, s) + \mathcal {G} ^ {i} (t. s), \end{array}
$$

where 

$$
\begin{array}{l} g _ {z} ^ {i} (t, s) \triangleq \frac {g ^ {i} (t , s , y (s) , \zeta (t , s)) - g ^ {i} (t , s , y (s) , \widehat {\zeta_ {i}} (t , s))}{\Delta \zeta^ {i} (t , s)} \mathbf {1} _ {\{\Delta \zeta^ {i} (t, s) \neq 0 \}}, \\ \mathcal {G} ^ {i} (t, s) \triangleq g ^ {i} (t, s, y (s), \widehat {\zeta_ {i}} (t, s)) - g ^ {i} (t, s, \widetilde {y} (s), \widetilde {\zeta} (t, s)). \end{array}
$$

By (3.3) and (3.34), we have 

$$
\begin{array}{l} | g _ {z} ^ {i} (t, s) | \leqslant \phi \big (K _ {0} e ^ {K _ {0} T} \big) \Big (1 + | \zeta (t, s) | + | \widehat {\zeta_ {i}} (t, s) | \Big), \qquad j \neq i, \\ | \mathcal {G} ^ {i} (t, s) | \leqslant \phi \big (K _ {0} e ^ {K _ {0} T} \big) \Big [ \Big (1 + | \widehat {\zeta_ {i}} (t, s) | + | \widetilde {\zeta} (t, s) | \Big) | \Delta y (s) | \\ \qquad + \sum_ {j \neq i} \Big (1 + | \widehat {\zeta_ {i}} (t, s) | ^ {\delta} + | \widetilde {\zeta} (t, s) | ^ {\delta} \Big) | \Delta \zeta^ {j} (t, s) | \Big ]. \end{array}\tag{3.36}
$$

According to the above notation, we have 

$$
\Delta \eta^ {i} (t, r) = \int_ {r} ^ {T} \left(g _ {z} ^ {i} (t, s) \Delta \zeta^ {i} (t, s) + \mathcal {G} ^ {i} (t, s)\right) d s - \int_ {r} ^ {T} \Delta \zeta^ {i} (t, s) d W (s), r \in [ t, T ].\tag{3.37}
$$

Extend $g _ { z } ^ { i } ( t , s )$ to be zero for $s \in [ 0 , t )$ and let 

$$
N _ {i} (t, r) \triangleq \int_ {0} ^ {r} g _ {z} ^ {i} (t, s) d W (s), r \in [ 0, T ].
$$

In view of (3.35) and (3.36), we know that $N _ { i } ( t , \cdot )$ is a BMO martingale under $\mathbb { P }$ , and that 

$$
\| N _ {i} (t, \cdot) \| _ {\mathrm{BMO} _ {\mathbb {P}} [ 0, T ]} \leqslant K \left(1 + 2 \| \zeta (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} + \| \widetilde {\zeta} (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]}\right) \leqslant K.\tag{3.38}
$$

Then, by [29, Theorem 2.3] we know that the stochastic exponential $\mathcal { E } [ N _ { i } ( t , \cdot ) ] ( \cdot )$ of $N _ { i } ( t , \cdot )$ given by 

$$
\mathcal {E} [ N _ {i} (t, \cdot) ] (r) = \exp \left\{\int_ {0} ^ {r} g _ {z} ^ {i} (t, s) d W (s) - \frac {1}{2} \int_ {0} ^ {r} | g _ {z} ^ {i} (t, s) | ^ {2} d s \right\}, r \in [ 0, T ],
$$

is a uniformly integrable martingale under $\mathbb { P }$ . 

Now, we define the probability measure $\mathbb { P } ^ { t , i }$ on $( \Omega , { \mathcal { F } } _ { T } )$ by the following: 

$$
d \mathbb {P} ^ {t, i} = \mathcal {E} [ N _ {i} (t, \cdot) ] (T) d \mathbb {P}.
$$

Note that 

$$
M _ {i} (t, r) = \int_ {0} ^ {r} \Delta \zeta^ {i} (t, s) d W (s), r \in [ 0, T ]
$$

is also a BMO martingale under P . It follows from [29, Theorem 3.6] that the process 

$$
\widetilde {W} _ {i} (t, r) = W (r) - \int_ {0} ^ {r} g _ {z} ^ {i} (t, s) d s, r \in [ 0, T ]\tag{3.39}
$$

is a standard Brownian motion under the probability measure $\mathbb { P } ^ { t , i }$ , and that the process 

$$
\widetilde {M} _ {i} (t, r) = \int_ {0} ^ {r} \Delta \zeta^ {i} (t, s) d \widetilde {W} _ {i} (t, s), r \in [ 0, T ]
$$

the Girsanov’s transform of $M _ { i } ( t , \cdot )$ , is a BMO martingale under the probability measure $\mathbb { P } ^ { t , i }$ Moreover, by (3.37) and (3.39) we know that for $i = 1 , \cdots , n$ 

$$
\Delta \eta^ {i} (t, r) + \int_ {r} ^ {T} \Delta \zeta^ {i} (t, s) d \widetilde {W} _ {i} (t, s) = \int_ {r} ^ {T} \mathcal {G} ^ {i} (t, s) d s, r \in [ t, T ].\tag{3.40}
$$

## Step 2. Basic estimate.

Fix $i = 1 , \cdots , n , 0 \leqslant t \leqslant r \leqslant T$ and $k > 0$ . Let $\mathbb { E } _ { r } ^ { t , i } [ \xi ]$ denote the conditional expectation of the random variable $\xi$ with respect to $\mathcal { F } _ { r }$ under the probability measure $\mathbb { P } ^ { t , i }$ . Taking square and $\mathbb { E } _ { r } ^ { t , i } [ \cdot ]$ in both sides of (3.40) yields that 

$$
\left| \Delta \eta^ {i} (t, r) \right| ^ {2} + \mathbb {E} _ {r} ^ {t, i} \left(\int_ {r} ^ {T} | \Delta \zeta^ {i} (t, s) | ^ {2} d s\right) = \mathbb {E} _ {r} ^ {t, i} \left(\left| \int_ {r} ^ {T} \mathcal {G} ^ {i} (t, s) d s \right| ^ {2}\right),\tag{3.41}
$$

which implies that 

$$
e ^ {k r} | \Delta \eta^ {i} (t, r) | ^ {2} + \mathbb {E} _ {r} ^ {t, i} \left(\int_ {r} ^ {T} e ^ {k r} | \Delta \zeta^ {i} (t, s) | ^ {2} d s\right) = \mathbb {E} _ {r} ^ {t, i} \left[ e ^ {k r} \left(\int_ {r} ^ {T} | \mathcal {G} ^ {i} (t, s) | d s\right) ^ {2} \right].\tag{3.42}
$$

Note that 

$$
\int_ {r} ^ {T} k e ^ {k s} \left(\int_ {s} ^ {T} | \Delta \zeta^ {i} (t, u) | ^ {2} d u\right) d s = \left(e ^ {k s} \int_ {s} ^ {T} | \Delta \zeta^ {i} (t, u) | ^ {2} d u\right) \Big | _ {r} ^ {T} + \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, s) | ^ {2} d s.
$$

As a result, 

$$
\int_ {r} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, s) | ^ {2} d s = \int_ {r} ^ {T} e ^ {k r} | \Delta \zeta^ {i} (t, s) | ^ {2} d s + k \int_ {r} ^ {T} \left(\int_ {s} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, u) | ^ {2} d u\right) d s.\tag{3.43}
$$

Combining (3.42) and (3.43), we deduce that 

$$
\begin{array}{l} e ^ {k r} | \Delta \eta^ {i} (t, r) | ^ {2} + \mathbb {E} _ {r} ^ {t, i} \Big (\int_ {r} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, s) | ^ {2} d s \Big) \\ \leqslant 2 \mathbb {E} _ {r} ^ {t, i} \Big [ e ^ {k r} \Big (\int_ {r} ^ {T} \big | \mathcal {G} ^ {i} (t, s) \big | d s \Big) ^ {2} \Big ] + k \mathbb {E} _ {r} ^ {t, i} \Big \{\int_ {r} ^ {T} \mathbb {E} _ {s} ^ {t, i} \Big [ e ^ {k s} \Big (\int_ {s} ^ {T} \big | \mathcal {G} ^ {i} (t, u) \big | d u \Big) ^ {2} \Big ] d s \Big \} \\ \leqslant 2 \mathbb {E} _ {r} ^ {t, i} \Big [ e ^ {k r} \Big (\int_ {r} ^ {T} \big | \mathcal {G} ^ {i} (t, s) \big | d s \Big) ^ {2} \Big ] + \mathbb {E} _ {r} ^ {t, i} \Big [ \int_ {r} ^ {T} k e ^ {k s} \Big (\int_ {s} ^ {T} \big | \mathcal {G} ^ {i} (t, u) \big | d u \Big) ^ {2} d s \Big ]. \end{array}\tag{3.44}
$$

Furthermore, observe by (3.36) and Hölder’s inequality that 

$$
\begin{array}{l} \left(\int_ {r} ^ {T} | \mathcal {G} ^ {i} (t, s) | d s\right) ^ {2} \leqslant K \Big \{\int_ {r} ^ {T} \Big [ \Big (1 + | \zeta (t, s) | + | \widetilde {\zeta} (t, s) | \Big) | \Delta y (s) | \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad + \sum_ {j \neq i} \Big (1 + | \zeta (t, s) | ^ {\delta} + | \widetilde {\zeta} (t, s) | ^ {\delta} \Big) | \Delta \zeta^ {j} (t, s) | \Big ] d s \Big \} ^ {2} \\ \leqslant K \Big \{\Big [ \int_ {r} ^ {T} e ^ {- \frac {k}{2} s} e ^ {\frac {k}{2} s} \Big (1 + | \zeta (t, s) | + | \widetilde {\zeta} (t, s) | \Big) | \Delta y (s) | d s \Big ] ^ {2} \\ \qquad \qquad \qquad + \sum_ {j \neq i} \Big [ \int_ {r} ^ {T} e ^ {- \frac {k}{2} s} e ^ {\frac {k}{2} s} \Big (1 + | \zeta (t, s) | ^ {\delta} + | \widetilde {\zeta} (t, s) | ^ {\delta} \Big) | \Delta \zeta^ {j} (t, s) | d s \Big ] ^ {2} \Big \} \\ \leqslant K \Big [ \Big (\int_ {r} ^ {T} e ^ {- k s} d s \Big) \Big (\int_ {r} ^ {T} e ^ {k s} \big (1 + | \zeta (t, s) | + | \widetilde {\zeta} (t, s) | \big) ^ {2} | \Delta y (s) | ^ {2} d s \Big) \\ \qquad + \sum_ {j \neq i} \Big (\int_ {r} ^ {T} e ^ {- k s} \Big (1 + | \zeta (t, s) | ^ {\delta} + | \widetilde {\zeta} (t, s) | ^ {\delta} \Big) ^ {2} d s \Big) \Big (\int_ {r} ^ {T} e ^ {k s} | \Delta \zeta^ {j} (t, s) | ^ {2} d s \Big) \Big ] \\ \leqslant \frac {K e ^ {- k r}}{k} \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s \\ \qquad + K \Big (\int_ {r} ^ {T} e ^ {- \frac {k}{1 - \delta} s} d s \Big) ^ {1 - \delta} \Big (\int_ {r} ^ {T} | \vartheta (t, s) d s \Big) ^ {\delta} \Big (\int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s \Big) \\ \leqslant \frac {K e ^ {- k r}}{k} \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s + \frac {K e ^ {- k r}}{k ^ {1 - \delta}} \Big (\int_ {r} ^ {T} \vartheta (t, s) d s \Big) ^ {\delta} \Big (\int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s \Big), \end{array}
$$

where $\vartheta ( t , s ) \overset { \triangle } { = } 1 + | \zeta ( t , s ) | ^ { 2 } + | \widetilde { \zeta } ( t , s ) | ^ { 2 } , \ s \in [ t , T ]$ . Then, 

$$
\begin{array}{l} e ^ {k r} \left(\int_ {r} ^ {T} \left| \mathcal {G} ^ {i} (t, s) \right| d s\right) ^ {2} \\ \leqslant \frac {K}{k} \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s + \frac {K}{k ^ {1 - \delta}} \left(1 + \int_ {r} ^ {T} \vartheta (t, s) d s\right) \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s. \end{array}\tag{3.45}
$$

Thus, we also have that for each $s \in [ t , T ]$ 

$$
\begin{array}{l} e ^ {\frac {k s}{2}} \left(\int_ {s} ^ {T} \left| \mathcal {G} ^ {i} (t, u) \right| d u\right) ^ {2} \\ \leqslant \frac {K}{k} \int_ {s} ^ {T} e ^ {\frac {k u}{2}} \vartheta (t, u) | \Delta y (u) | ^ {2} d u + \frac {K}{k ^ {1 - \delta}} \left(1 + \int_ {s} ^ {T} \vartheta (t, u) d u\right) \int_ {s} ^ {T} e ^ {\frac {k u}{2}} | \Delta \zeta (t, u) | ^ {2} d u. \end{array}
$$

It then follows from the above inequality that 

$$
\begin{array}{l} \int_ {r} ^ {T} k e ^ {k s} \Big (\int_ {s} ^ {T} \big | \mathcal {G} ^ {i} (t, u) \big | d u \Big) ^ {2} d s \leqslant K \int_ {r} ^ {T} \Big (e ^ {\frac {k s}{2}} \int_ {s} ^ {T} e ^ {\frac {k u}{2}} \vartheta (t, u) | \Delta y (u) | ^ {2} d u \Big) d s \\ \qquad + \frac {K}{k ^ {1 - \delta}} \Big (1 + \int_ {r} ^ {T} \vartheta (t, s) d s \Big) \int_ {r} ^ {T} \Big (k e ^ {\frac {k s}{2}} \int_ {s} ^ {T} e ^ {\frac {k u}{2}} | \Delta \zeta (t, u) | ^ {2} d u \Big) d s. \\ = \frac {2 K}{k} \Big (e ^ {\frac {k s}{2}} \int_ {s} ^ {T} e ^ {\frac {k u}{2}} \vartheta (t, u) | \Delta y (u) | ^ {2} d u \Big | _ {r} ^ {T} + \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s \Big) \\ \qquad + \frac {K}{k ^ {1 - \delta}} \Big (1 + \int_ {r} ^ {T} \vartheta (t, s) d s \Big) \Big (2 e ^ {\frac {k s}{2}} \int_ {s} ^ {T} e ^ {\frac {k u}{2}} | \Delta \zeta (t, u) | ^ {2} d u \Big | _ {r} ^ {T} + 2 \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s \Big) \\ \leqslant \frac {K}{k} \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s + \frac {K}{k ^ {1 - \delta}} \Big (1 + \int_ {r} ^ {T} \vartheta (t, s) d s \Big) \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s. \end{array}\tag{3.46}
$$

Now, we substitute (3.45) and (3.46) into (3.44) to obtain that 

$$
\begin{array}{l} e ^ {k r} | \Delta \eta^ {i} (t, r) | ^ {2} + \mathbb {E} _ {r} ^ {t, i} \left[ \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, s) | ^ {2} d s \right] \\ \leqslant \frac {K}{k} \mathbb {E} _ {r} ^ {t, i} \left[ \int_ {r} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s \right] \\ + \frac {K}{k ^ {1 - \delta}} \mathbb {E} _ {r} ^ {t, i} \left[ \left(1 + \int_ {r} ^ {T} \vartheta (t, s) d s\right) \int_ {r} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s \right]. \end{array}\tag{3.47}
$$

## Step 3. Contraction mapping.

By the definitions of $\vartheta ( \cdot , \cdot ) , \mathbb { E } ^ { t , i } [ \cdot ]$ and $\mathbb { P } ^ { t , i }$ together with (2.3), (3.35), (3.38) and the energy inequality, it follows that for each $i = 1 , \cdots , n$ , each $t \in [ 0 , T ]$ and each $\tau \in \mathcal { T } [ t , T ]$ 

$$
\left\| e ^ {\frac {k \cdot}{2}} \Delta \zeta^ {i} (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant K \sup _ {\tau \in \mathcal {T} [ t, T ]} \left\| \mathbb {E} _ {\tau} ^ {t, i} \left[ \int_ {\tau} ^ {T} e ^ {k s} | \Delta \zeta^ {i} (t, s) | ^ {2} d s \right] \right\| _ {\infty},\tag{3.48}
$$

and 

$$
\mathbb {E} _ {\tau} ^ {t, i} \left[ \int_ {\tau} ^ {T} \vartheta (t, s) d s \right] \leqslant K \left(1 + \| \zeta (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} + \| \widetilde {\zeta} (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2}\right) \leqslant K,
$$

$$
\mathbb {E} _ {\tau} ^ {t, i} \left[ \left(1 + \int_ {\tau} ^ {T} \vartheta (t, s) d s\right) ^ {2} \right] \leqslant K \left(1 + \| \zeta (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {4} + \| \widetilde {\zeta} (t, \cdot \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {4}\right) \leqslant K,
$$

$$
\mathbb {E} _ {\tau} ^ {t, i} \left[ \left(\int_ {\tau} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s\right) ^ {2} \right] \leqslant K \left\| e ^ {\frac {k}{2}} \Delta \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {4},
$$

and then, by virtue of Hölder’s inequality, we have 

$$
\mathbb {E} _ {\tau} ^ {t, i} \left[ \int_ {\tau} ^ {T} e ^ {k s} \vartheta (t, s) | \Delta y (s) | ^ {2} d s \right] \leqslant K \left\| e ^ {\frac {k \cdot}{2}} \Delta y (\cdot) \right\| _ {L _ {\mathbb {F}} ^ {\infty} (t, T; \mathbb {R} ^ {n})} ^ {2},\tag{3.49}
$$

and 

$$
\mathbb {E} _ {\tau} ^ {t, i} \left[ \left(1 + \int_ {\tau} ^ {T} \vartheta (t, s) d s\right) \int_ {\tau} ^ {T} e ^ {k s} | \Delta \zeta (t, s) | ^ {2} d s \right] \leqslant K \left\| e ^ {\frac {k \cdot}{2}} \Delta \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2}.\tag{3.50}
$$

Note that (3.47) holds still when r is replaced with any $\tau \in \mathcal { T } [ t , T ]$ . It follows from (3.48)--(3.50) that for almost every $t \in [ 0 , T ]$ and $i = 1 , \cdots , n$ 

$$
\begin{array}{l} e ^ {k t} | \Delta \eta^ {i} (t, t) | ^ {2} + \left\| e ^ {\frac {k \cdot}{2}} \Delta \zeta^ {i} (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \\ \leqslant \frac {K}{k} \left\| e ^ {\frac {k \cdot}{2}} \Delta y (\cdot) \right\| _ {L _ {\mathbb {F}} ^ {\infty} (t, T; \mathbb {R} ^ {n})} ^ {2} + \frac {K}{k ^ {1 - \delta}} \left\| e ^ {\frac {k \cdot}{2}} \Delta \zeta (t, \cdot) \right\| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2}. \end{array}
$$

Picking k large enough, we obtain 

$$
\left\| (Y (\cdot) - \widetilde {Y} (\cdot), Z (\cdot , \cdot) - \widetilde {Z} (\cdot , \cdot)) \right\| _ {\mathcal {B} _ {k}} \leqslant \frac {1}{2} \left\| (y (\cdot) - \widetilde {y} (\cdot), z (\cdot , \cdot) - \widetilde {z} (\cdot , \cdot)) \right\| _ {\mathcal {B} _ {k}}.
$$

This means that Γ is a contraction mapping on the convex closed $\mathcal { B }$ under the norm $\| \cdot \| _ { \mathcal { B } _ { k } }$ which is just the desired result. The proof is then complete. 

Remark 3.4. Let us make some comparisons with the relevant literature on quadratic growth BSVIEs. 

(i) In [24], multi-dimensional BSVIEs were studied when the generator is allowed to depend on the diagonal value $Z ( s , s )$ . Certain differentiability on the generator was assumed. In addition, the approach used relies on the interesting ideas developed in [39] where the relevant data are assumed to be bounded and sufficiently small. 

(ii) In [43], one-dimensional BSVIEs (1.1) with quadratic growth were investigated. In contrast, our assumption (3.3) in Theorem 3.3 is weaker than that in [43, Theorem 3.5] even in the one-dimensional framework 

Remark 3.5. One crucial step for the proof of Theorem 3.3 is the estimate (3.47). To establish that, we have borrowed some interesting ideas in [36, Lemma 3.1]. In the above proof, we have imposed the element in $\mathcal { B }$ with a new equivalent norm in (3.32). This helps us bypass the using stochastic Fredholm integral equations, and simplify the arguments as in [43] and [55]. Such equivalent norm techniques also appeared in e.g. [52]. However, we have to introduce more delicate arguments due to our quadratic growth framework. 

## 3.2. A mixed case oflinear and quadratic growth

Note that due to the diagonally strictly quadratic condition in (H3.1), Theorem 3.3 could not cover the classical case of $z \mapsto g ( t , s , y , z )$ growing linearly. To fill this gap, in this subsection, we are going to consider a class of multi-dimensional coupled BSVIEs for which some components of the generator have linear growth z, and others have diagonally no more than quadratic growth in z. 

To begin with, let us first recall the multi-dimensional BSDEs: 

$$
Y (t) = \xi + \int_ {t} ^ {T} f (s, Y (s), Z (s)) d s - \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ],\tag{3.51}
$$

where the free term $\xi$ is an $\mathcal { F } _ { T } \mathrm { - m e a s u r a b l e }$ $\mathbb { R } ^ { n }$ -valued random variable, and the generator $f : [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \times \Omega \to \mathbb { R } ^ { n }$ has the property that $s \mapsto f ( s , y , z )$ is $\mathbb { F }$ -progressively measurable for all $( y , z ) \in \mathbb { R } ^ { n } \times \mathbb { R } ^ { n }$ . We emphasize that in the literature, with bounded and/or some unbounded terminal states, only the following three mutually exclusive cases were studied: For the map $z \mapsto f ( s , y , z )$ 

• It has a linear growth (see the classical literature [33,13]); 

• It is diagonally strictly quadratic, and sub-quadratically for off-diagonal components (see [16]); 

• It is diagonally no more than quadratic growth and with bounded for off-diagonal components (see [27,16]) 

We now would like to look at the mixed case of BSVIEs by which we mean that some components of the generator f have linear growth in z and the other components have at most quadratic growth (not necessarily strict) in z in a special way. More precisely, after a possible relabeling, we have the following assumptions on the generator f of BSDE (3.51). 

(H3.2) There exist a non-negative valued process $\alpha ( \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; L ^ { 1 } ( 0 , T ; \mathbb { R } ) )$ , an increasing deterministic function $\phi : \mathbb { R } \to \mathbb { R } _ { + }$ and a constant $\beta > 0$ such that for all $( t , y , z ) \in [ 0 , T ] \times \mathbb { R } ^ { n } \times$ $\mathbb { R } ^ { n }$ 

$$
\left| f ^ {i} (t, y, z) \right| \leqslant \alpha (t) + \phi (| y |) + \beta \left(| z | + \left| z ^ {i} \right| ^ {2}\right), \quad 1 \leqslant i \leqslant n,\tag{3.52}
$$

and for some $k = 0 , 1 , 2 , \cdots , n$ 

$$
\left\{ \begin{array}{l} \operatorname{sgn} \left(y ^ {i}\right) f ^ {i} (t, y, z) \leqslant \alpha (t) + \beta \big (| y | + | z ^ {i} | ^ {2} \big), \qquad 1 \leqslant i \leqslant k, \\ \operatorname{sgn} \left(y ^ {i}\right) f ^ {i} (t, y, z) \leqslant \alpha (t) + \beta \Big (| y | + \sum_ {j = k + 1} ^ {n} | z ^ {j} | \Big), \qquad k + 1 \leqslant i \leqslant n. \end{array} \right.\tag{3.53}
$$

Here, $k = 0$ means that the first condition in (3.53) is absent, and $k = n$ means that the second condition in (3.53) is absent. In addition, there exists a $\delta \in [ 0 , 1 )$ such that for each $t \in [ 0 , T ]$ and $y , \bar { y } , z , \bar { z } \in \mathbb { R } ^ { n }$ 

$$
\begin{array}{l} | f ^ {i} (t, y, z) - f ^ {i} (t, \bar {y}, \bar {z}) | \leqslant \phi (| y | \vee | \bar {y} |) \Big [ \big (1 + | z | + | \bar {z} | \big) \big (| y - \bar {y} | + | z ^ {i} - \bar {z} ^ {i} | \big) \\ \qquad \qquad + \big (1 + | z | ^ {\delta} + | \bar {z} | ^ {\delta} \big) \sum_ {j \neq i} | z ^ {j} - \bar {z} ^ {j} | \Big ], \qquad 1 \leqslant i \leqslant n. \end{array}\tag{3.54}
$$

Note that in the case of $k = 0$ , (H3.2) fully encompass the classical linear growth case, and in the case of $k = n$ , the generator satisfying (H3.2) is diagonally no more than quadratic growth and off-diagonally bounded with respect to z, while in the case of $1 \leqslant k \leqslant n - 1$ , (H3.2) is the mixed case of linear and quadratic growth. It is expected that the mixed case would be explored to solve some practical problems in the future. 

Inspired by Lemma 2.7, the following establishes an a priori estimate on the solution of BSDE (3.51) under hypothesis (H3.2), and it is comparable with [16, Lemma 4.1]. 

Proposition 3.6. Let (H3.2) hold and $\xi \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; \mathbb { R } ^ { n } )$ . Assume thatfor some $T _ { 0 } \in [ 0 , T )$ ), BSDE (3.51) has an adapted solution $( Y ( \cdot ) , Z ( \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ T _ { 0 } , T ] ; \mathbb { R } ^ { n } ) ) \times \overline { { \mathbf { B M O } } } ( [ T _ { 0 } , T ] ; \mathbb { R } ^ { n } )$ on time interval $[ T _ { 0 } , T ]$ . Then, there exists an absolute constant K depending only on $( n , \beta , T , \xi , \alpha ( \cdot ) )$ and being independent of $T _ { 0 }$ such that 

$$
\| Y (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ T _ {0}, T ])} ^ {2} + \| Z (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ T _ {0}, T ]} ^ {2} \leqslant K.
$$

Proof. First of all, taking into account the first inequality in (3.53), together with BSDE (3.51), by virtue of Lemma 2.7 (or [15, Proposition 2.1]), taking $\delta = 1$ and 

$$
\alpha_ {0} (s) = \alpha (s) + \beta | Y (s) |,
$$

we have that for each $i = 1 , 2 , \cdots , k$ and $t \in [ T _ { 0 } , T ]$ 

$$
\begin{array}{l} \exp \Big (| Y ^ {i} (t) | \Big) + \mathbb {E} _ {t} \Big (\int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \Big) \leqslant K \mathbb {E} _ {t} \Big [ \exp \Big (K | \xi^ {i} | + K \int_ {t} ^ {T} \Big (\alpha (s) + \beta | Y (s) | \Big) d s \Big) \Big ] \\ \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \qquad \leqslant K \exp \Big (K \| \xi^ {i} \| _ {\infty} + K \int_ {t} ^ {T} \| Y (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} d s \Big), \end{array}\tag{3.55}
$$

and then 

$$
| Y ^ {i} (t) | \leqslant K + K \int_ {t} ^ {T} \| Y (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} d s.\tag{3.56}
$$

$$
\sum_ {j = 1} ^ {k} \| Z ^ {j} (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant K \exp \left(K \int_ {t} ^ {T} \| Y (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} d s\right).\tag{3.57}
$$

Furthermore, in view of the second inequality of in (3.53), using Itô’s formula, Young’s inequality and Hölder’s inequality, we can deduce that for each $i = k + 1 , \cdots , n$ and $t \in [ T _ { 0 } , T ]$ 

$$
\begin{array}{l} | Y ^ {i} (t) | ^ {2} + \mathbb {E} _ {t} \Big [ \int_ {t} ^ {T} | Z ^ {i} (s) | ^ {2} d s \Big ] = \mathbb {E} _ {t} | \xi^ {i} | ^ {2} + \mathbb {E} _ {t} \Big [ \int_ {t} ^ {T} 2 Y ^ {i} (s) f ^ {i} (s, Y (s), Z (s)) d s \Big ] \\ \leqslant \| \xi \| _ {\infty} ^ {2} + \frac {1}{6} \| Y ^ {i} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + 6 \mathbb {E} _ {t} \Big \{\Big [ \int_ {t} ^ {T} \Big (\alpha (s) + \beta | Y (s) | + \beta \sum_ {j = k + 1} ^ {n} | Z ^ {j} (s) | \Big) d s \Big ] ^ {2} \Big \} \\ \leqslant K + \frac {1}{6} \| Y ^ {i} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} | Y ^ {j} (s) | ^ {2} d s + K \mathbb {E} _ {t} \Big [ \Big (\int_ {t} ^ {T} \sum_ {j = k + 1} ^ {n} | Z ^ {j} (s) | d s \Big) ^ {2} \Big ]. \end{array}\tag{3.58}
$$

With the last inequality (3.58) in hand, using a similar computation to step 2 in the proof of Theorem 3.3 and using Hölder’s inequality we deduce that for each $i = k + 1 , \cdots , n$ and $t \in$ $[ T _ { 0 } , T ]$ 

$$
\begin{array}{l} | \bar {Y} ^ {i} (t) | ^ {2} + \mathbb {E} _ {t} \Big [ \int_ {t} ^ {T} | \bar {Z} ^ {i} (s) | ^ {2} d s \Big ] \\ \leqslant 3 K e ^ {\rho T} + \frac {1}{2} \| \bar {Y} ^ {i} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} | \bar {Y} ^ {j} (s) | ^ {2} d s + \frac {1}{2 n ^ {2}} \mathbb {E} _ {t} \Big [ \int_ {t} ^ {T} \Big (\sum_ {j = k + 1} ^ {n} | \bar {Z} ^ {j} (s) | \Big) ^ {2} d s \Big ] \\ \leqslant K + \frac {1}{2} \| \bar {Y} ^ {i} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s + \frac {1}{2 n} \sum_ {j = k + 1} ^ {n} \| \bar {Z} ^ {j} (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2}, \end{array}
$$

where $\rho > 0$ only depends on $n , \beta$ 

$$
\bar {Y} ^ {i} (s) \stackrel {\triangle} {=} e ^ {\frac {\rho s}{2}} Y ^ {i} (s) \text { and } \bar {Z} ^ {i} (s) \stackrel {\triangle} {=} e ^ {\frac {\rho s}{2}} Z ^ {i} (s), s \in [ t, T ].
$$

Thus, for each $i = k + 1 , \cdots , n$ , and each $t \in [ T _ { 0 } , T ]$ , we have 

$$
\begin{array}{l} \frac {1}{2} \| \bar {Y} ^ {i} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + \| \bar {Z} ^ {i} (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \\ \leqslant K + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s + \frac {1}{2 n} \sum_ {j = k + 1} ^ {n} \| \bar {Z} ^ {j} (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2}, \end{array}
$$

and then 

$$
\begin{array}{l} \sum_ {j = k + 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} + \sum_ {j = k + 1} ^ {n} \| \bar {Z} ^ {j} (\cdot) \| _ {\overline {{\mathrm{BMO}}} ([ t, T ])} ^ {2} \\ \leqslant K + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s. \end{array}\tag{3.59}
$$

On the other hand, by (3.56) and Hölder’s inequality we deduce that for each $i = 1 , \cdots , k$ and $t \in [ T _ { 0 } , T ]$ 

$$
| \bar {Y} ^ {i} (t) | ^ {2} \leqslant K + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s,
$$

and then 

$$
\sum_ {j = 1} ^ {k} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} \leqslant K + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s.\tag{3.60}
$$

Combining (3.59) and (3.60) yields that 

$$
\sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} \leqslant K + K \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ s, T ])} ^ {2} d s, t \in [ T _ {0}, T ].\tag{3.61}
$$

It then follows from Gronwall’s inequality that 

$$
\sum_ {j = 1} ^ {n} \| \bar {Y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} \leqslant K, t \in [ T _ {0}, T ].\tag{3.62}
$$

Finally, combining (3.57), (3.59) and (3.62) yields that 

$$
\sum_ {j = 1} ^ {n} \| \bar {Z} ^ {j} (\cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant K, t \in [ T _ {0}, T ].\tag{3.63}
$$

Thus, the desired conclusion follows from (3.62)--(3.63) immediately. 

The following existence and uniqueness result on the bounded solution of multi-dimensional BSDEs strengthens [16, Theorem 2.4], which amounts to saying $k = n$ in (H3.2) 

Theorem 3.7. Let (H3.2) hold. Then, for any $\xi \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( \Omega ; \mathbb { R } ^ { n } )$ , BSDE (3.51) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ 0 , T ] ; \mathbb { R } ^ { n } ) ) \times \mathbf { \bar { B } } \mathbf { M } \mathbf { O } ( [ 0 , T ] ; \mathbb { R } ^ { n } )$ 

Proof. In view of [16, Theorem 2.1], Proposition 3.6 and the proof of [16, Theorem 2.4], the desired conclusion follows immediately. 

Now, let us come back the study on BSVIEs, and introduce the following assumption on the generator g of BSVIE (1.1), which is comparable with (H3.2). 

(H3.3) Let (H3.1) hold with (3.2) replaced by the following: For some $k = 0 , 1 , 2 , \cdots , n$ and each $( t , s , y , z ) \in \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n }$ , it holds that 

$$
\left\{ \begin{array}{l} | g ^ {i} (t, s, y, z) | \leqslant \alpha (t, s) + \beta \big (| y | + | z ^ {i} | ^ {2} \big), \qquad 1 \leqslant i \leqslant k, \\ | g ^ {i} (t, s, y, z) | \leqslant \alpha (t, s) + \beta \Big (| y | + \sum_ {j = k + 1} ^ {n} | z ^ {j} | \Big), \qquad k + 1 \leqslant i \leqslant n. \end{array} \right.\tag{3.64}
$$

Like (H3.2), when $k = 0 ,$ , the first condition in (3.64) is absent and when $k = n$ , the second condition of (3.64) is absent. The following Proposition 3.8 is comparable with the previous Proposition 3.1. 

Proposition 3.8. Let (H3.3) hold. Then,for each ψ $( \cdot ) \in L _ { \mathcal { F } _ { T } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ and $y ( \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ BSVIE (3.6) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times { \overline { { \mathbf { B M O } } } } ( \Delta ^ { * } [ 0 , T ]$ $\mathbb { R } ^ { n } )$ 1 . Furthermore, there exists a constant $\rho > 0$ depending on $( n , \beta )$ , and a constan $K _ { 0 } > 0 d e \mathrm { . }$ pending only on $( \psi ( \cdot ) , \alpha ( \cdot , \cdot ) )$ and $( \beta , n , T )$ such that with 

$$
\bar {y} (t) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} y (t), \quad \bar {Y} (t) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} Y (t), \quad \bar {Z} (t, s) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} Z (t, s), \quad (t, s) \in \Delta^ {*} [ 0, T ],
$$

as long as 

$$
\| \bar {y} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (t, T; \mathbb {R} ^ {n})} ^ {2} \leqslant K _ {0} e ^ {K _ {0} (T - t)}, \quad \text { a.e. } t \in [ 0, T ],
$$

it holds that 

$$
\| \bar {Y} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (t, T; \mathbb {R} ^ {n})} ^ {2} \leqslant K _ {0} e ^ {K _ {0} (T - t)}, \quad \text { a.e. } t \in [ 0, T ],
$$

and 

$$
\| \bar {Z} (\cdot , \cdot) \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} ^ {2} \leqslant K _ {0} \exp \left(K _ {0} e ^ {K _ {0} T}\right) + K _ {0} e ^ {K _ {0} T} =: \bar {K} _ {0}.
$$

Proof. In view of (H3.3), it follows from Theorem 3.7 that for almost every $t \in [ 0 , T ]$ , the following BSDE 

$$
\eta (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \zeta (t, s)) d s - \int_ {r} ^ {T} \zeta (t, s) d W (s), r \in [ t, T ]\tag{3.65}
$$

admits a unique solution $( \eta ( t , \cdot ) , \zeta ( t , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \times \mathbf { \widetilde { B } } \mathbf { M } \mathbf { \overline { { O } } } ( [ t , T ] ; \mathbb { R } ^ { n } )$ . Moreover, by Proposition 3.6 we know that there exists a constant $K > 0$ depending only on $\| y ( \cdot ) \| _ { L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) }$ and $( \alpha ( \cdot , \cdot ) , \psi ( \cdot ) , \beta , n , T )$ such that 

$$
\| \eta (t, \cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C ([ t, T ])} + \| \zeta (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} \leqslant K, \quad \text { a.e. } t \in [ 0, T ].
$$

Let 

$$
Y (t) = \eta (t, t), \quad Z (t, s) = \zeta (t, s), \quad (t, s) \in \Delta^ {*} [ 0, T ].\tag{3.66}
$$

Then $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathrm { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ is an adapted solution of BSVIE (3.6). Moreover, in view of Theorem 3.7 again, a same argument as in Proposition 3.1 yields the uniqueness of the solution of BSVIE (3.6). 

Finally, in view of (3.64), using a similar argument to obtain (3.57), (3.59) and (3.61), we can deduce that there exists a constant $K _ { 0 } > 0$ depending only on $( \alpha ( \cdot , \cdot ) , \psi ( \cdot ) , \beta , n , T )$ such that for almost every $t \in [ 0 , T ]$ 

$$
\sum_ {j = 1} ^ {k} \| \zeta^ {j} (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant K _ {0} \exp \left(K _ {0} \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| y ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (s, T; \mathbb {R})} d s\right),\tag{3.67}
$$

$$
\sum_ {j = k + 1} ^ {n} \| \bar {\zeta} ^ {j} (t, \cdot) \| _ {\overline {{\mathrm{BMO}}} [ t, T ]} ^ {2} \leqslant K _ {0} + K _ {0} \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (s, T; \mathbb {R})} ^ {2} d s\tag{3.68}
$$

and 

$$
\sum_ {j = 1} ^ {n} \| \bar {\eta} ^ {j} (t, \cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (\Omega ; C [ t, T ])} ^ {2} \leqslant K _ {0} + K _ {0} \int_ {t} ^ {T} \sum_ {j = 1} ^ {n} \| \bar {y} ^ {j} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (s, T; \mathbb {R})} ^ {2} d s,\tag{3.69}
$$

where for each $j = 1 , \cdots , n$ 

$$
\bar {y} ^ {j} (s) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} y ^ {j} (s), \bar {\eta} ^ {j} (t, s) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} \eta^ {j} (t, s) \text {and} \bar {\zeta} ^ {j} (t, s) \stackrel {{\triangle}} {{=}} e ^ {\frac {\rho s}{2}} \zeta^ {j} (t, s), s \in (t, T ].
$$

Thus, in view of (3.30), the desired assertion follows from (3.66)--(3.69) immediately. 

The following Theorem 3.9 is comparable with the previous Theorem 3.3, which is the main result of this subsection. 

Theorem 3.9. Let (H3.3) hold. Then, for each $\psi ( \cdot ) \in L ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } )$ ), BSVIE (1.1) admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in L _ { \mathbb { F } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathrm { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ 

Proof. Let $K _ { 0 } , \bar { K } _ { 0 }$ and $\rho$ be the constants in Proposition 3.8. It is clear that 

$$
\begin{array}{l} \mathcal {B} \triangleq \Big \{U (\cdot), V (\cdot , \cdot)) \in L _ {\mathbb {F}} ^ {\infty} (0, T; \mathbb {R} ^ {n}) \times \overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ]; \mathbb {R} ^ {n})   \big | \\ \quad \| \bar {U} (\cdot) \| _ {L _ {\mathbb {F}} ^ {\infty} (t, T; \mathbb {R} ^ {n})} ^ {2} \leqslant K _ {0} e ^ {K _ {0} (T - t)},    \text { a.e. }   t \in [ 0, T ]    \text { and }    \| \bar {V} (\cdot , \cdot) \| _ {\overline {{\mathrm{BMO}}} (\Delta^ {*} [ 0, T ])} ^ {2} \leqslant \bar {K} _ {0}, \\ \quad \text { where   for   each }   t \in [ 0, T ],    \bar {U} (s) \triangleq e ^ {\frac {k s}{2}} U (s)    \text { and }    \bar {V} (t, s) \triangleq e ^ {\frac {k s}{2}} V (t, s),    s \in (t, T ] \Big \} \end{array}
$$

is a convex closed set in Banach space $L _ { \mathbb { R } } ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) \times \overline { { \mathbf { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ ). By Proposition 3.8 we know that for each $( y ( \cdot ) , z ( \cdot , \cdot ) ) \in \bar { \mathcal { B } }$ , the following BSVIE 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ]
$$

admits a unique adapted solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) ) \in \mathcal { B }$ . That is to say, the map 

$$
\Gamma \big (y (\cdot), z (\cdot , \cdot) \big) := \big (Y (\cdot), Z (\cdot , \cdot) \big), \forall \big (y (\cdot), z (\cdot , \cdot) \big) \in \mathscr {B}
$$

is well defined and stable in ${ \mathcal { B } } .$ . The rest proof runs as in Theorem 3.3. 

## 4. Multi-dimensional BSVIEs with unbounded free terms

In this section, we are going to investigate multi-dimensional BSVIEs with unbounded free terms. We will treat the quadratic and sub-quadratic cases in a unified framework. Therefore, in this section, we let $\delta \in ( 0 , 1 ]$ , allowing $\delta = 1$ (which corresponds to the quadratic case). 

We first introduce the following assumption on the generator $g$ of BSVIEs (1.1) which is comparable with assumptions (H2.2)--(H2.4) for BSDEs. 

(H4.1) The map $g : \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n } \to \mathbb { R } ^ { n }$ is measurable so that $s \mapsto g ( t , s , y , z )$ is $\mathbb { F } \mathrm { - }$ progressively measurable on $[ t , T ]$ for each $( t , y , z ) \in [ 0 , T ) \times \mathbb { R } ^ { n } \times \mathbb { R } ^ { n }$ . There exist constants $\beta > 0 , \delta \in ( 0 , 1 ]$ and a non-negative process $\alpha : \Delta ^ { * } [ 0 , T ] \times \Omega  \mathbb { R } _ { + }$ with $s \mapsto \alpha ( t , s )$ being F-progressively measurable on $[ t , T ]$ , and with 

$$
\mathbb {E} \left\{\operatorname * {e s s s u p} _ {t \in [ 0, T ]} \left[ \exp \left(p \left| \int_ {t} ^ {T} \alpha (t, s) d s \right| ^ {\frac {2 \delta}{1 + \delta}}\right) \right] \right\} <   \infty , \quad \forall p \geqslant 1,
$$

such that $g ( t , s , y , z ) \overset { \Delta } { = } ( g ^ { 1 } ( t , s , y , z ^ { 1 } ) , \cdots , g ^ { n } ( t , s , y , z ^ { n } ) ) ^ { \top }$ with 

$$
\begin{array}{l l} | g ^ {i} (t, s, y, z ^ {i}) | \leqslant \alpha (t, s) + \beta \big (| y | + | z ^ {i} | ^ {1 + \delta} \big), & \forall (t, s, y, z) \in \Delta^ {*} [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R} ^ {n}, 1 \leqslant i \leqslant n, \\ | g (t, s, y, z) - g (t, s, \bar {y}, z) | \leqslant \beta | y - \bar {y} |, & \forall (t, s) \in \Delta^ {*} [ 0, T ], y, \bar {y}, z \in \mathbb {R} ^ {n}, \end{array}\tag{4.1}
$$

and 

$$
\begin{array}{c} g ^ {i} (t, s, y, (1 - \theta) z ^ {i} + \theta \bar {z} ^ {i}) - \theta g ^ {i} (t, s, y, \bar {z} ^ {i}) \leqslant (1 - \theta) \big [ \alpha (t, s) + \beta \big (| y | + | z ^ {i} | ^ {1 + \delta} \big) \big ], \\ \forall (t, s) \in \Delta^ {*} [ 0, T ], y, z, \bar {z} \in \mathbb {R} ^ {n}, \theta \in (0, 1), 1 \leqslant i \leqslant n. \end{array}\tag{4.2}
$$

Relevant to the above, let us introduce the following hypothesis. 

(H4.1)<sup></sup> Let (H4.1) hold with (4.2) replaced by the following: For each $i = 1 , 2 , \cdots , n$ , either 

$$
\begin{array}{r} g ^ {i} (t, s, y, (1 - \theta) z ^ {i} + \theta \bar {z} ^ {i}) - \theta g ^ {i} (t, s, y, \bar {z} ^ {i}) \leqslant (1 - \theta) \big [ \alpha (t, s) + \beta \big (| y | + | z ^ {i} | ^ {1 + \delta} \big) \big ], \\ \forall (t, s) \in \Delta^ {*} [ 0, T ], y, z, \bar {z} \in \mathbb {R} ^ {n}, \theta \in (0, 1), \end{array}\tag{4.3}
$$

or 

$$
\begin{array}{c} g ^ {i} (t, s, y, (1 - \theta) z ^ {i} + \theta \bar {z} ^ {i}) - \theta g ^ {i} (t, s, y, \bar {z} ^ {i}) \geqslant - (1 - \theta) \big [ \alpha (t, s) + \beta \big (| y | + | z ^ {i} | ^ {1 + \delta} \big) \big ], \\ \forall (t, s) \in \Delta^ {*} [ 0, T ], y, z, \bar {z} \in \mathbb {R} ^ {n}, \theta \in (0, 1). \end{array}\tag{4.4}
$$

Although (H4.1)<sup></sup> seems to be a little general than (H4.1), we now show that actually they are equivalent after some minor modifications. In fact, by relabeling, we may assume that for some $k = 0 , 1 , 2 , \cdots , n$ , one has (4.3) holds for $1 \leqslant i \leqslant k$ , and (4.4) holds for $k + 1 \leqslant i \leqslant n . { \mathrm { I f } } k = 0 .$ it means that for all $i = 1 , 2 , \cdots , n , ( 4 . 4 )$ holds, and if $k = n$ , it means that for al $i = 1 , 2 , \cdots , n$ (4.3) holds. Now, we define 

$$
\bar {z} = (\bar {z} ^ {1}, \dots , \bar {z} ^ {k}, \bar {z} ^ {k + 1}, \dots , \bar {z} ^ {n}) ^ {\top} = (z ^ {1}, \dots , z ^ {k}, - z ^ {k + 1}, \dots , - z ^ {n}) ^ {\top},
$$

$$
\bar {y} = (\bar {y} ^ {1}, \dots , \bar {y} ^ {k}, \bar {y} ^ {k + 1}, \dots , \bar {y} ^ {n}) ^ {\top} = (y ^ {1}, \dots , y ^ {k}, - y ^ {k + 1}, \dots , - y ^ {n}) ^ {\top},
$$

$$
\bar {g} ^ {i} (t, s, y, z ^ {i}) = g ^ {i} (t, s, \bar {y}, \bar {z} ^ {i}), \quad 1 \leqslant i \leqslant k,
$$

$$
\bar {g} ^ {i} (t, s, y, z ^ {i}) = - g ^ {i} (t, s, \bar {y}, \bar {z} ^ {i}), \quad k + 1 \leqslant i \leqslant n.
$$

Then (H4.1)<sup></sup> holds for $g ( t , s , y , z )$ if and only if (H4.1) holds for $\bar { g } ( t , s , \bar { y } , \bar { z } )$ 

Next, we introduce the following hypothesis. 

(H4.2) Let (H4.1) hold with (4.2) replaced by the following: for each $i = 1 , 2 , \cdots , n$ , and each $( t , s , y ) \in \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { n } , z ^ { i } \mapsto g ^ { i } ( t , s , y , z ^ { i } )$ be convex, or concave. 

It is clear that when (H4.2) holds, then (H4.1)<sup></sup> must hold for g. Hence, (H4.1) (or (H4.1)<sup></sup>) is not very restrictive. 

Further, if the generator g satisfies (4.3) or (4.4), then $g ^ { i } ( t , s , y , \cdot )$ is locally Lipschitz continuous for each $( t , s , y ) \in \Delta ^ { * } [ 0 , T ] \times \mathbb { R } ^ { n }$ and each $i = 1 , 2 , \cdots , n .$ . We only verify the case of (4.3). The other case can be proved in the same way. Suppose that (4.3) holds. For each fixed $z _ { 0 } \in \mathbb { R }$ , let 

$$
\widetilde {g} ^ {i} (t, s, y, z) \stackrel {\triangle} {=} g ^ {i} (t, s, y, z _ {0} + z) - g ^ {i} (t, s, y, z _ {0}), \quad \forall (t, s, y, z) \in \Delta^ {*} [ 0, T ] \times \mathbb {R} ^ {n} \times \mathbb {R}, 1 \leqslant i \leqslant n.
$$

By (4.3), for each $( z _ { 1 } , z _ { 2 } ) \in \mathbb { R } \times \mathbb { R }$ and $\theta \in ( 0 , 1 )$ , we have $\widetilde { g } ^ { i } ( t , s , y , 0 ) = 0$ and 

$$
\begin{array}{l} \widetilde {g} ^ {i} (t, s, y, (1 - \theta) z _ {1} + \theta z _ {2}) - \theta \widetilde {g} ^ {i} (t, s, y, z _ {2}) \\ = g ^ {i} (t, s, y, (1 - \theta) (z _ {0} + z _ {1}) + \theta (z _ {0} + z _ {2})) - \theta g ^ {i} (t, s, y, z _ {0} + z _ {2}) - (1 - \theta) g ^ {i} (t, s, y, z _ {0}) \\ \leqslant (1 - \theta) \big (\alpha (t, s) + \beta | y | + \beta | z _ {0} + z _ {1} | ^ {1 + \delta} \big) + (1 - \theta) | g ^ {i} (t, s, y, z _ {0}) | \\ \leqslant (1 - \theta) \big (K (t, s, y, z _ {0}) + 2 ^ {\delta} \beta | z _ {1} | ^ {1 + \delta} \big), \end{array}\tag{4.5}
$$

with 

$$
K (t, s, y, z _ {0}) = \alpha (t, s) + \beta | y | + 2 ^ {\delta} \beta | z _ {0} | ^ {1 + \delta} + | g ^ {i} (t, s, y, z _ {0}) |.
$$

Letting $z _ { 1 } = 1 , z _ { 2 } = 0 \ \mathrm { a n d } \ z _ { 1 } = 1 , z _ { 2 } = 1 - 1 / \theta$ in (4.5) respectively yields that for each $\theta \in$ $( 0 , 1 )$ 

$$
\widetilde {g} ^ {i} (t, s, y, 1 - \theta) \leqslant \bigl (K (t, s, y, z _ {0}) + 2 ^ {\delta} \beta \bigr) (1 - \theta)
$$

and 

$$
\widetilde {g} ^ {i} (t, s, y, 1 - \frac {1}{\theta}) \geqslant - (K (t, s, y, z _ {0}) + 2 ^ {\delta} \beta) \left| 1 - \frac {1}{\theta} \right|,
$$

which means that 

$$
\left. \right.\left| g ^ {i} (t, s, y, z _ {0} + z) - g ^ {i} (t, s, y, z _ {0}) \right| = \left| \widetilde {g} ^ {i} (t, s, y, z) \right| \leqslant \left(K (t, s, y, z _ {0}) + 2 ^ {\delta} \beta\right) | z |, \quad \forall z \in (- 1, 1).
$$

This gives the local Lipschitz of $g ^ { i } ( t , s , y , \cdot )$ 

In what follows, we use $K > 0$ to represent a generic positive constant depending only on $( \beta , \delta , T , n )$ which could be different from line to line, and if it also depends on $p _ { : }$ , we will denote it by $K _ { p }$ . In addition, for notational convenience, we will frequently use the following function 

$$
\Phi_ {\lambda} (x; \mu) \stackrel {\triangle} {=} \exp (\mu x ^ {\lambda}), \quad \forall x, \mu \geqslant 0, \lambda > 0.\tag{4.6}
$$

Note that for each $x _ { 1 } , x _ { 2 } , \mu \geqslant 0$ and $\lambda \in ( 0 , 1 ]$ , 

$$
\Phi_ {\lambda} (x _ {1} + x _ {2}; \mu) \leqslant \Phi_ {\lambda} (x _ {1}; \mu) \Phi_ {\lambda} (x _ {2}; \mu).\tag{4.7}
$$

Proposition 4.1. Let (H4.1) hold and $\textstyle \lambda { \overset { \Delta } { = } } { \frac { 2 \delta } { 1 + \delta } }$ . Then,for any 

$$
\psi (\cdot) \in \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathcal {F} _ {T}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})), y (\cdot) \in \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})),
$$

thefollowing BSVIE 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ]\tag{4.8}
$$

admits a unique adapted solution 

$$
(Y (\cdot), Z (\cdot , \cdot)) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n}))) \right],
$$

such that $\eta ( t , \cdot ) \in \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ ) for almost every $t \in [ 0 , T ]$ , where 

$$
\eta (t, r) \stackrel {\triangle} {=} Y (t) - \int_ {t} ^ {r} g (t, s, y (s), Z (t, s)) d s + \int_ {t} ^ {r} Z (t, s) d W (s), r \in [ t, T ].\tag{4.9}
$$

Proof. Fix $y ( \cdot ) \in \bigcap _ { p \geq 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; L ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) )$ ). For each $i = 1 , \cdots , n$ , and almost every $t \in$ $[ 0 , T ]$ , it follows from (4.1) and (4.2) that 

$$
\left| g ^ {i} (t, s, y (s), z) \right| \leqslant \alpha (t, s) + \beta | y (s) | + \beta | z | ^ {1 + \delta}, \forall (s, z) \in [ t, T ] \times \mathbb {R},\tag{4.10}
$$

and 

$$
\begin{array}{c} g ^ {i} (t, s, y (s), (1 - \theta) z ^ {i} + \theta \bar {z} ^ {i}) - \theta g ^ {i} (t, s, y (s), \bar {z} ^ {i}) \leqslant (1 - \theta) \big [ \alpha (t, s) + \beta | y (s) | + \beta | z ^ {i} | ^ {1 + \delta} \big ], \\ \forall (t, s) \in \Delta^ {*} [ 0, T ], z, \bar {z} \in \mathbb {R} ^ {n}, \theta \in (0, 1), 1 \leqslant i \leqslant n. \end{array}\tag{4.11}
$$

Furthermore, due to integrability of $\alpha ( \cdot , \cdot ) , \psi ( \cdot )$ and $y ( \cdot )$ , by Hölder’s inequality we have 

$$
\mathbb {E} \left[ \Phi_ {\lambda} \left(| \psi^ {i} (t) | + \int_ {t} ^ {T} (\alpha (t, s) + \beta | y (s) |) d s; p\right) \right] <   + \infty , \forall p > 1.\tag{4.12}
$$

Then, by virtue of Proposition 2.5 we know that the following one-dimensional parameterized BSDE 

$$
\eta^ {i} (t, r) = \psi^ {i} (t) + \int_ {r} ^ {T} g ^ {i} (t, s, y (s), \zeta^ {i} (t, s)) d s - \int_ {r} ^ {T} \zeta^ {i} (t, s) d W (s), r \in [ t, T ]\tag{4.13}
$$

admits a unique adapted solution $( \eta ^ { i } ( t , \cdot ) , \zeta ^ { i } ( t , \cdot ) )$ ), taking value in $\mathbb { R } ^ { 2 }$ such that 

$$
\mathbb {E} \left[ \Phi_ {\lambda} \left(\sup _ {s \in [ t, T ]} | \eta^ {i} (t, s) |; p\right) + \left(\int_ {t} ^ {T} | \zeta^ {i} (t, s) | ^ {2} d t\right) ^ {\frac {p}{2}} \right] <   + \infty , \forall p > 1.
$$

Let 

$$
\eta (t, \cdot) \stackrel {{\triangle}} {{=}} (\eta^ {1} (t, \cdot), \dots , \eta^ {n} (t, \cdot)) ^ {\top} \text {and} \zeta (t, \cdot) \stackrel {{\triangle}} {{=}} (\zeta^ {1} (t, \cdot), \dots , \zeta^ {n} (t, \cdot) ^ {\top}.
$$

(4.14) 

Then, by virtue of Hölder’s inequality we know that for almost every $t \in [ 0 , T ] , ( \eta ( t , \cdot ) , \zeta ( t , \cdot ) )$ is the unique solution in the space $\Big [ \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \Big ] \times \Big [ \bigcap _ { p \geqslant 1 } L _ { \mathbb { F } } ^ { p } ( \Omega ; L ^ { 2 } ( t , T ; \mathbb { R } ^ { n } ) ) \Big ]$ of the following BSDE 

$$
\eta (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, y (s), \zeta (t, s)) d s - \int_ {r} ^ {T} \zeta (t, s) d W (s), r \in [ t, T ].\tag{4.15}
$$

Let 

$$
Y (t) = \eta (t, t), Z (t, s) = \zeta (t, s), (t, s) \in \Delta^ {*} [ 0, T ].\tag{4.16}
$$

Then, it follows from (4.15) and (4.16) that $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ solves BSVIE (4.8), and that the $\eta ( t , \cdot )$ defined in (4.9) equals to that in (4.15) and then it belongs to $\bigcap \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ 

Furthermore, define 

$$
\Psi_ {\lambda} (\nu) \stackrel {{\triangle}} {{=}} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Phi_ {\lambda} \left(| \psi (t) | + \int_ {t} ^ {T} \alpha (t, s) d s; \nu\right), \quad \nu \in [ 0, + \infty).\tag{4.17}
$$

In view of (4.10)--(4.13), by using Lemma 2.7 we can deduce that for each $i = 1 , \cdots , n$ , almost every $t \in [ 0 , T ]$ and each $p > 1$ 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| Y ^ {i} (t) |; 1 \Big) = \Phi_ {\lambda} \Big (| \eta^ {i} (t, t) |; 1 \Big) \leqslant K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} \Big (| \psi^ {i} (t) | + \int_ {t} ^ {T} (\alpha (t, s) + \beta | y (s) |) d s; K \Big) \Big ] \\ \leqslant K \mathbb {E} _ {t} \Big [ \Psi_ {\lambda} (K) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K \Big) \Big ] \end{array}
$$

and 

$$
\begin{array}{l} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\sup _ {s \in [ t, T ]} | \eta^ {i} (t, s) |; p \Big) \Big ] + \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z ^ {i} (t, s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant K \mathbb {E} \Big [ \Psi_ {\lambda} (K _ {p}) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K _ {p} \Big) \Big ], \end{array}
$$

and then, by virtue of Jensen’s inequality, Doob’s martingale inequality and Hölder’s inequality together with (4.14), (4.7) and (4.16), we have 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| Y (t) |; 1 \Big) \leqslant \Phi_ {\lambda} \Big (\sum_ {i = 1} ^ {n} | Y ^ {i} (t) |; 1 \Big) = \prod_ {i = 1} ^ {n} \Phi_ {\lambda} \Big (| Y ^ {i} (t) |; 1 \Big) \\ \leqslant \Big \{K \mathbb {E} _ {t} \Big [ \Psi_ {\lambda} (K) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K \Big) \Big ] \Big \} ^ {n} \leqslant K \mathbb {E} _ {t} \Big [ \Psi_ {\lambda} (K) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K \Big) \Big ], \\ \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y (t) |; p \Big) \Big ] = \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Phi_ {\lambda} \Big (| Y (t) |; p \Big) \Big ] \\ \leqslant K _ {p} \mathbb {E} \Big \{\operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Big (\mathbb {E} _ {t} \Big [ \Psi_ {\lambda} (K) \Phi_ {\lambda} \Big (\int_ {0} ^ {T} | y (s) | d s; K \Big) \Big ] \Big) ^ {p} \Big \} \\ \leqslant K _ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (K _ {p}) \Phi_ {\lambda} \Big (\int_ {0} ^ {T} | y (s) | d s; K _ {p} \Big) \Big ] \end{array}\tag{4.18}
$$

(4.19) 

and 

$$
\begin{array}{l} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\sup _ {s \in [ t, T ]} | \eta (t, s) |; p \Big) \Big ] + \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z (t, s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant \mathbb {E} \Big [ \prod_ {i = 1} ^ {n} \Phi_ {\lambda} \Big (\sup _ {s \in [ t, T ]} | \eta^ {i} (t, s) |; p \Big) \Big ] + n ^ {p - 1} \sum_ {i = 1} ^ {n} \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z ^ {i} (t, s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant \prod_ {i = 1} ^ {n} \Big \{\mathbb {E} \Big [ \Phi_ {\lambda} \Big (\sup _ {s \in [ t, T ]} | \eta^ {i} (t, s) |; n p \Big) \Big ] \Big \} ^ {\frac {1}{n}} + K _ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (K _ {p}) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K _ {p} \Big) \Big ] \\ \leqslant K _ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (K _ {p}) \Phi_ {\lambda} \Big (\int_ {t} ^ {T} | y (s) | d s; K _ {p} \Big) \Big ]. \end{array}\tag{4.20}
$$

Therefore, in view of the assumptions on $\psi ( \cdot ) , \alpha ( \cdot , \cdot )$ and $y ( \cdot )$ , it follows from (4.19), (4.20) and Hölder’s inequality that 

$$
(Y (\cdot), Z (\cdot , \cdot)) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n}))) \right].
$$

Finally, we look at the uniqueness. Suppose 

$$
(\widetilde {Y} (\cdot), \widetilde {Z} (\cdot , \cdot)) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n}))) \right]
$$

is another pair of solution of BSVIE (4.8) such that $\widetilde { \eta } ( t , \cdot ) \in \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ for almost every $t \in [ 0 , T ]$ , where 

$$
\widetilde {\eta} (t, r) \stackrel {{\triangle}} {{=}} \widetilde {Y} (t) - \int_ {t} ^ {r} g (t, s, U (s), \widetilde {Z} (t, s)) d s + \int_ {t} ^ {r} \widetilde {Z} (t, s) d W (s), r \in [ t, T ].\tag{4.21}
$$

Then for every almost $t \in [ 0 , T ]$ 

$$
(\widetilde {\eta} (t, \cdot), \widetilde {Z} (t, \cdot)) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (t, T; \mathbb {R} ^ {n})) \right]
$$

satisfies (4.15). By the uniqueness of BSDEs, we see that $\widetilde { \eta } ( t , \cdot ) = \eta ( t , \cdot ) , \widetilde { Z } ( t , \cdot ) = Z ( t , \cdot )$ for almost every $t \in [ 0 , T ]$ , which implies that $Y ( \cdot ) = \widetilde { Y } ( \cdot )$  . This completes the proof. 

The following Theorem 4.2 is the main result of this section. 

Theorem 4.2. Let (H4.1) hold and $\begin{array} { r } { \lambda = \frac { 2 \delta } { 1 + \delta } } \end{array}$ . Then, for any 

$$
\psi (\cdot) \in \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathcal {F} _ {T}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})),
$$

thefollowing BSVIE 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, Y (s), Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), t \in [ 0, T ]\tag{4.22}
$$

admits a unique pair ofadapted solution 

$$
(Y (\cdot), Z (\cdot , \cdot)) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; L ^ {\infty} (0, T; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L ^ {\infty} (0, T; L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (\cdot , T; \mathbb {R} ^ {n}))) \right]
$$

such that $\eta ( t , \cdot ) \in \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ ) for every almost $t \in [ 0 , T ]$ , where 

$$
\eta (t, r) := Y (t) - \int_ {t} ^ {r} g (t, s, Y (s), Z (t, s)) d s + \int_ {t} ^ {r} Z (t, s) d W (s), r \in [ t, T ].\tag{4.23}
$$

Proof. Set $( Y ^ { ( 0 ) } ( \cdot ) , Z ^ { ( 0 ) } ( \cdot , \cdot ) ) = ( 0 , 0 )$ and let $\{ ( Y ^ { ( m ) } ( \cdot ) , Z ^ { ( m ) } ( \cdot , \cdot ) ) \} _ { m = 1 } ^ { \infty }$ be the adapted solutions of the following BSVIEs given through the way in Proposition 4.1, with $t \in [ 0 , T ]$ 

$$
Y ^ {(m + 1)} (t) = \psi (t) + \int_ {t} ^ {T} g (t, s, Y ^ {(m)} (s), Z ^ {(m + 1)} (t, s)) d s - \int_ {t} ^ {T} Z ^ {(m + 1)} (t, s) d W (s).\tag{4.24}
$$

For almost every $t \in [ 0 , T ]$ and m $\geqslant 0$ , by Proposition 2.5, let $( \eta ^ { ( m + 1 ) } ( t , \cdot ) , \zeta ^ { ( m + 1 ) } ( t , \cdot ) )$ be the unique solution in the space $\Big [ \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) ) \Big ] \times \Big [ \bigcap _ { p \geqslant 1 } L _ { \mathbb { F } } ^ { p } ( \Omega ; L ^ { 2 } ( t , T ; \mathbb { R } ^ { n } ) ) \Big ]$ of the following BSDE: for $r \in [ t , T ]$ 

$$
\eta^ {(m + 1)} (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, Y ^ {(m)} (s), \zeta^ {(m + 1)} (t, s)) d s - \int_ {r} ^ {T} \zeta^ {(m + 1)} (t, s) d W (s).\tag{4.25}
$$

It then follows from Proposition 4.1 and (4.24) that 

$$
Y ^ {(m + 1)} (t) = \eta^ {(m + 1)} (t, t), Z ^ {(m + 1)} (t, s) = \zeta^ {(m + 1)} (t, s), \text {a.e.} (t, s) \in \Delta^ {*} [ 0, T ].\tag{4.26}
$$

In addition, for almost every $t \in [ 0 , T ]$ and each $r \in [ t , T ]$ , we have 

$$
\eta^ {(m + 1)} (t, r) = Y ^ {(m + 1)} (t) - \int_ {t} ^ {r} g (t, s, Y ^ {(m)} (s), \zeta^ {(m + 1)} (t, s)) d s + \int_ {t} ^ {r} \zeta^ {(m + 1)} (t, s) d W (s).
$$

Then, in view of (4.25) and (4.26), by using Lemma 2.7 together with a similar argument to (4.18) and (4.20) we can deduce that for almost every $t \in [ 0 , T ]$ and for each $m \geqslant 0$ and $p > 1$ 

$$
\Phi_ {\lambda} \left(| Y ^ {(m + 1)} (t) |, 1\right) \leqslant K \mathbb {E} _ {t} \left[ \Psi_ {\lambda} (K) \Phi_ {\lambda} \left(\int_ {t} ^ {T} | Y ^ {(m)} (s) | d s; K\right) \right],\tag{4.27}
$$

and 

$$
\begin{array}{l} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\sup _ {s \in [ t, T ]} | \eta^ {(m + 1)} (t, s) |; p \Big) \Big ] + \mathbb {E} \Big [ \Big (\int_ {t} ^ {T} | Z ^ {(m + 1)} (t, s) | ^ {2} d s \Big) ^ {\frac {p}{2}} \Big ] \\ \leqslant K _ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (K _ {p}) \Phi_ {\lambda} \Big (\int_ {0} ^ {T} | Y ^ {(m)} (s) | d s; K _ {p} \Big) \Big ], \end{array}\tag{4.28}
$$

where and hereafter, $\Psi _ { \lambda } ( \cdot )$ and $\Phi _ { \lambda } ( \cdot ; \cdot )$ is defined respectively in (4.17) and (4.6). 

In the sequel, we will show tha $\{ ( Y ^ { ( m ) } ( \cdot ) , Z ^ { ( m ) } ( \cdot , \cdot ) ) \} _ { m = 1 } ^ { \infty }$ is a Cauchy sequence and converges to a process $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ in the space $\Big [ \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; L ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) ) \Big ] \times \Big [ \bigcap _ { p \geqslant 1 } L ^ { \infty } ( 0 , T ; L _ { \mathbb { F } } ^ { p } ( \Omega ; L ^ { \infty } ( t ) ) ) \Big ]$ $L ^ { 2 } ( \cdot , T ; \mathbb { R } ^ { n } ) ) \big ]$ , which is a desired solution of BSVIE (4.22). The proof of this part will be divided into the following four steps. 

Step 1. Uniform boundfor $( Y ^ { ( m ) } , Z ^ { ( m ) } )$ . 

In this step, we will prove that for each $p > 1$ 

$$
\sup _ {m \geqslant 1} \mathbb {E} \left[ \Phi_ {\lambda} \left(\operatorname{esssup} _ {t \in [ 0, T ]} | Y ^ {(m)} (t) |; p\right) \right] <   + \infty ,\tag{4.29}
$$

and 

$$
\sup _ {m \geqslant 1} \operatorname{esssup} _ {t \in [ 0, T ]} \left\{\mathbb {E} \left[ \Phi_ {\lambda} \left(\sup _ {s \in [ t, T ]} | \eta^ {m} (t, s) |; p\right) \right] + \mathbb {E} \left[ \left(\int_ {t} ^ {T} | Z ^ {(m)} (t, s) | ^ {2} d s\right) ^ {\frac {p}{2}} \right] \right\} <   + \infty .\tag{4.30}
$$

In fact, in view of (4.27), by Jensen $\mathrm { \mathit { \Omega } } _ { \mathrm { { s } } }$ inequality we deduce that for almost every $t \in [ 0 , T ]$ and for each $m \geqslant 0$ and $k > 0$ 

$$
\Phi_ {\lambda} \left(e ^ {k t} | Y ^ {(m + 1)} (t) |; 1\right) \leqslant \bar {K} \mathbb {E} _ {t} \left[ \Psi_ {\lambda} (\bar {K}) \Phi_ {\lambda} \left(e ^ {k t} \int_ {t} ^ {T} | Y ^ {(m)} (s) | d s; K\right) \right]\tag{4.31}
$$

with $\bar { K }$ being a constant depending on k. Observe that 

$$
e ^ {k t} \int_ {t} ^ {T} | Y ^ {(m)} (s) | d s \leqslant e ^ {k t} \int_ {t} ^ {T} e ^ {- k s} d s \sup _ {s \in [ t, T ]} \left(e ^ {k s} | Y ^ {(m)} (s) |\right) \leqslant \frac {1}{k} \sup _ {s \in [ 0, T ]} \left(e ^ {k s} | Y ^ {(m)} (s) |\right).
$$

We have 

$$
\Phi_ {\lambda} \left(e ^ {k t} | Y ^ {(m + 1)} (t) |; 1\right) \leqslant \bar {K} \mathbb {E} _ {t} \left[ \Psi_ {\lambda} (\bar {K}) \Phi_ {\lambda} \left(\sup _ {s \in [ 0, T ]} \left(e ^ {k s} | Y ^ {(m)} (s) |\right); \frac {K}{k ^ {\lambda}}\right) \right],
$$

and by Doob’s martingale inequality and Hölder’s inequality, 

$$
\begin{array}{l} \mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} \Phi_ {\lambda} \Big (e ^ {k t} | Y ^ {(m + 1)} (t) |; p \Big) \Big ] \\ \leqslant \bar {K} \Big (\frac {p}{p - 1} \Big) ^ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (p \bar {K}) \Phi_ {\lambda} \Big (\underset {s \in [ 0, T ]} {\sup} \big (e ^ {k s} | Y ^ {(m)} (s) | \big); \frac {p K}{k ^ {\lambda}} \big) \Big ] \\ \leqslant \bar {K} _ {p} \sqrt {\mathbb {E} \big [ \Psi_ {\lambda} (\bar {K} _ {p}) \big ]} \Big \{\mathbb {E} \Big [ \Phi_ {\lambda} \Big (\underset {s \in [ 0, T ]} {\operatorname{esssup}} \big (e ^ {k s} | Y ^ {(m)} (s) | \big); \frac {2 p K}{k ^ {\lambda}} \Big) \Big ] \Big \} ^ {\frac {1}{2}}, \forall p > 1, \end{array}
$$

where ${ \bar { K } } _ { p }$ being a variable constant further depending on $k$ and $p _ { \cdot }$ . Letting $k = k _ { 0 } : = ( 2 K ) ^ { \frac { 1 } { \lambda } }$ in the last inequality yields that for each $p > 1$ 

$$
\begin{array}{l} \mathbb {E} \left[ \Phi_ {\lambda} \left(\underset {t \in [ 0, T ]} {\operatorname{esssup}} \left(e ^ {k _ {0} t} | Y ^ {(m + 1)} (t) |\right); p\right) \right] \\ \leqslant \widehat {K} _ {p} \sqrt {\mathbb {E} \left[ \Psi_ {\lambda} (\widehat {K} _ {p}) \right]} \{\mathbb {E} \left[ \Phi_ {\lambda} \left(\underset {t \in [ 0, T ]} {\operatorname{esssup}} \left(e ^ {k _ {0} t} | Y ^ {(m)} (t) |\right); p\right) \right] \} ^ {\frac {1}{2}} \end{array}
$$

with $\widehat { K } _ { p }$ being a variable constant depending on $k _ { 0 }$ and $p$ . Then by induction, 

$$
\begin{array}{l} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\underset {t \in [ 0, T ]} {\operatorname{esssup}} \big (e ^ {k _ {0} t} | Y ^ {(m + 1)} (t) | \big); p \Big) \Big ] \leqslant \widehat {K} _ {p} \left\{\sqrt {\mathbb {E} \big [ \Psi_ {\lambda} (\widehat {K} _ {p}) \big ]} \right\} ^ {1 + \frac {1}{2} + \dots + \frac {1}{2 ^ {m}}} \\ \cdot \Big \{\mathbb {E} \Big [ \Phi_ {\lambda} \Big (\underset {t \in [ 0, T ]} {\operatorname{esssup}} \big (e ^ {k _ {0} t} | Y ^ {(0)} (t) | \big); p \gamma \Big) \Big ] \Big \} ^ {\frac {1}{2 ^ {m + 1}}} \leqslant \widehat {K} _ {p} \mathbb {E} \Big [ \Psi_ {\lambda} (\widehat {K} _ {p}) \Big ] \end{array}\tag{4.32}
$$

Therefore, (4.29) follows from (4.32). Furthermore, in view of (4.28), (4.29) and the assumptions on $\psi ( \cdot )$ and $\alpha ( \cdot , \cdot )$ , it follows from Hölder’s inequality that (4.30) is also true. 

## Step 2. The θ-difference Method.

For each fixed m, $p \geqslant 1 , \theta \in ( 0 , 1 )$ and $( t , s ) \in \Delta [ 0 , T ]$ , define 

$$
\delta_ {\theta} \eta^ {(m, p)} (t, s) \triangleq \frac {\eta^ {(m + p)} (t , s) - \theta \eta^ {(m)} (t , s)}{1 - \theta}, \quad \delta_ {\theta} Y ^ {(m, p)} (t) \triangleq \frac {Y ^ {(m + p)} (t) - \theta Y ^ {(m)} (t)}{1 - \theta}
$$

and 

$$
\delta_ {\theta} Z ^ {(m, p)} (t, s) \stackrel {\triangle} {=} \frac {Z ^ {(m + p)} (t , s) - \theta Z ^ {(m)} (t , s)}{1 - \theta}.
$$

Then for almost every $t \in [ 0 , T ] , \delta _ { \theta } Y ^ { ( m , p ) } ( t ) = \delta _ { \theta } \eta ^ { ( m , p ) } ( t , t )$ , and 

$$
\left(\delta_ {\theta} \eta^ {(m, p)} (t, \cdot), \delta_ {\theta} Z ^ {(m, p)} (t, \cdot)\right) \in \left[ \bigcap_ {p \geqslant 1} \mathcal {E} _ {\mathbb {F}} ^ {p, \lambda} (\Omega ; C ([ t, T ]; \mathbb {R} ^ {n})) \right] \times \left[ \bigcap_ {p \geqslant 1} L _ {\mathbb {F}} ^ {p} (\Omega ; L ^ {2} (t, T; \mathbb {R} ^ {n})) \right]
$$

solves the following system of BSDEs: for $i = 1 , \cdots , n$ and $r \in [ t , T ]$ 

$$
\delta_ {\theta} \eta^ {(m, p); i} (t, r) = \psi^ {i} (t) + \int_ {r} ^ {T} \delta_ {\theta} g ^ {(m, p); i} \left(t, s, \delta_ {\theta} Z ^ {(m, p); i} (t, s)\right) d s - \int_ {r} ^ {T} \delta_ {\theta} Z ^ {(m, p); i} (t, s) d W (s),
$$

where for each $( t , s , z ) \in \Delta ^ { * } [ 0 , T ] \times \mathbb { R }$ 

$$
\begin{array}{l} \delta_ {\theta} g ^ {(m, p); i} (t, s, z) \\ \stackrel {{\triangle}} {{=}} \frac {g ^ {i} \left(t , s , Y ^ {(m + p - 1)} (s) , (1 - \theta) z + \theta Z ^ {(m) ; i} (t , s)\right) - \theta g ^ {i} \left(t , s , Y ^ {(m - 1)} (s) , Z ^ {(m) ; i} (t , s)\right)}{1 - \theta}. \end{array}\tag{4.33}
$$

It follows from (4.33), (4.1) and (4.2) that for each $( t , s , z ) \in \Delta ^ { * } [ 0 , T ] \times \mathbb { R }$ , 

$$
\begin{array}{l} \delta_ {\theta} g ^ {(m, p); i} (t, s, z) \\ \leqslant \frac {\beta | Y ^ {(m + p - 1)} (s) - Y ^ {(m - 1)} (s) | + (1 - \theta) \big (\alpha (t , s) + \beta | Y ^ {(m - 1)} (s) | + \beta | z | ^ {1 + \delta} \big)}{1 - \theta} \\ \leqslant \beta | \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + \beta | Y ^ {(m - 1)} (s) | + \alpha (t, s) + \beta | Y ^ {(m - 1)} (s) | + \beta | z | ^ {1 + \delta} \\ = \alpha (t, s) + 2 \beta | Y ^ {(m - 1)} (s) | + \beta | \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + \beta | z | ^ {1 + \delta}. \end{array}
$$

Then, by virtue of Remark 2.8 we deduce that for almost every $t \in [ 0 , T ]$ and each $i = 1 , \cdots , n$ 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (\Big [ \delta_ {\theta} \eta^ {(m, p); i} (t, r) \Big ] ^ {+}; 1 \Big) \\ \leqslant K \mathbb {E} _ {r} \Big [ \Phi_ {\lambda} \Big ((\psi^ {i} (t)) ^ {+} + \int_ {r} ^ {T} \big (\alpha (t, s) + | Y ^ {(m - 1)} (s) | + | \delta_ {\theta} Y ^ {(m - 1, p)} (s) | \big) d s; K \Big) \Big ], r \in [ t, T ], \end{array}\tag{4.34}
$$

and then, 

$$
\begin{array}{l} \Phi_ {\lambda} \left(\left[ \delta_ {\theta} Y ^ {(m, p); i} (t) \right] ^ {+}; 1\right) \\ \leqslant K \mathbb {E} _ {t} \left[ \Phi_ {\lambda} \left((\psi^ {i} (t)) ^ {+} + \int_ {t} ^ {T} (\alpha (t, s) + | Y ^ {(m - 1)} (s) | + | \delta_ {\theta} Y ^ {(m - 1, p)} (s) |) d s; K\right) \right]. \end{array}\tag{4.35}
$$

On the other hand, define 

$$
\delta_ {\theta} \tilde {\eta} ^ {(m, p)} (t, s) \triangleq \frac {\eta^ {(m)} (t , s) - \theta \eta^ {(m + p)} (t , s)}{1 - \theta}, \quad \delta_ {\theta} \tilde {Y} ^ {(m, p)} (t) \triangleq \frac {Y ^ {(m)} (t) - \theta Y ^ {(m + p)} (t)}{1 - \theta}
$$

and 

$$
\delta_ {\theta} \tilde {Z} ^ {(m, p)} (t, s) \triangleq \frac {Z ^ {(m)} (t , s) - \theta Z ^ {(m + p)} (t , s)}{1 - \theta}.
$$

The same computation as above yields that for almost every $t \in [ 0 , T ]$ and each $i = 1 , \cdots , n ,$ 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (\Big [ \delta_ {\theta} \widetilde {\eta} ^ {(m, p); i} (t, r) \Big ] ^ {+}; 1 \Big) \\ \leqslant K \mathbb {E} _ {r} \Big [ \Phi_ {\lambda} \Big (\big (\psi^ {i} (t) \big) ^ {+} + \int_ {r} ^ {T} \big (\alpha (t, s) + | Y ^ {(m + p - 1)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \big) d s; K \Big) \Big ], r \in [ t, T ], \end{array}\tag{4.36}
$$

and then, 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (\big (\delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t) \big) ^ {+}; 1 \Big) \\ \leqslant K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} \Big ((\psi^ {i} (t)) ^ {+} + \int_ {t} ^ {T} \big (\alpha (t, s) + | Y ^ {(m + p - 1)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \big) d s; K \Big) \Big ]. \end{array}\tag{4.37}
$$

Furthermore, observe that for almost every $t \in [ 0 , T ]$ and for each $i = 1 , \cdots , n$ and $r \in [ t , T ]$ we have 

$$
\begin{array}{l} \left(\delta_ {\theta} Y ^ {(m, p); i} (t)\right) ^ {-} = \frac {\left(Y ^ {(m + p) ; i} (t) - \theta Y ^ {(m) ; i} (t)\right) ^ {-}}{1 - \theta} = \frac {\left(\theta Y ^ {(m) ; i} (t) - Y ^ {(m + p) ; i} (t)\right) ^ {+}}{1 - \theta} \\ \leqslant \frac {\theta \left(Y ^ {(m) ; i} (t) - \theta Y ^ {(m + p) ; i} (t)\right) ^ {+} + (1 - \theta^ {2}) | Y ^ {(m + p) ; i} (t) |}{1 - \theta} \\ \leqslant \left(\delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t)\right) ^ {+} + 2 | Y ^ {(m + p)} (t) |, \end{array}\tag{4.38}
$$

and similarly, 

$$
\left(\delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t)\right) ^ {-} \leqslant \left(\delta_ {\theta} Y ^ {(m, p); i} (t)\right) ^ {+} + 2 | Y ^ {(m)} (t) |,\tag{4.39}
$$

$$
\left(\delta_ {\theta} \eta^ {(m, p); i} (t, r)\right) ^ {-} \leqslant \left(\delta_ {\theta} \widetilde {\eta} ^ {(m, p); i} (t, r)\right) ^ {+} + 2 | \eta^ {(m + p)} (t, r) |,\tag{4.40}
$$

$$
\left(\delta_ {\theta} \tilde {\eta} ^ {(m, p); i} (t, r)\right) ^ {-} \leqslant \left(\delta_ {\theta} \eta^ {(m, p); i} (t, r)\right) ^ {+} + 2 | \eta^ {(m)} (t, r) |.\tag{4.41}
$$

It then follows from (4.35), (4.37), (4.38), (4.39), (4.7) and Jensen’s inequality tha 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| \delta_ {\theta} Y ^ {(m, p); i} (t) |; 1 \Big) \leqslant \Phi_ {\lambda} \Big (\Big (\delta_ {\theta} Y ^ {(m, p); i} (t) \Big) ^ {+}; 1 \Big) \cdot \Phi_ {\lambda} \Big (\Big (\delta_ {\theta} Y ^ {(m, p); i} (t) \Big) ^ {-}; 1 \Big) \\ K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} (| \psi (t) | + | Y ^ {(m + p)} (t) | + \int_ {t} ^ {T} \Big (\alpha (t, s) + | Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \Big) d s \\ \qquad + \int_ {t} ^ {T} \Big (| \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \Big) d s; K \Big) \Big ] \end{array}
$$

and 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| \delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t) |; 1 \Big) \leqslant \Phi_ {\lambda} \Big (\big (\delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t) \big) ^ {+}; 1 \Big) \cdot \Phi_ {\lambda} \Big (\Big (\delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t) \tau \big) ^ {-}; 1 \Big) \\ \leqslant K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} \Big (| \psi (t) | + | Y ^ {(m)} (t) | + \int_ {t} ^ {T} \Big (\alpha (t, s) + | Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \Big) d s \\ \qquad + \int_ {t} ^ {T} \Big (| \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \Big) d s; K \Big) \Big ]. \end{array}
$$

Consequently, by (4.7) and Jensen’s inequality again we get that for almost every $t \in [ 0 , T ]$ 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| \delta_ {\theta} Y ^ {(m, p); i} (t) | + | \delta_ {\theta} \widetilde {Y} ^ {(m, p); i} (t) |; 1 \Big) \\ \leqslant K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} \Big (| \psi (t) | + | Y ^ {(m)} (t) | + | Y ^ {(m + p)} (t) | \\ \quad + \int_ {t} \big (\alpha (t, s) + | Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \big) d s \\ \quad + \int_ {t} ^ {T} \big (| \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \big) d s; K \Big) \Big ], \quad i = 1, \dots , n, \end{array}
$$

and then 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| \delta_ {\theta} Y ^ {(m, p)} (t) | + | \delta_ {\theta} \widetilde {Y} ^ {(m, p)} (t) |; 1 \Big) \\ \leqslant K \mathbb {E} _ {t} \Big [ \Phi_ {\lambda} \Big (\underset {s \in [ 0, T ]} {\operatorname{esssup}} \big (| Y ^ {(m)} (s) | + | Y ^ {(m + p)} (s) | \big) + \int_ {0} ^ {T} \big (| Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \big) d s \\ \qquad + \int_ {t} ^ {T} \big (| \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \big) d s; K \Big) \Psi_ {\lambda} (K) \Big ]. \end{array}\tag{4.42}
$$

On the other hand, in view of (4.34), (4.36), (4.40) and (4.41), the same computation as above yields that for almost every $t \in [ 0 , T ]$ and each $r \in [ t , T ]$ 

$$
\begin{array}{l} \Phi_ {\lambda} \Big (| \delta_ {\theta} \eta^ {(m, p)} (t, r) | + | \delta_ {\theta} \widetilde {\eta} ^ {(m, p)} (t, r) |; 1 \Big) \\ \leqslant K \mathbb {E} _ {r} \Big [ \Phi_ {\lambda} \Big (\underset {s \in [ t, T ]} {\operatorname{esssup}} \big (| \eta^ {(m)} (t, s) | + | \eta^ {(m + p)} (t, s) | \big) + \int_ {0} ^ {T} \big (| Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \big) d s \\ \qquad + \int_ {0} ^ {T} \big (| \delta_ {\theta} Y ^ {(m - 1, p)} (s) | + | \delta_ {\theta} \widetilde {Y} ^ {(m - 1, p)} (s) | \big) d s;   K \Big) \Psi_ {\lambda} (K) \Big ]. \end{array}\tag{4.43}
$$

Step 3. Convergence of $Y ^ { ( m ) }$ . 

Observing the similarity of (4.42) and (4.27), we can induce with respect to $m$ and use a similar argument as that obtaining (4.32) to derive that there exist a positive constant $k _ { 0 } > 0$ depending only on $( \beta , \delta , n , T )$ such that for each $q > 1$ and $\theta \in ( 0 , 1 )$ ), 

$$
\begin{array}{l} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\underset {t \in [ 0, T ]} {\operatorname{esssup}} \Big [ e ^ {k _ {0} t} \big (| \delta_ {\theta} Y ^ {(m, p)} (t) | + | \delta_ {\theta} \widetilde {Y} ^ {(m, p)} (t) | \big) \Big ]; q \Big) \Big ] \\ \leqslant M (q) \Big \{\mathbb {E} \Big [ \Phi_ {\lambda} \Big (\underset {t \in [ 0, T ]} {\operatorname{esssup}} \Big [ e ^ {k _ {0} t} \big (| \delta_ {\theta} Y ^ {(1, p)} (t) | + | \delta_ {\theta} \widetilde {Y} ^ {(1, p)} (t) | \big) \Big ]; q \Big) \Big ] \Big \} ^ {\frac {1}{2 ^ {m}}}, \end{array}\tag{4.44}
$$

where, in view of (4.29), (4.7) and assumptions on $\psi ( \cdot )$ and $\alpha ( \cdot , \cdot )$ together with Hölder’s inequality, 

$$
\begin{array}{l} M (q) \stackrel {{\triangle}} {{=}} \widehat {K} _ {q} \sup _ {m, p \geqslant 1} \mathbb {E} \Big [ \Psi_ {\lambda} (\widehat {K} _ {q}) \Phi_ {\lambda} \Big (\underset {s \in [ 0, T ]} {\operatorname{esssup}} \big (| Y ^ {(m)} (s) | + | Y ^ {(m + p)} (s) | \big) \\ \qquad + \int_ {0} ^ {T} \big (| Y ^ {(m - 1)} (s) | + | Y ^ {(m + p - 1)} (s) | \big) d s;   \widehat {K} _ {q} \Big) \Big ] <   + \infty \end{array}
$$

with $\widehat { K } _ { q }$ being a variable constant further depending on $k _ { 0 }$ and $q$ . In view of (4.29), it follows from $( 4 . 4 4 )$ that for each $q > 1$ and $\theta \in ( 0 , 1 )$ ), 

$$
\varlimsup_ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \left[ \Phi_ {\lambda} \left(\operatorname * {e s s s u p} _ {t \in [ 0, T ]} \left(| \delta_ {\theta} Y ^ {(m, p)} (t) | + | \delta_ {\theta} \widetilde {Y} ^ {(m, p)} (t) |\right); q\right) \right] \leqslant M (q).\tag{4.45}
$$

Thus, for each $\theta \in ( 0 , 1 )$ ), 

$$
\varlimsup_ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y ^ {(m + p)} (t) - \theta Y ^ {(m)} (t) | ^ {\lambda} \Big ] \leqslant \frac {(1 - \theta) ^ {\lambda}}{2} M (2),
$$

and then, in view of (4.29) again, 

$$
\begin{array}{l} \varlimsup_ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {\lambda} \Big ] \\ \leqslant (1 - \theta) ^ {\lambda} \Big \{\frac {M (2)}{2} + \sup _ {m \geqslant 1} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y ^ {(m)} (t) | \Big ] \Big \} <   + \infty . \end{array}
$$

Sending $\theta$ to 1 in the last inequality, we get that 

$$
\varlimsup_ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \left[ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \left| Y ^ {(m + p)} (t) - Y ^ {(m)} (t) \right| ^ {\lambda} \right] = 0.
$$

Using again (4.29) and Hölder’s inequality, we have for each $q > 1$ 

$$
\begin{array}{l} \lim _ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {q} \Big ] \\ \leqslant \lim _ {m \to \infty} \sup _ {p \geqslant 1} \Big \{\mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {2 q - \lambda} \Big ] \Big \} ^ {\frac {1}{2}} \\ \quad \cdot \Big \{\mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {\lambda} \Big ] \Big \} ^ {\frac {1}{2}} \\ \leqslant \sup _ {m \geqslant 1} \Big \{\mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} \Phi_ {\lambda} \Big (| Y ^ {(m)} (t) |; K _ {q} \Big) \Big ] \Big \} ^ {\frac {1}{2}} \\ \quad \cdot \lim _ {m \to \infty} \sup _ {p \geqslant 1} \Big \{\mathbb {E} \Big [ \underset {t \in [ 0, T ]} {\operatorname{esssup}} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {\lambda} \Big ] \Big \} ^ {\frac {1}{2}} = 0, \end{array}
$$

and then 

$$
\begin{array}{l} \lim _ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Phi_ {\lambda} \Big (| Y ^ {(m + p)} (t) - Y ^ {(m)} (t) |; q \Big) - 1 \Big ] \\ \leqslant \lim _ {m \to \infty} \sup _ {p \geqslant 1} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \{\Phi_ {\lambda} \Big (| Y ^ {(m + p)} (t) - Y ^ {(m)} (t) |; q \Big) q | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {\lambda} \} \Big ] \\ \leqslant \sup _ {m \geqslant 1} \mathbb {E} \left\{\Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Phi_ {\lambda} \Big (| Y ^ {(m)} (t) |; 2 q \Big) \Big ] \right\} ^ {\frac {1}{2}} \\ \quad \cdot \lim _ {m \to \infty} \sup _ {p \geqslant 1} \left\{\mathbb {E} \Big [ q ^ {2} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y ^ {(m + p)} (t) - Y ^ {(m)} (t) | ^ {2 \lambda} \Big ] \right\} ^ {\frac {1}{2}} = 0. \end{array}
$$

Consequently, there is an adapted process $Y ( \cdot ) \in \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; L ^ { \infty } ( 0 , T ; \mathbb { R } ^ { n } ) )$ ) such that for each $q > 1$ , 

$$
\lim _ {m \to \infty} \mathbb {E} \left[ \operatorname{esssup} _ {t \in [ 0, T ]} | Y ^ {(m)} (t) - Y (t) | ^ {q} \right] = 0\tag{4.46}
$$

and 

$$
\lim _ {m \to \infty} \mathbb {E} \Big [ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \Phi_ {\lambda} \Big (| Y ^ {(m)} (t) - Y (t) |; q \Big) \Big ] = 1.\tag{4.47}
$$

Step 4. Convergence of $Z ^ { ( m ) }$ 

Coming back to (4.43), in view of (4.29), (4.30) and (4.45), by virtue of Doob’s martingale inequality and Hölder’s inequality we can deduce that for each $q > 1$ and $\theta \in ( 0 , 1 )$ , 

$$
\varlimsup_ {m \to \infty} \sup _ {p \geqslant 1} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \mathbb {E} \Big [ \Phi_ {\lambda} \Big (\sup _ {r \in [ t, T ]} \big (| \delta_ {\theta} \eta^ {(m, p)} (t, r) | + | \delta_ {\theta} \tilde {\eta} ^ {(m, p)} (t, r) | \big); q \Big) \Big ] \leqslant \widehat {M} (q),
$$

where $\widehat { M } ( q )$ is a positive constant depending on $q$ and being independent of $\theta$ . Thus, a similar proof to (4.46) and (4.47) yields that for almost every $t \in [ 0 , T ]$ , there is an adapted process $\eta ( t , \cdot ) \in \bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$ ) such that for each $q > 1$ 

$$
\lim _ {m \to \infty} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \mathbb {E} \Big (\sup _ {s \in [ t, T ]} | \eta^ {(m)} (t, s) - \eta (t, s) | ^ {q} \Big) = 0,\tag{4.48}
$$

and 

$$
\lim _ {m \to \infty} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \mathbb {E} \left[ \Phi_ {\lambda} \left(\sup _ {s \in [ t, T ]} | \eta^ {(m)} (t, s) - \eta (t, s) |; q\right) \right] = 1.\tag{4.49}
$$

Furthermore, it follows from Itô’s formula that for almost every $t \in [ 0 , T ]$ and for each $m , p \geqslant 1$ 

$$
\mathbb {E} \left[ \int_ {t} ^ {T} | Z ^ {(m + p)} (t, s) - Z ^ {(m)} (t, s) | ^ {2} d s \right] \leqslant 2 \mathbb {E} \left[ \sup _ {s \in [ t, T ]} | \eta^ {(m + p)} (t, s) - \eta^ {(m)} (t, s) | \cdot \Delta^ {m} (t) \right],\tag{4.50}
$$

with 

$$
\Delta^ {m} (t) \triangleq \int_ {t} ^ {T} \sum_ {i = 1} ^ {n} | g ^ {i} (t, s, Y ^ {(m + p - 1)} (s), Z ^ {(m + p); i} (t, s)) - g ^ {i} (t, s, Y ^ {(m - 1)} (s), Z ^ {(m); i} (t, s)) | d s.
$$

And, by virtue of the first inequality in (4.1), the assumption on $\alpha ( \cdot , \cdot )$ , (4.29) and (4.30) we get that 

$$
\sup _ {m, p \geqslant 1} \operatorname{esssup} _ {t \in [ 0, T ]} \mathbb {E} \left[ | \Delta^ {m} (t) | ^ {2} \right] <   + \infty .\tag{4.51}
$$

Then, applying Hölder’s inequality to (4.50) and using (4.48) and (4.51) leads to that 

$$
\lim _ {m \to \infty} \sup _ {p \geqslant 1} \operatorname * {e s s u p} _ {t \in [ 0, T ]} \mathbb {E} \left[ \int_ {t} ^ {T} | Z ^ {(m + p)} (t, s) - Z ^ {(m)} (t, s) | ^ {2} d s \right] = 0,
$$

from which together with (4.30) it follows that 

$$
\lim _ {m \to \infty} \sup _ {p \geqslant 1} \operatorname{esssup} _ {t \in [ 0, T ]} \mathbb {E} \left[ \left(\int_ {t} ^ {T} | Z ^ {(m + p)} (t, s) - Z ^ {(m)} (t, s) | ^ {2} d s\right) ^ {\frac {q}{2}} \right] = 0, \quad \forall q > 1.
$$

Consequently, there exists a process $Z ( \cdot , \cdot ) \in \bigcap _ { p \geqslant 1 } L ^ { \infty } ( 0 , T ; L _ { \mathbb { F } } ^ { p } ( \Omega ; L ^ { 2 } ( \cdot , T ; \mathbb { R } ^ { n } ) ) )$ such that 

$$
\lim _ {m \rightarrow \infty} \operatorname * {e s s s u p} _ {t \in [ 0, T ]} \mathbb {E} \left[\left(\int_ {t} ^ {T} | Z ^ {(m)} (t, s) - Z (t, s) | ^ {2} d s\right) ^ {\frac {q}{2}} \right] = 0, \quad \forall q > 1.\tag{4.52}
$$

Thus, in view of (4.46), (4.47) and (4.52), by sending m to infinity in (4.24) we deduce that $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ is a desired solution of BSVIE (4.22). For the above $\eta ( t , \cdot )$ in (4.49), it is easy to see that 

$$
\eta (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, s, Y (s), Z (t, s)) d s - \int_ {r} ^ {T} Z (t, s) d W (s), r \in [ t, T ],
$$

from which we see that (4.23) holds. 

Up to now, we have completed the proof of the existence part of Theorem 4.2. Finally, let us look at the uniqueness. Suppose $( \widetilde { Y } ( \cdot ) , \widetilde { Z } ( \cdot , \cdot ) )$ is another pair of solution such that $\widetilde { \eta } ( t , \cdot ) \in$ $\bigcap _ { p \geqslant 1 } \mathcal { E } _ { \mathbb { F } } ^ { p , \lambda } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ^ { n } ) )$  ) for almost every $t \in [ 0 , T ]$ , where 

$$
\widetilde {\eta} (t, r) \stackrel {{\triangle}} {{=}} \widetilde {Y} (t) - \int_ {t} ^ {r} g (t, s, \widetilde {Y} (s), \widetilde {Z} (t, s)) d s + \int_ {t} ^ {r} \widetilde {Z} (t, s) d W (s), r \in [ t, T ].\tag{4.53}
$$

For each fixed $\theta \in ( 0 , 1 )$ and $( t , s ) \in \Delta [ 0 , T ]$ , define 

$$
\begin{array}{l} \delta_ {\theta} \eta (t, s) \triangleq \frac {\eta (t , s) - \theta \widetilde {\eta} (t , s)}{1 - \theta}, \quad \delta_ {\theta} Y (t) \triangleq \frac {Y (t) - \theta \widetilde {Y} (t)}{1 - \underline {{\theta}}}, \quad \delta_ {\theta} \widetilde {\eta} (t, s) \triangleq \frac {\widetilde {\eta} (t , s) - \theta \eta (t , s)}{1 - \theta}, \\ \delta_ {\theta} \widetilde {Y} (t) \triangleq \frac {\widetilde {Y} (t) - \theta Y (t)}{1 - \theta}, \quad \delta_ {\theta} Z (t, s) \triangleq \frac {Z (t , s) - \theta \widetilde {Z} (t , s)}{1 - \theta}, \quad \delta_ {\theta} \widetilde {Z} (t, s) \triangleq \frac {\widetilde {Z} (t , s) - \theta Z (t , s)}{1 - \theta}. \end{array}
$$

Following the similar arguments from (4.33) to (4.45), for each $q > 1$ and $\theta \in ( 0 , 1 )$ ), we have 

$$
\mathbb {E} \left[ \Phi_ {\lambda} \left(\underset {t \in [ 0, T ]} {\operatorname{esssup}} \left(| \delta_ {\theta} Y (t) | + | \delta_ {\theta} \widetilde {Y} (t) |\right); q\right) \right] \leqslant \widetilde {M} (q),\tag{4.54}
$$

where $\widetilde M ( q )$ is a positive constant depending on q and being independent of $\theta .$ . Thus, for each $\theta \in ( 0 , 1 )$ , it follows that 

$$
\mathbb {E} \left[ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y (t) - \theta \widetilde {Y} (t) | ^ {\lambda} \right] \leqslant \frac {(1 - \theta) ^ {\lambda}}{2} \widetilde {M} (2),
$$

and then, 

$$
\mathbb {E} \left[ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | Y (t) - \widetilde {Y} (t) | ^ {\lambda} \right] \leqslant (1 - \theta) ^ {\lambda} \lambda \left\{\frac {\widetilde {M} (2)}{2} + \mathbb {E} \left[ \operatorname * {e s s s u p} _ {t \in [ 0, T ]} | \widetilde {Y} (t) | \right] \right\} <   + \infty .
$$

Sending $\theta$ to 1, we see that $Y ( \cdot ) = \widetilde { Y } ( \cdot )$ . Finally, the conclusions of $Z ( \cdot , \cdot ) = \widetilde { Z } ( \cdot , \cdot ) , \eta ( \cdot , \cdot ) =$ $\widetilde { \eta } ( \cdot , \cdot )$ follows from Proposition 4.1. The proof is complete. 

Remark 4.3. Proposition 4.1 and Theorem 4.2 are obtained under the condition that $g ^ { i } ( t , s , y , z )$ varies with $( t , s , y )$ and the ith component $z ^ { i }$ of $z \in \mathbb { R } ^ { n }$ for each $i = 1 , \cdots , n$ , see assumption (H4.1) for details. When $g ^ { i }$ also depends on the $z ^ { j }$ for some $j \neq i$ , the complexity of the problem increases significantly. We hope to address it in future work. Here, let us briefly describe the underlying main difficulty. First of all, since the second unknown process $Z ( \cdot , \cdot )$ to a multidimensional BSVIE goes beyond the space of $\overline { { \mathbf { B M O } } } ( \Delta ^ { * } [ 0 , T ] ; \mathbb { R } ^ { n } )$ when the free terms are unbounded, it seems to be very hard to apply the contraction mapping argument used in the previous section. Meanwhile, when we try to utilize the θ-difference approaching method used in this section, a new problem will arise inevitably even though when we only consider a multidimensional BSVIE with generator $g$ such that for each $i = 1 , \cdots , n , g ^ { i }$ has a bounded and Lipschitz continuous dependence on the $z ^ { j }$ for all $j \neq i$ . Roughly speaking, a term $\begin{array} { r }  { ^ {       | \dot { \delta } _ { \theta } Z ^ { ( m - 1 , p ) ; j } ( s ) | ^ { , }   } } \end{array}$ will  appear in the right hand side of the inequality between (4.33) and (4.34) so that the subsequent argument can not be proceeded smoothly. 

## 5. Super quadratic BSVIEs

In the previous sections, we discuss the case when the generator $g ( t , s , y , z )$ of the BSVIEs is at most of quadratic growth in z. In this part, we begin to look at the last case, i.e., the case o super-quadratic growth of the map $z \mapsto g ( t , s , y , z )$ 

For later convenience, let us first recall some existing conclusions of the BSDEs case. Let us consider the following BSDE 

$$
Y (t) = \xi + \int_ {t} ^ {T} f (Z (s)) d s - \int_ {t} ^ {T} Z (s) d W (s), t \in [ 0, T ],\tag{5.1}
$$

where the free term $\xi$ and the generator f satisfy the following assumption: 

(H5.1) Random variable $\xi$ is bounded ${ \mathcal { F } } _ { T }$ -measurable and R-valued, and $f : \mathbb { R } \to \mathbb { R } ^ { + }$ is convex with 

$$
f (0) = 0 \text { and } \varlimsup_ {| z | \rightarrow + \infty} \frac {f (z)}{| z | ^ {2}} = \infty .
$$

Since the growth order of z in the generator is larger than two, it becomes harder to discuss the integrability of solution $( Y ( \cdot ) , Z ( \cdot ) )$ . Hence, in this setting, a pair of F-adapted processes $( Y ( \cdot ) , Z ( \cdot ) )$ taking value in R × R is called a bounded solution by which we mean that they satisfy BSDE (5.1) for each $t \in [ 0 , T ]$ such that $Y ( \cdot )$ is bounded and 

$$
\mathbb {E} \left[ \int_ {0} ^ {T} f (Z (t)) d t \right] <   + \infty .
$$

The following conclusion comes from [9, Theorem 3.1]. 

Proposition 5.1. Suppose (H5.1) holds. Then there exists a bounded $\xi$ such that BSDE (5.1) has no bounded solution. 

Besides the existence, the uniqueness is another tough issue as is shown in [9, Theorem 3.3]. 

Proposition 5.2. Suppose (H5.1) holds and (5.1) admits a bounded solution. Thenfor each $y <$ $Y ( 0 )$ , BSDE (5.1) admits a bounded solution $( Y ^ { \prime } ( \cdot ) , Z ^ { \prime } ( \cdot ) )$ satisfying $Y ^ { \prime } ( 0 ) = y$ 

Now let us consider the following BSVIE: 

$$
Y (t) = \psi (t) + \int_ {t} ^ {T} g (t, Z (t, s)) d s - \int_ {t} ^ {T} Z (t, s) d W (s), \quad t \in [ 0, T ].\tag{5.2}
$$

We discuss its bounded solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ taking value in $\mathbb { R } \times \mathbb { R }$ by which we mean that $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ is a solution of (5.2) such that $Y ( \cdot )$ is bounded and for each $t \in [ 0 , T ]$ 

$$
\mathbb {E} \left[ \int_ {t} ^ {T} g (t, Z (t, s)) d s \right] <   + \infty .
$$

Similar as (H5.1), for the coefficients in (5.2) we use the following assumptions. 

(H5.2) The free term $\psi ( \cdot )$ is a bounded, $\mathcal { F } _ { T }$ -measurable and R-valued process, and the generator $g : [ 0 , T ] \times \mathbb { R } \to \mathbb { R } ^ { + }$ is convex in the second variable with, for each $t \in [ 0 , T ]$ , 

$$
g (t, 0) = 0, \mathrm{and} \varlimsup_ {| z | \to \infty} \frac {g (t , z)}{| z | ^ {2}} = \infty .
$$

Similar as Proposition 5.1, for BSVIE (5.2), we also have some negative results. 

Theorem 5.3. Suppose (H5.2) holds. Then there exists a bounded ${ \mathcal { F } } _ { T }$ -measurable process $\psi ( \cdot )$ such that BSVIE (5.2) has no solution $( Y , Z )$ satisfying for any $t \in [ 0 , T ] , \ \lambda ( t , \cdot ) \in$ $L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ) )$ , 

$$
\lambda (t, r) \stackrel {\triangle} {=} Y (t) - \int_ {t} ^ {r} g (t, Z (t, s)) d s + \int_ {t} ^ {r} Z (t, s) d W (s), r \in [ t, T ].\tag{5.3}
$$

Proof. Let us take $\psi ( \cdot ) \equiv \bar { \xi }$ , where the bounded random variable $\bar { \xi }$ is determined by $g ( 0 , \cdot )$ such that the following BSDE 

$$
\bar {Y} (t) = \bar {\xi} + \int_ {t} ^ {T} g (0, \bar {Z} (s)) d s - \int_ {t} ^ {T} \bar {Z} (s) d W (s), t \in [ 0, T ],
$$

has no bounded solution according to Proposition 5.1. We prove the conclusion by contradiction. Suppose (5.2) admits a solution $( Y ( \cdot ) , Z ( \cdot , \cdot ) )$ such that $\lambda ( t , \cdot )$ is bounded. It is easy to see that for each $t \in [ 0 , T ] , ( \lambda ( t , \cdot ) , Z ( t , \cdot ) )$ satisfies the following BSDE: 

$$
\lambda (t, r) = \bar {\xi} + \int_ {r} ^ {T} g (t, Z (t, s)) d s - \int_ {r} ^ {T} Z (t, s) d W (s), r \in [ t, T ].
$$

Let $t = 0$ , we see that $( \lambda ( 0 , \cdot ) , Z ( 0 , \cdot ) )$ solves 

$$
\lambda (0, r) = \bar {\xi} + \int_ {r} ^ {T} g (0, Z (0, s)) d s - \int_ {r} ^ {T} Z (0, s) d W (s), r \in [ 0, T ],
$$

and $\lambda ( 0 , \cdot )$ is bounded. Obviously, it is contradicted with the choice of $\bar { \xi } . \ \sqcap$ 

In the BSDEs case with $g , Z$ independent of t, we see that $\lambda ( t , \cdot )$ is also t-independent and $\lambda ( t , r ) = Y ( r )$ . Then the above result reduces to Proposition 5.1. On the other hand, Theorem 5.3 indicates that one should carefully impose delicate conditions on $\psi ( \cdot )$ to guarantee the boundedness of λ. At this moment, one may ask the following question: if the existence is given, how about the uniqueness? Similar as Proposition 5.2, we have the following result. 

Theorem 5.4. Suppose (H5.2) holds and BSVIE (5.2) admits a solution $( Y , Z )$ such that for $t \in [ 0 , T ]$ , the above $\lambda ( t , \cdot )$ in (5.3) belongs to $L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ) )$ . Then there exists another bounded solution $( \bar { Y } ( \cdot ) , \bar { Z } ( \cdot ) )$ ) such that the corresponding $\bar { \lambda } ( t , \cdot ) \in L _ { \mathbb { F } } ^ { \infty } ( \Omega ; C ( [ t , T ] ; \mathbb { R } ) )$ ). 

Proof. By the given assumptions, we have 

$$
\lambda (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, Z (t, s)) d s - \int_ {r} ^ {T} Z (t, s) d W (s), r \geqslant t.\tag{5.4}
$$

In other words, for given $t \in [ 0 , T ) , ( \lambda ( t , \cdot ) , Z ( t , \cdot ) )$ satisfies a BSDE associated with $( \psi ( t )$ $g ( t , \cdot ) )$ . By Proposition 5.2, there exists pair of processes $( \bar { \lambda } ( t , \cdot ) , \bar { Z } ( t , \cdot ) )$ satisfying (5.4), i.e., 

$$
\bar {\lambda} (t, r) = \psi (t) + \int_ {r} ^ {T} g (t, \bar {Z} (t, s)) d s - \int_ {r} ^ {T} \bar {Z} (t, s) d W (s), r \geqslant t,
$$

and 

$$
\mathbb {E} \int_ {0} ^ {T} | \bar {Z} (t, s) - Z (t, s) | ^ {2} d s > 0.
$$

Let $t = r$ , and define $\bar { Y } ( t ) \overset { \triangle } { = } \bar { \lambda } ( t , t )$ , we then have 

$$
\bar {Y} (t) = \psi (t) + \int_ {t} ^ {T} g (t, \bar {Z} (t, s)) d s - \int_ {t} ^ {T} \bar {Z} (t, s) d W (s), t \geqslant 0.
$$

In other words, $( { \bar { Y } } , { \bar { Z } } )$ is another different solution of BSVIE (5.2). The conclusion of $\bar { \lambda }$ is easy to see. 

## 6. Concluding remarks

This paper is devoted to the existence and uniqueness for several class of multi-dimensiona BSVIEs when the generator is allowed to have super-linear dependence on the Z component. Under quadratic and sub-quadratic scenario, the positive results are established, some of which are even new in the particular BSDEs case. In the super-quadratic case, some ill-posedness results are given which prompts us to demonstrate new relevant positive results in the future publication. 

## Data availability

No data was used for the research described in the article. 

## References



[1] E. Abi Jaber, E. Miller, H. Pham, Linear-quadratic control for a class of stochastic Volterra equations: solvability and approximation, Ann. Appl. Probab. 31 (2021) 2244--2274. 





[2] N. Agram, Dynamic risk measure for BSVIE with jumps and semimartingale issues, Stoch. Anal. Appl. 37 (2019) 361--376. 





[3] N. Agram, B. Djehiche, On a class of reflected backward stochastic Volterra integral equations and related timeinconsistent optimal stopping problems, Syst. Control Lett. 155 (2021) 104989. 





[4] J.M. Bismut, Théorie probabitiste de contrôl des diffusions, Mem. Am. Math. Soc. 176 (1973), Providence Rhode Island. 





[5] M. Berger, V. Mizel, Volterra equations with Itô integrals, I, II, J. Integral Equ. 2 (1980) 187--245, 319--337. 





[6] P. Beissner, E. Rosazza Gianin, The term structure of sharpe ratios and arbitrage free asset pricing in continuous time, Probab. Uncertain. Quant. Risk 6 (2021) 23--52. 





[7] P. Briand, Y. Hu, BSDE with quadratic growth and unbounded terminal value, Probab. Theory Relat. Fields 136 (2006) 604--618. 





[8] P. Briand, Y. Hu, Quadratic BSDEs with convex generators and unbounded terminal conditions, Probab. Theory Relat. Fields 141 (2008) 543–567. 





[9] F. Delbaen, Y. Hu, X. Bao, Backward SDEs with superquadratic growth, Probab. Theory Relat. Fields 150 (2011) 145–192. 





[10] F. Delbaen, Y. Hu, A. Richou, On the uniqueness of solutions to quadratic BSDEs with convex generators and unbounded terminal conditions, Ann. Inst. Henri Poincaré Probab. Stat. 47 (2011) 559 574 





[11] F. Delbaen, Y. Hu, A. Richou, On the uniqueness of solutions to quadratic BSDEs with convex generators and unbounded terminal conditions: the critical case, Discrete Contin. Dyn. Syst. 35 (2015) 5447--5465. 





[12] J. Djordjevic,´ S. Jankovic,´ Backward stochastic Volterra integral equations with additive perturbations, Appl. Math Comput. 265 (2015) 903--910. 





[13] N. El. Karoui, S. Peng, M.C. Quenez, Backward stochastic differential equations in finance, Math. Finance 7 (1997) 1--71. 





[14] S. Fan, Y. Hu, Well-posedness of scalar BSDEs with sub-quadratic generators and related PDEs, Stoch. Process Appl. 131 (2021) 21--50. 





[15] S. Fan, Y. Hu, S. Tang, On the uniqueness of solutions to quadratic BSDEs with non-convex generators and unbounded terminal conditions, C. R. Math. Acad. Sci. Paris 358 (2020) 227--235 





[16] S. Fan, Y. Hu, S. Tang, Multi-dimensional backward stochastic differential equations of diagonally quadratic generators: the general result, J. Differ. Equ. 368 (2023) 105--140. 





[17] H.O. Fattorini, Infinite Dimensional Optimization and Control Theory, Cambridge Univ. Press, 1999 





[18] H. Föllmer, T. Knispel, Entropic risk measures: coherence vs. convexity, model ambiguity and robust large deviations, Stoch. Dyn. 1 (2011) 333--351. 





[19] H. Föllmer, I. Penner, Convex risk measures and the dynamics of their penalty functions, Stat. Decis. 24 (2006) 61--96. 





[20] J. Gatheral, P. Jusselin, M. Rosenbaum, The quadratic rough Heston model and the joint SP500/VIX smile calibration problem, Risk (May 2020), arXiv:2001.01789v1. 





[21] J. Guyon, The joint SP 500/VIX smile calibration puzzle solved, Risk (April 2020), https://doi.org/10.2139/ssrn 3397382. 





[22] Y. Hamaguchi, Infinite horizon backward stochastic Volterra integral equations and discounted control problems, ESAIM Control Optim. Calc. Var. 27 (2021) 101. 





[23] Y. Hamaguchi, Extended backward stochastic Volterra integral equations and their applications to time-inconsisten stochastic recursive control problems, Math. Control Relat. Fields 11 (2) (2021) 433--478 





[24] C. Hernández, On quadratic multidimensional type-I BSVIEs, infinite families of BSDEs and their applications, Stoch. Process. Appl. 162 (2023) 249–298. 





[25] C. Hernández, D. Possamai, A unified approach to well-posedness of type-I backward stochastic Volterra integra equations, Electron. J. Probab. 26 (2021) 89. 





[26] Y. Hu, B. Oksendal, Linear Volterra backward stochastic integral equations, Stoch. Process. Appl. 129 (2019) 626--633. 





[27] Y. Hu, S. Tang, Multi-dimensional backward stochastic differential equations of diagonally quadratic generators Stoch. Process. Appl. 126 (2016) 1066--1086 





[28] I. Itô, On the existence and uniqueness of solutions of stochastic integral equations of the Volterra type, Kodai Math J. 2 (1979) 158--170. 





[29] N. Kazamaki, Continuous Exponential Martingals and BMO, Lecture Notes in Math., vol. 1579, Springer, 1994 





[30] M. Kobylanski, Backward stochastic differential equations and partial differential equations with quadratic growth, Ann. Probab. 28 (2000) 558--602. 





[31] J. Lin, Adapted solution of a backward stochastic nonlinear Volterra integral equation, Stoch. Anal. Appl. 20 (2002) 165--183. 





[32] J. Ma, J. Yong, Forward-Backward Stochastic Differential Equations and Their Applications, Lecture Notes in Math., vol. 1702, Springer-Verlag, Berlin, 1999. 





[33] E. Pardoux, S. Peng, Adapted solution of a backward stochastic differential equation, Syst. Control Lett. 14 (1990) 55--61. 





[34] A. Popier, Backward stochastic Volterra integral equations with jumps in a general filtration, ESAIM, Probab. Stat. 25 (2021) 133--203. 





[35] T. Roubicek, Nonlinear Partial Differential Equations with Applications, Birkhäuser, 2005. 





[36] Y. Shi, T. Wang, Solvability of general backward stochastic Volterra integral equations, J. Korean Math. Soc. 49 (2012) 1301--1321. 





[37] Y. Shi, T. Wang, J. Yong, Meanfield backward stochastic Volterra integral equations, Discrete Contin. Dyn. Syst., Ser. B 18 (2013) 1929--1967. 





[38] Y. Shi, J. Wen, J. Xiong, Backward doubly stochastic Volterra integral equations and applications, J. Differ. Equ. 269 (2020) 6492–6528 





[39] R. Tevzadze, Solvability of backward stochastic differential equations with quadratic growth, Stoch. Process. Appl. 118 (2008) 503–515. 





[40] C.P. Tsokos, W.J. Padgett, Random Integral Equations with Applications to Life Sciences and Engineering, Aca demic Press, New York, 1974. 





[41] V. Volterra, Sulla inversione degli integrali definiti, Rend. Accad. Lincei 5 (1896) 177 185, 289 300. 





[42] H. Wang, Extended backward stochastic Volterra integral equations, quasilinear parabolic equations, and Feynman-Kac formula, Stoch. Dyn. 21 (2021) 2150004. 





[43] H. Wang, J. Sun, J. Yong, Recursive utility processes, dynamic risk measures and quadratic backward stochasti Volterra integral equations, Appl. Math. Optim. 84 (2021) 145--190. 





[44] H. Wang, J. Yong, Time-inconsistent stochastic optimal control problems and backward stochastic Volterra integral equations, ESAIM Control Optim. Calc. Var. 27 (22) (2021). 





[45] H. Wang, J. Yong, J. Zhang, Path dependent Feynman-Kac formula for forward backward stochastic Volterra integral equations, Ann. Inst. Henri Poincaré Probab. Stat. 58 (2022) 603--638. 





[46] T. Wang, Linear quadratic control problems of stochastic Volterra integral equations, ESAIM Control Optim. Calc Var. 24 (2018) 1849--1879. 





[47] T. Wang, Y. Shi, A class of time inconsistent risk measures and backward stochastic Volterra integral equations, Risk Decis, Anal, 4 (2013) 17–24 





[48] T. Wang, H. Zhang, Optimal control problems of forward-backward stochastic Volterra integral equations wit closed control regions, SIAM J. Control Optim. 55 (2017) 2574--2602. 





[49] T. Wang, J. Yong, Comparison theorems for some backward stochastic Volterra integral equations, Stoch. Process. Appl. 125 (2015) 1756--1798. 





[50] T. Wang, J. Yong, Backward stochastic Volterra integral equations–representation of adapted solutions, Stoch. Process. Appl. 129 (2019) 4926--4964 





[51] T. Wang, M. Zheng, Singular backward stochastic Volterra integral equations in infinite dimensional spaces, J. Differ. Equ. 407 (2024) 1--56. 





[52] Z. Wang, X. Zhang, Non-Lipschitz backward stochastic Volterra type equations with jumps, Stoch. Dyn. 7 (2007) 479-496. 





[53] J. Yong, Backward stochastic Volterra integral equations and some related problems, Stoch. Process. Appl. 116 (2006) 779–795. 





[54] J. Yong, Continuous-time dynamic risk measure by backward stochastic Volterra integral equations, Appl. Anal. 86 (2007) 1429--1442. 





[55] J. Yong, Well-posedness and regularity of backward stochastic Volterra integral equations, Probab. Theory Relat. Fields 142 (2008) 21–77 





[56] J. Yong, Representation of adapted solutions to backward stochastic Volterra integral equations, Sci. Sin., Math. 47 (10) (2017) 1--12 (in Chinese). 





[57] J. Yong, X. Zhou, Stochastic Control: Hamiltonian Systems and HJB Equations, Springer-Verlag, New York, 1999 





[58] J. Zhang, Backward Stochastic Differential Equations: From Linear to Fully Nonlinear Theory, Springer, New York 2017. 





[59] X. Zhang, Euler schemes and large deviations for stochastic Volterra equations with singular kernels, J. Differ. Equ. 244 (2008) 2226--2250. 

