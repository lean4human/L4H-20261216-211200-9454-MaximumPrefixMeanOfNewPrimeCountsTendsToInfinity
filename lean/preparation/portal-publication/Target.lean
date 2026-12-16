import Mathlib

-- Prime factor counts adapted from Formal Conjectures, ErdosProblems/889.lean.
-- Copyright 2025 The Formal Conjectures Authors.
-- SPDX-License-Identifier: Apache-2.0

def wishpool_target_prop : Prop :=
  let v (n k : ℕ) : ℕ :=
    ((n + k).primeFactors.filter (fun p => k < p)).card
  let f (n : ℕ) : EReal :=
    ⨆ k : ℕ, (((Finset.range (k + 1)).sum (fun i => (v n i : ℝ)) /
      ((k : ℝ) + 1) : ℝ) : EReal)
  Filter.Tendsto f Filter.atTop (nhds (⊤ : EReal))
