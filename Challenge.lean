/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Ext.HasExt
public import Mathlib.Algebra.Homology.DerivedCategory.Ext.Basic
public import Mathlib.Algebra.Module.Projective
public import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
public import Mathlib.RingTheory.Noetherian.Basic

@[expose] public section

/-!
# The Auslander–Reiten Conjecture for Commutative Noetherian Normal Domains (Kimura 2023/2026)

Let $R$ be a commutative Noetherian normal domain and let $M$ be a finitely generated $R$-module
such that $\operatorname{Ext}^i_R(M, R) = 0$ and $\operatorname{Ext}^i_R(M, M) = 0$ for all
$i > 0$. Then $M$ is a projective $R$-module.

This theorem was proved in full generality for normal rings by Kaito Kimura (2023 preprint,
`arXiv:2304.03956`; published in *Israel J. Math.* **274** (2026), no. 1, 441–453), extending
earlier results of Huneke–Leuschke (2004), Araya (2009), and Kimura–Otake–Takahashi (2022).
The original conjecture of Auslander and Reiten (1975) for non-commutative Artin algebras is false
(disproved in 2026), while the general commutative Noetherian case without normality remains open.

This file states `AuslanderReiten.auslander_reiten.variants.normal` verbatim in both namespace and
type from `google-deepmind/formal-conjectures` (`FormalConjectures/Paper/AuslanderReiten.lean` at
commit `f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- M. Auslander, I. Reiten, *On a generalized version of the Nakayama conjecture*, Proc. Amer.
  Math. Soc. **52** (1975), 69–74, https://doi.org/10.1090/S0002-9939-1975-0389977-6.
- C. Huneke, G. J. Leuschke, *On a conjecture of Auslander and Reiten*, J. Algebra **275** (2004),
  no. 2, 781–790, https://doi.org/10.1016/j.jalgebra.2003.07.018.
- T. Araya, *The Auslander–Reiten conjecture for Gorenstein rings*, Proc. Amer. Math. Soc. **137**
  (2009), 1941–1944, https://doi.org/10.1090/S0002-9939-08-09757-8.
- K. Kimura, Y. Otake, R. Takahashi, *Maximal Cohen–Macaulay tensor products and vanishing of Ext
  modules*, Bull. Lond. Math. Soc. **54** (2022), no. 6, 2456–2468,
  https://doi.org/10.1112/blms.12697.
- K. Kimura, *Auslander–Reiten conjecture for normal rings*, Israel J. Math. **274** (2026),
  no. 1, 441–453, https://doi.org/10.1007/s11856-025-2877-0 (arXiv:2304.03956).
-/

open CategoryTheory

namespace AuslanderReiten

universe u

section Commutative

variable (R : Type u) [CommRing R] [IsNoetherianRing R]
variable (M : Type u) [AddCommGroup M] [Module R M] [Module.Finite R M]

/--
The conjecture holds for normal rings [Ki23, Corollary 1.2]. Stated here for normal domains,
since Mathlib does not currently have a standalone class for normal rings, which are the rings
whose localizations at all primes are normal domains.
-/
theorem auslander_reiten.variants.normal [IsDomain R] [IsIntegrallyClosed R]
    (hMR : ∀ i > 0, Subsingleton (Abelian.Ext (ModuleCat.of R M) (ModuleCat.of R R) i))
    (hMM : ∀ i > 0, Subsingleton (Abelian.Ext (ModuleCat.of R M) (ModuleCat.of R M) i)) :
    Module.Projective R M := by
  sorry

end Commutative

end AuslanderReiten
