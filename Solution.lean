/-
Copyright 2025 The Formal Conjectures Authors.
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

public import PierceBirkhoffDim2

@[expose] public section

/-!
# Proved Solution

Supplies a complete, sorry-free Lean 4 proof of
`PierceBirkhoff.pierce_birkhoff_conjecture_dim_two` matching `Challenge.lean` verbatim and using
only the three standard Lean axioms (`propext`, `Quot.sound`, `Classical.choice`).
-/

namespace PierceBirkhoff

theorem pierce_birkhoff_conjecture_dim_two
    (f : (Fin 2 → ℝ) → ℝ) (hf : IsPiecewiseMvPolynomial f) :
    ∃ (ι κ : Type) (g : ι → κ → MvPolynomial (Fin 2) ℝ), Finite ι ∧ Finite κ ∧
      ∀ x, f x = ⨆ i, ⨅ j, MvPolynomial.eval x (g i j) :=
  PierceBirkhoffDim2.dim_two_proved f hf

end PierceBirkhoff
